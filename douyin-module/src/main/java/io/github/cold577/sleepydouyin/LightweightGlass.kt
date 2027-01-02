package io.github.cold577.sleepydouyin

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxScope
import androidx.compose.runtime.compositionLocalOf
import androidx.compose.runtime.Composable
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.Modifier
import androidx.compose.ui.Alignment
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.graphics.Outline
import androidx.compose.ui.graphics.Shape
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.glass.render.BackdropEffectScope
import io.github.neoruaa.glasmio.glass.render.drawPlainBackdrop
import io.github.neoruaa.glasmio.glass.GlassSurface
import io.github.neoruaa.glasmio.glass.NavigationGlassMaterial
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle

internal val LocalLightweightGlass = compositionLocalOf { false }
/** Most transparent glass preset: the Clear material with no added tint or diffusion. */
internal val LocalClearGlass = compositionLocalOf { false }

/** Fallback fill for glass that is not sampling a backdrop; clear glass keeps it nearly invisible. */
internal fun glassFallbackTint(color: GlassColorChoice, dark: Boolean, opacity: Float = .28f): Color =
    color.fixedTint(.50f) ?: if (color.clearGlass) Color.Transparent else translucentTint(dark, opacity)

internal fun translucentTint(dark: Boolean, opacity: Float) =
    (if (dark) Color(0xFF242424) else Color(0xFFF8F8F8)).copy(alpha = opacity)

internal fun DrawScope.drawModuleGlassCoating(style: LiquidGlassStyle, shape: () -> Shape) {
    val rimAlpha = style.rim.coerceIn(0.0, 1.0).toFloat()
    val hairlineAlpha = style.hairline.coerceIn(0.0, 1.0).toFloat()
    if (rimAlpha > 0f || hairlineAlpha > 0f) {
        when (val outline = shape().createOutline(size, LayoutDirection.Ltr, this)) {
            is Outline.Generic -> {
                if (rimAlpha > 0f && style.rimWidth > 0.0) drawPath(
                    path = outline.path,
                    color = Color.White.copy(alpha = rimAlpha * .72f),
                    style = Stroke(width = style.rimWidth.toFloat() * density),
                )
                if (hairlineAlpha > 0f) drawPath(
                    path = outline.path,
                    color = Color.White.copy(alpha = hairlineAlpha),
                    style = Stroke(width = 1f),
                )
            }
            is Outline.Rounded -> {
                val radius = CornerRadius(
                    outline.roundRect.topLeftCornerRadius.x,
                    outline.roundRect.topLeftCornerRadius.y,
                )
                if (rimAlpha > 0f && style.rimWidth > 0.0) drawRoundRect(
                    color = Color.White.copy(alpha = rimAlpha * .72f),
                    cornerRadius = radius,
                    style = Stroke(width = style.rimWidth.toFloat() * density),
                )
                if (hairlineAlpha > 0f) drawRoundRect(
                    color = Color.White.copy(alpha = hairlineAlpha),
                    cornerRadius = radius,
                    style = Stroke(width = 1f),
                )
            }
            else -> Unit
        }
    }
}

/** Cheap tint and outline only; transforms still use the normal spring state. */
internal fun Modifier.moduleGlass(
    lightweight: Boolean, flatTint: Color, backdrop: Backdrop, shape: () -> Shape,
    effects: BackdropEffectScope.() -> Unit,
    style: LiquidGlassStyle? = null,
    layerBlock: (GraphicsLayerScope.() -> Unit)? = null,
): Modifier = if (lightweight) {
    val outline = shape()
    then(if (layerBlock != null) Modifier.graphicsLayer(layerBlock) else Modifier)
        .background(flatTint, outline)
        .border(.5.dp, Color.White.copy(alpha = .22f), outline)
} else drawPlainBackdrop(
    backdrop = backdrop,
    shape = shape,
    effects = effects,
    layerBlock = layerBlock,
    onDrawSurface = style?.let { material -> { drawModuleGlassCoating(material, shape) } },
)

/**
 * The module's single Glasmio bridge. Host geometry and controls stay outside;
 * [GlassSurface] owns the complete native material, edge completion and press physics.
 */
@Composable
internal fun ModuleGlasmioSurface(
    modifier: Modifier = Modifier,
    backdrop: Backdrop,
    shape: () -> Shape,
    material: NavigationGlassMaterial,
    enabled: Boolean = true,
    navigationSurfaceColor: Color? = null,
    onClick: (() -> Unit)? = null,
    layerBlock: (GraphicsLayerScope.() -> Unit)? = null,
    lightweightTint: Color? = null,
    lightweightRimAlpha: Float = 0f,
    content: @Composable BoxScope.() -> Unit = {},
) {
    val lightweight = LocalLightweightGlass.current
    val dark = LocalModuleDark.current
    val color = GlassColorChoice.from(LocalGlassOptions.current)
    val clear = LocalClearGlass.current
    val resolvedMaterial = if (clear) NavigationGlassMaterial.Clear else material
    val resolvedSurfaceColor = if (clear) Color.Transparent else navigationSurfaceColor
    val flatTint = glassFallbackTint(color, dark)
    val opticalModifier = modifier.then(if (layerBlock != null) Modifier.graphicsLayer(layerBlock) else Modifier)
    if (lightweight) {
        val fill = if (clear) Color.Transparent else color.fixedTint(.50f) ?: lightweightTint ?: flatTint
        val outline = shape()
        val rim = (if (clear) lightweightRimAlpha * .5f else lightweightRimAlpha).coerceIn(0f, 1f)
        Box(
            (if (rim > 0f) opticalModifier.border(.5.dp, Color.White.copy(alpha = rim), outline)
                else opticalModifier).background(fill, outline),
            contentAlignment = Alignment.Center,
            content = content,
        )
    } else {
        GlassSurface(
            modifier = opticalModifier,
            backdrop = backdrop,
            shape = shape(),
            material = resolvedMaterial,
            enabled = enabled,
            navigationSurfaceColor = resolvedSurfaceColor,
            onClick = onClick,
            content = content,
        )
    }
}
