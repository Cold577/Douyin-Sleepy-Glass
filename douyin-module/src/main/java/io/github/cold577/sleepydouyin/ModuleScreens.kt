package io.github.cold577.sleepydouyin

import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.widget.Toast
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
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

@Composable
internal fun SleepyModuleApp() {
    val dark = isSystemInDarkTheme()
    val colors = remember(dark) {
        if (dark) darkColorScheme(
            primary = Color(0xffa9c7ff), onPrimary = Color(0xff102d63),
            primaryContainer = Color(0xff294777), onPrimaryContainer = Color(0xffdeebff),
            background = Color(0xff141820), surface = Color(0xff1c222c), onSurface = Color(0xfff0f3fa),
            onSurfaceVariant = Color(0xffadb7c9), outlineVariant = Color(0xff3b4556),
            surfaceContainerHighest = Color(0xff303a4a),
            secondary = Color(0xff8cd6a8), secondaryContainer = Color(0xff163b29), onSecondaryContainer = Color(0xffb7efcb),
        ) else lightColorScheme(
            primary = Color(0xff2563eb), onPrimary = Color.White,
            primaryContainer = Color(0xffdbe8ff), onPrimaryContainer = Color(0xff173f92),
            background = Color(0xfff6f8fc), surface = Color(0xfffbfcfe), onSurface = Color(0xff18181b),
            onSurfaceVariant = Color(0xff626c7c), outlineVariant = Color(0xffdce3ed),
            secondary = Color(0xff15803d), secondaryContainer = Color(0xffe3f4e9), onSecondaryContainer = Color(0xff166534),
        )
    }
    MaterialTheme(colorScheme = colors) {
        val state = rememberModuleAppState()
        var page by rememberSaveable { mutableIntStateOf(0) }
        var showNotices by rememberSaveable { mutableStateOf(false) }
        val homeScroll = rememberScrollState()
        val settingsScroll = rememberScrollState()
        val aboutScroll = rememberScrollState()
        val scroll = when (page) { 1 -> settingsScroll; 2 -> aboutScroll; else -> homeScroll }
        val baseSignal = remember { BackdropContentSignal() }
        val sceneSignal = remember { BackdropContentSignal() }
        val base = rememberLayerBackdrop()
        val scene = rememberLayerBackdrop()
        val sampledBase = remember(base) { base.withContentSignal(baseSignal) }
        val sampledScene = remember(scene) { scene.withContentSignal(sceneSignal) }
        val density = LocalDensity.current
        var navigationHeight by remember { mutableStateOf(78.dp) }
        val systemBottom = WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding()
        // Scrolling may update a retained layer without re-recording its parent.
        // Only source changes invalidate the dock; its own shader draws never do.
        LaunchedEffect(page, scroll.value, state, dark) { sceneSignal.notifyContentChanged() }
        CompositionLocalProvider(LocalSettingsBackdrop provides sampledBase, LocalModuleDark provides dark) {
            Box(Modifier.fillMaxSize()) {
                // The source contains the page, but never its navigation consumer.
                Box(Modifier.fillMaxSize().graphicsLayer().notifyBackdropDraw(sceneSignal).layerBackdrop(scene)) {
                    Canvas(Modifier.fillMaxSize().graphicsLayer().notifyBackdropDraw(baseSignal).layerBackdrop(base)) {
                        drawRect(colors.background)
                        val blue = if (dark) Color(0xff385b94) else Color(0xffa4bfef)
                        drawCircle(Brush.radialGradient(listOf(blue.copy(alpha = .48f), Color.Transparent),
                            center = Offset(size.width * .72f, size.height * .92f), radius = size.width * .95f),
                            radius = size.width * .95f, center = Offset(size.width * .72f, size.height * .92f))
                        drawCircle(Brush.radialGradient(listOf(blue.copy(alpha = .18f), Color.Transparent),
                            center = Offset(size.width * .05f, size.height * .29f), radius = size.width * .8f),
                            radius = size.width * .8f, center = Offset(size.width * .05f, size.height * .29f))
                    }
                    Column(Modifier.fillMaxSize()
                        .windowInsetsPadding(WindowInsets.safeDrawing.only(WindowInsetsSides.Top + WindowInsetsSides.Horizontal))
                        .verticalScroll(scroll)
                        .padding(start = 24.dp, end = 24.dp, top = 25.dp, bottom = navigationHeight + systemBottom + 40.dp),
                        verticalArrangement = Arrangement.spacedBy(18.dp)) {
                        Column(Modifier.padding(bottom = 8.dp), verticalArrangement = Arrangement.spacedBy(7.dp)) {
                            Text(when (page) { 1 -> "设置"; 2 -> "关于"; else -> "SleepyDYYT" },
                                fontSize = 28.sp, fontWeight = FontWeight.Bold, color = colors.onSurface)
                            Text(if (page == 0) "cold577 / Sleepy" else "SleepyDYYT",
                                style = MaterialTheme.typography.bodyMedium, color = colors.onSurfaceVariant)
                        }
                        when (page) {
                            1 -> ChannelsScreen(state)
                            2 -> AboutScreen { showNotices = true }
                            else -> HomeScreen(state)
                        }
                    }
                }
                Box(Modifier.align(Alignment.BottomCenter)
                    .windowInsetsPadding(WindowInsets.safeDrawing.only(WindowInsetsSides.Bottom + WindowInsetsSides.Horizontal))
                    .padding(horizontal = 24.dp, vertical = 16.dp).widthIn(max = 520.dp)) {
                    GlassNavigation(sampledScene, dark, page, { page = it },
                        Modifier.fillMaxWidth().onSizeChanged { navigationHeight = with(density) { it.height.toDp() } })
                }
            }
        }
        if (showNotices) NoticesDialog { showNotices = false }
    }
}

