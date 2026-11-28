package io.github.cold577.sleepydouyin

import android.content.ActivityNotFoundException
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.widget.Toast
import androidx.compose.animation.core.Animatable
import androidx.activity.compose.BackHandler
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.util.concurrent.TimeUnit
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveableStateHolder
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.drawWithCache
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.kyant.backdrop.backdrops.layerBackdrop
import com.kyant.backdrop.backdrops.rememberLayerBackdrop
import com.lingion.sleepy.ui.component.liquidglass.BackdropContentSignal
import com.lingion.sleepy.ui.component.liquidglass.notifyBackdropDraw
import com.lingion.sleepy.ui.component.liquidglass.withContentSignal

internal val LocalSettingsPageScroll = staticCompositionLocalOf<androidx.compose.foundation.ScrollState?> { null }

@Composable
internal fun SleepyModuleApp() {
    val state = rememberModuleAppState()
    val lightweight = state.option("render_translucent_only") == "true"
    val settingsOptions = remember(state.options) { state.options + ("material_finish" to "gaussian") }
    val dockOptions = remember(state.options) { state.options + ("material_finish" to "liquid") }
    val dark = when (state.option("material_mode")) { "light" -> false; "dark" -> true; else -> isSystemInDarkTheme() }
    val colors = remember(dark) {
        if (dark) darkColorScheme(
            primary = Color(0xffd8b8ff), onPrimary = Color(0xff3b145b),
            primaryContainer = Color(0xff573078), onPrimaryContainer = Color(0xfff0dcff),
            background = Color(0xff251331), surface = Color(0xff321e40), onSurface = Color(0xfff8efff),
            onSurfaceVariant = Color(0xffd0bfdc), outlineVariant = Color(0xff604870),
            surfaceContainerHighest = Color(0xff4b315b),
            secondary = Color(0xff8cd6a8), secondaryContainer = Color(0xff163b29), onSecondaryContainer = Color(0xffb7efcb),
        ) else lightColorScheme(
            primary = Color(0xff75439e), onPrimary = Color.White,
            primaryContainer = Color(0xffeddcff), onPrimaryContainer = Color(0xff482263),
            background = Color(0xfffbf5ff), surface = Color(0xfffffbff), onSurface = Color(0xff24192b),
            onSurfaceVariant = Color(0xff6f5b7d), outlineVariant = Color(0xffe4d7ec),
            secondary = Color(0xff15803d), secondaryContainer = Color(0xffe3f4e9), onSecondaryContainer = Color(0xff166534),
        )
    }
    MaterialTheme(colorScheme = colors, motionScheme = MotionScheme.expressive()) {
        var page by rememberSaveable { mutableIntStateOf(state.preferences.getInt("ui_page", 0).coerceIn(0, 2)) }
        var settingsRoute by rememberSaveable { mutableStateOf(state.preferences.getString("ui_route", "").orEmpty()) }
        var showNotices by rememberSaveable { mutableStateOf(state.preferences.getBoolean("ui_notices", false)) }
        LaunchedEffect(page, settingsRoute, showNotices) {
            state.preferences.edit().putInt("ui_page", page).putString("ui_route", settingsRoute).putBoolean("ui_notices", showNotices).apply()
        }
        BackHandler(page == 1 && settingsRoute.isNotEmpty()) { settingsRoute = parentSettingsRoute(settingsRoute) }
        BackHandler(page == 2 && showNotices) { showNotices = false }
        val pageStates = rememberSaveableStateHolder()
        val baseSignal = remember { BackdropContentSignal() }
        val sceneSignal = remember { BackdropContentSignal() }
        val base = rememberLayerBackdrop()
        val scene = rememberLayerBackdrop()
        val overlayScene = remember(scene) { SettingsOverlayBackdrop(scene) }
        val sampledBase = remember(base) { base.withContentSignal(baseSignal) }
        val sampledScene = remember(scene) { scene.withContentSignal(sceneSignal) }
        val density = LocalDensity.current
        var navigationHeight by remember { mutableStateOf(128.dp) }
        val spatial = MaterialTheme.motionScheme.fastSpatialSpec<Float>()
        CompositionLocalProvider(LocalSettingsBackdrop provides sampledBase,
            LocalSettingsOverlayBackdrop provides overlayScene,
            LocalSettingsControlBackdrop provides sampledBase,
            LocalModuleDark provides dark, LocalGlassOptions provides settingsOptions, LocalLightweightGlass provides lightweight) {
            Box(Modifier.fillMaxSize()) {
                // The source contains the page, but never its navigation consumer.
                Box(Modifier.fillMaxSize().graphicsLayer()
                    .notifyBackdropDraw(sceneSignal).layerBackdrop(scene, drawRecordedContent = true)
                    .onGloballyPositioned { overlayScene.sourceCoordinates = it }) {
                    // Keep the window covered while the foreground page scales.
                    Box(Modifier.fillMaxSize().then(if (lightweight) Modifier else Modifier.graphicsLayer()
                        .notifyBackdropDraw(baseSignal).layerBackdrop(base, drawRecordedContent = true))
                        .settingsPageBackground(colors.background, dark))
                    val target = Triple(page, settingsRoute, showNotices)
                    // Only one live page of optical surfaces. Retaining the
                    // outgoing glass page doubles capture work during navigation.
                    key(target) {
                        val pageEntrance = remember { Animatable(.97f) }
                        LaunchedEffect(Unit) { pageEntrance.animateTo(1f, spatial) }
                        pageStates.SaveableStateProvider("${target.first}:${target.second}:${target.third}") {
                        val targetSubpage = target.first == 1 && target.second.isNotEmpty() || target.first == 2 && target.third
                        val pageScroll = rememberSaveable(target, saver = androidx.compose.foundation.ScrollState.Saver) {
                            androidx.compose.foundation.ScrollState(0)
                        }
                        LaunchedEffect(pageScroll, pageEntrance) {
                            snapshotFlow { Triple(pageScroll.value, pageScroll.maxValue, pageEntrance.value) }
                                .collect { sceneSignal.notifyContentChanged() }
                        }
                        CompositionLocalProvider(LocalSettingsPageScroll provides pageScroll) {
                            Column(Modifier.fillMaxSize()
                                .graphicsLayer {
                                    scaleX = pageEntrance.value; scaleY = pageEntrance.value
                                }
                                .settingsPageBackground(colors.background, dark)
                                .windowInsetsPadding(WindowInsets.safeDrawing.only(WindowInsetsSides.Top + WindowInsetsSides.Horizontal))
                                .imePadding().verticalScroll(pageScroll).padding(bottom = navigationHeight + 20.dp)
                                .padding(start = 20.dp, end = 20.dp, top = 16.dp, bottom = 20.dp),
                                verticalArrangement = Arrangement.spacedBy(18.dp)) {
                                if (targetSubpage) Row(Modifier.fillMaxWidth().heightIn(min = 56.dp),
                                    verticalAlignment = Alignment.CenterVertically) {
                                    ModuleGlassButton({ if (target.first == 2) showNotices = false else settingsRoute = parentSettingsRoute(target.second) },
                                        Modifier.size(48.dp).semantics { contentDescription = "返回" }, compact = true, bodySize = 40f) {
                                        ModuleIcon(11, colors.onSurface, Modifier.size(20.dp).graphicsLayer { rotationZ = 180f })
                                    }
                                    Text(if (target.first == 2) "开源来源与许可" else settingsTitle(target.second),
                                        Modifier.weight(1f).padding(horizontal = 12.dp), style = MaterialTheme.typography.titleLarge,
                                        fontWeight = FontWeight.Bold, color = colors.onSurface)
                                } else Column(Modifier.padding(bottom = 8.dp), verticalArrangement = Arrangement.spacedBy(7.dp)) {
                                    Text(when (target.first) { 1 -> "设置"; 2 -> "关于"; else -> "SleepyLiquid" },
                                        fontSize = 28.sp, fontWeight = FontWeight.Bold, color = colors.onSurface)
                                    Text(if (target.first == 0) "Cold577 / Lingion" else "SleepyLiquid",
                                        style = MaterialTheme.typography.bodyMedium, color = colors.onSurfaceVariant)
                                }
                                when (target.first) {
                                    1 -> if (target.second == "bottom") {
                                        CompositionLocalProvider(LocalGlassOptions provides dockOptions) {
                                            CustomizationSettings(state, target.second) { settingsRoute = it }
                                        }
                                    } else CustomizationSettings(state, target.second) { settingsRoute = it }
                                    2 -> if (target.third) NoticesPage() else AboutScreen { showNotices = true }
                                    else -> HomeScreen(state)
                                }
                            }
                        }
                        }
                    }
                }
                Box(Modifier.align(Alignment.BottomCenter)
                    .onSizeChanged { navigationHeight = with(density) { it.height.toDp() } }
                    .windowInsetsPadding(WindowInsets.safeDrawing.only(WindowInsetsSides.Bottom + WindowInsetsSides.Horizontal))
                    .padding(horizontal = 24.dp, vertical = 16.dp).widthIn(max = 520.dp)) {
                    CompositionLocalProvider(LocalGlassOptions provides dockOptions, LocalLightweightGlass provides false) {
                        GlassNavigation(sampledScene, dark, page, {
                            page = it
                            settingsRoute = ""
                            showNotices = false
                        }, Modifier.fillMaxWidth())
                    }
                }
            }
        }

    }
}

