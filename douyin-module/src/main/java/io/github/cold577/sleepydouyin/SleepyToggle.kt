package io.github.cold577.sleepydouyin

// Adapted from Sleepy GlassSwitch at e6b69c2592824f9ebba016a15635449141d5b078.
// GPL-3.0; original geometry, motion, input ownership and cancellation retained.
// Module changes: settings theme/backdrop bridge and standalone content signals.
import com.lingion.sleepy.ui.component.liquidglass.*

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.PressInteraction
import androidx.compose.foundation.interaction.collectIsFocusedAsState
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.requiredSize
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.LocalContentColor
import androidx.compose.material3.SwitchColors
import androidx.compose.material3.SwitchDefaults
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.lerp
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.unit.IntOffset
import kotlin.math.roundToInt
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberCombinedBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.render.drawBackdrop
import io.github.neoruaa.glasmio.core.GlassAppearance
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.ui.GlasmioSwitch

/**
 * 实心轨道，按住时滑片渐变为采样轨道和宿主背景的玻璃镜片。
 * iOS 26.5 原生测量与 Android 对齐范围见 docs/native-glass-control-alignment.md。
 * 轨道 63×28，静止片 37×24、两端留白 2，行程 22；触摸目标保留 Android 48dp。
 */
@Composable
internal fun SleepyToggle(
    checked: Boolean,
    onCheckedChange: ((Boolean) -> Unit)?,
    modifier: Modifier = Modifier,
    thumbContent: (@Composable () -> Unit)? = null,
    enabled: Boolean = true,
    colors: SwitchColors = SwitchDefaults.colors(),
    interactionSource: MutableInteractionSource? = null,
) {
    val dark = LocalModuleDark.current
    GlasmioTheme(
        isDark = dark,
        appearance = GlassAppearance(reduceTransparency = LocalLightweightGlass.current),
    ) {
        GlasmioSwitch(
            checked = checked,
            onCheckedChange = onCheckedChange ?: {},
            modifier = modifier,
            enabled = enabled,
            backdrop = LocalSettingsControlBackdrop.current,
            onTintColor = colors.checkedTrackColor,
        )
    }
}

/** Parent-owned legacy motion bridge retained for callers that still share row gestures. */
@Composable
internal fun Modifier.glassGestureOwnership(enabled: Boolean = true): Modifier =
    pointerInput(enabled) {
        if (!enabled) return@pointerInput
        awaitEachGesture {
            awaitFirstDown(requireUnconsumed = false, pass = PointerEventPass.Main)
            do {
                val event = currentEvent
                event.changes.forEach { it.consume() }
                if (event.changes.none { it.pressed }) break
                awaitPointerEvent(PointerEventPass.Main)
            } while (true)
        }
    }
