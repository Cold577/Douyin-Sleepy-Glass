package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.ColorFilter
import android.graphics.Matrix
import android.graphics.PorterDuff
import android.graphics.PorterDuffColorFilter
import android.graphics.Rect
import android.graphics.RectF
import android.graphics.drawable.Drawable
import android.view.View
import android.view.ViewGroup
import android.view.Choreographer
import android.view.MotionEvent
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.TextView
import java.util.WeakHashMap
import kotlin.math.roundToInt
import androidx.compose.ui.geometry.Offset
import com.lingion.sleepy.ui.component.liquidglass.GlassPressMotion

/** Own presentation only; native channel navigation stays alive. */
internal class TopBarLayout {
    private val visibility = WeakHashMap<View, Int>()
    private val translations = WeakHashMap<View, Float>()
    private val scales = WeakHashMap<View, Pair<Float, Float>>()
    private val glyphTranslations = WeakHashMap<View, Pair<Float, Float>>()
    private data class IconTint(val original: ColorFilter?, var applied: ColorFilter? = null, var color: Int? = null)
    private data class GlyphCenter(val drawable: Drawable, val bounds: Rect, val x: Float, val y: Float)
    private val iconTints = WeakHashMap<ImageView, IconTint>()
    private val glyphCenters = WeakHashMap<ImageView, GlyphCenter>()
    private val clips = WeakHashMap<ViewGroup, Pair<Boolean, Boolean>>()
    private val presses = mapOf("top-menu" to GlassPressMotion(), "top-search" to GlassPressMotion())
    private val pressIcons = HashMap<String, View>()
    private val pressHosts = HashMap<String, View>()
    private var held: String? = null
    private var pressX = 0f
    private var pressY = 0f
    private var framePending = false
    private var frameTime = 0L
    private val choreographer = Choreographer.getInstance()
    private val frame = object : Choreographer.FrameCallback {
        override fun doFrame(time: Long) {
            framePending = false
            val dt = if (frameTime == 0L) 1.0 / 120 else ((time - frameTime) / 1_000_000_000.0).coerceIn(0.0, .032)
            frameTime = time
            val scale = android.animation.ValueAnimator.getDurationScale()
            presses.values.forEach { if (scale <= 0f) it.finish() else it.tick(dt / scale) }
            pressIcons.forEach { (name, icon) -> applyPressScale(name, icon) }
            if (presses.values.any { it.isRunning }) requestFrame() else frameTime = 0L
        }
    }

    fun motion(name: String): GlassPressMotion? = presses[name]

    private fun requestFrame() {
        if (framePending) return
        framePending = true
        choreographer.postFrameCallback(frame)
    }

    private fun applyPressScale(name: String, icon: View) {
        val original = scales[icon] ?: return
        val growth = 1f + (presses[name]?.lift?.value ?: 0f) * .075f
        icon.scaleX = original.first * .72f * growth
        icon.scaleY = original.second * .72f * growth
    }

