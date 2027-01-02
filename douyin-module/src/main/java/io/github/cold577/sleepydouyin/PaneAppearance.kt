package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.graphics.Color
import android.os.SystemClock
import android.widget.TextView
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.runtime.structuralEqualityPolicy

internal class NavigationTone(private val top: PaneAppearance) {
    var bottom by mutableStateOf<PaneAppearance?>(null)
    val dark = derivedStateOf(structuralEqualityPolicy()) { (bottom ?: top).dark.value }
    /** Continuous light-to-dark weight (0 light, 1 dark) shared by the navigation panes. */
    val fraction = derivedStateOf(structuralEqualityPolicy()) { (bottom ?: top).fraction.value }
}

/** Native text seeds the first frame; the composed local background then owns contrast. */
internal class PaneAppearance(private val sampleMedia: Boolean = true) {
    val dark = mutableStateOf(true)
    /** Continuous light-to-dark weight: 0 light, 1 dark. Follows [dark] smoothly. */
    val fraction = derivedStateOf(structuralEqualityPolicy()) { if (dark.value) 1f else 0f }
    var labels: List<TextView> = emptyList()
    private var lastRead = 0L
    private var hasForeground = false
    private var lastSample = 0L
    private var prioritySample = 0L
    val baseColor: Int get() = if (dark.value) Color.BLACK else Color.WHITE
    private var ownedForeground = false

    fun followForeground(nativeLabels: List<TextView>) {
        ownedForeground = nativeLabels.isNotEmpty()
        if (SystemClock.uptimeMillis() - lastSample < 1200 && lastSample != 0L) return
        val values = nativeLabels.filter { Color.alpha(it.currentTextColor) >= 80 }
            .map { Color.luminance(it.currentTextColor) }.sorted()
        if (values.isNotEmpty()) {
            hasForeground = true
            dark.value = values[values.size / 2] > .45f
        }
    }

    fun refresh(force: Boolean = false) {
        if (ownedForeground || lastSample != 0L && SystemClock.uptimeMillis() - lastSample < 1200) return
        val now = SystemClock.uptimeMillis()
        if (!force && now - lastRead < 200) return
        lastRead = now
        val luminances = labels.filter { it.isShown && it.alpha > .2f && Color.alpha(it.currentTextColor) >= 80 }
            .map { Color.luminance(it.currentTextColor) }.sorted()
        hasForeground = luminances.isNotEmpty()
        if (hasForeground) {
            dark.value = luminances[luminances.size / 2] > .45f
        }
    }

    fun sample(bitmap: Bitmap, priority: Boolean = false, bodyHeightFraction: Float = 1f) {
        val now = SystemClock.uptimeMillis()
        // Shared top panes use the channel region as their authoritative sample.
        // Input is LocalBackdrop's final band, including page/letterbox backgrounds.
        if (!sampleMedia && !priority && prioritySample != 0L && now - prioritySample < 1200) return
        if (now - lastSample < 32 && !(priority && prioritySample == 0L)) return
        var luminance = 0f
        var samples = 0
        // Sparse, fixed-cost fallback. Hysteresis avoids flipping on every changing video frame.
        val bodyFraction = bodyHeightFraction.coerceIn(.05f, 1f)
        for (y in 0..3) for (x in 0..7) {
            val pixel = bitmap.getPixel(
                ((.08f + (x + .5f) * .84f / 8) * bitmap.width).toInt().coerceAtMost(bitmap.width - 1),
                ((.5f + ((y + .5f) / 4 - .5f) * bodyFraction) * bitmap.height)
                    .toInt().coerceIn(0, bitmap.height - 1))
            // Pixels outside a live producer's bounds reveal the host, whose color is unknown.
            if (Color.alpha(pixel) < 192) continue
            luminance += Color.luminance(pixel)
            samples++
        }
        if (samples < 16) return
        if (priority) prioritySample = now
        lastSample = now
        luminance /= samples
        if (luminance < .17f) dark.value = true else if (luminance > .19f) dark.value = false
    }
}
