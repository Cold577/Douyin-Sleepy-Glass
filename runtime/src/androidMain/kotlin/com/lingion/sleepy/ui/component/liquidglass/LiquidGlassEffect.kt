package com.lingion.sleepy.ui.component.liquidglass

import android.content.Context
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ColorFilter
import androidx.compose.ui.graphics.ColorMatrix
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.glass.NavigationGlassMaterial
import io.github.neoruaa.glasmio.glass.nativeControlGlass
import io.github.neoruaa.glasmio.glass.render.BackdropEffectScope
import io.github.neoruaa.glasmio.glass.render.effects.blur
import io.github.neoruaa.glasmio.glass.render.effects.colorFilter
import io.github.neoruaa.glasmio.glass.render.effects.lens
import io.github.neoruaa.glasmio.glass.render.effects.opacity
import io.github.neoruaa.glasmio.glass.render.effects.vibrancy

/**
 * Sleepy's material parameters are mapped onto Glasmio's public renderer. The old
 * private AGSL graph is intentionally gone; the library owns capture, refraction
 * and runtime-shader lifecycle.
 */
fun BackdropEffectScope.liquidGlass(
    context: Context,
    style: LiquidGlassStyle,
    dark: Boolean,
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
    val compactPx = 72.dp.toPx()
    val mediumPx = 160.dp.toPx()
    val glasmioMaterial = when {
        currentSize.minDimension <= compactPx -> NavigationGlassMaterial.RegularSmall
        currentSize.minDimension <= mediumPx -> NavigationGlassMaterial.RegularMedium
        else -> NavigationGlassMaterial.RegularLarge
    }
    // Glasmio's measured optics, copied from navigationGlassGeometryProfile(): the inner
    // ray height is min(extent * 0.25, 20) dp and its displacement is min(extent * 0.5, 60) dp.
    // The style's refraction and bevel defaults (60 and 20 dp) are that profile at full
    // strength, so a caller's gain scales the library numbers instead of replacing them.
    val extentDp = (currentSize.minDimension / density).coerceAtLeast(1f)
    val profileHeightDp = minOf(extentDp * .25f, 20f)
    val profileAmountDp = minOf(extentDp * .5f, 60f)
    val heightGain = (effectiveStyle.bevel.toFloat() / GLASMIO_DEFAULT_BEVEL_DP)
        .takeIf { it.isFinite() }?.coerceIn(0f, 2f) ?: 1f
    val amountGain = (effectiveStyle.refraction.toFloat() / GLASMIO_DEFAULT_REFRACTION_DP)
        .takeIf { it.isFinite() }?.coerceIn(0f, 2f) ?: 1f
    val refractionHeightPx = (profileHeightDp * heightGain * density).coerceAtLeast(0f)
    val refractionAmountPx = (profileAmountDp * amountGain * density).coerceAtLeast(0f)
    // The raw style keeps the edge-dispersion switch: standard() zeroes it because the
    // haze path already folded it into the frost radius.
    val chromaticAberration = style.dispersion > 0.0
    nativeControlGlass(
        isDark = dark,
        materialAlpha = 1f,
        overlayColor = effectiveStyle.tint,
        material = glasmioMaterial,
    ) {
        // A displaced ray reads outside the surface, so the capture has to cover it.
        // Same rule as GlassSurface's explicit optics: padding = max(frost * 3, |amount| * 2).
        padding = maxOf(padding, remainderRadiusPx * 3f, kotlin.math.abs(refractionAmountPx) * 2f)
        vibrancy(saturation = effectiveStyle.saturation.toFloat().coerceIn(.8f, 1.6f))
        if (remainderRadiusPx > 0f) blur(remainderRadiusPx)
        lens(
            refractionHeight = refractionHeightPx,
            refractionAmount = refractionAmountPx,
            depthEffect = true,
            chromaticAberration = chromaticAberration,
        )
    }
}

/** `NavigationGlassGeometryProfile` endpoints for a full-strength regular material. */
private const val GLASMIO_DEFAULT_REFRACTION_DP = 60f
private const val GLASMIO_DEFAULT_BEVEL_DP = 20f