    /** Observe Activity dispatch only; the native button keeps clicks, slop and accessibility. */
    fun touch(event: MotionEvent) {
        when (event.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                cancelPress()
                held = pressHosts.entries.lastOrNull { (_, host) ->
                    host.isShown && host.isEnabled && Rect().let { host.getGlobalVisibleRect(it) && it.contains(event.rawX.toInt(), event.rawY.toInt()) }
                }?.key
                held?.let { presses[it]?.press(); pressX = event.rawX; pressY = event.rawY; requestFrame() }
            }
            MotionEvent.ACTION_MOVE -> held?.let { name ->
                val host = pressHosts[name] ?: return@let
                val bounds = Rect()
                val slop = android.view.ViewConfiguration.get(host.context).scaledTouchSlop
                if (!host.getGlobalVisibleRect(bounds) || !Rect(bounds).apply { inset(-slop, -slop) }
                        .contains(event.rawX.toInt(), event.rawY.toInt())) cancelPress()
                else { presses[name]?.drag(Offset(event.rawX - pressX, event.rawY - pressY), minOf(bounds.width(), bounds.height()).toFloat()); requestFrame() }
            }
            MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> cancelPress()
        }
    }

    fun cancelPress() { held?.let { presses[it]?.release(); requestFrame() }; held = null }
    var labels: Set<String> = emptySet()
        private set

    fun apply(title: ViewGroup, container: FrameLayout, settings: ModuleSettings.Appearance): Map<String, Rect> {
        val hostIds = HostResources.ids(title.resources)
        val channels = title.findViewById<View>(hostIds.topChannels) ?: return emptyMap()
        val items = ArrayList<Pair<View, String>>()
        fun visit(node: View) {
            if (node.javaClass.simpleName == "HomeTopTabItemViewNew") {
                val label = node.findViewById<TextView>(hostIds.topLabel)?.text?.toString()?.trim().orEmpty()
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
        title.findViewById<View>(hostIds.topDecoration)?.let { hide(it, true) }
        title.findViewById<View>(hostIds.topIndicator)?.let { hide(it, true) }
        val leftHost = title.findViewById<ViewGroup>(hostIds.topLeftHost) ?: return emptyMap()
        val rightHost = title.findViewById<ViewGroup>(hostIds.topRightHost) ?: return emptyMap()
        val left = leftHost.findViewById<View>(hostIds.topIcon) ?: return emptyMap()
        val right = rightHost.findViewById<View>(hostIds.topIcon) ?: return emptyMap()
        // Only the title branch may overflow. No feed/player/window layout rules change.
        var branch: ViewGroup? = container
        while (branch != null) {
            val node = branch
            clips.getOrPut(node) { node.clipChildren to node.clipToPadding }
            node.clipChildren = false; node.clipToPadding = false
            if (node === title) break
            branch = node.parent as? ViewGroup
        }
        val density = title.resources.displayMetrics.density
        for ((host, inward) in listOf(leftHost to 8f, rightHost to -8f)) {
            val original = translations.getOrPut(host) { host.translationX }
            val target = original + inward * density
            if (host.translationX != target) host.translationX = target
        }
        // Glyph size changes independently of its parent's touch target.
        for (icon in listOf(left, right)) {
            scales.getOrPut(icon) { icon.scaleX to icon.scaleY }
            val name = if (icon === left) "top-menu" else "top-search"
            applyPressScale(name, icon)
            if (icon is ImageView) iconTints.getOrPut(icon) { IconTint(icon.colorFilter) }
        }
        hide(leftHost, !settings.flag("top_menu")); hide(rightHost, !settings.flag("top_search"))
        pressIcons["top-menu"] = left; pressIcons["top-search"] = right
        pressHosts.clear()
        if (settings.flag("top_menu")) pressHosts["top-menu"] = leftHost
        if (settings.flag("top_search")) pressHosts["top-search"] = rightHost
        val inverse = Matrix()
        if (!ScreenGeometry.matrix(container).invert(inverse)) return emptyMap()
        fun local(node: View): RectF = RectF(0f, 0f, node.width.toFloat(), node.height.toFloat()).also {
            Matrix().apply { setConcat(inverse, ScreenGeometry.matrix(node)) }.mapRect(it)
        }
        val inset = (2 * density).roundToInt()
        val height = container.height
        val diameter = (height - inset * 2).coerceAtMost((40 * density).roundToInt()).coerceAtLeast(1)
        val hasMenu = settings.flag("top_menu")
        val hasSearch = settings.flag("top_search")
        val hasChannels = settings.topMode != "hidden"
        fun circle(node: View): Rect {
            val safe = (8 * density).roundToInt()
            val half = (diameter + 1) / 2
            val center = local(node).centerX().roundToInt().coerceIn(safe + half,
                (container.width - safe - half).coerceAtLeast(safe + half))
            // Keep native hosts and their touch bounds; reduce only the painted glass.
            val top = (height - diameter) / 2
            return Rect(center - diameter / 2, top, center + (diameter + 1) / 2, top + diameter)
        }
        val menu = circle(leftHost); val search = circle(rightHost)
        centerGlyph(left, menu, container, inverse)
        centerGlyph(right, search, container, inverse)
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
            val drawerWidth = if (settings.flag("top_drawer")) 48 else 0
            val width = ((drawerWidth + count * 42) * density +
                settings.number("top_width", -20, 20) * density).coerceIn(96 * density, maximumWidth)
            val body = minOf((height - inset * 2).toFloat(), 40 * density)
            val y = height / 2f + settings.number("top_offset", -15, 15) * density
            val x = (availableLeft + availableRight) / 2f
            result["top-channels"] = Rect((x - width / 2).roundToInt(), (y - body / 2).roundToInt(),
                (x + width / 2).roundToInt(), (y + body / 2).roundToInt())
        }
        return result
    }

    /** Apply the channel theme to native side glyphs before the same frame is drawn. */
    fun updateForeground(dark: Boolean) {
        val color = if (dark) Color.WHITE else Color.BLACK
        iconTints.forEach { (icon, tint) ->
            if (tint.color != color) {
                tint.color = color
                tint.applied = PorterDuffColorFilter(color, PorterDuff.Mode.SRC_IN)
            }
            if (icon.colorFilter !== tint.applied) icon.colorFilter = tint.applied
        }
    }

    private fun centerGlyph(icon: View, circle: Rect, container: FrameLayout, inverse: Matrix) {
        if (icon.width <= 0 || icon.height <= 0) return
        val point = if (icon is ImageView) drawableCenter(icon) else floatArrayOf(icon.width / 2f, icon.height / 2f)
        Matrix().apply { setConcat(inverse, ScreenGeometry.matrix(icon)) }.mapPoints(point)
        val delta = floatArrayOf(circle.exactCenterX() - point[0], circle.exactCenterY() - point[1])
        val parent = icon.parent as? View ?: return
        val parentInverse = Matrix()
        if (!ScreenGeometry.matrix(parent).invert(parentInverse)) return
        Matrix().apply { setConcat(parentInverse, ScreenGeometry.matrix(container)) }.mapVectors(delta)
        glyphTranslations.getOrPut(icon) { icon.translationX to icon.translationY }
        if (kotlin.math.abs(delta[0]) > .05f) icon.translationX += delta[0]
        if (kotlin.math.abs(delta[1]) > .05f) icon.translationY += delta[1]
    }

    /** Measure visible ink once per drawable/bounds, then honor ImageView's own matrix and padding. */
    private fun drawableCenter(icon: ImageView): FloatArray {
        val drawable = icon.drawable ?: return floatArrayOf(icon.width / 2f, icon.height / 2f)
        val bounds = drawable.copyBounds()
        if (bounds.isEmpty) return floatArrayOf(icon.width / 2f, icon.height / 2f)
        val cached = glyphCenters[icon]
        val center = if (cached?.drawable === drawable && cached.bounds == bounds) cached else {
            val bitmap = Bitmap.createBitmap(64, 64, Bitmap.Config.ARGB_8888)
            val probe = drawable.constantState?.newDrawable(icon.resources)?.mutate()?.apply {
                this.bounds = bounds
                state = drawable.state
                level = drawable.level
            } ?: drawable
            var weight = 0.0; var x = 0.0; var y = 0.0
            try {
                val canvas = Canvas(bitmap)
                canvas.scale(64f / bounds.width(), 64f / bounds.height())
                canvas.translate(-bounds.left.toFloat(), -bounds.top.toFloat())
                probe.draw(canvas)
                val pixels = IntArray(64 * 64)
                bitmap.getPixels(pixels, 0, 64, 0, 0, 64, 64)
                pixels.forEachIndexed { i, pixel ->
                    val alpha = Color.alpha(pixel).toDouble()
                    weight += alpha; x += (i % 64 + .5) * alpha; y += (i / 64 + .5) * alpha
                }
            } finally { bitmap.recycle() }
            GlyphCenter(drawable, bounds,
                if (weight > 0) bounds.left + (x / weight / 64 * bounds.width()).toFloat() else bounds.exactCenterX(),
                if (weight > 0) bounds.top + (y / weight / 64 * bounds.height()).toFloat() else bounds.exactCenterY()
            ).also { glyphCenters[icon] = it }
        }
        return floatArrayOf(center.x, center.y).also {
            icon.imageMatrix.mapPoints(it)
            it[0] += icon.paddingLeft; it[1] += icon.paddingTop
        }
    }

    fun restore() {
        if (framePending) choreographer.removeFrameCallback(frame)
        framePending = false; frameTime = 0L; held = null
        presses.values.forEach { it.reset() }
        pressIcons.clear(); pressHosts.clear()
        clips.forEach { (view, flags) -> view.clipChildren = flags.first; view.clipToPadding = flags.second }; clips.clear()
        visibility.forEach { (view, value) -> view.visibility = value }; visibility.clear()
        translations.forEach { (view, value) -> view.translationX = value }; translations.clear()
        scales.forEach { (view, value) -> view.scaleX = value.first; view.scaleY = value.second }; scales.clear()
        glyphTranslations.forEach { (view, value) -> view.translationX = value.first; view.translationY = value.second }; glyphTranslations.clear()
        iconTints.forEach { (icon, tint) -> icon.colorFilter = tint.original }; iconTints.clear()
        glyphCenters.clear()
    }
}
