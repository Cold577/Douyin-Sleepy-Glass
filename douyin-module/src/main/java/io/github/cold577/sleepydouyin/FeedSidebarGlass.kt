package io.github.cold577.sleepydouyin

import android.app.Activity
import android.graphics.Matrix
import android.graphics.Rect
import android.graphics.RectF
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import androidx.compose.ui.unit.IntRect
import kotlin.math.roundToInt

internal const val FEED_SIDEBAR_PANE = "feed-sidebar"

internal class FeedSidebarGlass(private val activity: Activity, ids: HostResourceIds) {
    private data class Target(val control: View, val glyph: View, val icon: SidebarIcon)

    private val roles = mapOf(ids.like to SidebarIcon.Like, ids.comment to SidebarIcon.Comment,
        ids.collect to SidebarIcon.Collect, ids.share to SidebarIcon.Share).filterKeys { it != 0 }
    private var controls: List<View> = emptyList()
    private var targets: List<Target> = emptyList()
    private var presented = true
    private var resumed = true
    private var owner: View? = null
    private val hidden = LinkedHashMap<View, Float>()
    private val activeGlyphs = HashSet<View>(4)
    private val containerMatrix = Matrix()
    private val inverse = Matrix()
    private val targetMatrix = Matrix()
    private val targetBox = RectF()
    private val visible = Rect()
    private val region = Rect()
    var pane: GlassPane? = null
        private set

    /** Use the tracked native IDs only, inside the selected feed item. */
    fun candidates(nodes: List<View>, screenWidth: Int): List<View> = nodes.filter { node ->
        node.id in roles && node.width in 1..(screenWidth / 3) && node.height > 0 &&
            node.getGlobalVisibleRect(visible) && visible.centerX() > screenWidth * .68f
    }

    fun update(item: View?, candidates: List<View>, settings: ModuleSettings.Appearance): Boolean {
        val previous = pane
        if (item == null || !settings.flag("sidebar_glass")) {
            close()
            return previous != null
        }
        val native = candidates.filter { it.isInside(item) }.distinctBy { it.id }.sortedBy { roles.getValue(it.id).ordinal }
        val selected = native.mapNotNull { control ->
            val icon = roles.getValue(control.id)
            if (!settings.flag(icon.option)) null
            else control.findGlyph(icon.nativeClass)?.let { Target(control, it, icon) }
        }
        val container = native.firstOrNull()?.let { first ->
            generateSequence(first.parent as? View) { it.parent as? View }
                .takeWhile { it.isInside(item) }
                .filterIsInstance<FrameLayout>()
                .firstOrNull { host -> host.height > 0 && native.all { it !== host && it.isInside(host) } }
        }
        if (container == null || selected.isEmpty()) {
            close()
            return previous != null
        }
        if (owner !== item || previous?.container !== container || controls != native) {
            close()
            val firstControlIndex = native.minOf { button ->
                val child = generateSequence(button) { it.parent as? View }.first { it.parent === container }
                container.indexOfChild(child)
            }
            controls = native
            owner = item
            pane = GlassPane(container, activity, FEED_SIDEBAR_PANE, insertIndex = firstControlIndex,
                separate = true, sampleOwner = item, initialLightweight = settings.flag("render_translucent_only"))
        }
        targets = selected
        pane?.setAppearance(settings)
        syncPlacement()
        return pane !== previous
    }

    /** Keep the silhouette in the native icon's coordinates during feed gestures. */
    fun syncPlacement() {
        val current = pane ?: return
        val container = current.container
        if (!presented || !resumed || !container.isShown || !container.isAttachedToWindow) {
            hidePane()
            return
        }
        containerMatrix.reset()
        container.transformMatrixToGlobal(containerMatrix)
        if (!containerMatrix.invert(inverse)) { hidePane(); return }
        region.setEmpty()
        activeGlyphs.clear()
        val buttons = ArrayList<SidebarIconBounds>(targets.size)
        val density = container.resources.displayMetrics.density
        for ((control, glyph, icon) in targets) {
            if (!glyph.isShown || glyph.width <= 0 || glyph.height <= 0 || !glyph.isInside(control) ||
                !control.isInside(container) || !glyph.getGlobalVisibleRect(visible) ||
                !glyph.canReplaceIn(control)) continue
            targetMatrix.reset()
            glyph.transformMatrixToGlobal(targetMatrix)
            targetMatrix.postConcat(inverse)
            val side = minOf(glyph.width, glyph.height) * icon.fill
            val insetX = (glyph.width - side) / 2f
            val insetY = (glyph.height - side) / 2f
            targetBox.set(insetX, insetY, insetX + side, insetY + side)
            targetMatrix.mapRect(targetBox)
            if (targetBox.width() < 12f * density || targetBox.height() < 12f * density) continue
            val bounds = IntRect(targetBox.left.roundToInt(), targetBox.top.roundToInt(),
                targetBox.right.roundToInt(), targetBox.bottom.roundToInt())
            buttons.add(SidebarIconBounds(icon, bounds))
            region.union(bounds.left, bounds.top, bounds.right, bounds.bottom)
            activeGlyphs.add(glyph)
        }
        if (buttons.isEmpty()) { hidePane(); return }
        current.placeSidebar(region, buttons)
        current.setPresentationVisible(true)
        // The overlay must be laid out before it can replace the native glyph. The host
        // keeps its actual hit target, state, count and accessibility label throughout.
        val ready = current.view.isShown && current.view.width > 0 && current.view.height > 0
        val iterator = hidden.iterator()
        while (iterator.hasNext()) {
            val (glyph, alpha) = iterator.next()
            if (glyph !in activeGlyphs || !ready) {
                if (glyph.transitionAlpha == 0f) glyph.transitionAlpha = alpha
                iterator.remove()
            }
        }
        if (ready) for (glyph in activeGlyphs) {
            if (glyph.transitionAlpha > 0f) {
                hidden[glyph] = glyph.transitionAlpha
                glyph.transitionAlpha = 0f
            }
        }
    }

    fun setPresentationVisible(visible: Boolean) {
        if (presented == visible) return
        presented = visible
        if (visible) syncPlacement() else hidePane()
    }

    fun suspendPane() {
        resumed = false
        hidePane()
        pane?.suspendPane()
    }

    fun resumePane() {
        resumed = true
        pane?.resumePane()
        syncPlacement()
    }

    fun close() {
        restoreGlyphs()
        pane?.close()
        pane = null
        owner = null
        controls = emptyList()
        targets = emptyList()
        activeGlyphs.clear()
    }

    private fun hidePane() {
        restoreGlyphs()
        pane?.setPresentationVisible(false)
    }

    private fun restoreGlyphs() {
        hidden.forEach { (glyph, alpha) -> if (glyph.transitionAlpha == 0f) glyph.transitionAlpha = alpha }
        hidden.clear()
    }

    private fun View.findGlyph(className: String, depth: Int = 0): View? {
        if (javaClass.simpleName == className) return this
        if (this is ViewGroup && depth < 4) for (index in 0 until childCount) {
            getChildAt(index).findGlyph(className, depth + 1)?.let { return it }
        }
        return null
    }

    private fun View.canReplaceIn(control: View): Boolean {
        var view = this
        while (true) {
            if (view.alpha < .99f || view.isSelected || view.isActivated ||
                (view.transitionAlpha < .99f && view !in hidden)) return false
            if (view === control) return true
            view = view.parent as? View ?: return false
        }
    }

    private fun View.isInside(ancestor: View) = generateSequence(this) { it.parent as? View }.any { it === ancestor }
}
