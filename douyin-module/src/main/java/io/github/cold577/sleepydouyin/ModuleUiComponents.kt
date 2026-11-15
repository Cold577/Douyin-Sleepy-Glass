package io.github.cold577.sleepydouyin

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.remember
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.kyant.backdrop.Backdrop
import com.kyant.backdrop.drawPlainBackdrop
import com.kyant.backdrop.backdrops.layerBackdrop
import com.kyant.backdrop.backdrops.rememberLayerBackdrop
import com.kyant.backdrop.backdrops.rememberCombinedBackdrop
import com.lingion.sleepy.ui.component.liquidglass.BackdropContentSignal
import com.lingion.sleepy.ui.component.liquidglass.notifyBackdropDraw
import com.lingion.sleepy.ui.component.liquidglass.withContentSignal
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassRim
import com.lingion.sleepy.ui.component.liquidglass.androidBlurRadiusToSigma
import com.lingion.sleepy.ui.component.liquidglass.liquidGlass

internal val LocalSettingsBackdrop = staticCompositionLocalOf<Backdrop> { error("Settings backdrop is required") }
internal val LocalSettingsControlBackdrop = staticCompositionLocalOf<Backdrop> { error("Card material backdrop is required") }
internal val LocalModuleDark = staticCompositionLocalOf { false }

@Composable
internal fun SettingsCard(content: @Composable ColumnScope.() -> Unit) {
    val context = LocalContext.current
    val backdrop = LocalSettingsBackdrop.current
    val dark = LocalModuleDark.current
    // Mirror the current Sleepy application Sheet wrapper: light body radius10,
    // panel-only lateral source field, and the separate directional shine rim.
    val style = remember(dark) { LiquidGlassStyle.sheet(dark).let { if (dark) it else it.copy(blur = 10.0) } }
    val rim = remember { LiquidGlassRim.sheet() }
    val signal = remember { BackdropContentSignal() }
    val body = rememberLayerBackdrop()
    val sampledBody = remember(body) { body.withContentSignal(signal) }
    val controls = rememberCombinedBackdrop(backdrop, sampledBody)
    Box(Modifier.fillMaxWidth()) {
        // Record only the material. Child text and lenses cannot feed back into it.
        Box(Modifier.matchParentSize().graphicsLayer().notifyBackdropDraw(signal).layerBackdrop(body)
            .drawPlainBackdrop(backdrop, { RoundedCornerShape(24.dp) }, effects = {
                liquidGlass(context, style, rim = rim,
                    inputBlurPx = if (!dark) androidBlurRadiusToSigma(style.blur.toFloat() * density) else null)
            }))
        CompositionLocalProvider(LocalSettingsControlBackdrop provides controls) {
            Column(Modifier.fillMaxWidth().padding(vertical = 6.dp), content = content)
        }
    }
}

@Composable
internal fun SectionHeading(text: String) {
    Text(text, Modifier.padding(start = 4.dp, top = 10.dp),
        style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
}

@Composable
internal fun SettingSwitch(title: String, detail: String?, checked: Boolean, enabled: Boolean = true,
    onChange: (Boolean) -> Unit) {
    val interactions = remember { MutableInteractionSource() }
    Row(Modifier.fillMaxWidth().padding(horizontal = 20.dp, vertical = 15.dp),
        verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
        Column(Modifier.weight(1f).clickable(interactionSource = interactions, indication = null,
            enabled = enabled, onClick = { onChange(!checked) }),
            verticalArrangement = Arrangement.spacedBy(5.dp)) {
            Text(title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Medium,
                color = MaterialTheme.colorScheme.onSurface.copy(alpha = if (enabled) 1f else .45f))
            if (detail != null) Text(detail, style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = if (enabled) 1f else .5f))
        }
        SleepyToggle(checked = checked, onCheckedChange = onChange, enabled = enabled, interactionSource = interactions,
            modifier = Modifier.semantics { contentDescription = title },
            colors = SwitchDefaults.colors(checkedTrackColor = MaterialTheme.colorScheme.primary,
                checkedThumbColor = MaterialTheme.colorScheme.onPrimary))
    }
}

@Composable
internal fun SettingsDivider() {
    HorizontalDivider(Modifier.padding(horizontal = 20.dp),
        color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = .6f))
}

