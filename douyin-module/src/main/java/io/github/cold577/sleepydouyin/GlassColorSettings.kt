package io.github.cold577.sleepydouyin

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.semantics.ProgressBarRangeInfo
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.progressBarRangeInfo
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.setProgress
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.core.LocalGlassColors
import java.util.Locale

@Composable
internal fun GlassTintSettings(state: ModuleAppState) {
    val current = LayoutOptions.rgbHex(state.option(LayoutOptions.GLASS_TINT_COLOR))
        ?: LayoutOptions.defaults.getValue(LayoutOptions.GLASS_TINT_COLOR)
    var picking by rememberSaveable { mutableStateOf(false) }
    SettingsLink("自定义玻璃底色", "#$current · 确定后切换到自定义模式") { picking = true }
    if (picking) GlassColorDialog("玻璃底色", current, { picking = false }) { hex ->
        picking = false
        state.setOptions(mapOf("material_mode" to GlassColorMode.Custom.key, LayoutOptions.GLASS_TINT_COLOR to hex))
    }
}

@Composable
internal fun AccentColorSettings(state: ModuleAppState) {
    val current = LayoutOptions.rgbHex(state.option(LayoutOptions.ACCENT_COLOR))
    val gray = LayoutOptions.hostNavigationAccent(emptyMap(), GlassColorChoice.from(state.options).isDark { false })
    var picking by rememberSaveable { mutableStateOf(false) }
    Row(Modifier.fillMaxWidth().padding(horizontal = 12.dp), horizontalArrangement = Arrangement.SpaceEvenly) {
        AccentPresets.forEach { (hex, name) ->
            Box(Modifier.size(48.dp).semantics {
                contentDescription = "$name #$hex"
                selected = current == hex
            }.clickable(role = Role.RadioButton) { state.setOption(LayoutOptions.ACCENT_COLOR, hex) },
                contentAlignment = Alignment.Center) {
                Box(Modifier.size(30.dp).background(requireNotNull(LayoutOptions.rgbColor(hex)), CircleShape)
                    .then(if (current == hex) Modifier.border(2.dp, MaterialTheme.colorScheme.onSurface, CircleShape) else Modifier))
            }
        }
    }
    SettingsLink("自定义强调色", current?.let { "#$it" } ?: "未设置 · 选中项使用灰色") { picking = true }
    if (current != null) {
        SettingsDivider()
        SettingsLink("清除强调色", "恢复灰色选中态") { state.setOption(LayoutOptions.ACCENT_COLOR, "") }
    }
    if (picking) GlassColorDialog("强调色", current ?: gray.rgbHex(), { picking = false }) { hex ->
        picking = false
        state.setOption(LayoutOptions.ACCENT_COLOR, hex)
    }
}

private val AccentPresets = listOf("FE2C55" to "抖音红", "2684FF" to "湖蓝", "16A085" to "青绿",
    "9275E6" to "紫罗兰", "E6A23C" to "琥珀")

@Composable
private fun GlassColorDialog(title: String, initialHex: String, onDismiss: () -> Unit, onConfirm: (String) -> Unit) {
    val initial = remember(initialHex) { colorHsv(requireNotNull(LayoutOptions.rgbColor(initialHex))) }
    var hue by rememberSaveable(initialHex) { mutableFloatStateOf(initial[0]) }
    var saturation by rememberSaveable(initialHex) { mutableFloatStateOf(initial[1]) }
    var brightness by rememberSaveable(initialHex) { mutableFloatStateOf(initial[2]) }
    var draft by rememberSaveable(initialHex) { mutableStateOf("#$initialHex") }
    val chosen = Color.hsv(hue, saturation, brightness)
    val parsed = LayoutOptions.rgbHex(draft)

    fun updateColor(newHue: Float, newSaturation: Float, newBrightness: Float) {
        hue = newHue
        saturation = newSaturation
        brightness = newBrightness
        draft = "#${Color.hsv(newHue, newSaturation, newBrightness).rgbHex()}"
    }

    SleepyDialog(title, onDismiss, "确定", onConfirm = { parsed?.let(onConfirm) },
        dismissLabel = "取消", confirmEnabled = parsed != null) {
        val colors = LocalGlassColors.current
        val keyboard = LocalSoftwareKeyboardController.current
        val focus = LocalFocusManager.current
        Column(Modifier.weight(1f, fill = false).verticalScroll(rememberScrollState())
            .padding(start = 8.dp, end = 8.dp, bottom = 12.dp)) {
            SaturationPlane(hue, saturation, brightness) { sat, value -> updateColor(hue, sat, value) }
            Spacer(Modifier.height(8.dp))
            HueTrack(hue) { updateColor(it, saturation, brightness) }
            Row(Modifier.fillMaxWidth().padding(top = 4.dp), verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                Box(Modifier.size(42.dp).background(chosen, CircleShape)
                    .border(1.dp, colors.content.copy(alpha = .16f), CircleShape))
                BasicTextField(draft, { raw ->
                    draft = raw.trim().take(9)
                    LayoutOptions.rgbColor(draft)?.let { input ->
                        val hsv = colorHsv(input)
                        hue = hsv[0]; saturation = hsv[1]; brightness = hsv[2]
                    }
                }, modifier = Modifier.weight(1f).heightIn(min = 48.dp)
                    .semantics { contentDescription = "十六进制颜色" }, singleLine = true,
                    textStyle = MaterialTheme.typography.bodyLarge.copy(
                        color = if (parsed == null) colors.destructive else colors.content),
                    cursorBrush = SolidColor(colors.content),
                    keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Ascii, imeAction = ImeAction.Done),
                    keyboardActions = KeyboardActions(onDone = { focus.clearFocus(); keyboard?.hide() }),
                    decorationBox = { field -> Box(contentAlignment = Alignment.CenterStart) { field() } })
            }
            if (parsed == null) Text("输入 #RRGGBB 或 #FFRRGGBB", color = colors.destructive,
                style = MaterialTheme.typography.labelMedium)
        }
    }
}

