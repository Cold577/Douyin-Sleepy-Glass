package io.github.cold577.sleepydouyin

import kotlin.math.abs
import kotlin.math.roundToInt

/** The visible cells, touch positions and optical center share the .19 slot geometry. */
internal class HostDockTrack(val width: Float, val count: Int, val density: Float, val rtl: Boolean) {
    val layout = tabViewDockLayout(width / density, count)
    val lensWidth = layout.lens * density
    private val pitch = layout.pitch * density
    private val firstCenter = (GlasmioDockGeometry.CONTENT_PADDING_DP + layout.inset + layout.pitch / 2f) * density

    fun center(index: Int) = firstCenter + index.coerceIn(0, count - 1) * pitch
    fun index(logicalX: Float) = ((logicalX - firstCenter) / pitch.coerceAtLeast(1f)).roundToInt().coerceIn(0, count - 1)
    fun mirror(x: Float) = if (rtl) width - x else x
    fun grabOffset(physicalX: Float): Float {
        val x = mirror(physicalX)
        return (x - center(index(x))).coerceIn(-lensWidth / 2f, lensWidth / 2f)
    }
    fun dragCenter(physicalX: Float, grabOffset: Float) =
        (mirror(physicalX) - grabOffset).coerceIn(center(0), center(count - 1))

    private fun windowStep(dx: Float, dy: Float): Int = when {
        abs(dx) < 24f * density || abs(dx) <= abs(dy) -> 0
        (dx < 0f) != rtl -> 1
        else -> -1
    }

    fun release(x: Float, y: Float, dx: Float, dy: Float, height: Float, canPage: Boolean): DockRelease {
        if (y !in 0f..height) return DockRelease.Cancel
        val step = if (canPage) windowStep(dx, dy) else 0
        if (step != 0) return DockRelease.Window(step)
        return if (x in 0f..width) DockRelease.Item(index(mirror(x))) else DockRelease.Cancel
    }
}

internal sealed interface DockRelease {
    data class Window(val step: Int) : DockRelease
    data class Item(val index: Int) : DockRelease
    data object Cancel : DockRelease
}
