package io.github.cold577.sleepydouyin

import androidx.compose.material3.ColorScheme
import androidx.compose.ui.graphics.Color
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle

/** Feed Dock material: keep the live local background visible through the Sleepy optics. */
internal fun hostBottomGlassStyle(colors: ColorScheme, dark: Boolean): LiquidGlassStyle =
    hostGlassStyle(colors, dark).copy(
        tint = (if (dark) Color.White else colors.surface).copy(alpha = if (dark) .035f else .10f),
        haze = .14,
        hazeBlur = 6.0,
    )
