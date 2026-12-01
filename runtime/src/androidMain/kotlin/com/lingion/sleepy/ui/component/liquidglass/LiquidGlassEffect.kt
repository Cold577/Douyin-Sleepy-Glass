package com.lingion.sleepy.ui.component.liquidglass

import android.content.Context
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import io.github.neoruaa.glasmio.glass.render.BackdropEffectScope
import io.github.neoruaa.glasmio.glass.render.effects.blur
import io.github.neoruaa.glasmio.glass.render.effects.lens
import io.github.neoruaa.glasmio.glass.render.effects.vibrancy

/**
 * Sleepy's material parameters are mapped onto Glasmio's public renderer. The old
 * private AGSL graph is intentionally gone; the library owns capture, refraction
 * and runtime-shader lifecycle.
 */
fun BackdropEffectScope.liquidGlass(
    context: Context,
    style: LiquidGlassStyle,
    glow: LiquidGlassGlow = LiquidGlassGlow.None,
    outline: Path? = null,
    dualContours: Pair<Path, Path>? = null,
    rim: LiquidGlassRim? = null,
    veil: Color = Color.Transparent,
    sampledBlurPx: Float = 0f,
    cachedOutlineProfile: LiquidGlassCachedOutlineProfile? = null,
    inputBlurPx: Float? = null,
) {
    val currentSize = size
    if (!currentSize.width.isFinite() || !currentSize.height.isFinite() ||
        currentSize.width <= 0f || currentSize.height <= 0f ||
        !density.isFinite() || density <= 0f) return

    val effectiveStyle = LiquidGlassStyle.standard(style)
    val requestedRadiusPx = (effectiveStyle.blur.toFloat() * density)
        .coerceAtLeast(0f) + (inputBlurPx ?: 0f)
    val remainderRadiusPx = kotlin.math.sqrt(
        (requestedRadiusPx * requestedRadiusPx - sampledBlurPx * sampledBlurPx).coerceAtLeast(0f)
    )
    if (remainderRadiusPx > 0f) blur(remainderRadiusPx)
    lens(
        refractionHeight = (effectiveStyle.bevel.toFloat() * density).coerceAtLeast(0f),
        refractionAmount = (effectiveStyle.refraction.toFloat() * density * .08f).coerceAtLeast(0f),
        chromaticAberration = effectiveStyle.dispersion > 0.0,
        refractionOpacity = .55f,
    )
    vibrancy(saturation = effectiveStyle.saturation.toFloat().coerceIn(.8f, 1.6f))
}
