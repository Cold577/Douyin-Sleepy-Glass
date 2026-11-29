package io.github.cold577.sleepydouyin

import android.app.Activity
import android.content.res.ColorStateList
import android.graphics.Color
import android.graphics.Outline
import android.graphics.Rect
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.view.View
import android.view.ViewGroup
import android.view.ViewOutlineProvider
import android.widget.FrameLayout
import android.widget.TextView
import java.util.WeakHashMap

/** Static translucent capsule for the host's private-message notification banner. */
internal class FeedNotificationBanner(private val activity: Activity) {
    private var target: FrameLayout? = null
    private var originalBackground: Drawable? = null
    private var appliedBackground: Drawable? = null
    private var originalClip = false
    private var originalOutline: ViewOutlineProvider? = null
    private data class TextColors(val value: ColorStateList)
    private val originalColors = WeakHashMap<TextView, TextColors>()
    private val white = ColorStateList(arrayOf(intArrayOf()), intArrayOf(Color.WHITE))
    private val visibleBounds = Rect()
    var diagnosticSummary: String = "banner=not-found"
        private set

    fun update(nodes: List<View>, enabled: Boolean) {
        if (!enabled) {
            restore()
            diagnosticSummary = "banner=disabled"
            return
        }
        val resolved = resolveTarget(nodes)
        if (resolved == null) {
            restore()
            diagnosticSummary = "banner=not-found"
            return
        }
        if (target !== resolved) {
            restore()
            target = resolved
            originalBackground = resolved.background
            originalClip = resolved.clipToOutline
            originalOutline = resolved.outlineProvider
        }
        if (resolved.background !== appliedBackground) {
            val density = resolved.resources.displayMetrics.density
            val horizontal = 32f * density
            val vertical = 16f * density
            appliedBackground = GradientDrawable().apply {
                setColor(0x2EFFFFFF)
                cornerRadii = floatArrayOf(horizontal, vertical, horizontal, vertical,
                    horizontal, vertical, horizontal, vertical)
            }.also { resolved.background = it }
            resolved.clipToOutline = true
            resolved.outlineProvider = object : ViewOutlineProvider() {
                override fun getOutline(view: View, outline: Outline) {
                    outline.setRoundRect(0, 0, view.width, view.height,
                        minOf(32f * view.resources.displayMetrics.density, view.height / 2f))
                }
            }
        }
        for (node in nodes) {
            if (node !is TextView || !node.isInside(target) || !node.isShown) continue
            if (node.textColors === white) continue
            originalColors[node] = TextColors(node.textColors)
            node.setTextColor(white)
        }
        resolved.getGlobalVisibleRect(visibleBounds)
        diagnosticSummary = "banner=${resolved.javaClass.simpleName} bounds=${visibleBounds.toShortString()} translucent=true"
    }

    fun restoreIfHidden() {
        val panel = target ?: return
        if (!panel.isShown) restore()
    }

    fun close() {
        restore()
        diagnosticSummary = "banner=closed"
    }

    private fun restore() {
        originalColors.forEach { (view, colors) -> if (view.textColors === white) view.setTextColor(colors.value) }
        originalColors.clear()
        target?.let {
            if (it.background === appliedBackground) it.background = originalBackground
            it.clipToOutline = originalClip
            it.outlineProvider = originalOutline
        }
        target = null
        originalBackground = null
        appliedBackground = null
    }

    private fun resolveTarget(nodes: List<View>): FrameLayout? {
        val root = activity.window.decorView
        val rootBounds = Rect()
        if (!root.getGlobalVisibleRect(rootBounds) || rootBounds.isEmpty) return null
        val topMin = rootBounds.top
        val topMax = rootBounds.top + (rootBounds.height() * .45f).toInt()
        val density = root.resources.displayMetrics.density
        val minHeight = (56f * density).toInt()
        val maxHeight = (320f * density).toInt()
        fun containsReplyButton(view: View): Boolean = generateSequence(view as View?) { it.parent as? View }
            .take(3).any { node ->
                node is ViewGroup && (0 until node.childCount).any { index ->
                    val child = node.getChildAt(index)
                    child is TextView && child.text?.toString()?.trim()?.contains("回复") == true
                }
            }
        // Location hints are intentionally loose: builds rename the banner root, and the
        // only stable signals are the top placement and the reply action.
        val anchors = nodes.filter { node -> node.isShown && boundsOf(node).let { it.top in topMin..topMax && it.height() in minHeight..maxHeight } }
        for (anchor in anchors) {
            val text = (anchor as? TextView)?.text?.toString()
            val hint = (text != null && isBannerText(text)) ||
                generateSequence(anchor as View?) { it.parent as? View }.take(4).any { parent ->
                    parent is ViewGroup && (0 until parent.childCount).any { index ->
                        val child = parent.getChildAt(index)
                        (child as? TextView)?.text?.toString()?.let(::isBannerText) == true
                    }
                }
            if (!hint && !containsReplyButton(anchor)) continue
            var current = anchor.parent as? View
            for (depth in 0 until 8) {
                val view = current ?: break
                val bounds = boundsOf(view)
                if (view is FrameLayout && view.isShown &&
                    bounds.width() >= rootBounds.width() * .55f &&
                    bounds.height() in minHeight..maxHeight &&
                    bounds.top in topMin..topMax) return view
                current = view.parent as? View
            }
        }
        return null
    }

    private fun boundsOf(view: View): Rect = Rect().also { view.getGlobalVisibleRect(it) }

    private fun isBannerText(text: String?): Boolean = text?.let {
        it.contains("私信了你") || it.contains("私信") || it.contains("来自") && it.contains("回复")
    } == true

    private fun View.isInside(ancestor: View?) = generateSequence(this) { it.parent as? View }.any { it === ancestor }
}
