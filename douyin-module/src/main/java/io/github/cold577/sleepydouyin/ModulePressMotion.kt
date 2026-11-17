package io.github.cold577.sleepydouyin

import androidx.compose.foundation.interaction.InteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.remember
import androidx.compose.ui.MotionDurationScale
import com.lingion.sleepy.ui.component.liquidglass.GlassPressMotion
import com.lingion.sleepy.ui.component.liquidglass.runActiveFrameLoop
import kotlin.coroutines.coroutineContext

/** Sleepy's interruptible spring, shared by drawer and host actions; idle controls schedule no frames. */
@Composable
internal fun rememberGlassPressMotion(interaction: InteractionSource, enabled: Boolean = true): GlassPressMotion {
    val pressed by interaction.collectIsPressedAsState()
    val motion = remember { GlassPressMotion() }
    LaunchedEffect(pressed, enabled) {
        if (!enabled) motion.reset() else if (pressed) motion.press() else motion.release()
    }
    LaunchedEffect(motion) {
        val durationScale = coroutineContext[MotionDurationScale]
        runActiveFrameLoop({ motion.isRunning }) { dt ->
            val factor = durationScale?.scaleFactor ?: 1f
            if (factor <= 0f) motion.finish() else motion.tick(dt / factor)
        }
    }
    return motion
}
