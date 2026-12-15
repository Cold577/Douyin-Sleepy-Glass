package io.github.cold577.sleepydouyin

import androidx.compose.ui.unit.IntRect
import kotlin.math.ceil
import kotlin.math.floor
import kotlin.math.roundToInt

internal object SidebarActionGeometry {
    private const val BASE_SIDE_DP = 44f
    private const val COUNT_GAP_DP = 2f
    private const val MIN_SIDE_DP = 22f

    fun side(density: Float, percent: Int, maximum: Float? = null): Float {
        if (!density.isFinite() || density <= 0f) return 0f
        val requested = BASE_SIDE_DP * density * percent.coerceIn(70, 130) / 100f
        return if (maximum != null && maximum.isFinite()) minOf(requested, maximum.coerceAtLeast(0f)) else requested
    }

    fun capacity(rowWidth: Float, rowHeight: Float, rowTop: Float, labelTop: Float?, density: Float): Float? {
        if (!rowWidth.isFinite() || !rowHeight.isFinite() || !rowTop.isFinite() || !density.isFinite() ||
            rowWidth <= 0f || rowHeight <= 0f || density <= 0f) return null
        val availableHeight = if (labelTop != null && labelTop.isFinite() && labelTop > rowTop &&
            labelTop <= rowTop + rowHeight) {
            labelTop - rowTop - COUNT_GAP_DP * density
        } else rowHeight * .62f
        val available = minOf(rowWidth, rowHeight, availableHeight) - 1f
        return available.takeIf { it.isFinite() && it >= MIN_SIDE_DP * density }
    }

    fun boundsForRow(rowLeft: Float, rowTop: Float, rowWidth: Float, rowHeight: Float, labelTop: Float?,
        preferredCenterX: Float, preferredCenterY: Float, side: Float, density: Float): IntRect? {
        val maximum = capacity(rowWidth, rowHeight, rowTop, labelTop, density) ?: return null
        if (!rowLeft.isFinite() || !preferredCenterX.isFinite() || !preferredCenterY.isFinite() ||
            !side.isFinite() || side < MIN_SIDE_DP * density || side > maximum) return null
        val pixels = floor(side).toInt()
        val safeBottom = if (labelTop != null && labelTop.isFinite() && labelTop > rowTop &&
            labelTop <= rowTop + rowHeight) labelTop - COUNT_GAP_DP * density else rowTop + rowHeight * .62f
        val minimumLeft = ceil(rowLeft).toInt()
        val maximumLeft = floor(rowLeft + rowWidth - pixels).toInt()
        val minimumTop = ceil(rowTop).toInt()
        val maximumTop = floor(safeBottom - pixels).toInt()
        if (minimumLeft > maximumLeft || minimumTop > maximumTop) return null
        val left = (preferredCenterX - pixels / 2f).roundToInt().coerceIn(minimumLeft, maximumLeft)
        val top = (preferredCenterY - pixels / 2f).roundToInt().coerceIn(minimumTop, maximumTop)
        return IntRect(left, top, left + pixels, top + pixels)
    }
}
