package io.github.cold577.sleepydouyin

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.expandVertically
import androidx.compose.animation.shrinkVertically
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.animateFloatAsState
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import android.widget.Toast
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.foundation.background
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.gestures.detectDragGesturesAfterLongPress
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.positionChange
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.platform.LocalView
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.ui.zIndex
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.foundation.shape.CircleShape
import kotlin.math.roundToInt
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.geometry.Offset
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import io.github.neoruaa.glasmio.ui.GlasmioIconButton
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.core.LocalGlassColors
import io.github.neoruaa.glasmio.icons.SfIcon
import androidx.compose.foundation.gestures.scrollBy
import androidx.compose.ui.semantics.CustomAccessibilityAction
import androidx.compose.ui.semantics.customActions
import androidx.compose.ui.layout.onSizeChanged
import org.json.JSONObject

internal const val LIQUID_GLASS_ROUTE = "liquid_glass"

internal fun settingsTitle(route: String) = when (route) {
    "material" -> "玻璃与颜色"
    "layout" -> "界面布局"
    "content" -> "内容显示"
    "top" -> "顶栏与频道"; "bottom" -> "底栏 Dock"; "sidebar" -> "视频右侧按钮"; "sidebar_material" -> "玻璃与颜色"
    "entries" -> "内容与入口"; "labels" -> "标签文字"; "interaction" -> "交互体验"
    "top_order" -> "顶栏频道顺序"; "drawer_order" -> "抽屉频道顺序"; else -> "设置"
}

private data class SettingsSearchEntry(val title: String, val detail: String, val route: String)

private val settingsSearchEntries = listOf(
    SettingsSearchEntry("Liquid Glass 演示页", "1:1 复刻 Glasmio 液态玻璃示例，可直接调节玻璃通透度", LIQUID_GLASS_ROUTE),
    SettingsSearchEntry("玻璃与颜色", "液态材质、颜色模式、模糊、折射、通透度与省电", "material"),
    SettingsSearchEntry("玻璃通透度", "调节 Glasmio 液态玻璃的通透感", "material"),
    SettingsSearchEntry("评论区背景", "评论区和底部输入区域样式、透明度、磨砂半径", "material"),
    SettingsSearchEntry("主页玻璃与布局", "顶栏、底栏、右侧控件与系统沉浸", "layout"),
    SettingsSearchEntry("底部沉浸", "内容延伸至系统手势区域", "layout"),
    SettingsSearchEntry("状态栏沉浸", "状态栏透明并跟随顶部明暗调整图标", "layout"),
    SettingsSearchEntry("顶栏与频道", "玻璃 Dock、紧凑 Dock、抽屉与频道顺序", "top"),
    SettingsSearchEntry("显示频道数量", "调整顶栏展示的频道数量", "top"),
    SettingsSearchEntry("显示频道抽屉", "打开所有未隐藏频道", "top"),
    SettingsSearchEntry("底栏 Dock", "导航样式、尺寸、发布与快捷按钮", "bottom"),
    SettingsSearchEntry("视频右侧按钮", "头像、点赞、评论、收藏、分享与音乐面板", "sidebar"),
    SettingsSearchEntry("双击确认侧边操作", "点赞、评论、收藏和分享的双击确认", "sidebar"),
    SettingsSearchEntry("内容与入口", "推荐条、合集、保留的频道和底栏入口", "entries"),
    SettingsSearchEntry("标签文字", "修改频道与导航名称", "labels"),
    SettingsSearchEntry("触感与双击动作", "导航触感、全屏双击动作与系统手势", "interaction"),
    SettingsSearchEntry("全屏双击动作", "点赞、评论、收藏或分享", "interaction"),
    SettingsSearchEntry("顶栏频道顺序", "调整胶囊内的频道顺序", "top_order"),
    SettingsSearchEntry("抽屉频道顺序", "单独调整抽屉顺序", "drawer_order"),
)

@Composable
private fun SettingsSettingLink(
    title: String,
    detail: String,
    route: String,
    trailing: @Composable () -> Unit,
) {
    GlasmioListRow(
        title = title,
        subtitle = detail,
        onClick = {},
        trailing = trailing,
        showDisclosure = false,
    )
}

@Composable
private fun NumberAccessory(state: ModuleAppState, key: String, min: Int, max: Int, unit: String) {
    val count = LayoutOptions.number(state.options, key, min, max)
    Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.CenterVertically) {
        GlasmioIconButton({ state.setOption(key, (count - 1).coerceAtLeast(min).toString()) },
            size = 38.dp, enabled = count > min) { SfIcon("minus", "减少数量") }
        Text("$count$unit", Modifier.widthIn(min = 42.dp), textAlign = TextAlign.Center,
            style = IosTypography.body, color = LocalGlassColors.current.secondaryContent)
        GlasmioIconButton({ state.setOption(key, (count + 1).coerceAtMost(max).toString()) },
            size = 38.dp, enabled = count < max) { SfIcon("plus", "增加数量") }
    }
}

@Composable
private fun ColumnScope.SettingsHome(state: ModuleAppState, navigate: (String) -> Unit) {
    SettingsSection("外观材质") {
        OptionSwitch(state, "始终半透明", null, "render_translucent_only")
        SettingsDivider()
        SettingsLink("玻璃与颜色", "抖音玻璃底色、强调色、模糊和折射") { navigate("material") }
    }
    SettingsSection("界面布局") {
        OptionSwitch(state, "显示频道抽屉", "只控制抽屉入口。频道数量设置只影响顶栏展示。", "top_drawer")
        SettingsDivider()
        SettingsSettingLink("显示频道数量", "顶栏展示数量。抽屉仍保留所有未隐藏频道。", "top",
            trailing = { NumberAccessory(state, "top_count", 1, 4, "") })
        SettingsDivider()
        SettingsLink("顶栏与频道", "频道顺序、抽屉排列、两侧入口与尺寸") { navigate("top") }
        SettingsDivider()
        SettingsLink("主页玻璃与布局", "主页顶栏、底栏与系统沉浸") { navigate("layout") }
        SettingsDivider()
        SettingsLink("底栏 Dock", "导航样式、尺寸、发布与快捷按钮") { navigate("bottom") }
        SettingsDivider()
        SettingsLink("视频右侧按钮", "头像、点赞、评论、收藏、分享与音乐面板") { navigate("sidebar") }
    }
    SettingsSection("内容显示") {
        SettingsLink("内容与入口", "推荐条、合集、保留的频道和底栏入口") { navigate("content") }
        SettingsDivider()
        SettingsLink("标签文字", "修改频道与导航名称") { navigate("labels") }
    }
    SettingsSection("交互体验") {
        SettingsLink("触感与双击动作", "导航触感、全屏双击动作与系统手势") { navigate("interaction") }
    }
    SettingsSection("诊断") {
        SettingSwitch("调试日志", "记录渲染和控件定位信息", state.option("feed_layout_diagnostics") == "true") { state.setOption("feed_layout_diagnostics", it.toString()) }
        SettingsDivider()
        SettingSwitch("导出诊断图片", null, state.diagnostics) {
            state.setBoolean(ModuleSettings.DIAGNOSTICS, it)
        }
    }
    Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
        SectionHeading("全局重置")
        RestoreDefaults(state)
        SettingsCard { LauncherIconControl(state) }
    }
}

