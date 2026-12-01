package io.github.cold577.sleepydouyin

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.runtime.compositionLocalOf
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.graphics.Shape
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.glass.render.BackdropEffectScope
import io.github.neoruaa.glasmio.glass.render.drawPlainBackdrop

internal val LocalLightweightGlass = compositionLocalOf { false }

internal fun translucentTint(dark: Boolean, opacity: Float) =
    (if (dark) Color(0xFF242424) else Color(0xFFF8F8F8)).copy(alpha = opacity)

/** Cheap tint and outline only; transforms still use the normal spring state. */
internal fun Modifier.moduleGlass(
    lightweight: Boolean, flatTint: Color, backdrop: Backdrop, shape: () -> Shape,
    effects: BackdropEffectScope.() -> Unit, layerBlock: (GraphicsLayerScope.() -> Unit)? = null,
): Modifier = if (lightweight) {
    val outline = shape()
    then(if (layerBlock != null) Modifier.graphicsLayer(layerBlock) else Modifier)
        .background(flatTint, outline)
        .border(.5.dp, Color.White.copy(alpha = .22f), outline)
} else drawPlainBackdrop(backdrop, shape, effects, layerBlock)
