package io.github.cold577.sleepydouyin

import android.graphics.RectF
import android.view.View
import android.view.ViewGroup
import android.view.WindowInsets
import android.widget.ImageView
import android.widget.TextView
import kotlin.math.abs

internal class FeedShootSamePlacement(private val root: View, private val foregroundId: Int) {
    private data class Placement(val control: View, val nativeX: Float, val appliedX: Float)
    private var placement: Placement? = null

    fun update(nodes: List<View>) {
        val control = if (foregroundId == 0) null else nodes.asSequence().filterIsInstance<TextView>()
            .filter { it.text?.toString()?.trim() == "拍同款" }
            .mapNotNull(::findControl).distinct().singleOrNull()
        if (placement?.control !== control) restore()
        if (control == null) return

        val parent = control.parent as? View ?: return restore()
        val geometry = ScreenGeometry.Frame(root)
        val axis = floatArrayOf(1f, 0f)
        geometry.matrix(parent).mapVectors(axis)
        if (!axis[0].isFinite() || axis[0] <= 0f || abs(axis[1]) > .001f) return restore()
        val bounds = RectF(0f, 0f, control.width.toFloat(), control.height.toFloat())
        if (!geometry.matrix(control).mapRect(bounds)) return restore()

        val insets = root.rootWindowInsets?.getInsetsIgnoringVisibility(
            WindowInsets.Type.displayCutout() or WindowInsets.Type.systemBars(),
        )
        val safe = RectF(0f, 0f, root.width.toFloat(), root.height.toFloat())
        if (!geometry.matrix(root).mapRect(safe)) return restore()
        safe.left += insets?.left ?: 0
        safe.right -= insets?.right ?: 0
        var ancestor: View? = parent
        while (ancestor != null && ancestor !== root) {
            val group = ancestor as? ViewGroup
            val clipsPadding = group?.clipToPadding == true
            val clip = RectF(
                if (clipsPadding) ancestor.paddingLeft.toFloat() else 0f, 0f,
                (ancestor.width - if (clipsPadding) ancestor.paddingRight else 0).toFloat(),
                ancestor.height.toFloat(),
            )
            ancestor.clipBounds?.let { if (!clip.intersect(RectF(it))) return restore() }
            if (!geometry.matrix(ancestor).mapRect(clip)) return restore()
            safe.left = maxOf(safe.left, clip.left)
            safe.right = minOf(safe.right, clip.right)
            ancestor = ancestor.parent as? View
        }
        if (ancestor !== root) return restore()

        val nativeX = placement?.takeIf { control.translationX == it.appliedX }?.nativeX ?: control.translationX
        val appliedScreenOffset = (control.translationX - nativeX) * axis[0]
        val inset = 8f * root.resources.displayMetrics.density
        val shift = shootSameHorizontalOffset(bounds.left - appliedScreenOffset, bounds.right - appliedScreenOffset,
            safe.left, safe.right, inset)
        if (shift == 0f) return restore()
        val translated = nativeX + shift / axis[0]
        placement = Placement(control, nativeX, translated)
        if (control.translationX != translated) control.translationX = translated
    }

    private fun findControl(label: TextView): View? {
        val ancestors = generateSequence(label.parent as? View) { it.parent as? View }.take(12).toList()
        val foreground = ancestors.indexOfFirst { it.id == foregroundId }
        if (foreground < 0) return null
        val density = root.resources.displayMetrics.density
        val controls = ancestors.take(foreground).takeWhile {
            it.width in 1..minOf(root.width / 2, (192f * density).toInt()) && it.height in 1..(96f * density).toInt()
        }
        return controls.firstOrNull { it.isClickable && it.isEnabled }
            ?: label.takeIf { it.isClickable && it.isEnabled && it.width in 1..root.width / 2 }
            ?: controls.filterIsInstance<ViewGroup>().firstOrNull { group ->
                (0 until group.childCount).any { group.getChildAt(it) is ImageView }
            }
    }

    fun restore() {
        val active = placement ?: return
        placement = null
        if (active.control.translationX == active.appliedX) active.control.translationX = active.nativeX
    }
}

internal fun shootSameHorizontalOffset(left: Float, right: Float, safeLeft: Float, safeRight: Float, inset: Float): Float {
    if (!left.isFinite() || !right.isFinite() || !safeLeft.isFinite() || !safeRight.isFinite()) return 0f
    val width = right - left
    val room = safeRight - safeLeft
    if (width <= 0f || width > room || left >= safeLeft - .5f && right <= safeRight + .5f) return 0f
    val padding = inset.coerceIn(0f, (room - width) / 2f)
    val start = safeLeft + padding
    val end = maxOf(start, safeRight - padding - width)
    return left.coerceIn(start, end) - left
}
