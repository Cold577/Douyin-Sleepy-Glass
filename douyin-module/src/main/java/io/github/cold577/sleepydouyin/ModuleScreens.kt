package io.github.cold577.sleepydouyin

import android.content.ActivityNotFoundException
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.widget.Toast
import androidx.activity.compose.BackHandler
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.util.concurrent.TimeUnit
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveableStateHolder
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.core.glasmioColorScheme
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.rememberSharedGlassBackdrop
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.scaffold.GlasmioFloatingSearch
import io.github.neoruaa.glasmio.scaffold.glasmioHorizontalContentPadding
import io.github.neoruaa.glasmio.scaffold.glasmioHorizontalEdgeToEdge
import io.github.neoruaa.glasmio.scaffold.rememberGlasmioSearchTransition
import io.github.neoruaa.glasmio.ui.GlasmioIconButton
import io.github.neoruaa.glasmio.ui.NavigationBarSurfaceHeight
import com.lingion.sleepy.ui.component.liquidglass.BackdropContentSignal
import com.lingion.sleepy.ui.component.liquidglass.notifyBackdropDraw
import com.lingion.sleepy.ui.component.liquidglass.withContentSignal

internal val LocalSettingsPageScroll = staticCompositionLocalOf<androidx.compose.foundation.ScrollState?> { null }

