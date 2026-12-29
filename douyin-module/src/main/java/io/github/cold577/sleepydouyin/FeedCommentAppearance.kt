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
import android.view.WindowInsets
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
    private val temporaryFills = LinkedHashMap<View, ChildFill>()
    private val transparentFill = ColorDrawable(Color.TRANSPARENT)
    private val visibleBounds = Rect()
    private val sheetRegion = Rect()
    private var composerRoot: View? = null
    private var commentLayout: View? = null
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
        val layout = nodes.firstOrNull { it.javaClass.name == COMMENT_LAYOUT } ?: commentLayout?.takeIf { it.isAttachedToWindow }
        if (layout != null) {
            if (layout !== commentLayout) {
                restoreTemporaryFills()
                commentLayout = layout
            }
        }
        val resolved = resolveTarget(nodes)
        if (resolved == null) {
            if (isVisible) return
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
        val hostDark = when {
            nativeColor != null && Color.alpha(nativeColor) > 128 -> Color.luminance(nativeColor) < .5f
            textDark != null -> textDark
            else -> resolved.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES
        }
        val dark = GlassColorChoice.from(settings.options).isDark { hostDark }
        val composer = resolveComposer(nodes, resolved)
        val host = composer?.let { findSharedHost(resolved, it.root) } ?: resolved
        composerRoot = composer?.root
        if (pane?.container !== host) {
            pane?.close()
            pane = runCatching {
                GlassPane(host, activity, COMMENT_PANE, insertIndex = 0, separate = true,
                    fillCommentContainer = host === resolved)
            }.getOrNull()
            if (pane == null) {
                restoreTarget()
                diagnosticSummary = "sheet=pane-unavailable"
                return
            }
        }
        placeSharedSurface(resolved, host)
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
            if (child.background == null || child.background === transparentFill) continue
            val original = child.background
            childFills[child] = ChildFill(original, transparentFill)
            child.background = transparentFill
        }
        darkSheet = dark
        if (composer == null) {
            composerGlass.clear()
            idsState = "composer=not-found"
        } else {
            composerGlass.attach(composer.root, composer.surrounds, composer.field, composer.input, darkSheet)
            idsState = "composer=${composer.root.id}/edit=${composer.input?.id ?: 0}/field=${composer.field?.id ?: 0}"
        }
        commentLayout?.takeIf { it.isAttachedToWindow }?.let(::suppressTemporaryFills)
        if (darkSheet || hostDark) applyTextColors(nodes, resolved, composer?.root, darkSheet)
        else restoreTextColors()
        val bounds = Rect()
        resolved.getGlobalVisibleRect(bounds)
        val backgroundType = originalBackground?.javaClass?.simpleName ?: "none"
        diagnosticSummary = "sheet=${resourceName(resolved)}:${resolved.javaClass.simpleName} " +
            "resolver=${if (resolvedByStructure) "structure" else "resource-id"} " +
            "ids=$headerId/$sheetId/$idsState " +
            "bounds=${bounds.toShortString()} size=${resolved.width}x${resolved.height} " +
            "background=$backgroundType composer=${composer != null} pane=${pane != null} " +
            "translucent=true styledText=${originalColors.size}"
    }

    fun contains(screenX: Float, screenY: Float): Boolean =
        isVisible && (pane?.bounds() ?: target?.let(ScreenGeometry::bounds))?.contains(screenX.toInt(), screenY.toInt()) == true

    fun syncPresentation() {
        val panel = target
        if (panel == null) {
            val layout = commentLayout
            if (layout != null && layout.isAttachedToWindow && layout.isShown) suppressTemporaryFills(layout)
            else {
                restoreTemporaryFills()
                if (layout?.isAttachedToWindow != true) commentLayout = null
            }
            return
        }
        if (!isVisible) {
            restoreTarget()
            return
        }
        commentLayout?.takeIf { it.isAttachedToWindow && it.isShown }?.let(::suppressTemporaryFills)
        val glass = pane ?: return
        if (glass.container !== panel) placeSharedSurface(panel, glass.container)
        else glass.syncPlacement()
    }

    fun close() {
        restoreTarget()
        diagnosticSummary = "sheet=closed"
    }

    private fun restoreTarget() {
        restoreTextColors()
        composerGlass.clear()
        restoreTemporaryFills()
        pane?.close()
        pane = null
        composerRoot = null
        childFills.forEach { (view, fill) -> if (view.background === fill.applied) view.background = fill.native }
        childFills.clear()
        target?.let { if (it.background === appliedBackground) it.background = originalBackground }
        appliedBackground = null
        target = null
        originalBackground = null
    }

    private fun suppressTemporaryFills(layout: View) {
        val root = activity.window.decorView
        val rootBounds = Rect()
        if (!root.getGlobalVisibleRect(rootBounds) || rootBounds.isEmpty) {
            restoreTemporaryFills()
            return
        }
        val minWidth = rootBounds.width() * .75f
        val maxHeight = rootBounds.height() / 5
        val minTop = rootBounds.top + rootBounds.height() * .45f
        val composer = composerRoot
        val candidates = LinkedHashSet<View>()
        val bounds = Rect()
        fun visit(node: View, depth: Int) {
            if (depth > 24 || !node.isShown) return
            if (node !== layout) {
                val wide = node.width >= minWidth && node.height in 1..maxHeight &&
                    node.getGlobalVisibleRect(bounds) && bounds.top >= minTop
                val insideComposer = composer != null &&
                    generateSequence(node as View?) { it.parent as? View }.any { it === composer }
                if (wide && !insideComposer && !containsEditText(node) && hasOpaqueFill(node)) candidates.add(node)
            }
            if (node is ViewGroup) for (index in 0 until node.childCount) visit(node.getChildAt(index), depth + 1)
        }
        visit(layout, 0)
        val iterator = temporaryFills.entries.iterator()
        while (iterator.hasNext()) {
            val (view, fill) = iterator.next()
            if (view in candidates && view.isAttachedToWindow) continue
            if (view.background === fill.applied) view.background = fill.native
            iterator.remove()
        }
        for (view in candidates) {
            if (view !in temporaryFills) temporaryFills[view] = ChildFill(view.background, transparentFill)
            if (view.background !== transparentFill) view.background = transparentFill
        }
    }

    private fun restoreTemporaryFills() {
        if (temporaryFills.isEmpty()) return
        temporaryFills.forEach { (view, fill) -> if (view.background === fill.applied) view.background = fill.native }
        temporaryFills.clear()
    }

    private fun containsEditText(view: View): Boolean {
        if (view is EditText) return true
        if (view is ViewGroup) for (index in 0 until view.childCount) {
            if (containsEditText(view.getChildAt(index))) return true
        }
        return false
    }

    private fun hasOpaqueFill(view: View): Boolean {
        val background = view.background ?: return false
        val color = when (background) {
            is ColorDrawable -> background.color
            is GradientDrawable -> background.color?.defaultColor
            else -> return false
        } ?: return false
        return Color.alpha(color) >= 128
    }

    private data class Composer(val root: View, val surrounds: List<View>, val field: View?, val input: EditText?)

    private fun resolveComposer(nodes: List<View>, panel: View): Composer? {
        val ids = HostResources.ids(panel.resources)
        val panelBounds = Rect()
        if (!panel.getGlobalVisibleRect(panelBounds)) return null
        val sheet = generateSequence(panel.parent as? View) { it.parent as? View }
            .firstOrNull { it.javaClass.name == COMMENT_LAYOUT }
        if (sheet != null) commentLayout = sheet
        val bounds = Rect()
        fun inSheet(candidate: View): Boolean =
            generateSequence(candidate.parent as? View) { it.parent as? View }.any { it === panel || it === sheet }
        val maxHeight = panel.rootView.height / 5
        val bottomTolerance = maxOf(maxHeight / 2, (24 * panel.resources.displayMetrics.density).toInt())
        fun isFooter(candidate: View): Boolean = inSheet(candidate) && candidate.width >= panel.width * .75f &&
            candidate.height in 1..maxHeight && candidate.getGlobalVisibleRect(bounds) &&
            bounds.top > panelBounds.centerY() && bounds.top <= panelBounds.bottom + bottomTolerance &&
            bounds.bottom >= panelBounds.bottom - bottomTolerance
        fun editorNode(candidate: View): View? = if (ids.commentComposerEdit != 0)
            candidate.findViewById<View>(ids.commentComposerEdit) else null
        fun fieldNode(candidate: View): View? = if (ids.commentComposerField != 0)
            candidate.findViewById<View>(ids.commentComposerField) else null
        val identified = nodes.firstOrNull { candidate ->
            ids.commentComposer != 0 && candidate.id == ids.commentComposer && isFooter(candidate)
        }
        val composer = identified ?: nodes.asSequence().filterIsInstance<ViewGroup>().firstOrNull { candidate ->
            isFooter(candidate) && (fieldNode(candidate) != null || editorNode(candidate) != null ||
                candidate.findFirstEditText() != null)
        } ?: nodes.asSequence().filterIsInstance<ViewGroup>().firstOrNull { candidate ->
            // A few 41.3 layouts expose the footer as a plain container while
            // the editor is mounted in a sibling. Keep the glass root alive so
            // that the opaque native footer cannot cover the shared sheet.
            isFooter(candidate) && candidate.id == ids.commentComposer
        } ?: return null
        val editor = editorNode(composer)
        val input = editor as? EditText ?: composer.findFirstEditText()
        val field = fieldNode(composer)?.takeUnless { it === composer }
            ?: ((editor ?: input)?.parent as? View)?.takeUnless { it === composer }
            ?: editor?.takeUnless { it === composer }
            ?: input?.takeUnless { it === composer }
        val surrounds = generateSequence(composer.parent as? View) { it.parent as? View }
            .takeWhile { it !== panel && it !== sheet && isFooter(it) }.toList()
        return Composer(composer, surrounds, field, input)
    }

    private fun findSharedHost(panel: FrameLayout, composer: View): FrameLayout =
        if (generateSequence(composer) { it.parent as? View }.any { it === panel }) panel
        else generateSequence(panel.parent as? View) { it.parent as? View }
            .firstOrNull { it.javaClass.name == COMMENT_LAYOUT } as? FrameLayout ?: panel

    private fun placeSharedSurface(panel: FrameLayout, host: FrameLayout) {
        if (panel === host) return
        // The footer can sit beside the main card in the scoped CommentNestedLayout.
        // Place the same material under both siblings and leave their input ordering intact.
        val body = ScreenGeometry.bounds(panel) ?: return
        val hostBounds = ScreenGeometry.bounds(host) ?: return
        composerRoot?.let(ScreenGeometry::bounds)?.let(body::union)
        if (!body.intersect(hostBounds)) return
        sheetRegion.set(body)
        sheetRegion.offset(-hostBounds.left, -hostBounds.top)
        pane?.place(sheetRegion)
    }

    private fun View.findFirstEditText(depth: Int = 0): EditText? {
        if (this is EditText) return this
        if (this is ViewGroup && depth < 8) for (index in 0 until childCount) {
            getChildAt(index).findFirstEditText(depth + 1)?.let { return it }
        }
        return null
    }

    private fun applyTextColors(nodes: List<View>, panel: View, composer: View?, dark: Boolean) {
        val targetText = if (dark) WHITE_TEXT else DARK_TEXT
        val targetHint = if (dark) WHITE_HINT else DARK_HINT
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
            if (text === targetText && (hint == null || hint === targetHint)) continue
            originalColors[node] = TextColors(
                if (text === WHITE_TEXT || text === DARK_TEXT) previous?.text else text,
                if (hint === WHITE_HINT || hint === DARK_HINT || hint == null) previous?.hint else hint,
            )
            if (text !== targetText) node.setTextColor(targetText)
            if (hint != null && hint !== targetHint) node.setHintTextColor(targetHint)
        }
    }

    private fun restoreTextColors() {
        originalColors.forEach(::restoreTextColors)
        originalColors.clear()
    }

    private fun restoreTextColors(view: TextView, colors: TextColors) {
        if (view.textColors === WHITE_TEXT || view.textColors === DARK_TEXT) colors.text?.let(view::setTextColor)
        if (view.hintTextColors === WHITE_HINT || view.hintTextColors === DARK_HINT) colors.hint?.let(view::setHintTextColor)
    }

    private fun resolveTarget(nodes: List<View>): FrameLayout? {
        val root = activity.window.decorView
        val rootBounds = Rect()
        if (!root.getGlobalVisibleRect(rootBounds) || rootBounds.isEmpty) return null
        val maxTop = rootBounds.top + (rootBounds.height() * .68f).toInt()
        val insets = root.rootWindowInsets
        val imeBottom = insets?.getInsets(WindowInsets.Type.ime())?.bottom ?: 0
        val minHeight = (rootBounds.height() * if (imeBottom > 0) .25f else .35f).toInt()
        val bottomTolerance = maxOf((rootBounds.height() * .06f).toInt(), imeBottom)
        val bounds = Rect()
        fun fits(candidate: View): Boolean = candidate.isShown && candidate.width >= root.width * .90f &&
            candidate.getGlobalVisibleRect(bounds) && bounds.width() >= rootBounds.width() * .90f &&
            bounds.top in rootBounds.top..maxTop && bounds.height() >= minHeight &&
            bounds.bottom >= rootBounds.bottom - bottomTolerance
        if (sheetId != 0) {
            nodes.filterIsInstance<FrameLayout>().firstOrNull { sheet ->
                sheet.id == sheetId && (sheet.parent as? View)?.javaClass?.name == COMMENT_LAYOUT &&
                    fits(sheet)
            }?.let {
                resolvedByStructure = false
                return it
            }
        }
        val structural = nodes.filterIsInstance<FrameLayout>().filter { sheet ->
            val inCommentLayout = sheet.javaClass.name == COMMENT_LAYOUT ||
                generateSequence(sheet.parent as? View) { it.parent as? View }.any { it.javaClass.name == COMMENT_LAYOUT }
            inCommentLayout && fits(sheet)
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
            generateSequence(header.parent as? View) { it.parent as? View }.takeWhile { it !== root }
                .filterIsInstance<FrameLayout>()
        }.mapNotNull { candidate ->
            if (fits(candidate) && bounds.top >= rootBounds.top + rootBounds.height() * .18f) {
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
        val DARK_TEXT = ColorStateList.valueOf(0xff242424.toInt())
        val DARK_HINT = ColorStateList.valueOf(0xff4d4d4d.toInt())
    }

    private var idsState = "composer=-1/edit=-1/field=-1"
}
