package io.github.cold577.sleepydouyin

import android.app.Activity
import android.content.res.ColorStateList
import android.graphics.Color
import android.graphics.Outline
import android.graphics.Rect
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.view.View
import android.view.ViewGroup
import android.view.ViewOutlineProvider
import android.widget.TextView
import java.util.WeakHashMap

/**
 * In-process styling for Douyin's private-message banner.
 *
 * DYLT identifies this surface by the `ImPushNotificationWidget` class name and
 * removes the native card/shadow backgrounds before drawing its own card. This
 * module keeps the host view and its click targets, replaces only the visible
 * background layer, and restores every changed drawable when the banner closes.
 */
internal class FeedNotificationBanner(private val activity: Activity) {
    private data class Target(val root: View, val face: View?, val reply: View?)
    private data class SavedBackground(val original: Drawable?, val applied: Drawable?)
    private data class SavedColor(val original: ColorStateList)

    private var target: Target? = null
    private var originalClip = false
    private var originalOutline: ViewOutlineProvider? = null
    private var appliedCard: GradientDrawable? = null
    private var appliedCardDark = false
    private var appliedCardRadius = -1f
    private var appliedReply: GradientDrawable? = null
    private var appliedReplyDark = false
    private var appliedReplyRadius = -1f
    private val backgrounds = WeakHashMap<View, SavedBackground>()
    private val textColors = WeakHashMap<TextView, SavedColor>()
    private val visibleBounds = Rect()
    private val whiteText = ColorStateList.valueOf(Color.WHITE)
    private val darkText = ColorStateList.valueOf(0xF3000000.toInt())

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
        if (target?.root !== resolved.root || target?.face !== resolved.face || target?.reply !== resolved.reply) {
            restore()
            target = resolved
        }
        val root = resolved.root
        val density = root.resources.displayMetrics.density
        val original = root.background
        val nativeDark = when (original) {
            is ColorDrawable -> Color.alpha(original.color) > 128 && Color.luminance(original.color) < .5f
            is GradientDrawable -> original.color?.defaultColor?.let { Color.alpha(it) > 128 && Color.luminance(it) < .5f } == true
            else -> false
        }
        val dark = nativeDark || root.resources.configuration.uiMode and
            android.content.res.Configuration.UI_MODE_NIGHT_MASK == android.content.res.Configuration.UI_MODE_NIGHT_YES
        val fill = if (dark) 0xCC1C1C1E.toInt() else 0xE6F7F7F8.toInt()
        val radius = minOf(root.height / 2f, 22f * density)
        val card = appliedCard?.takeIf {
            appliedCardDark == dark && kotlin.math.abs(appliedCardRadius - radius) < .5f
        } ?: GradientDrawable().apply {
            setColor(fill)
            cornerRadius = radius
            setStroke((.5f * density).toInt().coerceAtLeast(1), if (dark) 0x33FFFFFF else 0x24000000)
        }.also {
            appliedCard = it
            appliedCardDark = dark
            appliedCardRadius = radius
        }
        if (root.background !== card) {
            val firstApply = !backgrounds.containsKey(root)
            useBackground(root, card)
            root.background = card
            if (firstApply) {
                originalClip = root.clipToOutline
                originalOutline = root.outlineProvider
            }
            root.clipToOutline = true
            root.outlineProvider = object : ViewOutlineProvider() {
                override fun getOutline(view: View, outline: Outline) {
                    outline.setRoundRect(0, 0, view.width, view.height, radius)
                }
            }
        }
        // The host often paints the visible card on a full-size child. Clearing
        // that layer is what makes the replacement background visible.
        resolved.face?.let { face ->
            if (face !== root && face.background != null) {
                useBackground(face, null)
                face.background = null
            }
        }
        resolved.reply?.let { reply ->
            val replyFill = if (dark) 0x33FFFFFF else 0x22000000
            val replyRadius = minOf(reply.height / 2f, 18f * density)
            val pill = appliedReply?.takeIf {
                appliedReplyDark == dark && kotlin.math.abs(appliedReplyRadius - replyRadius) < .5f
            } ?: GradientDrawable().apply {
                setColor(replyFill)
                cornerRadius = replyRadius
            }.also {
                appliedReply = it
                appliedReplyDark = dark
                appliedReplyRadius = replyRadius
            }
            if (reply.background !== pill) {
                useBackground(reply, pill)
                reply.background = pill
            }
        }
        for (node in nodes) {
            if (node !is TextView || !node.isInside(root)) continue
            val wanted = if (dark) whiteText else darkText
            if (node.textColors === wanted) continue
            if (!textColors.containsKey(node)) textColors[node] = SavedColor(node.textColors)
            node.setTextColor(wanted)
        }
        root.getGlobalVisibleRect(visibleBounds)
        diagnosticSummary = "banner=${root.javaClass.simpleName} bounds=${visibleBounds.toShortRect()} " +
            "dark=$dark face=${resolved.face != null} reply=${resolved.reply != null}"
    }

    fun restoreIfHidden() {
        if (target?.root?.isShown == false) restore()
    }

    fun close() {
        restore()
        diagnosticSummary = "banner=closed"
    }

    private fun useBackground(view: View, applied: Drawable?) {
        // Preserve the first native drawable while allowing the active replacement
        // to change when the banner flips between light and dark.
        val saved = backgrounds[view]
        backgrounds[view] = saved?.copy(applied = applied) ?: SavedBackground(view.background, applied)
    }

    private fun restore() {
        backgrounds.entries.forEach { (view, saved) ->
            if (view.background === saved.applied) view.background = saved.original
        }
        backgrounds.clear()
        textColors.forEach { (view, saved) -> if (view.textColors !== saved.original) view.setTextColor(saved.original) }
        textColors.clear()
        target?.root?.let { root ->
            root.clipToOutline = originalClip
            root.outlineProvider = originalOutline
        }
        target = null
        appliedCard = null
        appliedCardDark = false
        appliedCardRadius = -1f
        appliedReply = null
        appliedReplyDark = false
        appliedReplyRadius = -1f
        originalClip = false
        originalOutline = null
    }

    private fun resolveTarget(nodes: List<View>): Target? {
        val root = activity.window.decorView
        val rootBounds = Rect()
        if (!root.getGlobalVisibleRect(rootBounds) || rootBounds.isEmpty) return null
        val density = root.resources.displayMetrics.density
        val minHeight = (56f * density).toInt()
        val maxHeight = (320f * density).toInt()
        val topMax = rootBounds.top + (rootBounds.height() * .48f).toInt()

        fun acceptable(view: View): Boolean {
            val bounds = Rect()
            return view.isShown && view.width > 0 && view.height > 0 && view.getGlobalVisibleRect(bounds) &&
                bounds.width() >= rootBounds.width() * .55f && bounds.height() in minHeight..maxHeight &&
                bounds.top in rootBounds.top..topMax
        }
        fun isWidget(view: View): Boolean {
            val name = view.javaClass.name
            return name.contains("ImPushNotificationWidget", ignoreCase = true) ||
                view.javaClass.simpleName.contains("ImPushNotificationWidget", ignoreCase = true)
        }
        fun rootFor(view: View): View? {
            var current: View? = view
            repeat(6) {
                val candidate = current ?: return null
                if (acceptable(candidate)) return candidate
                current = candidate.parent as? View
            }
            return null
        }

        val widget = nodes.firstOrNull { isWidget(it) && acceptable(it) }
            ?: nodes.firstOrNull(::isWidget)?.let(::rootFor)
        val candidate = widget ?: nodes.firstOrNull { node ->
            acceptable(node) && isBannerText((node as? TextView)?.text?.toString()) || node is ViewGroup && generateSequence(node as View?) { it.parent as? View }
                .take(4).any { parent -> (parent as? ViewGroup)?.let { group ->
                    (0 until group.childCount).any { index ->
                        isBannerText((group.getChildAt(index) as? TextView)?.text?.toString())
                    }
                } == true }
        }?.let(::rootFor)
        val resolvedRoot = candidate ?: return null
        val face = (resolvedRoot as? ViewGroup)?.let { group ->
            (0 until group.childCount).map { group.getChildAt(it) }.firstOrNull { child ->
                child.width == resolvedRoot.width && child.height == resolvedRoot.height && child.background != null
            }
        }
        val reply = descendants(resolvedRoot).filterIsInstance<TextView>().firstOrNull {
            val text = it.text?.toString()?.trim()
            text == "回复" || text == "回复消息" || text == "发送"
        }?.let { textView ->
            (textView.parent as? View)?.takeIf { it !== resolvedRoot && it.width < resolvedRoot.width * .75f } ?: textView
        }
        return Target(resolvedRoot, face, reply)
    }

    private fun isBannerText(text: String?): Boolean = text?.let {
        it.contains("私信了你") || it.contains("私信") || it.contains("回复")
    } == true

    private fun descendants(root: View): List<View> = buildList {
        fun visit(node: View) {
            add(node)
            if (node is ViewGroup) for (index in 0 until node.childCount) visit(node.getChildAt(index))
        }
        visit(root)
    }

    private fun View.isInside(ancestor: View) =
        generateSequence(this) { it.parent as? View }.any { it === ancestor }

    private fun Rect.toShortRect(): String = "[$left,$top][$right,$bottom]"
}