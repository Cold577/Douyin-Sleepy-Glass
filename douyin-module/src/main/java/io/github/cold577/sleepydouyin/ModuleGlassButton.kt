package io.github.cold577.sleepydouyin

import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.MotionDurationScale
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.unit.dp
import com.kyant.backdrop.drawPlainBackdrop
import com.lingion.sleepy.ui.component.liquidglass.GlassPressMotion
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle
import com.lingion.sleepy.ui.component.liquidglass.liquidGlass
import com.lingion.sleepy.ui.component.liquidglass.runActiveFrameLoop
import kotlin.coroutines.coroutineContext

/** Module bridge for Sleepy's GlassButtons regular material and GlassPressMotion.
 * Source: Kerry1020/sleepy e6b69c2592824f9ebba016a15635449141d5b078,
 * app/.../liquidglass/GlassButtons.kt and GlassControlModifier.kt (GPL-3.0).
 * Keep a 48dp touch target separate from the smaller optical body. */
@Composable
internal fun ModuleGlassButton(onClick: () -> Unit, modifier: Modifier = Modifier,
    enabled: Boolean = true, compact: Boolean = false, bodySize: Float? = null, selected: Boolean = false,
    glassStyle: LiquidGlassStyle? = null,
    bodyOffsetX: Float = 0f,
    content: @Composable RowScope.() -> Unit) {
    val context = LocalContext.current
    val backdrop = LocalSettingsControlBackdrop.current
    val dark = LocalModuleDark.current
    val colors = MaterialTheme.colorScheme
    val options = LocalGlassOptions.current
    val material = remember(colors, dark, options, selected, glassStyle) {
        (glassStyle ?: LiquidGlassStyle.regular(colors, dark)).configured(options).let {
            if (selected) it.copy(tint = colors.primary.copy(alpha = if (dark) .32f else .22f)) else it
        }
    }
    val interaction = remember { MutableInteractionSource() }
    val pressed by interaction.collectIsPressedAsState()
    val motion = remember { GlassPressMotion() }
    LaunchedEffect(pressed, enabled) {
        if (!enabled) motion.reset() else if (pressed) motion.press() else motion.release()
    }
    LaunchedEffect(motion) {
        val scale = coroutineContext[MotionDurationScale]
        runActiveFrameLoop({ motion.isRunning }) { dt ->
            val factor = scale?.scaleFactor ?: 1f
            if (factor <= 0f) motion.finish() else motion.tick(dt / factor)
        }
    }
    Box(modifier.defaultMinSize(minWidth = 48.dp, minHeight = 48.dp)
        .semantics { this.selected = selected }
        .clickable(interactionSource = interaction, indication = null, enabled = enabled,
            role = Role.Button, onClick = onClick), contentAlignment = Alignment.Center) {
        Row(Modifier.then(if (bodySize != null) Modifier.size(bodySize.dp) else Modifier)
            .defaultMinSize(minHeight = 34.dp).offset(x = bodyOffsetX.dp).graphicsLayer {
            val growth = 16.dp.toPx() / size.maxDimension.coerceAtLeast(1f)
            scaleX = 1f + motion.lift.value * growth
            scaleY = scaleX
            alpha = if (enabled) 1f else .45f
        }.drawPlainBackdrop(backdrop, { CircleShape }, effects = { liquidGlass(context, material) })
            .padding(horizontal = if (compact) 10.dp else 16.dp, vertical = if (compact) 10.dp else 8.dp),
            horizontalArrangement = Arrangement.Center, verticalAlignment = Alignment.CenterVertically) {
            CompositionLocalProvider(LocalContentColor provides colors.primary) {
                ProvideTextStyle(MaterialTheme.typography.labelLarge) { content() }
            }
        }
    }
}