@Composable
internal fun SettingsSearchResults(query: String, padding: PaddingValues,
    navigate: (String) -> Unit) {
    val normalized = query.trim().lowercase()
    val results = remember(normalized) {
        settingsSearchEntries.filter { entry ->
            normalized.isNotEmpty() && (entry.title.contains(normalized, ignoreCase = true) ||
                entry.detail.contains(normalized, ignoreCase = true))
        }
    }
    Column(
        Modifier.fillMaxSize().padding(padding).verticalScroll(rememberScrollState())
            .padding(horizontal = 16.dp, vertical = 12.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        if (results.isEmpty()) {
            Text("没有匹配的设置项", color = MaterialTheme.colorScheme.onSurfaceVariant)
        } else {
            SettingsSection("搜索结果") {
                results.forEachIndexed { index, entry ->
                    GlasmioListRow(
                        title = entry.title,
                        subtitle = entry.detail,
                        onClick = { navigate(entry.route) },
                        showDisclosure = true,
                        showTopSeparator = index > 0,
                    )
                }
            }
        }
    }
}

@Composable
private fun SettingsSection(title: String, content: @Composable ColumnScope.() -> Unit) {
    Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
        SectionHeading(title)
        SettingsCard(content)
    }
}

@Composable
internal fun ColumnScope.CustomizationSettings(state: ModuleAppState, route: String, navigate: (String) -> Unit) {
    when (route) {
        "material" -> MaterialSettings(state) { navigate(LIQUID_GLASS_ROUTE) }
        "layout" -> LayoutSettings(state, navigate)
        "content" -> ContentSettings(state, navigate)
        "top" -> TopSettings(state, navigate)
        "bottom" -> BottomSettings(state)
        "sidebar" -> SidebarSettings(state) { navigate("sidebar_material") }
        "sidebar_material" -> MaterialSettings(state) { navigate(LIQUID_GLASS_ROUTE) }
        "interaction" -> InteractionSettings(state)
        "entries" -> EntrySettings(state)
        "labels" -> LabelSettings(state)
        "top_order", "drawer_order" -> OrderSettings(state, route)
        else -> SettingsHome(state, navigate)
    }
}

