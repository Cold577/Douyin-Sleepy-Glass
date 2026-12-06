package io.github.cold577.sleepydouyin

import androidx.compose.foundation.interaction.InteractionSource
import androidx.compose.foundation.interaction.PressInteraction
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.MotionDurationScale
import com.lingion.sleepy.ui.component.liquidglass.runActiveFrameLoop
import io.github.neoruaa.glasmio.glass.LiquidMenuSpring
import io.github.neoruaa.glasmio.glass.LiquidMenuSpringSpec

/** Platter puff from Glasmio 0.1.4 GlassBottomBar / GlasmioTabBar, in dp and seconds. */
internal class HostDockPress {
    private val spring = LiquidMenuSpring(.001f, .015f)
    private var releaseSpec = LiquidMenuSpringSpec(.375f, .4f)
    var progress by mutableFloatStateOf(0f)
        private set
    var running by mutableStateOf(false)
        private set

    fun press(longSideDp: Float) {
        val fraction = if (longSideDp < 120f) 0f else ((longSideDp - 44f) / 116f).coerceIn(0f, 1f)
        releaseSpec = LiquidMenuSpringSpec(.375f + (.6f - .375f) * fraction, .4f + (.36f - .4f) * fraction)
        spring.target(1f, LiquidMenuSpringSpec(.625f, .262f + (.314f - .262f) * fraction))
        running = !spring.isSettled
    }

    fun release() {
        spring.target(0f, releaseSpec)
        running = !spring.isSettled
    }

    fun advance(seconds: Float, timeScale: Float) {
        if (!running) return
        if (timeScale <= 0f) spring.finish() else spring.advance((seconds / timeScale).coerceIn(0f, .1f))
        progress = spring.value
        running = !spring.isSettled
    }

    fun reset() {
        spring.reset(0f)
        progress = 0f
        running = false
    }
}

@Composable
internal fun rememberHostDockPress(): HostDockPress {
    val press = remember { HostDockPress() }
    LaunchedEffect(press) {
        val durationScale = coroutineContext[MotionDurationScale]
        runActiveFrameLoop({ press.running }) { seconds ->
            press.advance(seconds.toFloat(), durationScale?.scaleFactor ?: 1f)
        }
    }
    return press
}

@Composable
internal fun rememberHostDockPress(interaction: InteractionSource, enabled: Boolean, longSideDp: Float): HostDockPress {
    val press = rememberHostDockPress()
    LaunchedEffect(interaction, enabled, longSideDp) {
        press.reset()
        if (enabled) interaction.interactions.collect { event ->
            when (event) {
                is PressInteraction.Press -> press.press(longSideDp)
                is PressInteraction.Release, is PressInteraction.Cancel -> press.release()
            }
        }
    }
    return press
}
