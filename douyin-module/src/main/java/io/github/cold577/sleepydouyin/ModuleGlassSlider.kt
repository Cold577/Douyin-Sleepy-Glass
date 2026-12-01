package io.github.cold577.sleepydouyin

import android.os.SystemClock
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.focusable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.input.key.*
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.layout.layout
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.semantics.*
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.glass.render.backdrops.*
import io.github.neoruaa.glasmio.glass.render.drawPlainBackdrop
import com.lingion.sleepy.ui.component.liquidglass.*
import io.github.neoruaa.glasmio.core.GlassAppearance
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.ui.GlasmioSlider
import kotlin.math.abs
import kotlin.math.roundToInt

/** PR427 single-slider input clock, endpoint rubber and native lens for module settings. */
@Composable
internal fun ModuleGlassSlider(value: Float, onChange: (Float) -> Unit,
    range: ClosedFloatingPointRange<Float>, steps: Int, onFinished: (Float) -> Unit, modifier: Modifier = Modifier,
    initialValue: Float? = null) {
    val dark = LocalModuleDark.current
    val stableValue by rememberUpdatedState(value)
    val stableFinish by rememberUpdatedState(onFinished)
    val span = (range.endInclusive - range.start).coerceAtLeast(.0001f)
    fun snap(v: Float): Float {
        val fraction = ((v - range.start) / span).coerceIn(0f, 1f)
        val snappedFraction = if (steps > 0) (fraction * (steps + 1)).roundToInt().toFloat() / (steps + 1) else fraction
        return range.start + snappedFraction * span
    }
    GlasmioTheme(
        isDark = dark,
        appearance = GlassAppearance(reduceTransparency = LocalLightweightGlass.current),
    ) {
        GlasmioSlider(
            value = stableValue,
            onValueChange = { next -> onChange(snap(next)) },
            modifier = modifier,
            valueRange = range,
            backdrop = LocalSettingsControlBackdrop.current,
            onValueChangeFinished = { stableFinish(stableValue) },
        )
    }
}
