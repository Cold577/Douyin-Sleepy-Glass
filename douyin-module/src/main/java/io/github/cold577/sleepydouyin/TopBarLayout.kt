package io.github.cold577.sleepydouyin

import android.graphics.Rect
import android.graphics.RectF
import android.graphics.Matrix
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import android.widget.FrameLayout
import java.util.WeakHashMap
import kotlin.math.roundToInt

/** 41.0.0: measured native corner icons and channel scroll host, with native hit targets. */
internal class TopBarLayout {
    private val visibility = WeakHashMap<View, Int>()
    private val translations = WeakHashMap<View, Float>()
    private val sideMargins = WeakHashMap<View, Pair<Int, Int>>()
    private val widths = WeakHashMap<View, Int>()
    var labels: Set<String> = emptySet()
        private set

    fun apply(title: ViewGroup, container: FrameLayout, settings: ModuleSettings.Appearance): Map<String, Rect> {
        val channels = title.findViewById<View>(2131382361) ?: return emptyMap()
        val items = ArrayList<Pair<View, String>>()
        fun visit(node: View) {
            if (node.javaClass.simpleName == "HomeTopTabItemViewNew") {
                val label = node.findViewById<TextView>(2131414234)?.text?.toString()?.trim().orEmpty()
                if (label.isNotEmpty()) items.add(node to label)
                return
            }
            if (node is ViewGroup) for (i in 0 until node.childCount) visit(node.getChildAt(i))
        }
        visit(channels)
        labels = items.map { it.second }.toSet()
        fun setHidden(node: View, hidden: Boolean, mode: Int) {
            if (hidden) {
                visibility.putIfAbsent(node, node.visibility)
                if (node.visibility != mode) node.visibility = mode
            } else visibility.remove(node)?.let { node.visibility = it }
        }
        for ((item, label) in items) setHidden(item, label in settings.hiddenLabels, View.GONE)
        val hideChannels = settings.hideChannels || items.isNotEmpty() &&
            items.all { it.second in settings.hiddenLabels || it.first.visibility != View.VISIBLE }
        setHidden(channels, hideChannels, View.INVISIBLE)
        val expander = title.findViewById<View>(2131416236)
        expander?.let { setHidden(it, hideChannels, View.INVISIBLE) }
        if (expander?.isShown != true) expander?.let { node -> translations.remove(node)?.let { node.translationX = it } }
        // Keep the host's selected page. An underline for a hidden selection has no target.
        val hiddenSelection = items.any { (item, label) ->
            label in settings.hiddenLabels && (item.isSelected || item.isActivated ||
                item.findViewById<TextView>(2131414234)?.let { it.isSelected || it.isActivated } == true)
        }
        title.findViewById<View>(2131416399)?.let { setHidden(it, hideChannels || hiddenSelection, View.INVISIBLE) }
        val leftHost = title.findViewById<ViewGroup>(2131410002) ?: return emptyMap()
        val rightHost = title.findViewById<ViewGroup>(2131410050) ?: return emptyMap()
        val left = leftHost.findViewById<View>(2131409944) ?: return emptyMap()
        val right = rightHost.findViewById<View>(2131409944) ?: return emptyMap()
        val inverseHost = Matrix()
        if (!ScreenGeometry.matrix(container).invert(inverseHost)) return emptyMap()
        fun local(node: View): RectF = RectF(0f, 0f, node.width.toFloat(), node.height.toFloat()).also {
            val matrix = Matrix().apply { setConcat(inverseHost, ScreenGeometry.matrix(node)) }
            matrix.mapRect(it)
        }
        val density = title.resources.displayMetrics.density
        val inset = (2 * density).roundToInt()
        val gap = (8 * density).roundToInt()
        // Translate native hit targets and glass together, once from their saved
        // translations. Do not derive a new offset from an already moved icon.
        for ((host, inward) in listOf(leftHost to 6f, rightHost to -6f)) {
            val original = translations.getOrPut(host) { host.translationX }
            val target = original + inward * density
            if (host.translationX != target) host.translationX = target
        }
        val height = container.height
        fun circle(icon: View): Rect {
            val diameter = height - inset * 2
            val center = local(icon).centerX().roundToInt()
            return Rect(center - diameter / 2, inset, center + (diameter + 1) / 2, height - inset)
        }
        val menu = circle(left)
        val search = circle(right)
        val regions = linkedMapOf("top-menu" to menu)
        if (!hideChannels) {
            val availableLeft = menu.right + gap
            val availableRight = search.left - gap
            val padding = (8 * density).roundToInt()
            // Resize the actual native scroll viewport, preserving its own scroll
            // range and click handling. Merely shrinking glass leaves labels outside.
            fun margins(node: View, leftMargin: Int? = null, rightMargin: Int? = null) {
                val params = node.layoutParams as? ViewGroup.MarginLayoutParams ?: return
                sideMargins.putIfAbsent(node, params.leftMargin to params.rightMargin)
                val l = leftMargin ?: params.leftMargin
                val r = rightMargin ?: params.rightMargin
                if (params.leftMargin != l || params.rightMargin != r) {
                    params.leftMargin = l; params.rightMargin = r
                    node.layoutParams = params
                }
            }
            margins(channels, leftMargin = availableLeft + padding)
            expander?.let { margins(it, rightMargin = container.width - availableRight + padding) }
            val arrowWidth = expander?.takeIf { it.isShown && it.alpha > 0f }?.width ?: 0
            val viewportWidth = (availableRight - availableLeft - padding * 2 - arrowWidth).coerceAtLeast(1)
            val naturalWidth = (channels as? ViewGroup)?.let { if (it.childCount > 0) it.getChildAt(0).width else 0 } ?: 0
            val width = if (naturalWidth > 0) minOf(naturalWidth, viewportWidth) else viewportWidth
            val params = channels.layoutParams
            widths.putIfAbsent(channels, params.width)
            if (params.width != width) { params.width = width; channels.layoutParams = params }
            val naturalLeft = local(channels).left - channels.translationX
            val availableWidth = availableRight - availableLeft
            val arrow = expander?.takeIf { it.isShown && it.alpha > 0f }
            val groupWidth = channels.width + if (arrow != null) arrow.width + gap else 0
            // GONE correctly reduces the native scroll width; use that measured width.
            // A single remaining label must not keep the original full-width glass.
            if (groupWidth + padding * 2 < availableWidth) {
                translations.putIfAbsent(channels, channels.translationX)
                val targetLeft = (availableLeft + availableRight - groupWidth) / 2f
                channels.translationX = targetLeft - naturalLeft
                arrow?.let {
                    translations.putIfAbsent(it, it.translationX)
                    val naturalArrowLeft = local(it).left - it.translationX
                    it.translationX = targetLeft + channels.width + gap - naturalArrowLeft
                }
                val paneLeft = (targetLeft - padding).roundToInt().coerceAtLeast(availableLeft)
                val paneRight = (targetLeft + groupWidth + padding).roundToInt().coerceAtMost(availableRight)
                regions["top-channels"] = Rect(paneLeft, inset, paneRight, height - inset)
            } else {
                translations.remove(channels)?.let { channels.translationX = it }
                arrow?.let { node -> translations.remove(node)?.let { node.translationX = it } }
                regions["top-channels"] = Rect(availableLeft, inset, availableRight, height - inset)
            }
        } else {
            translations.remove(channels)?.let { channels.translationX = it }
            expander?.let { node -> translations.remove(node)?.let { node.translationX = it } }
        }
        regions["top-search"] = search
        return regions
    }

    fun restore() {
        for ((view, original) in visibility) if (view.visibility == View.INVISIBLE || view.visibility == View.GONE) view.visibility = original
        visibility.clear()
        for ((view, original) in translations) view.translationX = original
        translations.clear()
        for ((view, original) in sideMargins) {
            val params = view.layoutParams as? ViewGroup.MarginLayoutParams ?: continue
            params.leftMargin = original.first; params.rightMargin = original.second
            view.layoutParams = params
        }
        sideMargins.clear()
        for ((view, width) in widths) {
            val params = view.layoutParams
            params.width = width; view.layoutParams = params
        }
        widths.clear()
    }
}
