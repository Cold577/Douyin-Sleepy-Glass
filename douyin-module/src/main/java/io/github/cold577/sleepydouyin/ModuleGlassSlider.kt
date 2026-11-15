package io.github.cold577.sleepydouyin

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Slider
import androidx.compose.material3.SliderState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import com.kyant.backdrop.drawPlainBackdrop
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle
import com.lingion.sleepy.ui.component.liquidglass.liquidGlass

/** Material owns dragging/accessibility; the thumb uses the same Sleepy material as our controls. */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
internal fun ModuleGlassSlider(value: Float, onChange: (Float) -> Unit,
    range: ClosedFloatingPointRange<Float>, steps: Int, onFinished: () -> Unit, modifier: Modifier = Modifier) {
    val context = LocalContext.current
    val backdrop = LocalSettingsControlBackdrop.current
    val material = LiquidGlassStyle.regular(MaterialTheme.colorScheme, LocalModuleDark.current)
        .configured(LocalGlassOptions.current)
    val state = remember(steps, range) { SliderState(value = value, steps = steps, trackRange = range) }
    state.value = value
    Slider(state = state, onValueChange = onChange,
        onValueChangeFinished = onFinished, modifier = modifier,
        thumb = { Box(Modifier.size(32.dp).drawPlainBackdrop(backdrop, { CircleShape },
            effects = { liquidGlass(context, material) })) })
}
