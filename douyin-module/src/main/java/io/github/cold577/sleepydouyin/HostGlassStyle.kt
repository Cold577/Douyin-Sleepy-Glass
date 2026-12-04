package io.github.cold577.sleepydouyin

import androidx.compose.material3.ColorScheme
import androidx.compose.ui.graphics.Color
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle

/** Shared host glass: clear center, curved refraction and a soft neutral highlight, including on black. */
internal fun hostGlassStyle(colors: ColorScheme, dark: Boolean): LiquidGlassStyle =
    LiquidGlassStyle.pill(colors, dark).copy(
        tint = (if (dark) Color.White else colors.surface).copy(alpha = if (dark) .065f else .18f),
        contrast = 0.0, brightness = 1.0, saturation = 1.08,
        blur = 1.25, haze = .22, hazeBlur = 8.0,
        refraction = 68.0, bevel = 18.0,
        rim = if (dark) .36 else .30, rimWidth = 1.8, rimTail = .12,
        rimFocus = .25, rimAdded = .14, rimBlur = .45,
        hairline = if (dark) .10 else .16, hairlineSide = if (dark) .12 else .23,
        // The library's navigation lens disperses at its rim, so the host material carries
        // that edge at full strength and the 边缘色散 slider scales it toward zero.
        // A zero here would make the slider inert.
        endShade = if (dark) .04 else .10, dispersion = 6.5,
    )
