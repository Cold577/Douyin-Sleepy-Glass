package io.github.cold577.sleepydouyin

import android.graphics.Matrix
import android.graphics.Rect
import android.graphics.RectF
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.TextView
import java.util.WeakHashMap
import kotlin.math.roundToInt

/** Own presentation only; native channel navigation stays alive. */
internal class TopBarLayout {
    private val visibility = WeakHashMap<View, Int>()
    private val translations = WeakHashMap<View, Float>()
    private val scales = WeakHashMap<View, Pair<Float, Float>>()
    var labels: Set<String> = emptySet()
        private set

    fun apply(title: ViewGroup, container: FrameLayout, settings: ModuleSettings.Appearance): Map<String, Rect> {
        val channels = title.findViewById<View>(2131382361) ?: return emptyMap()
        val items = ArrayList<Pair<View, String>>()
        fun visit(node: View) {
            if (node.javaClass.simpleName == "HomeTopTabItemViewNew") {
                val label = node.findViewById<TextView>(2131414234)?.text?.toString()?.trim().orEmpty()
                if (label.isNotEmpty()) items.add(node to label)
            } else if (node is ViewGroup) for (i in 0 until node.childCount) visit(node.getChildAt(i))
        }
        visit(channels)
        labels = items.map { it.second }.toSet()
        fun hide(node: View, hidden: Boolean, mode: Int = View.INVISIBLE) {
            if (hidden) {
                visibility.putIfAbsent(node, node.visibility)
                if (node.visibility != mode) node.visibility = mode
            } else visibility.remove(node)?.let { if (node.visibility != it) node.visibility = it }
        }
        items.forEach { (view, label) -> hide(view, label in settings.hiddenLabels, View.GONE) }
        hide(channels, settings.topMode == "hidden")
        title.findViewById<View>(2131416236)?.let { hide(it, true) }
        title.findViewById<View>(2131416399)?.let { hide(it, true) }
        val leftHost = title.findViewById<ViewGroup>(2131410002) ?: return emptyMap()
        val rightHost = title.findViewById<ViewGroup>(2131410050) ?: return emptyMap()
        val left = leftHost.findViewById<View>(2131409944) ?: return emptyMap()
        val right = rightHost.findViewById<View>(2131409944) ?: return emptyMap()
        val density = title.resources.displayMetrics.density
        for ((host, inward) in listOf(leftHost to 8f, rightHost to -8f)) {
            val original = translations.getOrPut(host) { host.translationX }
            val target = original + inward * density
            if (host.translationX != target) host.translationX = target
        }
        // Glyph size changes independently of its parent's touch target.
        for (icon in listOf(left, right)) {
            val original = scales.getOrPut(icon) { icon.scaleX to icon.scaleY }
            icon.scaleX = original.first * .72f; icon.scaleY = original.second * .72f
        }
        hide(leftHost, !settings.flag("top_menu")); hide(rightHost, !settings.flag("top_search"))
        val inverse = Matrix()
        if (!ScreenGeometry.matrix(container).invert(inverse)) return emptyMap()
        fun local(node: View): RectF = RectF(0f, 0f, node.width.toFloat(), node.height.toFloat()).also {
            Matrix().apply { setConcat(inverse, ScreenGeometry.matrix(node)) }.mapRect(it)
        }
        val inset = (2 * density).roundToInt()
        val height = container.height
        val diameter = height - inset * 2
        val hasMenu = settings.flag("top_menu")
        val hasSearch = settings.flag("top_search")
        val hasChannels = settings.topMode != "hidden"
        fun circle(node: View): Rect {
            val center = local(node).centerX().roundToInt()
            // Keep native hosts and their touch bounds; reduce only the painted glass.
            val top = (height - diameter) / 2
            return Rect(center - diameter / 2, top, center + (diameter + 1) / 2, top + diameter)
        }
        val menu = circle(leftHost); val search = circle(rightHost)
        val result = linkedMapOf<String, Rect>()
        if (hasMenu) result["top-menu"] = menu
        if (hasSearch) result["top-search"] = search
        if (hasChannels) {
            val availableLeft = if (hasMenu) menu.right + 8 * density else 12 * density
            val availableRight = if (hasSearch) search.left - 8 * density else container.width - 12 * density
            val maximumWidth = (availableRight - availableLeft).coerceAtLeast(96 * density)
            val count = minOf(settings.number("top_count", 1, 4),
                items.count { it.second !in settings.hiddenLabels }.coerceAtLeast(1))
            // Keep the circle and capsule shapes, joined at their optical edges.
            // Hidden choices must not reserve empty space in the visible group.
            val width = ((48 + count * 42) * density +
                settings.number("top_width", -20, 20) * density).coerceIn(96 * density, maximumWidth)
            val body = minOf((height - inset * 2).toFloat(), 40 * density)
            val y = height / 2f + settings.number("top_offset", -15, 15) * density
            val x = (availableLeft + availableRight) / 2f
            result["top-channels"] = Rect((x - width / 2).roundToInt(), (y - body / 2).roundToInt(),
                (x + width / 2).roundToInt(), (y + body / 2).roundToInt())
        }
        return result
    }

    fun restore() {
        visibility.forEach { (view, value) -> view.visibility = value }; visibility.clear()
        translations.forEach { (view, value) -> view.translationX = value }; translations.clear()
        scales.forEach { (view, value) -> view.scaleX = value.first; view.scaleY = value.second }; scales.clear()
    }
}
