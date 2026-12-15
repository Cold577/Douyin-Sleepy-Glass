package io.github.cold577.sleepydouyin

import android.view.RoundedCorner
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.unit.dp
import com.kyant.capsule.ContinuousRoundedRectangle
import io.github.neoruaa.glasmio.core.LocalGlassAppearance
import io.github.neoruaa.glasmio.glass.NavigationGlassMaterial
import io.github.neoruaa.glasmio.glass.navigationGlassBackground
import io.github.neoruaa.glasmio.glass.rememberNavigationInnerShadows
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.ui.GlasmioSheetSurface

internal enum class CommentFinish(val samplesBackdrop: Boolean) {
    Frosted(true), Liquid(true), Translucent(false), Opaque(false);

    companion object {
        fun from(options: Map<String, String>): CommentFinish = when (LayoutOptions.value(options, "comment_finish")) {
            "liquid" -> Liquid
            "translucent" -> Translucent
            "opaque" -> Opaque
            else -> Frosted
        }
    }
}

internal fun commentSheetExpansion(height: Float, windowHeight: Float): Float =
    if (windowHeight > 0f) ((height / windowHeight - .68f) / .23f).coerceIn(0f, 1f) else 0f

@Composable
internal fun CommentSheetSurface(backdrop: Backdrop, options: Map<String, String>, dark: Boolean, hasBackdrop: Boolean) {
    val view = LocalView.current
    val density = LocalDensity.current
    val finish = CommentFinish.from(options)
    val colorMode = GlassColorMode.from(LayoutOptions.value(options, "material_mode"))
    fun sheetTint(alpha: Float) = colorMode.fixedTint(alpha) ?: translucentTint(dark, alpha)
    val opacity = LayoutOptions.number(options, "comment_opacity", 0, 100) / 100f
    val windowHeight = with(density) { view.rootView.height.toDp() }
    val windowWidth = with(density) { view.rootView.width.toDp() }
    val insets = view.rootWindowInsets
    val leftRadius = insets?.getRoundedCorner(RoundedCorner.POSITION_BOTTOM_LEFT)?.radius ?: 0
    val rightRadius = insets?.getRoundedCorner(RoundedCorner.POSITION_BOTTOM_RIGHT)?.radius ?: 0
    val appearance = LocalGlassAppearance.current

    BoxWithConstraints(Modifier.fillMaxSize()) {
        val expansion = commentSheetExpansion(maxHeight.value, windowHeight.value)
        val sideInset = (8.dp * (1f - expansion) - ((windowWidth - maxWidth) / 2).coerceAtLeast(0.dp)).coerceAtLeast(0.dp)
        val shape = remember(expansion, sideInset, leftRadius, rightRadius, density) {
            if (expansion == 1f) RectangleShape else with(density) {
                val edge = 1f - expansion
                ContinuousRoundedRectangle(
                    topStart = 38.dp * edge,
                    topEnd = 38.dp * edge,
                    bottomStart = (leftRadius.toDp() - sideInset).coerceAtLeast(20.dp) * edge,
                    bottomEnd = (rightRadius.toDp() - sideInset).coerceAtLeast(20.dp) * edge,
                )
            }
        }
        val surface = Modifier.fillMaxSize().padding(horizontal = sideInset)
        when {
            finish == CommentFinish.Opaque -> Box(surface.background(sheetTint(1f), shape))
            finish == CommentFinish.Translucent -> Box(surface.background(sheetTint(opacity), shape))
            !hasBackdrop -> {
                // Keep the native page visible while a first backdrop frame is
                // unavailable. A strong fallback reads as the gray opaque sheet
                // seen during full-screen expansion and hides the source content.
                val fallbackOpacity = if (finish == CommentFinish.Frosted) maxOf(opacity, .28f) else .24f
                Box(surface.background(sheetTint(fallbackOpacity), shape))
            }
            finish == CommentFinish.Liquid -> GlasmioSheetSurface(
                modifier = surface,
                backdrop = backdrop,
                shape = shape,
                interactive = false,
                applyDragScale = false,
            ) {}
            else -> {
                val shadows = rememberNavigationInnerShadows(enabled = true, renderScale = .5f)
                val blur = LayoutOptions.number(options, "comment_blur", 0, 30).dp
                val tint = sheetTint(opacity)
                Box(surface.navigationGlassBackground(
                    backdrop = backdrop,
                    shape = { shape },
                    containerColor = tint,
                    navigationMaterial = true,
                    innerShadows = shadows,
                    isDark = dark,
                    appearance = appearance.copy(liquidGlassEnabled = false),
                    blurRadius = blur,
                    material = NavigationGlassMaterial.RegularLarge,
                    containerAlphaMultiplier = 1f,
                    materialTint = tint,
                    shadowAlpha = 0f,
                ))
            }
        }
    }
}