@Composable
internal fun SleepyModuleApp(dark: Boolean, onDarkChange: (Boolean) -> Unit) {
    val state = rememberModuleAppState()
    val lightweight = state.option("render_translucent_only") == "true"
    val settingsOptions = remember(state.options, dark) { LayoutOptions.settingsGlassOptions(state.options, dark) }
    val colors = remember(dark) { glasmioColorScheme(isDark = dark) }
    GlasmioTheme(isDark = dark, colorScheme = colors) {
        var pageId by rememberSaveable { mutableIntStateOf(state.preferences.getInt("ui_page", ModulePage.Home.id)) }
        val page = ModulePage.restore(pageId)
        // The standalone Liquid Glass demo sits above the material page, keeping its tab selected.
        var liquidGlassOpen by rememberSaveable { mutableStateOf(false) }
        var settingsPath by rememberSaveable {
            mutableStateOf(state.preferences.getString("ui_route_stack", null)
                ?: state.preferences.getString("ui_route", "").orEmpty())
        }
        val settingsRoute = settingsPath.substringAfterLast('|')
        var showNotices by rememberSaveable { mutableStateOf(state.preferences.getBoolean("ui_notices", false)) }
        var showSettingsSearch by rememberSaveable { mutableStateOf(false) }
        var settingsQuery by rememberSaveable(stateSaver = TextFieldValue.Saver) { mutableStateOf(TextFieldValue()) }
        val searchTransition = rememberGlasmioSearchTransition(showSettingsSearch)
        var searchSourceBounds by remember { mutableStateOf<Rect?>(null) }
        fun closeSearch() {
            showSettingsSearch = false
            settingsQuery = TextFieldValue()
        }
        fun openSettings(route: String) {
            if (route == LIQUID_GLASS_ROUTE) { liquidGlassOpen = true; return }
            if (route == settingsRoute) return
            settingsPath = if (settingsPath.isEmpty()) route else "$settingsPath|$route"
        }
        fun goBack() {
            if (liquidGlassOpen) { liquidGlassOpen = false; return }
            if (page == ModulePage.About) showNotices = false
            else settingsPath = settingsPath.substringBeforeLast('|', "")
        }
        val isSubpage = liquidGlassOpen || (page == ModulePage.Settings && settingsRoute.isNotEmpty()) ||
            (page == ModulePage.About && showNotices)
        LaunchedEffect(page, settingsPath, showNotices) {
            state.preferences.edit().putInt("ui_page", page.id)
                .putString("ui_route", settingsRoute).putString("ui_route_stack", settingsPath)
                .putBoolean("ui_notices", showNotices).apply()
        }
        BackHandler(isSubpage && !showSettingsSearch, onBack = ::goBack)
        val pageStates = rememberSaveableStateHolder()
        val baseSignal = remember { BackdropContentSignal() }
        val sceneSignal = remember { BackdropContentSignal() }
        val base = rememberLayerBackdrop()
        val scene = rememberLayerBackdrop()
        val overlayScene = remember(scene) { SettingsOverlayBackdrop(scene) }
        val sampledBase = remember(base) { base.withContentSignal(baseSignal) }
        val navigationBase = rememberSharedGlassBackdrop(sampledBase, base)
        val sampledScene = remember(scene) { scene.withContentSignal(sceneSignal) }
        CompositionLocalProvider(
            LocalSettingsBackdrop provides sampledBase,
            LocalSettingsOverlayBackdrop provides overlayScene,
            LocalSettingsControlBackdrop provides sampledBase,
            LocalModuleDark provides dark,
            LocalGlassOptions provides settingsOptions,
            LocalLightweightGlass provides lightweight,
        ) {
            GlasmioFloatingSearch(
                active = showSettingsSearch,
                query = settingsQuery,
                onQueryChange = { settingsQuery = it },
                onSearch = {},
                onDismiss = ::closeSearch,
                placeholder = "搜索设置",
                cancelLabel = "取消",
                handleBack = true,
                backdrop = sampledScene,
                transition = searchTransition,
                sourceBoundsInWindow = searchSourceBounds,
                results = { padding ->
                    SettingsSearchResults(settingsQuery.text, padding) { route ->
                        if (route == LIQUID_GLASS_ROUTE) {
                            // The demo sits above the material page, so highlight that tab.
                            pageId = ModulePage.Materials.id
                            liquidGlassOpen = true
                        }
                        else {
                            pageId = ModulePage.Settings.id
                            settingsPath = route
                        }
                        closeSearch()
                    }
                },
            ) {
                Box(Modifier.fillMaxSize().background(colors.background)) {
                    Box(Modifier.fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                        Box(Modifier.widthIn(max = 560.dp).fillMaxSize()
                            .notifyBackdropDraw(sceneSignal).layerBackdrop(scene, reuseContent = true)
                            .onGloballyPositioned { overlayScene.sourceCoordinates = it }) {
                            Box(Modifier.matchParentSize()
                                .notifyBackdropDraw(baseSignal).layerBackdrop(base, reuseContent = true)
                                .background(colors.background))
                            val pageKey = "${page.id}:$settingsRoute:$showNotices"
                            pageStates.SaveableStateProvider(pageKey) {
                                if (liquidGlassOpen) {
                                    // Own saveable state so the material page keeps its scroll position.
                                    pageStates.SaveableStateProvider("liquid_glass") {
                                        val bottomPadding = WindowInsets.navigationBars.asPaddingValues()
                                            .calculateBottomPadding() + NavigationBarSurfaceHeight + 16.dp
                                        LiquidGlassDemoScreen(
                                            dark = dark,
                                            onDarkChange = onDarkChange,
                                            onBack = ::goBack,
                                            glassDiffusion = LayoutOptions.number(state.options, "material_diffusion", 0, 100) / 100f,
                                            onGlassDiffusion = { value ->
                                                state.setOption("material_diffusion", glassDiffusionOption(value))
                                            },
                                            bottomPadding = bottomPadding,
                                        )
                                    }
                                    return@SaveableStateProvider
                                }
                                val scroll = rememberSaveable(saver = androidx.compose.foundation.ScrollState.Saver) {
                                    androidx.compose.foundation.ScrollState(0)
                                }
                                LaunchedEffect(scroll) {
                                    snapshotFlow { scroll.value }.collect { sceneSignal.notifyContentChanged() }
                                }
                                val bottomContentPadding = WindowInsets.navigationBars.asPaddingValues()
                                    .calculateBottomPadding() + NavigationBarSurfaceHeight + 16.dp
                                CompositionLocalProvider(LocalSettingsPageScroll provides scroll) {
                                    Column(
                                        Modifier.fillMaxSize()
                                            .glasmioHorizontalEdgeToEdge()
                                            .windowInsetsPadding(WindowInsets.safeDrawing.only(WindowInsetsSides.Top))
                                            .imePadding().verticalScroll(scroll)
                                            .padding(glasmioHorizontalContentPadding(PaddingValues(start = 16.dp, end = 16.dp, bottom = bottomContentPadding))),
                                        verticalArrangement = Arrangement.spacedBy(20.dp),
                                    ) {
                                        val title = when {
                                            isSubpage && page == ModulePage.About -> "开源来源与许可"
                                            isSubpage -> settingsTitle(settingsRoute)
                                            page == ModulePage.Home -> "SleepyLiquid"
                                            else -> page.title
                                        }
                                        ModulePageHeader(title, sampledBase, if (isSubpage) ::goBack else null, dark) {
                                            onDarkChange(!dark)
                                        }
                                        when (page) {
                                            ModulePage.Home -> HomeScreen(state)
                                            ModulePage.Materials -> MaterialSettings(state) { liquidGlassOpen = true }
                                            ModulePage.Settings -> CustomizationSettings(state, settingsRoute, ::openSettings)
                                            ModulePage.About -> if (showNotices) NoticesPage() else AboutScreen { showNotices = true }
                                        }
                                    }
                                }
                            }
                        }
                        Box(
                            Modifier.widthIn(max = DOCK_MAX_WIDTH_DP.dp).fillMaxWidth().align(Alignment.BottomCenter)
                                .navigationBarsPadding().padding(horizontal = DOCK_EDGE_MARGIN_DP.dp, vertical = DOCK_BOTTOM_GAP_DP.dp)
                                .height(NavigationBarSurfaceHeight),
                        ) {
                            CompositionLocalProvider(
                                io.github.neoruaa.glasmio.glass.LocalGlassBackdrop provides navigationBase,
                                LocalGlassOptions provides settingsOptions,
                                LocalLightweightGlass provides false,
                            ) {
                                GlassNavigation(
                                    backdrop = navigationBase,
                                    page = page,
                                    onPage = {
                                        if (!showSettingsSearch) {
                                            pageId = it.id
                                            settingsPath = ""
                                            showNotices = false
                                            liquidGlassOpen = false
                                        }
                                    },
                                    onSearch = { showSettingsSearch = true },
                                    searchProgress = searchTransition.progressState,
                                    onSearchBoundsChanged = { bounds ->
                                        if (!showSettingsSearch && searchTransition.progressState.value <= 0f) searchSourceBounds = bounds
                                    },
                                    modifier = Modifier.fillMaxWidth().height(NavigationBarSurfaceHeight),
                                )
                            }
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun ModulePageHeader(
    title: String,
    backdrop: Backdrop,
    onBack: (() -> Unit)?,
    dark: Boolean,
    onToggleAppearance: () -> Unit,
) {
    val appearanceButton: @Composable () -> Unit = {
        GlasmioIconButton(onToggleAppearance, backdrop = backdrop, size = 44.dp) {
            if (dark) SfIcon("sun.max", "切换到浅色模式") else SfIcon("moon", "切换到深色模式")
        }
    }
    Column(Modifier.fillMaxWidth().padding(bottom = 12.dp)) {
        if (onBack != null) {
            Box(Modifier.fillMaxWidth().height(48.dp)) {
                GlasmioIconButton(onBack, Modifier.align(Alignment.CenterStart), backdrop = backdrop, size = 44.dp) {
                    SfIcon("chevron.backward", "返回", mirrored = true)
                }
                Box(Modifier.align(Alignment.CenterEnd)) { appearanceButton() }
            }
        }
        Row(Modifier.fillMaxWidth().padding(start = 4.dp, top = 12.dp), verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            Text(title, Modifier.weight(1f).semantics { heading() }, style = IosTypography.largeTitle,
                fontWeight = FontWeight.Bold, color = MaterialTheme.colorScheme.onBackground)
            if (onBack == null) appearanceButton()
        }
    }
}

@Composable
private fun ColumnScope.HomeScreen(state: ModuleAppState) {
    val context = LocalContext.current
    val colors = MaterialTheme.colorScheme
    val scope = rememberCoroutineScope()
    var restarting by remember { mutableStateOf(false) }
    var exporting by remember { mutableStateOf(false) }
    var rootMessage by remember { mutableStateOf<String?>(null) }
    SettingsCard {
        Column(Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(16.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
                Surface(shape = RoundedCornerShape(15.dp), color = if (state.confirmed) colors.secondaryContainer else colors.primaryContainer) {
                    Box(Modifier.size(46.dp), contentAlignment = Alignment.Center) {
                        ModuleIcon(if (state.confirmed) 3 else 2, if (state.confirmed) colors.onSecondaryContainer else colors.primary)
                    }
                }
                Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(5.dp)) {
                    Text(state.statusTitle, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold, color = colors.onSurface)
                    Text(state.statusDetail, style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
                }
            }
            Text(state.device, style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            Text("重启抖音需要 Root 授权；不授权时，请自行退出并重新打开抖音。",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            if (state.host != null) Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            ModuleGlassButton(modifier = Modifier.weight(1f), onClick = {
                val launch = context.packageManager.getLaunchIntentForPackage(HOST_PACKAGE)
                if (launch == null) Toast.makeText(context, "无法打开抖音，请手动打开。", Toast.LENGTH_SHORT).show()
                else {
                    ModuleSettings.exposeSettingsToHost(context)
                    startIntent(context, launch)
                }
            }) { Text("打开抖音") }
            ModuleGlassButton(modifier = Modifier.weight(1f), enabled = !restarting, onClick = {
                restarting = true
                scope.launch {
                    val result = withContext(Dispatchers.IO) { runCatching {
                        val executable = listOf("/system/bin/su", "/system/xbin/su", "/debug_ramdisk/su")
                            .firstOrNull { java.io.File(it).canExecute() }
                            ?: error("未检测到可用的 Root 权限。请在 Root 管理器中为 SleepyLiquid 授权；不授权时请自行退出并重新打开抖音。")
                        val process = ProcessBuilder(executable, "-c", "am force-stop " + HOST_PACKAGE).redirectErrorStream(true).start()
                        if (!process.waitFor(5, TimeUnit.SECONDS)) { process.destroyForcibly(); error("重启超时，请确认 Root 授权后重试") }
                        check(process.exitValue() == 0) { "未获得 Root 权限，请在 Root 管理器中授权；不授权时请自行退出并重新打开抖音。" }
                    } }
                    restarting = false
                    if (result.isSuccess) context.packageManager.getLaunchIntentForPackage(HOST_PACKAGE)?.let {
                        ModuleSettings.exposeSettingsToHost(context)
                        startIntent(context, it)
                    }
                    else rootMessage = result.exceptionOrNull()?.message ?: "无法获取 Root 权限，请自行退出并重新打开抖音。"
                }
            }) { Text(if (restarting) "正在重启…" else "重启抖音") }
            }
        }
    }
    rootMessage?.let { message ->
        SleepyDialog(title = "无法重启抖音", text = message,
            onDismiss = { rootMessage = null }, confirmLabel = "知道了",
            onConfirm = { rootMessage = null })
    }
    SectionHeading("抖音版本适配")
    VersionCompatibilityCard(state)
    SectionHeading("诊断")
    SettingsCard {
        Column(Modifier.fillMaxWidth().padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Text("底栏消失、自动跳视频或闪退后，请尽快导出，不用开启诊断图片。诊断包包含近期的页面与底栏状态；有 Root 授权时还会尝试读取抖音的崩溃、无响应及进程退出记录。不含聊天正文或画面，不会自动上传。",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            ModuleGlassButton(enabled = !exporting, onClick = {
                exporting = true
                scope.launch {
                    try {
                        val archive = withContext(Dispatchers.IO) { DiagnosticExport.create(context.applicationContext) }
                        DiagnosticExport.share(context, archive)
                        if (!archive.hasRoot) Toast.makeText(context, "已打包基础诊断，未取得完整 Root 日志。", Toast.LENGTH_LONG).show()
                    } catch (cancelled: kotlinx.coroutines.CancellationException) {
                        throw cancelled
                    } catch (_: Exception) {
                        Toast.makeText(context, "无法导出诊断包，请检查存储空间后重试。", Toast.LENGTH_LONG).show()
                    } finally {
                        exporting = false
                    }
                }
            }) { Text(if (exporting) "正在打包…" else "导出诊断包") }
        }
        SettingsDivider()
        SettingSwitch("视频底部控件诊断", "默认关闭；开启后采集控件类型、资源 ID 和坐标。关闭即停止采集。",
            state.option("feed_layout_diagnostics") == "true") { state.setOption("feed_layout_diagnostics", it.toString()) }
        SettingsDivider()
        SettingSwitch("导出诊断图片", "仅排查玻璃背景异常时开启；图片保存在抖音私有目录。", state.diagnostics) {
            state.setBoolean(ModuleSettings.DIAGNOSTICS, it)
        }
    }
    if (state.option("feed_layout_diagnostics") == "true" && state.feedLayoutReport.isBlank()) {
        Text("等待布局报告：请打开抖音视频首页，再回到这里查看。", style = MaterialTheme.typography.bodySmall,
            color = colors.onSurfaceVariant)
    }
    if (state.option("feed_layout_diagnostics") == "true" && state.feedLayoutReport.isNotBlank()) SettingsCard {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Text("视频底部控件诊断", style = MaterialTheme.typography.titleMedium,
                fontWeight = FontWeight.SemiBold, color = colors.onSurface)
            Text("只含控件类名、资源 ID 和屏幕坐标；不收集视频或页面文字。播放时自动更新。",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            Text(state.feedLayoutReport, style = MaterialTheme.typography.labelSmall,
                color = colors.onSurfaceVariant, maxLines = 16)
            ModuleGlassButton(onClick = {
                val clipboard = context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                clipboard.setPrimaryClip(ClipData.newPlainText("SleepyLiquid feed layout", state.feedLayoutReport))
                Toast.makeText(context, "布局诊断已复制", Toast.LENGTH_SHORT).show()
            }) { Text("复制布局诊断") }
        }
    }
    Text("设置自动保存，返回抖音后生效。", Modifier.padding(horizontal = 4.dp),
        style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
}

@Composable
private fun ColumnScope.AboutScreen(onNotices: () -> Unit) {
    val context = LocalContext.current
    val colors = MaterialTheme.colorScheme
    val qqGroup = "1128552551"
    SettingsCard {
        Column(Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(15.dp)) {
            androidx.compose.foundation.Image(androidx.compose.ui.res.painterResource(R.drawable.ic_sleepyliquid_rounded),
                contentDescription = "SleepyLiquid 图标", modifier = Modifier.size(60.dp))
            Text("SleepyLiquid", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold, color = colors.onSurface)
            Text("抖音适配作者  Cold577", style = MaterialTheme.typography.bodyMedium, color = colors.onSurfaceVariant)
            Text("使用 Glasmio 0.1.8 液态玻璃库。抖音控件识别、背景采样与宿主生命周期适配由 SleepyLiquid 实现。",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            Text("${BuildConfig.VERSION_NAME}  (${BuildConfig.VERSION_CODE})", style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                ModuleGlassButton({ openSource(context, "https://github.com/Cold577") }, Modifier.weight(1f)) { Text("Cold577 · GitHub") }
                ModuleGlassButton({ openSource(context, "https://github.com/lingion") }, Modifier.weight(1f)) { Text("Lingion · GitHub") }
            }
        }
    }
    SectionHeading("交流与反馈")
    SettingsCard {
        Column(Modifier.fillMaxWidth().padding(20.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Text("QQ群：$qqGroup", style = MaterialTheme.typography.titleMedium,
                fontWeight = FontWeight.SemiBold, color = colors.onSurface)
            ModuleGlassButton(onClick = {
                context.getSystemService(ClipboardManager::class.java)
                    ?.setPrimaryClip(ClipData.newPlainText("SleepyLiquid QQ 群号", qqGroup))
            }, modifier = Modifier.fillMaxWidth()) { Text("复制群号") }
        }
    }
    SectionHeading("渲染库与致谢")
    SettingsCard {
        Column(Modifier.fillMaxWidth().padding(20.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Text("Glasmio 0.1.8", style = MaterialTheme.typography.titleMedium,
                fontWeight = FontWeight.SemiBold, color = colors.onSurface)
            Text("液态玻璃渲染、光学效果和导航组件使用 Glasmio。项目由 NEORUAA 发布，采用 Apache-2.0 许可。",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            ModuleGlassButton({ openSource(context, "https://github.com/NEORUAA/Glasmio") },
                modifier = Modifier.fillMaxWidth()) { Text("Glasmio · GitHub") }
            SettingsDivider()
            Text("特别致谢 Lingion", style = MaterialTheme.typography.titleMedium,
                fontWeight = FontWeight.SemiBold, color = colors.onSurface)
            Text("感谢 Lingion 开源 Sleepy。本模块沿用了 Sleepy 的部分玻璃轮廓和交互代码。",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            ModuleGlassButton({ openSource(context, "https://github.com/lingion/sleepy") },
                modifier = Modifier.fillMaxWidth()) { Text("Sleepy · GitHub") }
        }
    }
    SectionHeading("抖音适配版本")
    SettingsCard {
        Column(Modifier.fillMaxWidth().padding(20.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            Text("抖音正式版", style = MaterialTheme.typography.titleMedium,
                fontWeight = FontWeight.SemiBold, color = colors.onSurface)
            DouyinCompatibility.adaptedBuilds.forEach { build ->
                SettingsDivider()
                Text("${build.name} · 版本码 ${build.code}", style = MaterialTheme.typography.bodyMedium,
                    fontWeight = FontWeight.SemiBold, color = colors.onSurface)
                Text(build.note, style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            }
            SettingsDivider()
            Text("41.0.x–41.3.x 的其他数字构建按资源档案或原生底栏结构核验，实际接入以主页报告为准。",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
        }
    }
    SectionHeading("使用与来源")
    SettingsCard {
        Column(Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            Text("启用模块", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold, color = colors.onSurface)
            Text("在 LSPosed 启用本模块，作用域选择抖音。重新打开抖音，再回到主页查看最近接入报告。",
                style = MaterialTheme.typography.bodyMedium, color = colors.onSurfaceVariant)
            Text("接入报告记录最近一次宿主连接，不代表抖音正在前台或全部页面均已验证。",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
        }
        SettingsDivider()
        Column(Modifier.fillMaxWidth().padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            ModuleGlassButton(onClick = onNotices, modifier = Modifier.fillMaxWidth()) { Text("开源来源与许可") }
            ModuleGlassButton(onClick = { openSource(context, "https://github.com/Cold577/Douyin-Sleepy-Glass") },
                modifier = Modifier.fillMaxWidth()) { Text("SleepyLiquid 项目源码") }
        }
    }
}

@Composable
private fun ColumnScope.NoticesPage() {
    val context = LocalContext.current
    val notice = remember(context) {
        listOf(
            "third_party/NOTICE.txt",
            "third_party/GLASMIO-THIRD-PARTY-NOTICES.md",
            "third_party/licenses/Apache-2.0.txt",
            "third_party/LUCIDE-LICENSE.txt",
        ).joinToString("\n\n") { path ->
            context.assets.open(path).bufferedReader().use { it.readText() }
        }
    }
    Text("渲染组件、图标与第三方许可", style = MaterialTheme.typography.bodyMedium,
        color = MaterialTheme.colorScheme.onSurfaceVariant)
    SettingsCard {
        SelectionContainer {
            Text(notice, Modifier.fillMaxWidth().padding(20.dp), style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurface)
        }
    }
}

@Composable
private fun ColumnScope.VersionCompatibilityCard(state: ModuleAppState) {
    val colors = MaterialTheme.colorScheme
    SettingsCard {
        Column(Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Text("抖音", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.SemiBold, color = colors.onSurface)
            val host = state.host
            Text(if (host == null) "未安装" else "${host.name}  (${host.code})",
                style = MaterialTheme.typography.bodyMedium, color = colors.onSurfaceVariant)
            StatusBadge(if (state.hostAttachMode != null) state.statusTitle else DouyinCompatibility.status(host, state.confirmed),
                state.confirmed)
            Text("候选范围为正式版 41.0.x–41.3.x，资源档案已核对 ${DouyinCompatibility.adaptedBuilds.size} 个。",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            if (host != null && !state.confirmed) {
                Text(state.statusDetail,
                    style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            }
        }
    }
}

private fun openSource(context: Context, url: String) = startIntent(context, Intent(Intent.ACTION_VIEW, Uri.parse(url)))
private fun startIntent(context: Context, intent: Intent) {
    try { context.startActivity(intent) }
    catch (_: ActivityNotFoundException) { Toast.makeText(context, "没有可打开此内容的应用。", Toast.LENGTH_SHORT).show() }
    catch (_: SecurityException) { Toast.makeText(context, "系统暂时无法打开此应用。", Toast.LENGTH_SHORT).show() }
}
