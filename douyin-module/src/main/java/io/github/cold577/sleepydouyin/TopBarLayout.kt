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
import kotlin.math.abs
import kotlin.math.exp
import kotlin.math.roundToInt

internal object TopChannelGeometry {
    const val SINGLE_DRAWER_DP = 32f
    const val CONTROL_GAP_DP = 6f

    fun singleChannelWidth(adjustment: Int): Float = (62f + adjustment).coerceIn(52f, 74f)

    fun widthDp(count: Int, drawer: Boolean, adjustment: Int): Float {
        if (count <= 0) return 0f
        if (count == 1) return singleChannelWidth(adjustment) + if (drawer) SINGLE_DRAWER_DP + CONTROL_GAP_DP else 0f
        val width = count * 42f + if (drawer) 48f else 0f
        return (width + adjustment).coerceAtLeast(minOf(96f, width))
    }
}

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
    private val presses = mapOf("top-menu" to HostDockPress(), "top-search" to HostDockPress())
    private val pressIcons = HashMap<String, View>()
    private val pressHosts = HashMap<String, View>()
    private var held: String? = null
    private var circleDp = 40f
    private var framePending = false
    private var frameTime = 0L
    private var toneCurrent = 1f
    private var toneTarget = 1f
    private var toneApplied = -1f
    private var toneRunning = false
    private var toneTime = 0L
    private val choreographer = Choreographer.getInstance()
    private val frame = object : Choreographer.FrameCallback {
        override fun doFrame(time: Long) {
            framePending = false
            val dt = if (frameTime == 0L) 0f else (time - frameTime) / 1_000_000_000f
            frameTime = time
            val scale = android.animation.ValueAnimator.getDurationScale()
            presses.forEach { (name, press) ->
                if (press.running) {
                    press.advance(dt, scale)
                    pressIcons[name]?.let { applyPressScale(name, it) }
                }
            }
            if (toneRunning) {
                if (toneTime == 0L) {
                    toneTime = time
                } else {
                    val toneDt = ((time - toneTime) / 1_000_000_000f).coerceIn(0f, .05f)
                    toneTime = time
                    toneCurrent += (toneTarget - toneCurrent) * (1f - exp(-toneDt / .2f))
                }
                if (abs(toneTarget - toneCurrent) < .004f) {
                    toneCurrent = toneTarget
                    toneRunning = false
                    toneTime = 0L
                }
                applyForegroundTone(toneCurrent)
            }
            if (presses.values.any { it.running } || toneRunning) requestFrame() else frameTime = 0L
        }
    }

    fun motion(name: String): HostDockPress? = presses[name]

    private fun requestFrame() {
        if (framePending) return
        framePending = true
        choreographer.postFrameCallback(frame)
    }

    private fun applyPressScale(name: String, icon: View) {
        val original = scales[icon] ?: return
        val growth = glasmioPlatterPressScale(circleDp, circleDp, presses[name]?.progress ?: 0f)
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
                held?.let { presses[it]?.press(circleDp); requestFrame() }
            }
            MotionEvent.ACTION_MOVE -> held?.let { name ->
                val host = pressHosts[name] ?: return@let
                val bounds = Rect()
                val slop = android.view.ViewConfiguration.get(host.context).scaledTouchSlop
                if (!host.getGlobalVisibleRect(bounds) || !Rect(bounds).apply { inset(-slop, -slop) }
                        .contains(event.rawX.toInt(), event.rawY.toInt())) cancelPress()
            }
            MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> cancelPress()
        }
    }

    fun cancelPress() { held?.let { presses[it]?.release(); requestFrame() }; held = null }
    var labels: Set<String> = emptySet()
        private set
    var channelsHost: ViewGroup? = null
        private set
    var diagnosticSummary: String = "not scanned"
        private set

    fun apply(title: ViewGroup, container: FrameLayout, settings: ModuleSettings.Appearance): Map<String, Rect>? {
        val hostIds = HostResources.ids(title.resources)
        fun descendants(root: View): List<View> = buildList {
            fun visit(node: View) {
                add(node)
                if (node is ViewGroup) for (index in 0 until node.childCount) visit(node.getChildAt(index))
            }
            visit(root)
        }
        fun within(view: View, ancestor: View): Boolean =
            generateSequence(view as View?) { it.parent as? View }.any { it === ancestor }
        val titleNodes = descendants(title)
        val navLabels = DouyinModule.NAV_LABELS
        val navItems = titleNodes.filter { node -> node.javaClass.simpleName == "HomeTopTabItemViewNew" &&
            generateSequence(node.parent as? View) { it.parent as? View }.takeWhile { it !== title }
                .all { it.visibility == View.VISIBLE || it.id == hostIds.topChannels } }
            .mapNotNull { item ->
                val label = descendants(item).filterIsInstance<TextView>()
                    .firstOrNull { it.id == hostIds.topLabel }
                    ?: descendants(item).filterIsInstance<TextView>().firstOrNull {
                        it.text.toString().trim() in navLabels
                    }
                label?.text?.toString()?.trim()?.takeIf { it in navLabels }?.let { item to it }
            }
        val mappedChannels = titleNodes.filterIsInstance<ViewGroup>().filter { it.id == hostIds.topChannels }
            .maxByOrNull { candidate -> navItems.count { (item, _) -> within(item, candidate) } }
            ?.takeIf { candidate -> navItems.any { (item, _) -> within(item, candidate) } }
        val inferredChannels = navItems.firstOrNull()?.first?.let { first ->
            generateSequence(first.parent as? View) { it.parent as? View }
                .takeWhile { it !== title }
                .filterIsInstance<ViewGroup>()
                .firstOrNull { candidate -> navItems.all { (item, _) -> within(item, candidate) } }
        }
        val channels = mappedChannels ?: inferredChannels
        diagnosticSummary = "channels=${channels?.let { resourceName(it) } ?: "-"} " +
            "mapped=${mappedChannels != null} tabViews=${navItems.size} labels=${navItems.map { it.second }.distinct().size}"
        if (channels == null || navItems.isEmpty() || container.width <= 0 || container.height <= 0) return null
        if (channelsHost?.isAttachedToWindow == true && channels !== channelsHost && navItems.size < 2) return null
        labels = navItems.filter { (item, _) -> within(item, channels) }.map { it.second }.toSet()
        fun hide(node: View, hidden: Boolean, mode: Int = View.INVISIBLE) {
            if (hidden) {
                visibility.putIfAbsent(node, node.visibility)
                if (node.visibility != mode) node.visibility = mode
            } else visibility.remove(node)?.let { if (node.visibility != it) node.visibility = it }
        }
        fun edgeHost(leftEdge: Boolean): ViewGroup? {
            val titleBounds = Rect()
            if (!title.getGlobalVisibleRect(titleBounds)) return null
            val candidates = titleNodes.filterIsInstance<ViewGroup>().mapNotNull { host ->
                if (host === title || host.width <= 0 || host.width > title.width * .22f) return@mapNotNull null
                val bounds = Rect()
                if (!host.getGlobalVisibleRect(bounds)) return@mapNotNull null
                val center = bounds.exactCenterX()
                val edgeDistance = if (leftEdge) center - titleBounds.left else titleBounds.right - center
                val edgeLimit = (titleBounds.width() * .18f).coerceAtLeast(1f)
                if (edgeDistance > edgeLimit) return@mapNotNull null
                val icons = descendants(host).filterIsInstance<ImageView>()
                if (icons.isEmpty()) return@mapNotNull null
                host to (bounds.width().toLong() * bounds.height())
            }
            return candidates.minByOrNull { it.second }?.first
        }
        fun iconIn(host: ViewGroup): View? = host.findViewById<View>(hostIds.topIcon)
            ?: descendants(host).firstOrNull { it is ImageView }
        fun side(id: Int, left: Boolean): Pair<ViewGroup, View>? {
            val mapped = title.findViewById<ViewGroup>(id)?.takeIf { it.width > 0 && (it.isShown || it in visibility) }
            val host = mapped?.takeIf { iconIn(it) != null } ?: edgeHost(left) ?: return null
            return host to (iconIn(host) ?: return null)
        }
        val sides = listOfNotNull(side(hostIds.topLeftHost, true)?.let { Triple("top-menu", it.first, it.second) },
            side(hostIds.topRightHost, false)?.let { Triple("top-search", it.first, it.second) })
        val inverse = Matrix()
        if (!ScreenGeometry.matrix(container).invert(inverse)) {
            diagnosticSummary += " invalidContainerMatrix=true"
            return null
        }
        channelsHost = channels
        fun boundsText(view: View): String = Rect().also { view.getGlobalVisibleRect(it) }.toShortString()
        diagnosticSummary += " sideHosts=${sides.joinToString { resourceName(it.second) }}" +
            " sideBounds=${sides.joinToString { boundsText(it.second) }} regionsReady=true"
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
        pressIcons.clear()
        pressHosts.clear()
        for ((name, host, icon) in sides) {
            val inward = if (name == "top-menu") 8f else -8f
            val original = translations.getOrPut(host) { host.translationX }
            val target = original + inward * density
            if (host.translationX != target) host.translationX = target
            scales.getOrPut(icon) { icon.scaleX to icon.scaleY }
            applyPressScale(name, icon)
            if (icon is ImageView) iconTints.getOrPut(icon) { IconTint(icon.colorFilter) }
            val enabled = settings.flag(if (name == "top-menu") "top_menu" else "top_search")
            hide(host, !enabled)
            pressIcons[name] = icon
            if (enabled) pressHosts[name] = host
        }
        fun local(node: View): RectF = RectF(0f, 0f, node.width.toFloat(), node.height.toFloat()).also {
            Matrix().apply { setConcat(inverse, ScreenGeometry.matrix(node)) }.mapRect(it)
        }
        val inset = (2 * density).roundToInt()
        val height = container.height
        val diameter = (height - inset * 2).coerceAtMost((40 * density).roundToInt()).coerceAtLeast(1)
        circleDp = diameter / density
        fun circle(node: View): Rect {
            val safe = (8 * density).roundToInt()
            val half = (diameter + 1) / 2
            val center = local(node).centerX().roundToInt().coerceIn(safe + half,
                (container.width - safe - half).coerceAtLeast(safe + half))
            // Keep native hosts and their touch bounds; reduce only the painted glass.
            val top = (height - diameter) / 2
            return Rect(center - diameter / 2, top, center + (diameter + 1) / 2, top + diameter)
        }
        val result = linkedMapOf<String, Rect>()
        for ((name, host, icon) in sides) {
            val region = circle(host)
            centerGlyph(icon, region, container, inverse)
            if (name in pressHosts) result[name] = region
        }
        if (channels.isShown && settings.topMode != "hidden") {
            val gap = (8 * density).roundToInt()
            val left = (result["top-menu"]?.right ?: gap) + gap
            val right = (result["top-search"]?.left ?: container.width - gap) - gap
            val visibleLabelCount = labels.count { it !in settings.hiddenLabels }
            val count = minOf(settings.number("top_count", 1, 4), visibleLabelCount)
            val drawerEnabled = settings.flag("top_drawer")
            val minimumWidth = (TopChannelGeometry.widthDp(count, drawerEnabled, -20) * density).roundToInt()
            if (count > 0 && right - left >= minimumWidth) {
                val width = (TopChannelGeometry.widthDp(count, drawerEnabled,
                    settings.number("top_width", -20, 20)) * density).roundToInt().coerceAtMost(right - left)
                val x = (left + right - width) / 2
                val y = (height - diameter) / 2 + (settings.number("top_offset", -15, 15) * density).roundToInt()
                result["top-channels"] = Rect(x, y, x + width, y + diameter)
            }
        }
        diagnosticSummary += " regions=${result.keys.joinToString(",")}"
        return result
    }

    private fun resourceName(view: View): String = runCatching {
        view.resources.getResourceEntryName(view.id)
    }.getOrDefault("-")

    /** Apply the channel theme to native side glyphs before the same frame is drawn. */
    fun updateForeground(dark: Boolean) {
        val tone = if (dark) 1f else 0f
        toneCurrent = tone
        toneTarget = tone
        toneRunning = false
        toneTime = 0L
        applyForegroundTone(tone)
    }

    /** Smoothly fades side glyphs between black and white ink; [tone] is 0 for light, 1 for dark. */
    fun animateForeground(tone: Float) {
        val target = tone.coerceIn(0f, 1f)
        if (target == toneTarget && (toneRunning || toneApplied == target)) return
        toneTarget = target
        if (target == toneCurrent) {
            toneRunning = false
            toneTime = 0L
            applyForegroundTone(toneCurrent)
            return
        }
        toneRunning = true
        requestFrame()
    }

    private fun applyForegroundTone(tone: Float) {
        if (tone == toneApplied) return
        toneApplied = tone
        val channel = (tone * 255f).roundToInt().coerceIn(0, 255)
        val color = Color.rgb(channel, channel, channel)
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
        channelsHost = null
        labels = emptySet()
        if (framePending) choreographer.removeFrameCallback(frame)
        framePending = false; frameTime = 0L; held = null
        toneRunning = false; toneTime = 0L; toneApplied = -1f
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
