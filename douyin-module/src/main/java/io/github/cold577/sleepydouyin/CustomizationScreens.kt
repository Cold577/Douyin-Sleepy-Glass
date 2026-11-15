package io.github.cold577.sleepydouyin

import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import android.widget.Toast
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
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
import androidx.compose.ui.unit.dp
import org.json.JSONObject

internal fun parentSettingsRoute(route: String) = if (route.endsWith("_order")) "top" else ""
internal fun settingsTitle(route: String) = when (route) {
    "material" -> "玻璃效果"; "top" -> "顶栏布局"; "bottom" -> "底栏布局"
    "entries" -> "入口隐藏"; "labels" -> "标签修改"
    "top_order" -> "顶栏频道顺序"; "drawer_order" -> "抽屉频道顺序"; else -> "设置"
}

@Composable
internal fun ColumnScope.CustomizationSettings(state: ModuleAppState, route: String, navigate: (String) -> Unit) {
    BackHandler(route.isNotEmpty()) { navigate(parentSettingsRoute(route)) }
    when (route) {
        "material" -> MaterialSettings(state)
        "top" -> TopSettings(state, navigate)
        "bottom" -> BottomSettings(state)
        "entries" -> EntrySettings(state)
        "labels" -> LabelSettings(state)
        "top_order", "drawer_order" -> OrderSettings(state, route)
        else -> {
            SectionHeading("外观与布局")
            SettingsCard {
                SettingsLink("玻璃效果", "颜色模式、模糊和折射") { navigate("material") }
                SettingsDivider()
                SettingsLink("顶栏布局", "频道抽屉、折叠、显示数量和间距") { navigate("top") }
                SettingsDivider()
                SettingsLink("底栏布局", "文字、图标、图文、分组和高度") { navigate("bottom") }
            }
            SectionHeading("菜单与文字")
            SettingsCard {
                SettingsLink("入口隐藏", "单独选择保留的频道和底栏入口") { navigate("entries") }
                SettingsDivider()
                SettingsLink("标签修改", "修改显示名称，保留原入口功能") { navigate("labels") }
            }
            Text("设置自动保存，切回抖音后生效。", style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant)
            SectionHeading("诊断")
            SettingsCard {
                SettingSwitch("导出诊断图片", "仅排查背景异常时开启；图片保存在抖音私有目录。", state.diagnostics) {
                    state.setBoolean(ModuleSettings.DIAGNOSTICS, it)
                }
            }
        }
    }
}

@Composable
private fun SettingsLink(title: String, detail: String, click: () -> Unit) {
    val interaction = remember { MutableInteractionSource() }
    Row(Modifier.fillMaxWidth().heightIn(min = 72.dp)
        .clickable(interactionSource = interaction, indication = null, role = Role.Button, onClick = click)
        .padding(horizontal = 20.dp, vertical = 16.dp), verticalAlignment = Alignment.CenterVertically) {
        Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(5.dp)) {
            Text(title, style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.onSurface)
            Text(detail, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        ModuleIcon(11, MaterialTheme.colorScheme.onSurfaceVariant, Modifier.padding(start = 12.dp).size(18.dp))
    }
}

@Composable
private fun OptionChoices(state: ModuleAppState, title: String, key: String, choices: List<Pair<String, String>>) {
    Column(Modifier.fillMaxWidth().padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Text(title, style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.onSurface)
        choices.chunked(3).forEach { row ->
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                row.forEach { (value, label) ->
                    ModuleGlassButton({ state.setOption(key, value) }, Modifier.weight(1f),
                        selected = state.option(key) == value, compact = true) {
                        val selected = state.option(key) == value
                        if (selected) ModuleIcon(3, MaterialTheme.colorScheme.primary, Modifier.size(15.dp))
                        Text(label, Modifier.padding(start = if (selected) 4.dp else 0.dp),
                            color = if (selected) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.onSurface,
                            fontWeight = if (selected) FontWeight.Bold else FontWeight.Normal, maxLines = 1)
                    }
                }
                repeat(3 - row.size) { Spacer(Modifier.weight(1f)) }
            }
        }
    }
}

@Composable
private fun OptionNumber(state: ModuleAppState, title: String, key: String, min: Int, max: Int, step: Int = 1,
    unit: String = "dp", description: String? = null, slider: Boolean = false) {
    val value = LayoutOptions.number(state.options, key, min, max)
    var draft by remember(key, value) { mutableFloatStateOf(value.toFloat()) }
    Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 10.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
        Text(title, style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.onSurface)
        if (description != null) Text(description, style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant)
        Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween) {
            ModuleGlassButton({ state.setOption(key, (value - step).coerceAtLeast(min).toString()) }, enabled = value > min,
                modifier = Modifier.semantics { contentDescription = "减小$title" }) { Text("−") }
            Text(if (value == -1 && key == "material_blur") "Sleepy 默认" else "${if (slider) draft.roundToInt() else value} $unit",
                style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.primary)
            ModuleGlassButton({ state.setOption(key, (value + step).coerceAtMost(max).toString()) }, enabled = value < max,
                modifier = Modifier.semantics { contentDescription = "增大$title" }) { Text("+") }
        }
        if (slider) ModuleGlassSlider(draft, { draft = it }, min.toFloat()..max.toFloat(),
            ((max - min) / step - 1).coerceAtLeast(0), {
                state.setOption(key, draft.roundToInt().coerceIn(min, max).toString())
            }, Modifier.fillMaxWidth().semantics { contentDescription = title })
    }
}

