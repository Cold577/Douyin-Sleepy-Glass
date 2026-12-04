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
import android.view.ViewGroup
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
    private val composerGlass = StaticComposerGlass()
    private data class ChildFill(val native: Drawable?, val applied: Drawable)
    private val childFills = WeakHashMap<View, ChildFill>()
    private val transparentFill = ColorDrawable(Color.TRANSPARENT)
    private val visibleBounds = Rect()
    private var resolvedByStructure = false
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
        // The host theme, not the system uiMode, decides the sheet appearance.
        // Fall back to the native comment text colour when the sheet fill is gone.
        val textDark = nodes.asSequence()
            .filterIsInstance<TextView>()
            .filter { node ->
                !node.text.isNullOrEmpty() &&
                    generateSequence(node as View) { it.parent as? View }.any { it === resolved }
            }
            .mapNotNull { node ->
                (originalColors[node]?.text ?: node.textColors).defaultColor
                    .takeIf { Color.alpha(it) > 128 }
                    ?.let { Color.luminance(it) > .5f }
            }
            .firstOrNull()
        val dark = when {
            nativeColor != null && Color.alpha(nativeColor) > 128 -> Color.luminance(nativeColor) < .5f
            textDark != null -> textDark
            else -> resolved.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES
        }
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
        pane?.setCommentDark(dark)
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
            "resolver=${if (resolvedByStructure) "structure" else "resource-id"} " +
            "ids=$headerId/$sheetId/$idsState " +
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
        composerGlass.clear()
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
        val panelBounds = Rect()
        if (!panel.getGlobalVisibleRect(panelBounds)) return null
        val sheet = generateSequence(panel.parent as? View) { it.parent as? View }
            .firstOrNull { it.javaClass.name == COMMENT_LAYOUT }
        val bounds = Rect()
        fun inSheet(candidate: View): Boolean =
            generateSequence(candidate.parent as? View) { it.parent as? View }.any { it === panel || it === sheet }
        fun editIn(candidate: View): EditText? =
            if (ids.commentComposerEdit != 0) candidate.findViewById(ids.commentComposerEdit)
            else candidate.findFirstEditText()
        val identified = nodes.firstOrNull { candidate ->
            ids.commentComposer != 0 && candidate.id == ids.commentComposer &&
                generateSequence(candidate.parent as? View) { it.parent as? View }.any { it === panel || it === sheet } &&
                candidate.width >= panel.width * .85f && candidate.getGlobalVisibleRect(bounds) &&
                bounds.top > panelBounds.centerY() && bounds.bottom >= panelBounds.bottom - panel.height / 10 &&
                editIn(candidate) != null
        }
        val composer = identified ?: nodes.asSequence().filterIsInstance<ViewGroup>().filter { candidate ->
            inSheet(candidate) && candidate.width >= panel.width * .85f &&
                candidate.height in 1..(panel.rootView.height / 5) &&
                candidate.getGlobalVisibleRect(bounds) &&
                bounds.top > panelBounds.centerY() &&
                bounds.bottom >= panelBounds.bottom - panel.height / 10 &&
                editIn(candidate) != null
        }.maxByOrNull { candidate ->
            Rect().let { candidateBounds ->
                if (candidate.getGlobalVisibleRect(candidateBounds)) candidateBounds.bottom else 0
            }
        }
        if (composer == null) return null
        val edit = editIn(composer) ?: return null
        val field = if (ids.commentComposerField != 0) composer.findViewById<View>(ids.commentComposerField)
            else (edit.parent as? View)?.takeIf { it !== composer }
        val parent = (composer.parent as? View)?.takeIf {
            it.width >= panel.width * .85f && it.height <= panel.rootView.height / 5 &&
                generateSequence(it as View?) { node -> node.parent as? View }.any { node -> node === panel || node === sheet }
        }
        composerGlass.attach(composer, parent?.takeUnless { it === panel }, field,
            edit, darkSheet)
        idsState = "composer=${composer.id}/edit=${edit.id}/field=${field?.id ?: 0}"
        return composer
    }

    private fun View.findFirstEditText(depth: Int = 0): EditText? {
        if (this is EditText) return this
        if (this is ViewGroup && depth < 8) for (index in 0 until childCount) {
            getChildAt(index).findFirstEditText(depth + 1)?.let { return it }
        }
        return null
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
            if (node is EditText && composer != null &&
                generateSequence(node as View?) { it.parent as? View }.any { it === composer }) continue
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
        val root = activity.window.decorView
        val rootBounds = Rect()
        if (!root.getGlobalVisibleRect(rootBounds) || rootBounds.isEmpty) return null
        val minTop = rootBounds.top + (rootBounds.height() * .18f).toInt()
        val maxTop = rootBounds.top + (rootBounds.height() * .68f).toInt()
        val minHeight = (rootBounds.height() * .40f).toInt()
        val bottomTolerance = (rootBounds.height() * .03f).toInt()
        if (sheetId != 0) {
            val bounds = Rect()
            nodes.filterIsInstance<FrameLayout>().firstOrNull { sheet ->
                sheet.id == sheetId && (sheet.parent as? View)?.javaClass?.name == COMMENT_LAYOUT &&
                    sheet.isShown && sheet.getGlobalVisibleRect(bounds) &&
                    bounds.width() >= rootBounds.width() * .90f && bounds.top > rootBounds.top &&
                    bounds.bottom >= rootBounds.bottom - bottomTolerance
            }?.let {
                resolvedByStructure = false
                return it
            }
        }
        val structural = nodes.filterIsInstance<FrameLayout>().filter { sheet ->
            val inCommentLayout = sheet.javaClass.name == COMMENT_LAYOUT ||
                generateSequence(sheet.parent as? View) { it.parent as? View }.any { it.javaClass.name == COMMENT_LAYOUT }
            val bounds = Rect()
            inCommentLayout && sheet.isShown && sheet.width >= root.width * .90f &&
                sheet.getGlobalVisibleRect(bounds) &&
                bounds.width() >= rootBounds.width() * .90f &&
                bounds.top in minTop..maxTop && bounds.height() >= minHeight &&
                bounds.bottom >= rootBounds.bottom - bottomTolerance
        }.maxByOrNull { candidate ->
            Rect().let { bounds ->
                if (candidate.getGlobalVisibleRect(bounds)) bounds.width().toLong() * bounds.height() else 0L
            }
        }
        if (structural != null) {
            resolvedByStructure = true
            return structural
        }
        val headers = if (headerId == 0) emptyList()
        else nodes.filter { it.id == headerId && it is TextView && it.isShown }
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
        }.maxByOrNull { it.second }?.first?.also { resolvedByStructure = false }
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

    private var idsState = "composer=-1/edit=-1/field=-1"
}