@Composable
internal fun StatusBadge(text: String, confirmed: Boolean = false) {
    Surface(color = if (confirmed) MaterialTheme.colorScheme.secondaryContainer else MaterialTheme.colorScheme.surfaceContainerHigh,
        shape = RoundedCornerShape(50)) {
        Text(text, Modifier.padding(horizontal = 10.dp, vertical = 5.dp),
            style = MaterialTheme.typography.labelMedium,
            color = if (confirmed) MaterialTheme.colorScheme.onSecondaryContainer else MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

/** Small original line icons; labels carry the navigation semantics. */
@Composable
internal fun ModuleIcon(kind: Int, color: Color, modifier: Modifier = Modifier) {
    Canvas(modifier.size(23.dp)) {
        val unit = size.minDimension / 24f
        val stroke = Stroke(1.8f * unit, cap = StrokeCap.Round)
        fun point(x: Float, y: Float) = Offset(x * unit, y * unit)
        when (kind) {
            0 -> {
                val p = Path().apply {
                    moveTo(3 * unit, 11 * unit); lineTo(12 * unit, 3 * unit); lineTo(21 * unit, 11 * unit)
                    moveTo(5 * unit, 10 * unit); lineTo(5 * unit, 21 * unit); lineTo(10 * unit, 21 * unit)
                    lineTo(10 * unit, 14 * unit); lineTo(14 * unit, 14 * unit); lineTo(14 * unit, 21 * unit)
                    lineTo(19 * unit, 21 * unit); lineTo(19 * unit, 10 * unit)
                }
                drawPath(p, color, style = stroke)
            }
            1 -> {
                for ((y, knob) in listOf(6f to 15f, 12f to 8f, 18f to 16f)) {
                    drawLine(color, point(3f, y), point(21f, y), 1.8f * unit, StrokeCap.Round)
                    drawRoundRect(color, point(knob - 2, y - 2), Size(4 * unit, 4 * unit), CornerRadius(unit))
                }
            }
            2 -> {
                drawCircle(color, 9 * unit, point(12f, 12f), style = stroke)
                drawLine(color, point(12f, 11f), point(12f, 17f), 1.8f * unit, StrokeCap.Round)
                drawCircle(color, 1 * unit, point(12f, 7f))
            }
            3 -> {
                val p = Path().apply {
                    moveTo(5 * unit, 12 * unit); lineTo(10 * unit, 17 * unit); lineTo(20 * unit, 6 * unit)
                }
                drawPath(p, color, style = stroke)
            }
            4 -> {
                drawRoundRect(color, point(4f, 7f), Size(16 * unit, 14 * unit), CornerRadius(2 * unit), style = stroke)
                drawPath(Path().apply { moveTo(8 * unit, 9 * unit); lineTo(8 * unit, 5 * unit)
                    quadraticTo(12 * unit, 1 * unit, 16 * unit, 5 * unit); lineTo(16 * unit, 9 * unit) }, color, style = stroke)
            }
            5 -> {
                drawRoundRect(color, point(3f, 4f), Size(18 * unit, 14 * unit), CornerRadius(4 * unit), style = stroke)
                drawLine(color, point(7f, 18f), point(6f, 22f), 1.8f * unit, StrokeCap.Round)
                drawLine(color, point(6f, 22f), point(12f, 18f), 1.8f * unit, StrokeCap.Round)
                for (x in listOf(8f, 12f, 16f)) drawCircle(color, unit, point(x, 11f))
            }
            6 -> {
                drawCircle(color, 4 * unit, point(12f, 7f), style = stroke)
                drawPath(Path().apply { moveTo(4 * unit, 21 * unit); cubicTo(4 * unit, 11 * unit,
                    20 * unit, 11 * unit, 20 * unit, 21 * unit) }, color, style = stroke)
            }
            7 -> {
                drawLine(color, point(5f, 12f), point(19f, 12f), 1.8f * unit, StrokeCap.Round)
                drawLine(color, point(12f, 5f), point(12f, 19f), 1.8f * unit, StrokeCap.Round)
            }
            8 -> {
                drawCircle(color, 3 * unit, point(8f, 7f), style = stroke)
                drawCircle(color, 3 * unit, point(17f, 9f), style = stroke)
                drawPath(Path().apply { moveTo(2 * unit, 21 * unit); cubicTo(2 * unit, 11 * unit,
                    14 * unit, 11 * unit, 14 * unit, 21 * unit)
                    moveTo(15 * unit, 15 * unit); quadraticTo(22 * unit, 13 * unit, 22 * unit, 21 * unit) }, color, style = stroke)
            }
        }
    }
}
