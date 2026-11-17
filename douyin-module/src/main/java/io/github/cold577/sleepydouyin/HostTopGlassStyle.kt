package io.github.cold577.sleepydouyin

import androidx.compose.material3.ColorScheme
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle

/** Keep all three top parts in the same host material family. */
internal fun hostTopGlassStyle(colors: ColorScheme, dark: Boolean): LiquidGlassStyle =
    hostGlassStyle(colors, dark)
