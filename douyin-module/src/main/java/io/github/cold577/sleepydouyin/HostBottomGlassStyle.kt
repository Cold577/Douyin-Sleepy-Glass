package io.github.cold577.sleepydouyin

import androidx.compose.material3.ColorScheme
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle

/** Feed Dock material: keep the live local background visible through the Sleepy optics. */
internal fun hostBottomGlassStyle(colors: ColorScheme, dark: Boolean): LiquidGlassStyle =
    hostGlassStyle(colors, dark)