@Composable
private fun SaturationPlane(hue: Float, saturation: Float, brightness: Float, onPick: (Float, Float) -> Unit) {
    val horizontal = remember(hue) { Brush.horizontalGradient(listOf(Color.White, Color.hsv(hue, 1f, 1f))) }
    Canvas(Modifier.fillMaxWidth().aspectRatio(1.30f).clip(RoundedCornerShape(18.dp))
        .semantics { contentDescription = "饱和度与明度，可直接拖动或输入色值" }
        .colorPointer { across, down -> onPick(across, 1f - down) }) {
        drawRect(horizontal)
        drawRect(ColorShade)
        val inset = 5.dp.toPx()
        val marker = Offset(inset + saturation * (size.width - 2f * inset),
            inset + (1f - brightness) * (size.height - 2f * inset))
        drawCircle(Color.Black.copy(alpha = .38f), 4.5.dp.toPx(), marker)
        drawCircle(Color.White, 3.5.dp.toPx(), marker)
    }
}

@Composable
private fun HueTrack(hue: Float, onPick: (Float) -> Unit) {
    Canvas(Modifier.fillMaxWidth().height(48.dp).semantics {
        contentDescription = "色相"
        progressBarRangeInfo = ProgressBarRangeInfo(hue, 0f..360f)
        setProgress { value -> onPick(value.coerceIn(0f, 360f)); true }
    }.colorPointer(HueThumbWidth / 2) { across, _ -> onPick(across * 360f) }) {
        val barHeight = 8.dp.toPx()
        drawRoundRect(HueGradient, Offset(0f, (size.height - barHeight) / 2), Size(size.width, barHeight),
            CornerRadius(barHeight / 2))
        val thumbWidth = HueThumbWidth.toPx().coerceAtMost(size.width)
        val thumbHeight = 23.dp.toPx()
        val thumb = Offset(hue / 360f * (size.width - thumbWidth), (size.height - thumbHeight) / 2)
        drawRoundRect(Color.Black.copy(alpha = .16f), thumb - Offset(1.dp.toPx(), 1.dp.toPx()),
            Size(thumbWidth + 2.dp.toPx(), thumbHeight + 2.dp.toPx()), CornerRadius(thumbHeight / 2))
        drawRoundRect(Color.White, thumb, Size(thumbWidth, thumbHeight), CornerRadius(thumbHeight / 2))
    }
}

@Composable
private fun Modifier.colorPointer(horizontalInset: Dp = 0.dp, onPoint: (Float, Float) -> Unit): Modifier {
    val pick by rememberUpdatedState(onPoint)
    return pointerInput(horizontalInset) {
        awaitEachGesture {
            val down = awaitFirstDown()
            val inset = horizontalInset.toPx().coerceAtMost((size.width - 1).coerceAtLeast(0) / 2f)
            fun update(position: Offset) = pick(
                ((position.x - inset) / (size.width - 2f * inset).coerceAtLeast(1f)).coerceIn(0f, 1f),
                (position.y / size.height.coerceAtLeast(1)).coerceIn(0f, 1f))
            update(down.position)
            down.consume()
            while (true) {
                val change = awaitPointerEvent().changes.firstOrNull { it.id == down.id } ?: break
                if (change.isConsumed) break
                if (change.position != change.previousPosition) update(change.position)
                change.consume()
                if (!change.pressed) break
            }
        }
    }
}

private fun Color.rgbHex(): String = (toArgb() and 0xFFFFFF).toString(16).padStart(6, '0').uppercase(Locale.ROOT)

private fun colorHsv(color: Color): FloatArray = FloatArray(3).also { android.graphics.Color.colorToHSV(color.toArgb(), it) }

private val ColorShade = Brush.verticalGradient(listOf(Color.Transparent, Color.Black))
private val HueThumbWidth = 32.dp
private val HueGradient = Brush.horizontalGradient(listOf(Color.Red, Color.Yellow, Color.Green, Color.Cyan,
    Color.Blue, Color.Magenta, Color.Red))