@Composable
private fun ColumnScope.HomeScreen(state: ModuleAppState) {
    val context = LocalContext.current
    val colors = MaterialTheme.colorScheme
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
            if (state.host != null) ModuleGlassButton(onClick = {
                val launch = context.packageManager.getLaunchIntentForPackage(HOST_PACKAGE)
                if (launch == null) Toast.makeText(context, "无法打开抖音，请手动打开。", Toast.LENGTH_SHORT).show()
                else startIntent(context, launch)
            }) { Text("打开抖音") }
        }
    }
    SettingsCard {
        Column(Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Text("抖音", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.SemiBold, color = colors.onSurface)
            val host = state.host
            Text(if (host == null) "未安装" else "${host.name}  (${host.code})",
                style = MaterialTheme.typography.bodyMedium, color = colors.onSurfaceVariant)
            StatusBadge(if (host?.code == 410000L) "对应当前适配版本" else if (host == null) "待安装" else "此版本尚未确认",
                host?.code == 410000L)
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
    }
    Text("设置自动保存，返回抖音后生效。", Modifier.padding(horizontal = 4.dp),
        style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
    SectionHeading("Dock 前景层次")
    SettingsCard {
        SettingSwitch("文字浮起", "开启浮在透镜上；关闭后沉入玻璃并随透镜折射", state.raisedLabels, state.bottomGlass) {
            state.setBoolean(ModuleSettings.RAISED_LABELS, it)
        }
        SettingsDivider()
        SettingSwitch("图标浮起", "独立控制导航图标的玻璃层次", state.raisedIcons, state.bottomGlass) {
            state.setBoolean(ModuleSettings.RAISED_ICONS, it)
        }
        SettingsDivider()
        SettingSwitch("角标浮起", "消息数字与提示圆点的玻璃层次", state.raisedBadges, state.bottomGlass) {
            state.setBoolean(ModuleSettings.RAISED_BADGES, it)
        }
    }
}

@Composable
private fun ColumnScope.ChannelsScreen(state: ModuleAppState) {
    SectionHeading("顶栏栏目")
    SettingsCard {
        SettingSwitch("隐藏中间全部栏目", "保留菜单和搜索入口", state.hideChannels, state.topGlass) {
            state.setBoolean(ModuleSettings.HIDE_CHANNELS, it)
        }
    }
    SectionHeading("单独隐藏")
    SettingsCard {
        state.labels.forEachIndexed { index, label ->
            if (index > 0) SettingsDivider()
            SettingSwitch("隐藏$label", null, label in state.hiddenLabels,
                state.topGlass && !state.hideChannels) { state.hideLabel(label, it) }
        }
    }
    Text(when {
        !state.topGlass -> "开启顶栏玻璃后可调整栏目；已有选择会保留。"
        state.hideChannels -> "关闭“隐藏中间全部栏目”后可继续逐项设置。"
        else -> "打开开关即可隐藏对应栏目，不会自动切换当前页面。新发现的栏目会加入此列表。"
    }, Modifier.padding(horizontal = 4.dp), style = MaterialTheme.typography.bodySmall,
        color = MaterialTheme.colorScheme.onSurfaceVariant)
    SectionHeading("诊断")
    SettingsCard {
        SettingSwitch("导出诊断图片", "仅排查背景异常时开启；保存至抖音应用私有目录。", state.diagnostics) {
            state.setBoolean(ModuleSettings.DIAGNOSTICS, it)
        }
    }
}

@Composable
private fun ColumnScope.AboutScreen(onNotices: () -> Unit) {
    val context = LocalContext.current
    val colors = MaterialTheme.colorScheme
    SettingsCard {
        Column(Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(15.dp)) {
            Surface(shape = RoundedCornerShape(19.dp), color = colors.primaryContainer) {
                Box(Modifier.size(60.dp), contentAlignment = Alignment.Center) {
                    Text("S", fontSize = 30.sp, fontWeight = FontWeight.Bold, color = colors.primary)
                }
            }
            Text("SleepyDYYT", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold, color = colors.onSurface)
            Text("作者  cold577 / Sleepy", style = MaterialTheme.typography.bodyMedium, color = colors.onSurfaceVariant)
            Text("${BuildConfig.VERSION_NAME}  (${BuildConfig.VERSION_CODE})", style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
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
        ModuleGlassButton(onClick = onNotices, modifier = Modifier.fillMaxWidth().padding(horizontal = 12.dp)) { Text("开源来源与许可") }
        ModuleGlassButton(onClick = { openSource(context, "https://github.com/Kerry1020/sleepy-liquid-glass") },
            modifier = Modifier.fillMaxWidth().padding(horizontal = 12.dp)) { Text("Sleepy 液态玻璃源码") }
    }
    Text("界面排版参考 shadcn/ui 与 KomoUI；玻璃由 Sleepy 渲染。",
        Modifier.padding(horizontal = 4.dp), style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
}

@Composable
private fun NoticesDialog(onClose: () -> Unit) {
    val context = LocalContext.current
    val notice = remember(context) {
        context.assets.open("third_party/NOTICE.txt").bufferedReader().use { it.readText() }
    }
    AlertDialog(onDismissRequest = onClose, title = { Text("开源来源与许可") },
        text = { Text(notice, Modifier.verticalScroll(rememberScrollState())) },
        confirmButton = { TextButton(onClick = onClose) { Text("关闭") } })
}

private fun openSource(context: Context, url: String) = startIntent(context, Intent(Intent.ACTION_VIEW, Uri.parse(url)))
private fun startIntent(context: Context, intent: Intent) {
    try { context.startActivity(intent) }
    catch (_: ActivityNotFoundException) { Toast.makeText(context, "没有可打开此内容的应用。", Toast.LENGTH_SHORT).show() }
    catch (_: SecurityException) { Toast.makeText(context, "系统暂时无法打开此应用。", Toast.LENGTH_SHORT).show() }
}
