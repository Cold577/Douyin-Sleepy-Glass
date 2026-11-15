package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.graphics.Color
import android.os.SystemClock
import android.widget.TextView
import androidx.compose.runtime.mutableStateOf

/** Match the host foreground first. Media luminance alone must not flip white navigation text. */
internal class PaneAppearance {
    val dark = mutableStateOf(true)
    var labels: List<TextView> = emptyList()
    private var lastRead = 0L
    private var hasForeground = false
    private var lastSample = 0L
    val baseColor: Int get() = if (dark.value) Color.BLACK else Color.WHITE
    private var ownedForeground = false

    fun followForeground(nativeLabels: List<TextView>) {
        ownedForeground = nativeLabels.isNotEmpty()
        val values = nativeLabels.filter { Color.alpha(it.currentTextColor) >= 80 }
            .map { Color.luminance(it.currentTextColor) }.sorted()
        if (values.isNotEmpty()) { hasForeground = true; dark.value = values[values.size / 2] > .45f }
    }

    fun refresh(force: Boolean = false) {
        if (ownedForeground) return
        val now = SystemClock.uptimeMillis()
        if (!force && now - lastRead < 200) return
        lastRead = now
        val luminances = labels.filter { it.isShown && it.alpha > .2f && Color.alpha(it.currentTextColor) >= 80 }
            .map { Color.luminance(it.currentTextColor) }.sorted()
        hasForeground = luminances.isNotEmpty()
        if (hasForeground) dark.value = luminances[luminances.size / 2] > .45f
    }

    fun sample(bitmap: Bitmap) {
        val now = SystemClock.uptimeMillis()
        if (hasForeground || now - lastSample < 250) return
        lastSample = now
        var luminance = 0f
        // Sparse, fixed-cost fallback. Hysteresis avoids flipping on every changing video frame.
        for (y in 0..3) for (x in 0..7) {
            luminance += Color.luminance(bitmap.getPixel(
                ((x + .5f) * bitmap.width / 8).toInt().coerceAtMost(bitmap.width - 1),
                ((y + .5f) * bitmap.height / 4).toInt().coerceAtMost(bitmap.height - 1)))
        }
        luminance /= 32
        if (luminance < .3f) dark.value = true else if (luminance > .65f) dark.value = false
    }
}