/** Shared opaque page backing; brushes are rebuilt only when size/theme changes. */
private fun Modifier.settingsPageBackground(background: Color, dark: Boolean): Modifier = drawWithCache {
    val blue = if (dark) Color(0xff9145b5) else Color(0xffd1a4eb)
    val lowerCenter = Offset(size.width * .72f, size.height * .92f)
    val upperCenter = Offset(size.width * .05f, size.height * .29f)
    val lowerRadius = (size.width * .95f).coerceAtLeast(1f)
    val upperRadius = (size.width * .8f).coerceAtLeast(1f)
    val lower = Brush.radialGradient(listOf(blue.copy(alpha = .48f), Color.Transparent), lowerCenter, lowerRadius)
    val upper = Brush.radialGradient(listOf(blue.copy(alpha = .18f), Color.Transparent), upperCenter, upperRadius)
    onDrawBehind {
        drawRect(background)
        drawCircle(lower, lowerRadius, lowerCenter)
        drawCircle(upper, upperRadius, upperCenter)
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
    SectionHeading("诊断")
    SettingsCard {
        Column(Modifier.fillMaxWidth().padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Text("遇到问题后回到这里导出。诊断包包含版本、模块接入和渲染记录。有 Root 授权时还会附上相关 LSPosed 日志。",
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
    SettingsCard {
        Column(Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Text("抖音", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.SemiBold, color = colors.onSurface)
            val host = state.host
            Text(if (host == null) "未安装" else "${host.name}  (${host.code})",
                style = MaterialTheme.typography.bodyMedium, color = colors.onSurfaceVariant)
            StatusBadge(DouyinCompatibility.status(host, state.confirmed), state.confirmed)
            Text("已适配：${DouyinCompatibility.adaptedBuilds.joinToString("、") { it.name }}（正式版）",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            if (host != null && DouyinCompatibility.supports(host.name) && !state.confirmed) {
                Text("同一版本号的渠道包可能不同；请以抖音进程的接入报告和实际效果为准。",
                    style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            }
        }
    }
    SectionHeading("玻璃与布局")
    SettingsCard {
        SettingSwitch("顶栏液态玻璃", "菜单、频道与搜索分别渲染", state.topGlass) {
            state.setBoolean(ModuleSettings.TOP_GLASS, it)
        }
        SettingsDivider()
        SettingSwitch("底栏液态玻璃", "导航背景跟随当前页面", state.bottomGlass) {
            state.setBoolean(ModuleSettings.BOTTOM_GLASS, it)
        }
        SettingsDivider()
        SettingSwitch("底部沉浸", "内容延伸至系统手势区域", state.immersive) {
            state.setBoolean(ModuleSettings.IMMERSIVE_NAVIGATION, it)
        }
        SettingsDivider()
        SettingSwitch("状态栏沉浸", "状态栏透明并跟随顶部明暗调整图标", state.immersiveStatusBar) {
            state.setBoolean(ModuleSettings.IMMERSIVE_STATUS_BAR, it)
        }
    }
    Text("设置自动保存，返回抖音后生效。", Modifier.padding(horizontal = 4.dp),
        style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
}

@Composable
private fun ColumnScope.AboutScreen(onNotices: () -> Unit) {
    val context = LocalContext.current
    val colors = MaterialTheme.colorScheme
    SettingsCard {
        Column(Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(15.dp)) {
            androidx.compose.foundation.Image(androidx.compose.ui.res.painterResource(R.drawable.ic_sleepyliquid_rounded),
                contentDescription = "SleepyLiquid 图标", modifier = Modifier.size(60.dp))
            Text("SleepyLiquid", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold, color = colors.onSurface)
            Text("作者  Cold577 / Lingion", style = MaterialTheme.typography.bodyMedium, color = colors.onSurfaceVariant)
            Text("Lingion 是 Sleepy 的开发者，提供液态玻璃渲染。Cold577 负责抖音模块适配。",
                style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            Text("${BuildConfig.VERSION_NAME}  (${BuildConfig.VERSION_CODE})", style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                ModuleGlassButton({ openSource(context, "https://github.com/Cold577") }, Modifier.weight(1f)) { Text("Cold577 · GitHub") }
                ModuleGlassButton({ openSource(context, "https://github.com/lingion") }, Modifier.weight(1f)) { Text("Lingion · GitHub") }
            }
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
            Text("极速版未适配。同版本的渠道包也可能不同，实际接入以主页报告为准。",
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
            ModuleGlassButton(onClick = { openSource(context, "https://github.com/Kerry1020/sleepy-liquid-glass") },
                modifier = Modifier.fillMaxWidth()) { Text("Sleepy 液态玻璃源码") }
        }
    }
    Text("界面排版参考 shadcn/ui 与 KomoUI；玻璃由 Sleepy 渲染。",
        Modifier.padding(horizontal = 4.dp), style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
}

@Composable
private fun ColumnScope.NoticesPage() {
    val context = LocalContext.current
    val notice = remember(context) {
        listOf("third_party/NOTICE.txt", "third_party/LUCIDE-LICENSE.txt").joinToString("\n\n") { path ->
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

private fun openSource(context: Context, url: String) = startIntent(context, Intent(Intent.ACTION_VIEW, Uri.parse(url)))
private fun startIntent(context: Context, intent: Intent) {
    try { context.startActivity(intent) }
    catch (_: ActivityNotFoundException) { Toast.makeText(context, "没有可打开此内容的应用。", Toast.LENGTH_SHORT).show() }
    catch (_: SecurityException) { Toast.makeText(context, "系统暂时无法打开此应用。", Toast.LENGTH_SHORT).show() }
}
