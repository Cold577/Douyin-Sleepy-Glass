package io.github.cold577.sleepydouyin

import androidx.compose.material3.ColorScheme
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle

/** Compact host chrome uses the Sleepy Pill with a lighter, neutral backing. */
internal fun hostTopGlassStyle(colors: ColorScheme, dark: Boolean): LiquidGlassStyle =
    LiquidGlassStyle.pill(colors, dark).copy(
        tint = colors.surfaceContainerHighest.copy(alpha = if (dark) .14f else .24f),
        contrast = 0.0, brightness = 1.0, saturation = 1.12,
        blur = 6.0, haze = .60, hazeBlur = 12.0,
        rim = .16, hairline = .12, hairlineSide = .12,
    )
