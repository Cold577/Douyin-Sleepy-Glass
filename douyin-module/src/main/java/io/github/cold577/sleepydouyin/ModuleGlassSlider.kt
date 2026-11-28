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
import com.kyant.backdrop.backdrops.*
import com.kyant.backdrop.drawPlainBackdrop
import com.lingion.sleepy.ui.component.liquidglass.*
import kotlin.math.abs
import kotlin.math.roundToInt

/** PR427 single-slider input clock, endpoint rubber and native lens for module settings. */
@Composable
internal fun ModuleGlassSlider(value: Float, onChange: (Float) -> Unit,
    range: ClosedFloatingPointRange<Float>, steps: Int, onFinished: (Float) -> Unit, modifier: Modifier = Modifier,
    initialValue: Float? = null) {
    val context = LocalContext.current
    val view = LocalView.current
    val backdrop = LocalSettingsControlBackdrop.current
    val lightweight = LocalLightweightGlass.current
    val options = LocalGlassOptions.current
    val dark = LocalModuleDark.current
    val colors = MaterialTheme.colorScheme
    val density = LocalDensity.current
    val rtl = LocalLayoutDirection.current == LayoutDirection.Rtl
    val span = (range.endInclusive - range.start).coerceAtLeast(.0001f)
    fun fraction(v: Float) = ((v - range.start) / span).coerceIn(0f, 1f)
    fun snap(v: Float): Float {
        val f = fraction(v)
        return range.start + (if (steps > 0) (f * (steps + 1)).roundToInt().toFloat() / (steps + 1) else f) * span
    }
    var widthPx by remember { mutableIntStateOf(0) }
    val travelDp = (widthPx / density.density - 37f).coerceAtLeast(1f)
    val driver = rememberTimedGlassControlMotion(fraction(value), true, GlassControlMotionSpec.NativeSlider,
        travelDistanceDp = travelDp * if (rtl) -1f else 1f, directDragPosition = true)
    val motion = driver.motion
    val update by rememberUpdatedState(onChange)
    val finish by rememberUpdatedState(onFinished)
    val currentValue by rememberUpdatedState(value)
    val clock by rememberUpdatedState(LocalDockInputTimeNanos.current)
    val haptics by rememberUpdatedState(LayoutOptions.value(options, "dock_haptics") == "true")
    val track = rememberLayerBackdrop()
    val signal = remember { BackdropContentSignal() }
    val sampledTrack = remember(track) { track.withContentSignal(signal) }
    val lensSource = rememberCombinedBackdrop(backdrop, sampledTrack)
    val lensStyle = remember(dark, options) { LiquidGlassStyle.sliderLens(dark).configured(options) }
    val opticalActive by remember(motion) { derivedStateOf { motion.lift > .001f } }
    val baseline = initialValue?.takeIf { it.isFinite() }?.coerceIn(range)
    val ghostAlpha by androidx.compose.animation.core.animateFloatAsState(
        if (baseline != null && abs(value - baseline) > span * .0001f) 1f else 0f,
        MaterialTheme.motionScheme.fastEffectsSpec(), label = "滑杆原值")
    var lastTick by remember { mutableLongStateOf(0) }
    fun tick() {
        val now = SystemClock.uptimeMillis()
        if (haptics && now - lastTick >= 45 && view.isHapticFeedbackEnabled &&
            android.provider.Settings.System.getInt(context.contentResolver,
                android.provider.Settings.System.HAPTIC_FEEDBACK_ENABLED, 1) != 0) {
            LiquidGlassHaptics.selectionClick(view); lastTick = now
        }
    }
    fun select(next: Float): Boolean {
        val snapped = snap(next)
        if (snapped == currentValue) return false
        driver.select(fraction(snapped), clock())
        update(snapped); finish(snapped); tick()
        return true
    }
    Box(modifier.fillMaxWidth().height(56.dp).onSizeChanged { widthPx = it.width }
        .semantics {
            progressBarRangeInfo = ProgressBarRangeInfo(value.coerceIn(range), range, steps)
            setProgress { requested -> requested.isFinite() && select(requested) }
        }.onKeyEvent { event ->
            if (event.type != KeyEventType.KeyDown) false else {
                val direction = when (event.key) {
                    Key.DirectionLeft -> if (rtl) 1 else -1
                    Key.DirectionRight -> if (rtl) -1 else 1
                    Key.DirectionUp -> 1
                    Key.DirectionDown -> -1
                    else -> 0
                }
                if (direction == 0) false else {
                    select(currentValue + direction * span / (if (steps > 0) steps + 1 else 100)); true
                }
            }
        }.focusable().pointerInput(range, steps, rtl) {
            val pixelsPerDp = this.density
            val inset = 18.5.dp.toPx()
            awaitEachGesture {
                val down = awaitFirstDown(requireUnconsumed = false, pass = PointerEventPass.Initial)
                val epoch = driver.begin(true, true, clock(), down.uptimeMillis) ?: return@awaitEachGesture
                val start = range.start + driver.requestedPosition * span
                fun at(x: Float): Float {
                    val physical = ((x - inset) / (size.width - 2 * inset).coerceAtLeast(1f)).coerceIn(0f, 1f)
                    return range.start + (if (rtl) 1f - physical else physical) * span
                }
                val onThumb = abs(at(down.position.x) - start) / span * size.width <= 28.dp.toPx()
                var anchor: Float? = null
                var previousDragX: Float? = null
                var rawDragValue = start
                // Do not accumulate invisible travel far beyond an endpoint.
                // A reversal must move the optical carrier on the next input.
                val maximumExcess = 24.dp.toPx() / size.width.coerceAtLeast(1) * span
                var committed = false
                var claimed = false
                var lastDetent = (fraction(start) * (if (steps > 0) steps + 1 else 40)).roundToInt()
                fun publish(raw: Float, time: Long) {
                    val next = snap(raw)
                    val f = fraction(next)
                    // Business values snap to detents; optical position remains
                    // continuous between them, including endpoint reversals.
                    val continuousFraction = fraction(raw)
                    val visual = if (onThumb) nativeSliderVisualPosition((raw - range.start) / span, continuousFraction,
                        size.width / pixelsPerDp, (size.width - 2 * inset) / pixelsPerDp) else continuousFraction
                    if (driver.moveContinuously(epoch, f, clock(), time, visual) && next != currentValue) update(next)
                    val detent = (f * (if (steps > 0) steps + 1 else 40)).roundToInt()
                    if (detent != lastDetent) { tick(); lastDetent = detent }
                }
                try {
                    // Vertical gestures still belong to the scrolling page.
                    while (true) {
                        val event = awaitPointerEvent(PointerEventPass.Initial)
                        val point = event.changes.firstOrNull { it.id == down.id } ?: break
                        if (point.isConsumed || !driver.isCurrent(epoch)) break
                        val dx = point.position.x - down.position.x
                        val dy = point.position.y - down.position.y
                        if (!claimed && abs(dy) > viewConfiguration.touchSlop && abs(dy) > abs(dx)) break
                        if (!point.pressed) {
                            if (!claimed) publish(if (onThumb) start else at(point.position.x), point.uptimeMillis)
                            point.consume()
                            committed = driver.release(epoch, driver.requestedPosition, true, clock(), point.uptimeMillis)
                            break
                        }
                        // Consume Sleepy's measured 10dp start slop once. Using
                        // Android's smaller slop here could initially move backward.
                        val startSlop = if (onThumb) 10.dp.toPx() else viewConfiguration.touchSlop
                        if (!claimed && abs(dx) >= startSlop && abs(dx) > abs(dy)) { claimed = true; tick() }
                        if (claimed) {
                            val raw = if (onThumb) {
                                val x = anchor ?: (down.position.x + if (dx > 0f) 10.dp.toPx() else -10.dp.toPx()).also { anchor = it }
                                val delta = (point.position.x - (previousDragX ?: x)) /
                                    size.width.coerceAtLeast(1) * span * if (rtl) -1f else 1f
                                previousDragX = point.position.x
                                rawDragValue = (rawDragValue + delta).coerceIn(
                                    range.start - maximumExcess, range.endInclusive + maximumExcess)
                                rawDragValue
                            } else at(point.position.x)
                            publish(raw, point.uptimeMillis)
                            point.consume()
                        }
                    }
                } finally {
                    if (committed) finish(range.start + driver.requestedPosition * span) else {
                        val owned = driver.isCurrent(epoch)
                        driver.cancel(epoch, clock())
                        if (owned) update(start)
                    }
                }
            }
        }, contentAlignment = Alignment.Center) {
        Canvas(Modifier.fillMaxSize().then(if (lightweight) Modifier else Modifier.graphicsLayer()
            .notifyBackdropDraw(signal).layerBackdrop(track, drawRecordedContent = true))) {
            val inset = 18.5.dp.toPx()
            val travel = (size.width - 2 * inset).coerceAtLeast(0f)
            val height = 8.dp.toPx()
            val y = (size.height - height) / 2
            val corner = CornerRadius(height / 2)
            // PR442: the rail reaches the control's outer edges; its value
            // anchors retain the shorter thumb-center travel. Extend smoothly
            // beneath the outer half of the lens near either endpoint.
            drawRoundRect(colors.onSurface.copy(alpha = .12f), Offset(0f, y), Size(size.width, height), corner)
            val f = motion.position.value.coerceIn(0f, 1f)
            if (f > 0f) {
                val t = (1f - (1f - f) * travel / height).coerceIn(0f, 1f)
                val activeEnd = inset + travel * f + inset * t * t * (3f - 2f * t)
                drawRoundRect(colors.primary, Offset(if (rtl) size.width - activeEnd else 0f, y),
                    Size(activeEnd, height), corner)
            }
            // Bounded visual ticks, independent of the number of business steps.
            val count = minOf(if (steps > 0) steps + 2 else 11, (travel / 12.dp.toPx()).toInt() + 1).coerceAtLeast(2)
            for (i in 0 until count) {
                val x = inset + travel * i / (count - 1)
                drawCircle(colors.onSurface.copy(alpha = .18f), 1.dp.toPx(),
                    Offset(x, size.height / 2 + 14.dp.toPx()))
            }
            if (baseline != null && ghostAlpha > .001f) {
                val ghostX = inset + travel * (if (rtl) 1f - fraction(baseline) else fraction(baseline))
                val ghostSize = Size(37.dp.toPx(), 24.dp.toPx())
                val origin = Offset(ghostX - ghostSize.width / 2, (size.height - ghostSize.height) / 2)
                val radius = CornerRadius(ghostSize.height / 2)
                drawRoundRect(Color.White.copy(alpha = .4f * ghostAlpha), origin, ghostSize, radius)
                drawRoundRect(colors.primary.copy(alpha = .3f * ghostAlpha), origin, ghostSize, radius,
                    style = Stroke(1.dp.toPx()))
            }
        }
        val shape = remember { RoundedCornerShape(50) }
        // Resize the carrier, then deform through the backdrop API so its source
        // stays at the track's original scale rather than stretching the pixels.
        Box(Modifier.absoluteOffset {
            val center = 18.5.dp.toPx() + (widthPx - 37.dp.toPx()).coerceAtLeast(0f) *
                (if (rtl) 1f - motion.position.value else motion.position.value)
            IntOffset((center - widthPx / 2f).roundToInt(), 0)
        }.layout { measurable, _ ->
            // Spring geometry only invalidates measurement, never the page's
            // composition or its pointer handler on every animation frame.
            val growth = 1f + .55f * motion.geometryLift
            val width = (37.dp.toPx() * growth).roundToInt().coerceAtLeast(1)
            val height = (24.dp.toPx() * growth).roundToInt().coerceAtLeast(1)
            val thumb = measurable.measure(Constraints.fixed(width, height))
            layout(width, height) { thumb.place(0, 0) }
        }
            .then(if (opticalActive && !lightweight) Modifier.drawPlainBackdrop(lensSource, { shape }, effects = {
                renderModuleGlass(context, lensStyle.scale(motion.lift.toDouble()), options)
            }, layerBlock = {
                scaleX = 1f + motion.stretch; scaleY = 1f + motion.stretchY
            }) else Modifier.graphicsLayer {
                scaleX = 1f + motion.stretch; scaleY = 1f + motion.stretchY
            })
            .shadow(2.dp, shape, clip = false)
            .drawWithContent {
                drawContent()
                // Draw-time state keeps the fading solid thumb from recomposing
                // the parameter row for every spring frame. Idle has no shader.
                drawRoundRect(Color.White.copy(alpha = 1f - motion.lift * (if (lightweight) .26f else 1f)),
                    cornerRadius = CornerRadius(size.height / 2))
                drawRoundRect(colors.onSurface.copy(alpha = .38f),
                    cornerRadius = CornerRadius(size.height / 2), style = Stroke(1.dp.toPx()))
            })
    }
}