@Composable
private fun OptionSwitch(state: ModuleAppState, title: String, detail: String?, key: String) {
    SettingSwitch(title, detail, state.option(key) == "true") { state.setOption(key, it.toString()) }
}

@Composable
private fun ColumnScope.MaterialSettings(state: ModuleAppState) {
    SettingsCard {
        OptionChoices(state, "颜色模式", "material_mode", listOf("auto" to "自动识别", "light" to "浅色", "dark" to "深色"))
        SettingsDivider()
        OptionNumber(state, "模糊半径", "material_blur", -1, 30, unit = "dp", description = "−1 使用 Sleepy 各组件原有材质参数")
        SettingsDivider()
        OptionNumber(state, "折射强度", "material_refraction", 50, 150, 10, "%")
        ModuleGlassButton({ state.setOption("material_blur", "-1"); state.setOption("material_refraction", "100"); state.setOption("material_mode", "auto") },
            Modifier.fillMaxWidth().padding(12.dp)) { Text("恢复 Sleepy 默认材质") }
    }
}

@Composable
private fun ColumnScope.TopSettings(state: ModuleAppState, navigate: (String) -> Unit) {
    SettingsCard {
        OptionChoices(state, "频道显示", "top_mode", listOf("expanded" to "展开", "collapsed" to "折叠", "hidden" to "隐藏"))
        Text("四点按钮打开频道抽屉；折叠保留常用频道与当前频道。", Modifier.padding(horizontal = 20.dp, vertical = 8.dp),
            style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        OptionSwitch(state, "保留左侧菜单", "缩小图标，保持原触控范围", "top_menu")
        SettingsDivider()
        OptionSwitch(state, "保留右侧搜索", null, "top_search")
        SettingsDivider()
        OptionNumber(state, "显示频道数量", "top_count", 1, 4, unit = "个")
        SettingsDivider()
        SettingsLink("顶栏频道顺序", "逐项调整显示顺序") { navigate("top_order") }
        SettingsDivider()
        SettingsLink("抽屉频道顺序", "单独调整抽屉顺序") { navigate("drawer_order") }
        SettingsDivider()
        OptionNumber(state, "胶囊宽度微调", "top_width", -20, 20, 2)
        SettingsDivider()
        OptionNumber(state, "顶栏上下位置", "top_offset", -15, 15, description = "负值向上，正值向下")
        SettingsDivider()
        OptionNumber(state, "整体缩放", "top_scale", 85, 110, 5, "%")
    }
}

@Composable
private fun ColumnScope.BottomSettings(state: ModuleAppState) {
    SettingsCard {
        OptionSwitch(state, "整页下移", "通常不用开；开启后将昵称、文案和右侧操作区下沉。", "control_drop")
        SettingsDivider()
        OptionChoices(state, "图标显示样式", "bottom_style", listOf("both" to "标+字", "icons" to "仅图标", "text" to "仅文字", "grouped" to "分组图标"))
        SettingsDivider()
        DockArtworkPicker(state)
        SettingsDivider()
        OptionSwitch(state, "替换加号按钮为个人主页", "圆按钮打开自己的主页，同时收起导航中的“我”；关闭发布按钮时仍保留“我”。", "publish_as_profile")
        SettingsDivider()
        OptionSwitch(state, "添加快捷按钮", "在圆按钮左侧增加一个当前作品的操作入口。", "shortcut_enabled")
        if (state.option("shortcut_enabled") == "true") OptionChoices(state, "快捷动作", "shortcut_action",
            listOf("like" to "点赞", "comment" to "评论", "collect" to "收藏", "share" to "分享"))
        SettingsDivider()
        OptionSwitch(state, "保留发布按钮", "使用抖音原生发布入口", "publish_button")
        SettingsDivider()
        OptionSwitch(state, "切换触感反馈", "跟手滑动经过导航项时反馈", "dock_haptics")
        SettingsDivider()
        OptionSwitch(state, "选中图标强调色", "使用抖音红色标记当前入口", "selected_accent")
        SettingsDivider()
        OptionNumber(state, "底栏高度", "bottom_height", 45, 76, description = "向上加厚，保持视频视口尺寸", slider = true)
        SettingsDivider()
        OptionNumber(state, "底栏下边距", "bottom_offset", -15, 45, description = "正值向上抬高，负值向下", slider = true)
        SettingsDivider()
        SettingSwitch("底部沉浸", "内容延伸至系统手势区域", state.immersive) { state.setBoolean(ModuleSettings.IMMERSIVE_NAVIGATION, it) }
    }
    SectionHeading("前景层次")
    SettingsCard {
        SettingSwitch("文字浮起", "关闭后文字随透镜折射", state.raisedLabels) { state.setBoolean(ModuleSettings.RAISED_LABELS, it) }
        SettingsDivider()
        SettingSwitch("图标浮起", null, state.raisedIcons) { state.setBoolean(ModuleSettings.RAISED_ICONS, it) }
        SettingsDivider()
        SettingSwitch("角标浮起", "未读消息显示小红点", state.raisedBadges) { state.setBoolean(ModuleSettings.RAISED_BADGES, it) }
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
            else ModuleIcon(7, MaterialTheme.colorScheme.primary, Modifier.size(36.dp))
            Column {
                Text("自定义加号图标", style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.onSurface)
                Text(if (busy) "正在处理图片…" else if (bitmap != null) "已选择自定义图片" else "使用默认图标",
                    style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            ModuleGlassButton({ picker.launch(arrayOf("image/*")) }, Modifier.weight(1f), enabled = !busy) { Text("选择图片") }
            ModuleGlassButton({ DockArtwork.reset(context) }, Modifier.weight(1f), enabled = !busy && bitmap != null) { Text("恢复默认") }
        }
    }
}

private fun bottomLabels(state: ModuleAppState) = (listOf("首页", "商城", "朋友", "消息", "我") +
    state.preferences.getStringSet("known_bottom_labels", emptySet()).orEmpty().sorted()).distinct()

@Composable
private fun ColumnScope.EntrySettings(state: ModuleAppState) {
    SectionHeading("底栏入口")
    SettingsCard {
        val hidden = LayoutOptions.ordered(state.options, "hidden_bottom").toSet()
        bottomLabels(state).forEachIndexed { index, label ->
            if (index > 0) SettingsDivider()
            SettingSwitch("保留$label", "仅控制显示，原生功能保留", label !in hidden) { keep ->
                state.setOption("hidden_bottom", (if (keep) hidden - label else hidden + label).joinToString("|"))
            }
        }
    }
    SectionHeading("顶栏频道")
    SettingsCard {
        state.labels.forEachIndexed { index, label ->
            if (index > 0) SettingsDivider()
            SettingSwitch("保留$label", null, label !in state.hiddenLabels) { state.hideLabel(label, !it) }
        }
    }
    Text("只显示当前抖音版本实际提供的入口；保留设置不会新增原生入口。", style = MaterialTheme.typography.bodySmall,
        color = MaterialTheme.colorScheme.onSurfaceVariant)
}

@Composable
private fun ColumnScope.LabelSettings(state: ModuleAppState) {
    val labels = (bottomLabels(state) + state.labels).distinct()
    val drafts = remember(state.option("label_overrides")) {
        mutableStateMapOf<String, String>().apply { labels.forEach { put(it, LayoutOptions.renamed(state.options, it)) } }
    }
    var saved by remember { mutableStateOf(false) }
    SettingsCard {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            labels.forEach { label ->
                OutlinedTextField(drafts[label].orEmpty(), { drafts[label] = it.replace("\n", "").take(8); saved = false },
                    label = { Text(label) }, singleLine = true, modifier = Modifier.fillMaxWidth())
            }
            ModuleGlassButton({
                val value = JSONObject()
                drafts.forEach { (key, label) -> if (label.isNotBlank() && label.trim() != key) value.put(key, label.trim()) }
                state.setOption("label_overrides", value.toString()); saved = true
            }, Modifier.fillMaxWidth()) { Text(if (saved) "已保存" else "保存标签") }
            ModuleGlassButton({ state.setOption("label_overrides", "{}") }, Modifier.fillMaxWidth()) { Text("恢复原名") }
        }
    }
}

@Composable
private fun ColumnScope.OrderSettings(state: ModuleAppState, key: String) {
    val order = (LayoutOptions.ordered(state.options, key).filter { it in state.labels } + state.labels).distinct()
    SettingsCard {
        order.forEachIndexed { index, label ->
            if (index > 0) SettingsDivider()
            Row(Modifier.fillMaxWidth().padding(horizontal = 16.dp), verticalAlignment = Alignment.CenterVertically) {
                Text(label, Modifier.weight(1f), color = MaterialTheme.colorScheme.onSurface)
                fun move(delta: Int) {
                    val next = order.toMutableList()
                    next.removeAt(index); next.add(index + delta, label)
                    state.setOption(key, next.joinToString("|"))
                }
                ModuleGlassButton({ move(-1) }, enabled = index > 0) { Text("上移") }
                ModuleGlassButton({ move(1) }, enabled = index < order.lastIndex) { Text("下移") }
            }
        }
        ModuleGlassButton({ state.setOption(key, "") }, Modifier.fillMaxWidth().padding(12.dp)) { Text("恢复原顺序") }
    }
}