@Composable
private fun ColumnScope.RestoreDefaults(state: ModuleAppState) {
    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    var confirm by rememberSaveable { mutableStateOf(false) }
    var busy by remember { mutableStateOf(false) }
    SettingsCard {
        Column(Modifier.fillMaxWidth().padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Text("恢复材质、颜色、布局、入口和标签设置，并移除自定义图标。",
                style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                ModuleGlassButton({ confirm = true }, Modifier.weight(1f), enabled = !busy) {
                    Text(if (busy) "正在恢复…" else "全部恢复默认", color = MaterialTheme.colorScheme.error)
                }
                ModuleGlassButton({
                    busy = true
                    scope.launch {
                        val result = withContext(Dispatchers.IO) { runCatching { SettingsHistory.undo(context) } }
                        busy = false
                        Toast.makeText(context, if (result.isSuccess) "已撤回上一次设置更改" else "撤回失败，请重试", Toast.LENGTH_LONG).show()
                    }
                }, Modifier.weight(1f), enabled = !busy && SettingsHistory.available(state.context)) { Text("撤回上一次") }
            }
            Text("可撤回最近一次设置或图标更改，也可撤回恢复默认。仅保留一步记录。",
                style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
    if (confirm) SleepyDialog(
        title = "全部恢复默认？",
        text = "所有自定义设置和图标将恢复为初始状态。完成后可用“撤回上一次”恢复。",
        onDismiss = { confirm = false },
        confirmLabel = "恢复默认",
        confirmColor = MaterialTheme.colorScheme.error,
        dismissLabel = "取消",
        onConfirm = {
            confirm = false
            busy = true
            scope.launch {
                val result = withContext(Dispatchers.IO) { runCatching { ModuleSettings.restoreDefaults(context) } }
                busy = false
                Toast.makeText(context, if (result.isSuccess) "已全部恢复默认，返回抖音后生效"
                    else "恢复失败，请重试", Toast.LENGTH_LONG).show()
            }
        })
}

@Composable
private fun LauncherIconControl(state: ModuleAppState) {
    val context = state.context
    val scope = rememberCoroutineScope()
    val current = ModuleSettings.launcherIconVisible(context)
    var visible by remember(context, current) { mutableStateOf(current) }
    var busy by remember { mutableStateOf(false) }
    SettingSwitch("隐藏桌面图标", null, !visible, enabled = !busy) { checked ->
        if (busy) return@SettingSwitch
        busy = true
        scope.launch {
            val targetVisible = !checked
            val result = withContext(Dispatchers.IO) {
                runCatching { ModuleSettings.setLauncherIconVisible(context, targetVisible) }
            }
            busy = false
            if (result.isSuccess) {
                visible = targetVisible
                Toast.makeText(context, if (targetVisible) "桌面图标已恢复" else "桌面图标已隐藏",
                    Toast.LENGTH_SHORT).show()
            } else {
                Toast.makeText(context, "无法修改桌面图标，请稍后重试", Toast.LENGTH_LONG).show()
            }
        }
    }
}

@Composable
internal fun SettingsLink(title: String, detail: String, click: () -> Unit) {
    GlasmioListRow(
        title = title,
        subtitle = detail,
        onClick = click,
        showDisclosure = true,
    )
}

@Composable
private fun OptionChoices(state: ModuleAppState, title: String, key: String, choices: List<Pair<String, String>>) {
    val backdrop = LocalSettingsControlBackdrop.current
    val items = remember(choices) { choices.map { (_, label) ->
        ModuleDockItem(label, -1, labelSize = if (choices.size > 3) 12f else 13f)
    } }
    Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp),
        verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Text(title, style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.onSurface)
        androidx.compose.runtime.key(key) {
            val colors = MaterialTheme.colorScheme
            MaterialTheme(colorScheme = colors.copy(
                secondaryContainer = colors.primary.copy(alpha = if (LocalModuleDark.current) .28f else .16f)
            )) {
                ModuleSleepyDock(items, choices.indexOfFirst { it.first == state.option(key) },
                    { index -> state.setOption(key, choices[index].first) },
                    modifier = Modifier.fillMaxWidth().semantics { contentDescription = title },
                    backdrop = backdrop, heightDp = 44f, edgeMargin = 0f, shadowRoom = 8f,
                    opticalSideRoom = 12f, hostShadowScale = 0f, fitLensToItem = true,
                    foreground = DockForeground(labelsRaised = true), allowVerticalScroll = true)
            }
        }
    }
}

@Composable
private fun OptionNumber(state: ModuleAppState, title: String, key: String, min: Int, max: Int, step: Int = 1,
    unit: String = "dp", description: String? = null, slider: Boolean = false) {
    val value = LayoutOptions.number(state.options, key, min, max)
    val default = LayoutOptions.defaults.getValue(key).toInt().coerceIn(min, max)
    var draft by remember(key, value) { mutableFloatStateOf(value.toFloat()) }
    var input by remember(key, value) { mutableStateOf(value.toString()) }
    var expanded by rememberSaveable(key) { mutableStateOf(false) }
    var editing by rememberSaveable(key) { mutableStateOf(false) }
    val interaction = remember { MutableInteractionSource() }
    val rotation by animateFloatAsState(if (expanded) 270f else 90f,
        animationSpec = MaterialTheme.motionScheme.fastSpatialSpec(), label = "参数展开")
    Column(Modifier.fillMaxWidth()) {
        Row(Modifier.fillMaxWidth().clickable(interactionSource = interaction, indication = null,
            role = Role.Button, onClick = { expanded = !expanded }).padding(horizontal = 16.dp, vertical = 14.dp),
            verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                Text(title, style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.onSurface)
                if (description != null) Text(description, style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            Text("${draft.roundToInt()} $unit", color = MaterialTheme.colorScheme.primary,
                style = MaterialTheme.typography.titleSmall, modifier = Modifier.padding(start = 8.dp))
            ModuleIcon(11, MaterialTheme.colorScheme.onSurfaceVariant,
                Modifier.padding(start = 8.dp).size(20.dp).graphicsLayer { rotationZ = rotation })
        }
        val expandSpatial = MaterialTheme.motionScheme.fastSpatialSpec<androidx.compose.ui.unit.IntSize>()
        AnimatedVisibility(expanded,
            enter = expandVertically(expandSpatial, expandFrom = Alignment.Top) +
                fadeIn(MaterialTheme.motionScheme.defaultEffectsSpec()),
            exit = shrinkVertically(expandSpatial, shrinkTowards = Alignment.Top) +
                fadeOut(MaterialTheme.motionScheme.fastEffectsSpec())) {
            Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp).padding(bottom = 14.dp),
                verticalArrangement = Arrangement.spacedBy(6.dp)) {
                Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                    Text("调整数值", Modifier.weight(1f), style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Text("$min–$max $unit", style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
                ModuleGlassSlider(draft, { draft = it }, min.toFloat()..max.toFloat(),
                    ((max - min) / step - 1).coerceAtLeast(0), { finalValue ->
                        state.setOption(key, finalValue.roundToInt().coerceIn(min, max).toString())
                    }, Modifier.fillMaxWidth().semantics { contentDescription = title }, initialValue = default.toFloat())
                Text("默认：$default $unit", style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant)
                Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp),
                    verticalAlignment = Alignment.CenterVertically) {
                    ModuleGlassButton({ input = value.toString(); editing = true }, Modifier.weight(1f)) { Text("输入数值") }
                    ModuleGlassButton({
                        draft = default.toFloat(); input = default.toString()
                        state.setOption(key, default.toString())
                    }, Modifier.weight(1f), enabled = value != default || draft.roundToInt() != default) { Text("恢复默认") }
                }
            }
        }
    }
    if (editing) SleepyDialog(title = title, onDismiss = { editing = false },
        confirmLabel = "确定", dismissLabel = "取消", onConfirm = {
            val n = input.toLongOrNull() ?: value.toLong()
            state.setOption(key, n.coerceIn(min.toLong(), max.toLong()).toString())
            editing = false
        }, content = {
            Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                ModuleGlassTextField(input, { raw ->
                    if (raw.length <= 12 && raw.all { it.isDigit() || (it == '-' && min < 0) } &&
                        raw.count { it == '-' } <= 1 && raw.indexOf('-') <= 0) input = raw
                }, label = "数值（$unit）",
                    keyboardOptions = KeyboardOptions(keyboardType = if (min < 0) KeyboardType.Ascii else KeyboardType.Number,
                        imeAction = ImeAction.Done), modifier = Modifier.fillMaxWidth())
                Text("当前值：$value $unit\n默认值：" + LayoutOptions.defaults.getValue(key) + " $unit\n范围：$min–$max $unit",
                    style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                if (description != null) Text(description, style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant)
                Text("超出范围会自动调整到边界。", style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        })
}

@Composable
private fun OptionSwitch(state: ModuleAppState, title: String, detail: String?, key: String) {
    SettingSwitch(title, detail, state.option(key) == "true") { state.setOption(key, it.toString()) }
}

@Composable
private fun ColumnScope.LayoutSettings(state: ModuleAppState, navigate: (String) -> Unit) {
    SectionHeading("主页玻璃")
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
    SectionHeading("频道与控件")
    Disclosure("layout_channels", "频道显示", "玻璃 Dock、紧凑 Dock 与原生顶栏", initiallyExpanded = true) {
        OptionChoices(state, "频道显示", "top_mode",
            listOf("expanded" to "玻璃 Dock", "collapsed" to "紧凑 Dock", "hidden" to "原生"))
        Text("玻璃 Dock：完整显示菜单、频道胶囊和搜索。紧凑 Dock：频道胶囊收窄，仍保留频道切换。原生：关闭模块顶栏接管。",
            Modifier.padding(horizontal = 16.dp, vertical = 8.dp), style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant)
        SettingsDivider()
        OptionSwitch(state, "显示频道抽屉", "四点按钮打开频道列表。", "top_drawer")
        SettingsDivider()
        SettingsLink("顶栏与频道顺序", "调整胶囊频道、抽屉顺序与尺寸") { navigate("top") }
    }
    SettingsCard {
        SettingsLink("底栏 Dock", "导航样式、尺寸、发布与快捷按钮") { navigate("bottom") }
        SettingsDivider()
        SettingsLink("视频右侧按钮", "头像、点赞、评论、收藏、分享与音乐面板") { navigate("sidebar") }
    }
}

@Composable
private fun ColumnScope.ContentSettings(state: ModuleAppState, navigate: (String) -> Unit) {
    SectionHeading("首页内容")
    SettingsCard {
        SettingsLink("内容与入口", "推荐条、合集、保留的频道和底栏入口") { navigate("entries") }
        SettingsDivider()
        SettingsLink("标签文字", "修改频道与导航名称") { navigate("labels") }
    }
}

/** Top-most entry on the material page: opens the standalone Liquid Glass demo page. */
@Composable
private fun LiquidGlassEntry(diffusion: Float, onOpen: () -> Unit) {
    GlasmioListRow(
        title = "Liquid Glass",
        subtitle = "Glasmio 液态玻璃演示页 · 1:1 复刻，可直接调节通透度",
        systemName = "capsule.on.rectangle.liquid.glass",
        onClick = onOpen,
        showDisclosure = true,
        showTopSeparator = false,
        trailing = {
            Text(glassDiffusionLabel(diffusion), style = IosTypography.body,
                color = LocalGlassColors.current.secondaryContent)
        },
    )
}

@Composable
internal fun ColumnScope.MaterialSettings(state: ModuleAppState, onOpenLiquidGlass: () -> Unit) {
    SettingsCard {
        LiquidGlassEntry(LayoutOptions.number(state.options, "material_diffusion", 0, 100) / 100f, onOpenLiquidGlass)
    }
    SectionHeading("渲染与功耗")
    SettingsCard {
        OptionChoices(state, "玻璃更新频率", LayoutOptions.GLASS_UPDATE_RATE, listOf(
            GlassUpdateRate.Display.key to "跟随全局", GlassUpdateRate.Hz60.key to "60 Hz",
            GlassUpdateRate.Hz90.key to "90 Hz", GlassUpdateRate.Hz120.key to "120 Hz"))
        Text("控制抖音内玻璃的背景更新节奏，按住和拖动底栏时也生效。实际更新取决于屏幕、片源和取帧耗时。",
            Modifier.padding(horizontal = 16.dp, vertical = 8.dp), style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant)
        SettingsDivider()
        val translucent = state.option("render_translucent_only") == "true"
        SettingSwitch("上下滑动时省电", "切换视频、图文或直播时临时用半透明；松手后恢复。横滑 Dock 不受影响。",
            state.option("render_swipe_saver") == "true", enabled = !translucent) {
            state.setOption("render_swipe_saver", it.toString())
        }
        SettingsDivider()
        OptionSwitch(state, "始终半透明", "抖音和模块设置都停用玻璃背景取帧、模糊和折射，保留控件动画。右侧控件改用固定半透明白色轮廓，不再走 Glasmio 的不透明降级。开启时优先生效。",
            "render_translucent_only")
    }
    SectionHeading("玻璃材质")
    SettingsCard {
        val finish = state.option("material_finish")
        OptionChoices(state, "玻璃外观", "material_finish",
            listOf("liquid" to "液态玻璃", "frosted" to "磨砂玻璃", "gaussian" to "高斯模糊"))
        Text(when (finish) {
            "frosted" -> "背景更柔和，保留细微折射和柔光边缘，关闭色散。默认模糊半径 9 dp。"
            "gaussian" -> "均匀模糊背景，关闭折射与色散。默认模糊半径 14 dp。"
            else -> "保留 Glasmio 液态材质的透明度、折射和边缘高光。"
        }, Modifier.padding(horizontal = 16.dp, vertical = 8.dp), style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant)
        if (state.option("render_translucent_only") == "true") {
            Text("已开启始终半透明。关闭后才会显示所选材质。", Modifier.padding(horizontal = 16.dp, vertical = 6.dp),
                style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        SettingsDivider()
        OptionChoices(state, "颜色模式", "material_mode", listOf("auto" to "自动", "light" to "浅色", "dark" to "深色", "custom" to "自定义"))
        Text("只影响抖音。自动模式下，顶栏、底栏和频道抽屉统一跟随页面明暗；浅色、深色和自定义固定玻璃底色。",
            Modifier.padding(horizontal = 16.dp, vertical = 8.dp), style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant)
        SettingsDivider()
        GlassTintSettings(state)
        SettingsDivider()
        OptionNumber(state, "模糊半径", "material_blur", -1, 30, unit = "dp", description = "−1 使用所选材质的默认半径", slider = true)
        if (finish != "gaussian") {
            SettingsDivider()
            OptionNumber(state, "折射强度", "material_refraction", 50, 150, 10, "%", slider = true)
        }
        if (finish == "liquid") {
            SettingsDivider()
            OptionNumber(state, "边缘色散", "material_dispersion", 0, 100, 5, "%",
                description = "调节玻璃边缘的彩虹光。0% 关闭，100% 为原效果。", slider = true)
        }
        if (finish == "liquid") {
            SettingsDivider()
            OptionNumber(state, "玻璃通透度", "material_diffusion", 0, 100, 5, "%",
                description = "调节 Glasmio 液态玻璃的通透感：0% 更清透，50% 为默认，100% 更厚重。", slider = true)
        }
        ModuleGlassButton({ state.setOptions(mapOf("material_finish" to "liquid", "material_blur" to "-1",
            "material_refraction" to "100", "material_dispersion" to LayoutOptions.defaults.getValue("material_dispersion"),
            "material_diffusion" to LayoutOptions.defaults.getValue("material_diffusion"),
            "material_mode" to "auto")) },
            Modifier.fillMaxWidth().padding(16.dp)) { Text("恢复 Glasmio 默认材质") }
    }
    SectionHeading("评论区背景")
    SettingsCard {
        OptionSwitch(state, "评论区背景", "为评论区和底部输入区域应用所选样式。", "comment_background")
        if (state.option("comment_background") == "true") {
            SettingsDivider()
            val finish = state.option("comment_finish")
            OptionChoices(state, "背景样式", "comment_finish", listOf(
                "frosted" to "磨砂", "liquid" to "液态", "translucent" to "半透明", "opaque" to "不透明"))
            Text(when (finish) {
                "translucent" -> "保留页面背景并叠加半透明底色。"
                "opaque" -> "使用不透明底色，遮住评论区后方页面。"
                "frosted" -> "按玻璃更新频率采样评论区后方画面并应用磨砂。"
                else -> "液态效果的观感仍需优化，使用时可能产生延迟和发热。"
            }, Modifier.padding(horizontal = 16.dp, vertical = 6.dp),
                style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            if (finish == "translucent" || finish == "frosted") {
                SettingsDivider()
                OptionNumber(state, "底色不透明度", "comment_opacity", 0, 100, 5, "%",
                    description = "数值越高，底色越明显。", slider = true)
            }
            if (finish == "frosted") {
                SettingsDivider()
                OptionNumber(state, "磨砂模糊半径", "comment_blur", 0, 30, unit = "dp", slider = true)
            }
        }
    }
    SectionHeading("分享面板")
    SettingsCard {
        OptionSwitch(state, "分享面板样式", "使用浮动圆角和分组，材质跟随上方的评论区设置。", "share_sheet_appearance")
    }
    SectionHeading("抖音强调色")
    SettingsCard {
        OptionSwitch(state, "使用选中强调色", "只影响抖音的顶底栏、频道抽屉和分组入口。关闭或未设置时使用灰色。", "selected_accent")
        if (state.option("selected_accent") == "true") {
            SettingsDivider()
            AccentColorSettings(state)
        }
    }
}

@Composable
private fun ColumnScope.TopSettings(state: ModuleAppState, navigate: (String) -> Unit) {
    SectionHeading("频道与抽屉")
    SettingsCard {
        SettingSwitch("顶栏玻璃背景", "菜单、频道与搜索跟随所选玻璃材质", state.topGlass) {
            state.setBoolean(ModuleSettings.TOP_GLASS, it)
        }
        SettingsDivider()
        OptionChoices(state, "频道显示", "top_mode",
            listOf("expanded" to "玻璃 Dock", "collapsed" to "紧凑 Dock", "hidden" to "原生"))
        SettingsDivider()
        OptionSwitch(state, "显示频道抽屉", "用四点按钮切换到其他频道。", "top_drawer")
        SettingsDivider()
        OptionNumber(state, "显示频道数量", "top_count", 1, 4, unit = "个", description = "只调整顶栏展示数量。")
        SettingsDivider()
        SettingsLink("顶栏频道顺序", "调整胶囊内的频道顺序") { navigate("top_order") }
        SettingsDivider()
        SettingsLink("抽屉频道顺序", "单独调整抽屉顺序") { navigate("drawer_order") }
    }
    SectionHeading("两侧入口")
    SettingsCard {
        OptionSwitch(state, "保留左侧菜单", "缩小图标，保持原触控范围", "top_menu")
        SettingsDivider()
        OptionSwitch(state, "保留右侧搜索", null, "top_search")
    }
    SectionHeading("尺寸与位置")
    SettingsCard {
        OptionNumber(state, "胶囊宽度微调", "top_width", -20, 20, 2)
        SettingsDivider()
        OptionNumber(state, "顶栏上下位置", "top_offset", -15, 15, description = "负值向上，正值向下")
        SettingsDivider()
        OptionNumber(state, "顶栏胶囊缩放", "top_scale", 85, 110, 5, unit = "%")
    }
}

@Composable
private fun ColumnScope.BottomSettings(state: ModuleAppState) {
    SectionHeading("Dock 外观")
    SettingsCard {
        SettingSwitch("底栏玻璃背景", "按照所选材质渲染当前页面背景", state.bottomGlass) {
            state.setBoolean(ModuleSettings.BOTTOM_GLASS, it)
        }
        SettingsDivider()
        OptionChoices(state, "导航显示样式", "bottom_style", listOf("both" to "图标与字", "icons" to "仅图标", "text" to "仅文字", "grouped" to "分组图标"))
        SettingsDivider()
        OptionNumber(state, "底栏图标与文字", LayoutOptions.BOTTOM_ICON_SCALE, 60, 100, 5, unit = "%",
            description = "图标与文字整体缩放，含发布和快捷按钮，不影响顶栏，默认 ${LayoutOptions.DEFAULT_BOTTOM_ICON_PERCENT}%。", slider = true)
        SettingsDivider()
        OptionNumber(state, "底栏高度", "bottom_height", 45, 76,
            description = "默认与模块设置底栏等高；较矮时图文等比缩小，不拉伸。", slider = true)
        SettingsDivider()
        OptionNumber(state, "底栏宽度", LayoutOptions.BOTTOM_WIDTH, LayoutOptions.MIN_BOTTOM_WIDTH_PERCENT,
            LayoutOptions.MAX_BOTTOM_WIDTH_PERCENT, 5, unit = "%",
            description = "以当前默认宽度为 100%，左右对称调整。屏幕较窄时保留安全边距。", slider = true)
        SettingsDivider()
        OptionNumber(state, "底栏下边距", "bottom_offset", -15, 45, description = "正值向上抬高，负值向下", slider = true)
    }
    SectionHeading("发布与快捷按钮")
    SettingsCard {
        OptionSwitch(state, "保留发布按钮", "使用抖音原生发布入口", "publish_button")
        SettingsDivider()
        OptionSwitch(state, "替换加号按钮为个人主页", "圆按钮打开自己的主页，同时收起导航中的“我”；关闭发布按钮时仍保留“我”。", "publish_as_profile")
        SettingsDivider()
        DockArtworkPicker(state)
        SettingsDivider()
        OptionSwitch(state, "添加快捷按钮", "在发布／头像按钮左侧连接一个快捷入口，头像轮廓保持圆形。", "shortcut_enabled")
        if (state.option("shortcut_enabled") == "true") OptionChoices(state, "快捷动作", "shortcut_action",
            listOf("like" to "点赞", "comment" to "评论", "collect" to "收藏", "share" to "分享"))
    }
    SectionHeading("前景层次")
    SettingsCard {
        SettingSwitch("文字浮起", "关闭后文字随透镜折射", state.raisedLabels) { state.setBoolean(ModuleSettings.RAISED_LABELS, it) }
        SettingsDivider()
        SettingSwitch("图标浮起", null, state.raisedIcons) { state.setBoolean(ModuleSettings.RAISED_ICONS, it) }
        SettingsDivider()
        SettingSwitch("角标浮起", "未读消息显示小红点", state.raisedBadges) { state.setBoolean(ModuleSettings.RAISED_BADGES, it) }
    }
    SectionHeading("兼容调整")
    SettingsCard {
        OptionSwitch(state, "下移视频操作区", "底栏玻璃开启时，同时下移视频昵称、文案和右侧按钮。通常无需开启。", "control_drop")
    }
}

@Composable
private fun ColumnScope.SidebarSettings(state: ModuleAppState, openMaterial: () -> Unit) {
    SectionHeading("液态组件")
    SettingsCard {
        OptionSwitch(state, "右侧组件玻璃", "点赞、评论、收藏和分享使用半透明图标；头像和音乐封面的玻璃边框可单独设置。", "sidebar_glass")
        SettingsDivider()
        OptionNumber(state, "图标大小", LayoutOptions.SIDEBAR_ICON_SCALE, 70, 130, 5, unit = "%",
            description = "四个操作图标共用一个尺寸，默认 ${LayoutOptions.DEFAULT_SIDEBAR_ICON_PERCENT}%。靠近计数时会限制大小。", slider = true)
        SettingsDivider()
        val material = if (state.option("render_translucent_only") == "true") "始终半透明" else when (state.option("material_finish")) {
            "frosted" -> "磨砂玻璃"
            "gaussian" -> "高斯模糊"
            else -> "液态玻璃"
        }
        SettingsLink("玻璃材质", "当前：$material · 用于头像和音乐边框", openMaterial)
    }
    SectionHeading("操作确认")
    SettingsCard {
        OptionSwitch(state, "双击确认侧边操作", "点赞、评论、收藏和分享需要双击；辅助功能点击保持直接生效。",
            "double_tap_like_confirmation")
    }
    SectionHeading("单独控制玻璃")
    SettingsCard {
        OptionSwitch(state, "头像边框", null, "sidebar_avatar")
        SettingsDivider()
        OptionSwitch(state, "点赞", null, "sidebar_like")
        SettingsDivider()
        OptionSwitch(state, "评论", null, "sidebar_comment")
        SettingsDivider()
        OptionSwitch(state, "收藏", null, "sidebar_collect")
        SettingsDivider()
        OptionSwitch(state, "分享", null, "sidebar_share")
        SettingsDivider()
        OptionSwitch(state, "音乐封面", null, "sidebar_music")
    }
    SectionHeading("控件与背景")
    SettingsCard {
        OptionSwitch(state, "关注加号半透明", "只调整原生按钮透明度，不绘制玻璃。", "follow_translucent")
    }
    SectionHeading("单独隐藏控件")
    SettingsCard {
        OptionSwitch(state, "隐藏头像", null, "hide_sidebar_avatar")
        SettingsDivider()
        OptionSwitch(state, "隐藏关注加号", null, "hide_sidebar_follow")
        SettingsDivider()
        OptionSwitch(state, "隐藏点赞和计数", null, "hide_sidebar_like")
        SettingsDivider()
        OptionSwitch(state, "隐藏评论和计数", null, "hide_sidebar_comment")
        SettingsDivider()
        OptionSwitch(state, "隐藏收藏和计数", null, "hide_sidebar_collect")
        SettingsDivider()
        OptionSwitch(state, "隐藏分享和计数", null, "hide_sidebar_share")
        SettingsDivider()
        OptionSwitch(state, "隐藏右下角音乐面板", "连同封面、同款入口和文字一起隐藏。", "hide_sidebar_music")
    }
}

@Composable
private fun ColumnScope.InteractionSettings(state: ModuleAppState) {
    SectionHeading("全屏双击")
    SettingsCard {
        OptionChoices(state, "双击动作", "fullscreen_double_tap_action", listOf(
            "like" to "原生点赞", "comment" to "评论", "collect" to "收藏", "share" to "分享"))
        Text("点赞保留抖音原生双击爱心；其他动作在第二次点击后转发当前作品的原生按钮。评论区、Dock 和右侧控件不拦截。",
            Modifier.padding(horizontal = 16.dp, vertical = 6.dp), style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
    SectionHeading("触感反馈")
    SettingsCard {
        OptionSwitch(state, "切换触感反馈", "跟手滑动经过导航项时反馈", "dock_haptics")
    }
}

@Composable
private fun DockArtworkPicker(state: ModuleAppState) {
    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    var busy by remember { mutableStateOf(false) }
    val bitmap = remember(state.option("dock_icon_revision")) { DockArtwork.decode(DockArtwork.bytes(context)) }
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) {
            busy = true
            scope.launch {
                val result = withContext(Dispatchers.IO) { runCatching { DockArtwork.save(context, uri) } }
                busy = false
                result.exceptionOrNull()?.let { Toast.makeText(context, it.message ?: "无法读取图片，请换一张重试", Toast.LENGTH_LONG).show() }
            }
        }
    }
    Column(Modifier.fillMaxWidth().padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            if (bitmap != null) Image(bitmap.asImageBitmap(), "自定义加号图标预览",
                Modifier.size(44.dp).clip(CircleShape), contentScale = ContentScale.Crop)
            else Box(Modifier.size(44.dp).clip(CircleShape)
                .background(MaterialTheme.colorScheme.primaryContainer), contentAlignment = Alignment.Center) {
                ModuleIcon(7, MaterialTheme.colorScheme.primary, Modifier.size(22.dp))
            }
            Column {
                Text("自定义加号图标", style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.onSurface)
                Text(if (busy) "正在处理图片…" else if (bitmap != null) "已选择自定义图片" else "使用默认图标",
                    style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            ModuleGlassButton({ picker.launch(arrayOf("image/*")) }, Modifier.weight(1f), enabled = !busy) { Text("选择图片") }
            ModuleGlassButton({ DockArtwork.reset(context) }, Modifier.weight(1f), enabled = !busy && bitmap != null) { Text("恢复默认") }
        }
    }
}

private fun bottomLabels(state: ModuleAppState) = (listOf("首页", "商城", "朋友", "消息", "我") +
    state.preferences.getStringSet("known_bottom_labels", emptySet()).orEmpty().sorted()).distinct()

@Composable
private fun ColumnScope.EntrySettings(state: ModuleAppState) {
    SectionHeading("首页视频")
    SettingsCard {
        OptionSwitch(state, "隐藏作者头像限时日常", "隐藏作者头像上的日常标记和彩色外圈，保留头像与关注按钮。", "hide_avatar_daily")
        SettingsDivider()
        OptionSwitch(state, "隐藏首页听抖音", "隐藏视频右下角的听抖音入口，保留音乐封面和其他操作。", "hide_feed_listen")
        SettingsDivider()
        OptionNumber(state, "视频文案淡化", "caption_dim", 0, 70, 5, unit = "%",
            description = "降低视频左下角文案的不透明度，0% 保持原生。", slider = true)
    }
    SectionHeading("视频底部")
    SettingsCard {
        OptionSwitch(state, "隐藏底部推荐条", "隐藏相关搜索、各类榜单和其他底部推荐，关闭后恢复。", "hide_feed_suggestions")
        SettingsDivider()
        OptionSwitch(state, "隐藏合集入口", "单独控制视频底部的合集和下一集入口。", "hide_feed_collections")
    }
    val hidden = LayoutOptions.ordered(state.options, "hidden_bottom").toSet()
    val bottom = bottomLabels(state)
    Disclosure("entry_bottom", "底栏入口", "保留 " + bottom.count { it !in hidden } + " / " + bottom.size + " 个入口") {
        bottom.forEachIndexed { index, label ->
            if (index > 0) SettingsDivider()
            SettingSwitch(label, null, label !in hidden) { keep ->
                state.setOption("hidden_bottom", (if (keep) hidden - label else hidden + label).joinToString("|"))
            }
        }
    }
    Disclosure("entry_top", "抽屉频道", "保留 " + state.labels.count { it !in state.hiddenLabels } + " / " + state.labels.size + " 个频道") {
        state.labels.forEachIndexed { index, label ->
            if (index > 0) SettingsDivider()
            SettingSwitch(label, null, label !in state.hiddenLabels) { state.hideLabel(label, !it) }
        }
    }
    Text("只显示当前抖音版本实际提供的入口；保留设置不会新增原生入口。", style = MaterialTheme.typography.bodySmall,
        color = MaterialTheme.colorScheme.onSurfaceVariant)
}

@Composable
private fun ColumnScope.LabelSettings(state: ModuleAppState) {
    val labels = (bottomLabels(state) + state.labels).distinct()
    val drafts = remember(state.option("label_overrides"), labels) {
        mutableStateMapOf<String, String>().apply { labels.forEach { put(it, LayoutOptions.renamed(state.options, it)) } }
    }
    var saved by remember { mutableStateOf(false) }
    Text("每个标签最多 8 个字。相同原名称在顶栏、底栏和抽屉中共用修改；只改变显示名称。",
        style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
    Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
        ModuleGlassButton({
            val value = JSONObject()
            drafts.forEach { (key, label) -> if (label.isNotBlank() && label.trim() != key) value.put(key, label.trim()) }
            state.setOption("label_overrides", value.toString()); saved = true
        }, Modifier.weight(1f)) { Text(if (saved) "已保存" else "保存修改") }
        ModuleGlassButton({ state.setOption("label_overrides", "{}") }, Modifier.weight(1f)) { Text("恢复原名") }
    }
    @Composable fun LabelFields(names: List<String>) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            names.forEach { label -> key(label) {
                ModuleGlassTextField(drafts[label].orEmpty(), { drafts[label] = it.replace("\n", "").take(8); saved = false },
                    label = label, placeholder = "保留原名称", modifier = Modifier.fillMaxWidth(),
                    keyboardOptions = KeyboardOptions(imeAction = ImeAction.Next))
            } }
        }
    }
    Disclosure("labels_bottom", "底栏标签", "首页、商城、消息等导航入口", true) { LabelFields(bottomLabels(state)) }
    Disclosure("labels_top", "频道标签", "顶栏与频道抽屉共用名称") { LabelFields(state.labels) }
}

@Composable
private fun Disclosure(id: String, title: String, detail: String, initiallyExpanded: Boolean = false,
    content: @Composable ColumnScope.() -> Unit) {
    var expanded by rememberSaveable(id) { mutableStateOf(initiallyExpanded) }
    SettingsCard {
        val interaction = remember { MutableInteractionSource() }
        val rotation by animateFloatAsState(if (expanded) 270f else 90f,
            animationSpec = MaterialTheme.motionScheme.fastSpatialSpec(), label = "折叠箭头")
        Row(Modifier.fillMaxWidth().clickable(interactionSource = interaction, indication = null,
            role = Role.Button, onClick = { expanded = !expanded })
            .semantics { contentDescription = "$title，" + if (expanded) "已展开，点击收起" else "已收起，点击展开" }
            .padding(20.dp), verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(5.dp)) {
                Text(title, style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.onSurface)
                Text(detail, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            ModuleIcon(11, MaterialTheme.colorScheme.onSurfaceVariant, Modifier.size(18.dp).graphicsLayer {
                rotationZ = rotation
            })
        }
        val expandSpatial = MaterialTheme.motionScheme.fastSpatialSpec<androidx.compose.ui.unit.IntSize>()
        AnimatedVisibility(expanded,
            enter = expandVertically(expandSpatial, expandFrom = Alignment.Top) +
                fadeIn(MaterialTheme.motionScheme.defaultEffectsSpec()),
            exit = shrinkVertically(expandSpatial, shrinkTowards = Alignment.Top) +
                fadeOut(MaterialTheme.motionScheme.fastEffectsSpec())) {
            Column { SettingsDivider(); content() }
        }
    }
}

@Composable
private fun ColumnScope.OrderSettings(state: ModuleAppState, key: String) {
    val view = LocalView.current
    val scroll = LocalSettingsPageScroll.current
    val initial = (LayoutOptions.ordered(state.options, key).filter { it in state.labels } + state.labels).distinct()
    val slots = remember(state.labels, key) { state.labels }
    var items by remember(state.labels, key) { mutableStateOf(initial) }
    var dragging by remember { mutableStateOf<String?>(null) }
    var distance by remember { mutableFloatStateOf(0f) }
    var origin by remember { mutableIntStateOf(0) }
    var rowHeight by remember { mutableFloatStateOf(1f) }
    var fingerY by remember { mutableFloatStateOf(0f) }
    val latestState by rememberUpdatedState(state)
    val haptics = state.option("dock_haptics") == "true"
    fun tick() { if (haptics && view.isHapticFeedbackEnabled) LiquidGlassHaptics.selectionClick(view) }
    fun move() {
        val label = dragging ?: return
        val target = (origin + distance / rowHeight).roundToInt().coerceIn(0, items.lastIndex)
        val from = items.indexOf(label)
        if (from != target && from >= 0) {
            items = items.toMutableList().apply { removeAt(from); add(target, label) }
            tick()
        }
    }
    LaunchedEffect(initial) { if (dragging == null) items = initial }
    LaunchedEffect(dragging) {
        if (dragging != null && scroll != null) {
            val location = IntArray(2); view.getLocationOnScreen(location)
            var previous = withFrameNanos { it }
            while (dragging != null) {
                val now = withFrameNanos { it }
                val dt = ((now - previous) / 1_000_000_000f).coerceAtMost(.04f); previous = now
                val edge = 88 * view.resources.displayMetrics.density
                val y = fingerY - location[1]
                val speed = when {
                    y < edge -> -((edge - y) / edge).coerceIn(0f, 1f)
                    y > view.height - edge -> ((y - view.height + edge) / edge).coerceIn(0f, 1f)
                    else -> 0f
                }
                if (speed != 0f) { distance += scroll.scrollBy(speed * 620 * view.resources.displayMetrics.density * dt); move() }
            }
        }
    }
    Text("长按三条杠上下拖动，靠近屏幕边缘自动滚动；松手保存一次。也可用无障碍操作上移或下移。",
        Modifier.padding(horizontal = 16.dp, vertical = 10.dp), style = MaterialTheme.typography.bodySmall,
        color = MaterialTheme.colorScheme.onSurfaceVariant)
    SettingsCard {
        slots.forEachIndexed { baseIndex, label -> androidx.compose.runtime.key(label) {
            val at = items.indexOf(label).coerceAtLeast(0)
            val held = dragging == label
            val absolute = origin * rowHeight + distance
            val upper = items.lastIndex * rowHeight
            val resisted = when {
                absolute < 0f -> absolute / (1f + kotlin.math.abs(absolute) / (rowHeight * .45f))
                absolute > upper -> upper + (absolute - upper) / (1f + (absolute - upper) / (rowHeight * .45f))
                else -> absolute
            }
            val target = if (held) resisted - baseIndex * rowHeight else (at - baseIndex) * rowHeight
            val offset = remember { androidx.compose.animation.core.Animatable(target) }
            LaunchedEffect(target, held) {
                if (held) offset.snapTo(target) else offset.animateTo(target, spring(dampingRatio = .78f, stiffness = 520f))
            }
            val lift by animateFloatAsState(if (held) 1f else 0f, spring(.78f, 520f), label = "排序抬起")
            Row(Modifier.fillMaxWidth().height(52.dp).onSizeChanged { rowHeight = it.height.toFloat() }
                .zIndex(if (held) 2f else 0f).graphicsLayer {
                    translationY = if (held) target else offset.value
                    scaleX = 1f + lift * .018f; scaleY = scaleX
                }.background(MaterialTheme.colorScheme.surfaceContainerHighest.copy(alpha = lift * .88f), RoundedCornerShape(20.dp))
                .padding(horizontal = 16.dp), verticalAlignment = Alignment.CenterVertically) {
                Text(label, Modifier.weight(1f), style = IosTypography.body,
                    color = LocalGlassColors.current.content)
                val lineColor = MaterialTheme.colorScheme.onSurfaceVariant
                var coordinates by remember { mutableStateOf<LayoutCoordinates?>(null) }
                Canvas(Modifier.width(38.dp).fillMaxHeight().onGloballyPositioned { coordinates = it }
                    .semantics {
                        contentDescription = "拖动排序$label，第${at + 1}项"
                        customActions = listOf(
                            CustomAccessibilityAction("上移") {
                                if (at > 0) { val next = items.toMutableList().apply { removeAt(at); add(at - 1, label) }; items = next; latestState.setOption(key, next.joinToString("|")); true } else false
                            }, CustomAccessibilityAction("下移") {
                                if (at < items.lastIndex) { val next = items.toMutableList().apply { removeAt(at); add(at + 1, label) }; items = next; latestState.setOption(key, next.joinToString("|")); true } else false
                            })
                    }.pointerInput(label) {
                        detectDragGesturesAfterLongPress(
                            onDragStart = { point ->
                                origin = items.indexOf(label); distance = 0f
                                fingerY = coordinates?.localToScreen(point)?.y ?: 0f
                                dragging = label; tick()
                            },
                            onDrag = { change, amount ->
                                val nextY = coordinates?.localToScreen(change.position)?.y
                                distance += if (nextY != null) nextY - fingerY else amount.y
                                if (nextY != null) fingerY = nextY
                                change.consume(); move()
                            },
                            onDragEnd = { dragging = null; latestState.setOption(key, items.joinToString("|")) },
                            onDragCancel = { dragging = null; items = initial })
                    }) {
                    repeat(3) { row -> drawLine(lineColor,
                        Offset(size.width * .28f, size.height * (.30f + row * .20f)),
                        Offset(size.width * .72f, size.height * (.30f + row * .20f)),
                        strokeWidth = 2.dp.toPx(), cap = androidx.compose.ui.graphics.StrokeCap.Round) }
                }
            }
        } }
        ModuleGlassButton({ dragging = null; items = state.labels; state.setOption(key, "") },
            Modifier.fillMaxWidth().padding(16.dp)) { Text("恢复默认排序") }
    }
}
