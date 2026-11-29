package io.github.cold577.sleepydouyin

import android.app.Activity
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.graphics.Color
import android.graphics.Rect
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.view.View
import android.widget.EditText
import android.widget.FrameLayout
import android.widget.TextView
import java.util.WeakHashMap

internal class FeedCommentAppearance(
    private val activity: Activity,
    private val headerId: Int,
    private val sheetId: Int,
) {
    private var target: FrameLayout? = null
    private var originalBackground: Drawable? = null
    private var appliedBackground: Drawable? = null
    private var darkSheet = false
    var pane: GlassPane? = null
        private set
    private data class TextColors(val text: ColorStateList?, val hint: ColorStateList?)
    private val originalColors = WeakHashMap<TextView, TextColors>()
    private data class ComposerFill(val native: Drawable, val applied: Drawable)
    private val composerFills = WeakHashMap<View, ComposerFill>()
    private data class ChildFill(val native: Drawable?, val applied: Drawable)
    private val childFills = WeakHashMap<View, ChildFill>()
    private val transparentFill = ColorDrawable(Color.TRANSPARENT)
    private val visibleBounds = Rect()
    val isVisible: Boolean get() {
        val panel = target ?: return false
        if (!panel.isAttachedToWindow || !panel.isShown || !panel.getGlobalVisibleRect(visibleBounds) ||
            visibleBounds.height() < panel.height / 4) return false
        var current: View? = panel
        while (current != null) {
            if (current.alpha < .05f) return false
            current = current.parent as? View
        }
        return true
    }
    var diagnosticSummary: String = "sheet=not-found"
        private set

    fun update(nodes: List<View>, settings: ModuleSettings.Appearance) {
        if (!settings.flag("comment_background")) {
            restoreTarget()
            diagnosticSummary = "sheet=disabled"
            return
        }
        val resolved = resolveTarget(nodes)
        if (resolved == null) {
            restoreTarget()
            diagnosticSummary = "sheet=not-found"
            return
        }
        if (target !== resolved) {
            restoreTarget()
            target = resolved
        }
        val currentBackground = resolved.background
        if (currentBackground !== appliedBackground) originalBackground = currentBackground
        val nativeColor = when (val original = originalBackground) {
            is GradientDrawable -> original.color?.defaultColor
            is ColorDrawable -> original.color
            else -> null
        }
        val dark = if (nativeColor != null && Color.alpha(nativeColor) > 128) Color.luminance(nativeColor) < .5f
        else resolved.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES
        if (resolved.width <= 0 || resolved.height <= 0) return
        if (pane?.container !== resolved) {
            pane?.close()
            pane = runCatching { GlassPane(resolved, activity, COMMENT_PANE, insertIndex = 0, separate = true) }.getOrNull()
            if (pane == null) {
                restoreTarget()
                diagnosticSummary = "sheet=pane-unavailable"
                return
            }
        }
        if (appliedBackground == null || currentBackground !== appliedBackground) {
            // Sleepy owns the sheet surface; the host keeps its content and input.
            // A transparent host background lets the inset glass pane behind the
            // comment children show through without a second opaque layer.
            appliedBackground = ColorDrawable(Color.TRANSPARENT)
            resolved.background = appliedBackground
        }
        pane?.setAppearance(settings)
        // Some builds paint the sheet face on a full-size child instead of the
        // root. Remove only those large opaque fills; list/text/card children stay
        // untouched. This mirrors DYLT's card-face suppression without version ids.
        for (index in 0 until resolved.childCount) {
            val child = resolved.getChildAt(index)
            if (child.width < resolved.width * .8f || child.height < resolved.height * .8f) continue
            if (child.background == null || childFills.containsKey(child)) continue
            val original = child.background
            childFills[child] = ChildFill(original, transparentFill)
            child.background = transparentFill
        }
        darkSheet = dark
        val composer = styleComposer(nodes, resolved)
        if (darkSheet) applyTextColors(nodes, resolved, composer)
        else restoreTextColors()
        val bounds = Rect()
        resolved.getGlobalVisibleRect(bounds)
        val backgroundType = originalBackground?.javaClass?.simpleName ?: "none"
        diagnosticSummary = "sheet=${resourceName(resolved)}:${resolved.javaClass.simpleName} " +
            "bounds=${bounds.toShortString()} size=${resolved.width}x${resolved.height} " +
            "background=$backgroundType composer=${composer != null} pane=${pane != null} " +
            "translucent=true whiteText=${originalColors.size}"
    }

    fun contains(screenX: Float, screenY: Float): Boolean =
        isVisible && target?.let(ScreenGeometry::bounds)?.contains(screenX.toInt(), screenY.toInt()) == true

    fun restoreIfHidden() {
        if (target != null && !isVisible) restoreTarget()
    }

    fun close() {
        restoreTarget()
        diagnosticSummary = "sheet=closed"
    }

    private fun restoreTarget() {
        restoreTextColors()
        composerFills.forEach { (view, fill) -> if (view.background === fill.applied) view.background = fill.native }
        composerFills.clear()
        pane?.close()
        pane = null
        childFills.forEach { (view, fill) -> if (view.background === fill.applied) view.background = fill.native }
        childFills.clear()
        target?.let { if (it.background === appliedBackground) it.background = originalBackground }
        appliedBackground = null
        target = null
        originalBackground = null
    }

    private fun styleComposer(nodes: List<View>, panel: View): View? {
        val ids = HostResources.ids(panel.resources)
        if (ids.commentComposer == 0) return null
        val panelBounds = Rect()
        if (!panel.getGlobalVisibleRect(panelBounds)) return null
        val sheet = generateSequence(panel.parent as? View) { it.parent as? View }
            .firstOrNull { it.javaClass.name == COMMENT_LAYOUT }
        val bounds = Rect()
        val composer = nodes.firstOrNull { candidate ->
            candidate.id == ids.commentComposer &&
                generateSequence(candidate.parent as? View) { it.parent as? View }.any { it === panel || it === sheet } &&
                candidate.width >= panel.width * .85f && candidate.getGlobalVisibleRect(bounds) &&
                bounds.top > panelBounds.centerY() && bounds.bottom >= panelBounds.bottom - panel.height / 10 &&
                candidate.findViewById<View>(ids.commentComposerEdit) is EditText
        }
        val field = composer?.findViewById<View>(ids.commentComposerField)
        val stored = composerFills.entries.iterator()
        while (stored.hasNext()) {
            val (view, fill) = stored.next()
            if (view === composer || view === field) continue
            if (view.background === fill.applied) view.background = fill.native
            stored.remove()
        }
        if (composer == null) return null
        fun replaceBackground(view: View, color: Int, radius: Float = 0f) {
            val original = view.background ?: return
            if (original === composerFills[view]?.applied) return
            val replacement = GradientDrawable().apply { setColor(color); cornerRadius = radius }
            composerFills[view] = ComposerFill(original, replacement)
            view.background = replacement
        }
        val overlapsPanel = generateSequence(composer.parent as? View) { it.parent as? View }.any { it === panel }
        replaceBackground(composer, when {
            overlapsPanel -> Color.TRANSPARENT
            darkSheet -> 0xD92A323D.toInt()
            else -> 0xD9F6F6F8.toInt()
        })
        field?.let { replaceBackground(it, if (darkSheet) 0x28FFFFFF else 0x12000000,
            18f * it.resources.displayMetrics.density) }
        return composer
    }

    private fun applyTextColors(nodes: List<View>, panel: View, composer: View?) {
        fun inPanel(view: View) = generateSequence(view) { it.parent as? View }.any { it === panel || it === composer }
        val stored = originalColors.entries.iterator()
        while (stored.hasNext()) {
            val (view, colors) = stored.next()
            if (view.isAttachedToWindow && inPanel(view)) continue
            restoreTextColors(view, colors)
            stored.remove()
        }
        for (node in nodes) {
            if (node !is TextView || !inPanel(node)) continue
            val previous = originalColors[node]
            val text = node.textColors
            val hint = (node as? EditText)?.hintTextColors
            if (text === WHITE_TEXT && (hint == null || hint === WHITE_HINT)) continue
            originalColors[node] = TextColors(
                if (text === WHITE_TEXT) previous?.text else text,
                if (hint === WHITE_HINT || hint == null) previous?.hint else hint,
            )
            if (text !== WHITE_TEXT) node.setTextColor(WHITE_TEXT)
            if (hint != null && hint !== WHITE_HINT) node.setHintTextColor(WHITE_HINT)
        }
    }

    private fun restoreTextColors() {
        originalColors.forEach(::restoreTextColors)
        originalColors.clear()
    }

    private fun restoreTextColors(view: TextView, colors: TextColors) {
        if (view.textColors === WHITE_TEXT) colors.text?.let(view::setTextColor)
        if (view.hintTextColors === WHITE_HINT) colors.hint?.let(view::setHintTextColor)
    }

    private fun resolveTarget(nodes: List<View>): FrameLayout? {
        val headers = nodes.filter { it.id == headerId && it is TextView && it.isShown }
        val root = activity.window.decorView
        val rootBounds = Rect()
        if (!root.getGlobalVisibleRect(rootBounds) || rootBounds.isEmpty) return null
        val minTop = rootBounds.top + (rootBounds.height() * .18f).toInt()
        val maxTop = rootBounds.top + (rootBounds.height() * .68f).toInt()
        val minHeight = (rootBounds.height() * .40f).toInt()
        val bottomTolerance = (rootBounds.height() * .03f).toInt()
        if (sheetId != 0) {
            val bounds = Rect()
            return nodes.filterIsInstance<FrameLayout>().firstOrNull { sheet ->
                sheet.id == sheetId && (sheet.parent as? View)?.javaClass?.name == COMMENT_LAYOUT &&
                    sheet.isShown && sheet.getGlobalVisibleRect(bounds) &&
                    bounds.width() >= rootBounds.width() * .90f && bounds.top > rootBounds.top &&
                    bounds.bottom >= rootBounds.bottom - bottomTolerance
            }
        }
        return headers.asSequence().flatMap { header ->
            generateSequence(header.parent as? View) { it.parent as? View }.filterIsInstance<FrameLayout>()
        }.mapNotNull { candidate ->
            val bounds = Rect()
            if (candidate.isShown && candidate.width >= root.width * .90f &&
                candidate.getGlobalVisibleRect(bounds) && bounds.width() >= rootBounds.width() * .90f &&
                bounds.top in minTop..maxTop && bounds.height() >= minHeight &&
                bounds.bottom >= rootBounds.bottom - bottomTolerance) {
                candidate to bounds.width().toLong() * bounds.height()
            } else null
        }.maxByOrNull { it.second }?.first
    }

    private fun resourceName(view: View): String = runCatching {
        view.resources.getResourceEntryName(view.id)
    }.getOrDefault("-")

    private companion object {
        const val COMMENT_LAYOUT = "com.ss.android.ugc.aweme.comment.widget.CommentNestedLayout"
        const val COMMENT_PANE = "comment-sheet"

        val WHITE_TEXT = ColorStateList(arrayOf(intArrayOf()), intArrayOf(Color.WHITE))
        val WHITE_HINT = ColorStateList(arrayOf(intArrayOf()), intArrayOf(0xfff2f2f2.toInt()))
    }
}
