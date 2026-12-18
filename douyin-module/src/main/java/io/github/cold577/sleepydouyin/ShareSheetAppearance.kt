package io.github.cold577.sleepydouyin

import android.app.Activity
import android.app.Dialog
import android.content.res.Configuration
import android.content.res.ColorStateList
import android.graphics.Canvas
import android.graphics.Bitmap
import android.graphics.Color
import android.graphics.ColorFilter
import android.graphics.Paint
import android.graphics.Path
import android.graphics.PixelFormat
import android.graphics.Rect
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.InsetDrawable
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.View
import android.view.ViewGroup
import android.view.ViewOutlineProvider
import android.view.ViewTreeObserver
import android.widget.FrameLayout
import android.widget.HorizontalScrollView
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Outline
import androidx.compose.ui.graphics.asAndroidPath
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import com.kyant.capsule.ContinuousRoundedRectangle
import kotlin.math.roundToInt

internal fun isPortraitShareSheet(width: Int, height: Int, windowWidth: Int, windowHeight: Int): Boolean =
    windowWidth > 0 && windowHeight > windowWidth && width >= windowWidth * .85f &&
        height in (windowHeight * .16f).toInt()..(windowHeight * .72f).toInt()

internal fun shareGroupPadding(nativePadding: Int, cardInset: Int, contentGap: Int): Int =
    maxOf(nativePadding, cardInset + contentGap)

internal fun isShareCarrierBand(surfaceTop: Int, surfaceBottom: Int, parentTop: Int, parentBottom: Int,
    topTolerance: Int, bottomTolerance: Int): Boolean = parentTop in (surfaceTop - topTolerance)..surfaceTop &&
    parentBottom in surfaceBottom..(surfaceBottom + bottomTolerance)

internal fun isCommentShareFaceBand(sheetWidth: Int, sheetTop: Int, sheetBottom: Int, faceWidth: Int,
    faceTop: Int, faceBottom: Int, edgeTolerance: Int): Boolean =
    sheetWidth > 0 && sheetBottom > sheetTop && faceWidth >= sheetWidth * .96f &&
        kotlin.math.abs(faceTop - sheetTop) <= edgeTolerance &&
        kotlin.math.abs(faceBottom - sheetBottom) <= edgeTolerance

internal enum class ShareRowRole { CONTACTS, ACTIONS, OTHER }

internal data class ShareRowBand(val top: Int, val bottom: Int, val role: ShareRowRole)

internal fun chooseShareRows(bands: List<ShareRowBand>, allowOneUnknown: Boolean, contactDividerY: Int? = null): Pair<Int, Int>? {
    val ordered = bands.indices.sortedBy { bands[it].top }
    val contacts = ordered.filter { bands[it].role == ShareRowRole.CONTACTS }
    val actions = ordered.filter { bands[it].role == ShareRowRole.ACTIONS }
    val unknown = ordered.filter { bands[it].role == ShareRowRole.OTHER }
    fun before(upper: Int, lower: Int) = bands[upper].bottom <= bands[lower].top
    for (contact in contacts) {
        actions.firstOrNull { before(contact, it) }?.let { return contact to it }
    }
    if (!allowOneUnknown) return null
    if (actions.isEmpty() && contacts.size == 1) {
        val contact = contacts.single()
        return unknown.singleOrNull { before(contact, it) }?.let { contact to it }
    }
    if (contacts.isEmpty() && actions.isNotEmpty()) {
        val firstAction = actions.first()
        return unknown.singleOrNull { before(it, firstAction) }?.let { it to firstAction }
    }
    if (unknown.size == 2 && contactDividerY != null) {
        val (upper, lower) = unknown
        if (contactDividerY in bands[upper].bottom..bands[lower].top) return upper to lower
    }
    return null
}

internal object ShareSheetAppearance {
    const val COMMENT_ACTION_FRAGMENT = "com.ss.android.ugc.aweme.comment.ui.longpress.CommentLongPressDialogFragment"
    private const val COMMENT_ACTION_LIST = "com.ss.android.ugc.aweme.sharer.panelmodel.view.WrapSizeLinearLayout"
    private const val COMMENT_DIALOG = "com.ss.android.ugc.aweme.sharer.panelmodel.base.DialogPanel"
    private const val COORDINATOR = "androidx.coordinatorlayout.widget.CoordinatorLayout"
    private const val DIRECT = "com.ss.android.ugc.aweme.im.share.aweme.only.sharepanel.ui.SharePanelDialog"
    private const val PLATFORM = "com.ss.android.ugc.aweme.shareplatform.ui.CommonShareDialogPanel"
    private const val DYNAMIC = "com.ss.android.ugc.aweme.refactor.main.share.improve.DynamicShareDialog"
    private const val BOTTOM_SHEET = "com.google.android.material.bottomsheet.BottomSheetDialog"
    private const val ACTIONS = "com.ss.android.ugc.aweme.im.share.aweme.only.sharepanel.ui.ShareFunctionAdapter"
    private const val CONTACTS = "com.ss.android.ugc.aweme.im.sdk.share.panel.adapter."
    private const val RECYCLER = "androidx.recyclerview.widget.RecyclerView"

    private enum class Result(val code: Int) { DISABLED(0), NO_ROWS(1), NO_SURFACE(2), APPLIED(3), ERROR(4), NOT_ATTACHED(5) }
    private data class Row(val view: View, val band: ShareRowBand, val type: String)
    private val mainHandler by lazy { Handler(Looper.getMainLooper()) }

    fun install(dialog: Dialog, hostActivity: Activity?, resolver: VideoSurfaceResolver?, commentAction: Boolean = false) {
        val type = dialog.javaClass.name
        val known = type == DIRECT || type == PLATFORM || type == DYNAMIC
        val shareDialog = type.startsWith("com.ss.android.ugc.aweme.") && type.contains("share", ignoreCase = true)
        if (!commentAction && !known && !shareDialog && generateSequence<Class<*>>(dialog.javaClass) { it.superclass }
                .none { it.name == BOTTOM_SHEET }) return
        val window = dialog.window ?: return
        val root = window.peekDecorView() ?: return
        val viewport = window.windowManager.currentWindowMetrics.bounds
        if (viewport.width() >= viewport.height()) return
        Probe(dialog, root, viewport.width(), viewport.height(), known, hostActivity, resolver, commentAction).start()
    }

    private class Probe(
        private val dialog: Dialog,
        private val root: View,
        private val width: Int,
        private val height: Int,
        private val known: Boolean,
        private val hostActivity: Activity?,
        private val resolver: VideoSurfaceResolver?,
        private val commentAction: Boolean,
    ) : ViewTreeObserver.OnPreDrawListener, View.OnAttachStateChangeListener, Runnable {
        private var result = Result.NOT_ATTACHED
        private var counts = intArrayOf(0, 0, 0)
        private var lastRows: List<Row> = emptyList()
        private var done = false
        private var lastScan = -1L

        fun start() {
            root.addOnAttachStateChangeListener(this)
            if (root.isAttachedToWindow) onViewAttachedToWindow(root)
            mainHandler.postDelayed(this, 1800L)
        }

        override fun onPreDraw(): Boolean {
            val now = SystemClock.uptimeMillis()
            if (!dialog.isShowing) finish()
            else if (now - lastScan >= 80L || lastScan < 0L) {
                lastScan = now
                runCatching { scan() }.onFailure { result = Result.ERROR; finish() }
            }
            return true
        }

        private fun scan() {
            if (HostAppearanceReader.last?.flag("share_sheet_appearance") == false) {
                result = Result.DISABLED
                finish()
                return
            }
            val rows = findRows(root, width)
            lastRows = rows
            result = Result.NO_ROWS
            counts[0] = rows.size
            counts[1] = rows.count { it.band.role == ShareRowRole.CONTACTS }
            counts[2] = rows.count { it.band.role == ShareRowRole.ACTIONS }
            val divider = if (known && rows.size == 2 && counts[1] == 0 && counts[2] == 0) {
                val dividerId = root.resources.getIdentifier("contact_list_divider", "id", dialog.context.packageName)
                val bounds = Rect()
                if (dividerId != 0 && root.findViewById<View>(dividerId)?.getGlobalVisibleRect(bounds) == true) bounds.centerY()
                else null
            } else null
            val contacts: View
            val actions: View
            if (commentAction) {
                actions = findCommentActions(root, width) ?: return
                contacts = rows.singleOrNull { it.band.role == ShareRowRole.CONTACTS }?.view
                    ?: rows.singleOrNull { it.band.role == ShareRowRole.OTHER }?.view ?: return
            } else {
                val (contactIndex, actionIndex) = chooseShareRows(rows.map { it.band }, known, divider) ?: return
                contacts = rows[contactIndex].view
                actions = rows[actionIndex].view
            }
            result = Result.NO_SURFACE
            val commentShell = if (commentAction && dialog.javaClass.name == COMMENT_DIALOG)
                findCommentShell(root, contacts, actions, width, height) else null
            if (commentShell != null) {
                result = if (commentShell.surface.background is SharePlatterDrawable ||
                    apply(dialog, commentShell.surface, commentShell.coveringFaces, contacts, actions,
                        listOf(actions), hostActivity, resolver, commentAction, commentShell)) Result.APPLIED else Result.ERROR
                finish()
                return
            }
            val actionParents = generateSequence(actions) { it.parent as? View }.toSet()
            val candidates = parents(contacts).takeWhile { it !== root && it.id != android.R.id.content }
                .filter { view -> view in actionParents && isPortraitShareSheet(view.width, view.height, width, height) }
                .toList()
            val innermost = candidates.firstOrNull() ?: return
            val limit = (64 * root.resources.displayMetrics.density).toInt()
            val measuredSurface = candidates.takeWhile { it.height <= innermost.height + limit }.last()
            val carrierBounds = Rect()
            val measuredBounds = Rect()
            val density = root.resources.displayMetrics.density
            val surface = if (commentAction && measuredSurface.getGlobalVisibleRect(measuredBounds)) {
                parents(measuredSurface).takeWhile { it !== root && it.id != android.R.id.content }.firstOrNull { view ->
                    isNativeSheetCarrier(view) && view.width >= width * .85f && view.getGlobalVisibleRect(carrierBounds) &&
                        isShareCarrierBand(measuredBounds.top, measuredBounds.bottom, carrierBounds.top, carrierBounds.bottom,
                            (32 * density).roundToInt(), (56 * density).roundToInt())
                } ?: measuredSurface
            } else measuredSurface
            val nested = candidates.takeWhile { it !== surface }.filter {
                it.background != null && it.width >= surface.width * .90f && it.height >= surface.height * .75f
            }.toMutableList()
            if (surface !== measuredSurface) {
                nested += generateSequence(measuredSurface) { it.parent as? View }
                    .takeWhile { it !== surface }.filter { it.background != null && it.width >= surface.width * .90f }
            }
            val operationRows = if (commentAction) listOf(actions) else rows.asSequence()
                .filter { it.band.role == ShareRowRole.ACTIONS && withinShareView(it.view, surface) }
                .map { it.view }.plus(actions).distinct().toList()
            if (surface.background is SharePlatterDrawable ||
                apply(dialog, surface, nested.distinct(), contacts, actions, operationRows, hostActivity, resolver, commentAction)) {
                result = Result.APPLIED
                finish()
            } else {
                result = Result.ERROR
                finish()
            }
        }

        override fun run() {
            if (!done && dialog.isShowing && root.isAttachedToWindow) runCatching { scan() }
                .onFailure { result = Result.ERROR }
            finish()
        }

        override fun onViewAttachedToWindow(view: View) {
            result = Result.NO_ROWS
            view.viewTreeObserver.addOnPreDrawListener(this)
        }
        override fun onViewDetachedFromWindow(view: View) = finish()

        private fun finish() {
            if (done) return
            done = true
            mainHandler.removeCallbacks(this)
            root.removeOnAttachStateChangeListener(this)
            if (root.viewTreeObserver.isAlive) root.viewTreeObserver.removeOnPreDrawListener(this)
            HostTrace.recordWindow(root, TraceKind.SHARE_SHEET, dialog.javaClass.name,
                result.code, counts[0], counts[1], counts[2], width, height)
            if (result == Result.NO_ROWS || result == Result.NO_SURFACE) lastRows.take(4).forEach { row ->
                HostTrace.recordWindow(root, TraceKind.SHARE_ROW, row.type, row.view.height)
            }
        }
    }

    private fun parents(view: View) = generateSequence(view.parent as? View) { it.parent as? View }

    private fun isNativeSheetCarrier(view: View): Boolean = runCatching {
        val params = view.layoutParams ?: return@runCatching false
        val behavior = params.javaClass.getMethod("getBehavior").invoke(params) ?: return@runCatching false
        generateSequence<Class<*>>(behavior.javaClass) { it.superclass }.any {
            it.name == "com.google.android.material.bottomsheet.BottomSheetBehavior"
        }
    }.getOrDefault(false)

    private data class CommentShell(val surface: View, val coveringFaces: List<View>)

    private fun findCommentShell(root: View, contacts: View, actions: View, width: Int, height: Int): CommentShell? {
        val actionPath = generateSequence(actions) { it.parent as? View }.toSet()
        val branch = parents(contacts).takeWhile { it !== root }.toList()
        val outer = branch.firstOrNull { view ->
            view.javaClass.name == COMMENT_ACTION_LIST && view in actionPath &&
                (view.parent as? View)?.javaClass?.name != COMMENT_ACTION_LIST
        } as? ViewGroup ?: return null
        val inner = branch.firstOrNull { it.parent === outer && it.javaClass.name == COMMENT_ACTION_LIST } ?: return null
        val panel = outer.parent as? ViewGroup ?: return null
        val carrier = panel.parent as? FrameLayout ?: return null
        if ((carrier.parent as? View)?.javaClass?.name != COORDINATOR ||
            (!isNativeSheetCarrier(carrier) && !hasResourceName(carrier, "efw"))) return null
        if (!isPortraitShareSheet(outer.width, outer.height, width, height)) return null
        val surfaceBounds = Rect()
        if (!outer.getGlobalVisibleRect(surfaceBounds)) return null
        val faceBounds = Rect()
        val tolerance = (6 * outer.resources.displayMetrics.density).roundToInt()
        val coveringFaces = listOf(carrier, panel, inner)
        if (!coveringFaces.all { face ->
            face.getGlobalVisibleRect(faceBounds) && isCommentShareFaceBand(outer.width,
                surfaceBounds.top, surfaceBounds.bottom, face.width, faceBounds.top, faceBounds.bottom, tolerance)
        }) return null
        return CommentShell(outer, coveringFaces)
    }

    private fun hasResourceName(view: View, name: String): Boolean = runCatching {
        view.resources.getResourceEntryName(view.id) == name
    }.getOrDefault(false)

    private fun findCommentActions(root: View, width: Int): View? {
        val queue = ArrayDeque<View>().apply { add(root) }
        repeat(240) {
            val view = queue.removeFirstOrNull() ?: return null
            if (!view.isShown) return@repeat
            if (view.javaClass.name == COMMENT_ACTION_LIST && view.width >= width * .75f && view.height > 0) return view
            if (view is ViewGroup) for (index in 0 until view.childCount) queue.addLast(view.getChildAt(index))
        }
        return null
    }

    private fun apply(dialog: Dialog, content: View, nestedFaces: List<View>, contacts: View, actions: View, operationRows: List<View>,
        hostActivity: Activity?, resolver: VideoSurfaceResolver?, commentAction: Boolean, commentShell: CommentShell? = null): Boolean {
        val changes = mutableListOf<BackgroundChange>()
        val rowClips = mutableListOf<RowClip>()
        val nativeFill = sequenceOf(content.background).plus(nestedFaces.asSequence().map { it.background })
            .mapNotNull { background ->
                when (background) {
                    is ColorDrawable -> background.color
                    is GradientDrawable -> background.color?.defaultColor
                    else -> null
                }
            }.firstOrNull { Color.alpha(it) >= 0xcc }
        val nativeDark = runCatching {
            Class.forName("com.ss.android.ugc.aweme.setting.TiktokSkinHelper", false, content.javaClass.classLoader)
                .getMethod("isNightMode").invoke(null) as Boolean
        }.getOrElse {
            nativeFill?.let { Color.luminance(it) < .5f }
                ?: (content.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES)
        }
        val density = content.resources.displayMetrics.density
        val options = HostAppearanceReader.last?.options.orEmpty()
        val color = GlassColorChoice.from(options)
        val dark = color.isDark { nativeDark }
        val material = ShareSheetMaterial.from(options)
        val handle = if (commentAction) Color.TRANSPARENT else if (dark) 0x669d9da5 else 0x55747480
        val platter = SharePlatterDrawable(density, material, color, dark, handle)
        val foreground = ShareSheetForeground(content, contacts, actions, operationRows, dark, !color.adaptive, commentAction)
        val groupColor = if (dark) 0x70252528 else 0x65ffffff
        val shellAppearance = commentShell?.let { CommentShellAppearance(it, platter) }
        val capture = if (material.finish.samplesBackdrop) {
            ShareSheetCapture(dialog, content, hostActivity, resolver, { content.background === platter }, platter::setBackdrop)
        } else null
        fun change(view: View, background: Drawable, clearTint: Boolean = false) {
            changes += BackgroundChange(view, view.background, background, clearTint, view.backgroundTintList)
            if (clearTint) view.backgroundTintList = null
            view.setBackgroundPreservingPadding(background)
        }
        fun restore() {
            capture?.close()
            runCatching { foreground.close() }
            platter.clearBackdrop()
            shellAppearance?.close()
            rowClips.asReversed().forEach { runCatching { it.restore() } }
            rowClips.clear()
            changes.asReversed().forEach { change ->
                if (change.view.background === change.applied) {
                    runCatching { change.view.setBackgroundPreservingPadding(change.native) }
                    if (change.clearedTint && change.view.backgroundTintList == null) change.view.backgroundTintList = change.nativeTint
                }
            }
            changes.clear()
        }
        try {
            if (shellAppearance != null) shellAppearance.start() else {
                change(content, platter, clearTint = true)
                nestedFaces.forEach { change(it, ColorDrawable(Color.TRANSPARENT), clearTint = true) }
            }
            val inset = (12 * density).roundToInt()
            val rowInset = (2 * density).roundToInt()
            val radius = 16 * density
            for (row in if (commentAction) listOf(contacts) else listOf(contacts) + operationRows) {
                val group = GradientDrawable().apply {
                    setColor(groupColor)
                    cornerRadius = radius
                }
                change(row, InsetDrawable(group, inset, rowInset, inset, rowInset))
                val clip = RowClip(row, inset, rowInset, radius, (6 * density).roundToInt())
                rowClips += clip
                clip.install()
            }
        } catch (_: Exception) {
            restore()
            return false
        }
        val detachListener = object : View.OnAttachStateChangeListener {
            override fun onViewAttachedToWindow(view: View) = Unit
            override fun onViewDetachedFromWindow(view: View) {
                view.removeOnAttachStateChangeListener(this)
                restore()
            }
        }
        content.addOnAttachStateChangeListener(detachListener)
        foreground.start()
        capture?.start()
        return true
    }

    private class CommentShellAppearance(private val shell: CommentShell, platter: Drawable) :
        ViewTreeObserver.OnPreDrawListener {
        private class Face(val view: View, val applied: Drawable) {
            private var native = view.background
            private var tint = view.backgroundTintList
            private var nativeForeground: Drawable? = null

            fun apply() {
                if (view.background !== applied) {
                    native = view.background
                    view.setBackgroundPreservingPadding(applied)
                }
                view.backgroundTintList?.let {
                    tint = it
                    view.backgroundTintList = null
                }
                view.foreground?.takeIf { !view.isClickable && !it.isStateful }?.let {
                    nativeForeground = it
                    view.foreground = null
                }
            }

            fun restore() {
                if (view.background === applied) {
                    view.setBackgroundPreservingPadding(native)
                    if (view.backgroundTintList == null) view.backgroundTintList = tint
                }
                if (view.foreground == null) nativeForeground?.let { view.foreground = it }
            }
        }

        private val observer = shell.surface.viewTreeObserver
        private val faces = listOf(Face(shell.surface, platter)) +
            shell.coveringFaces.map { Face(it, ColorDrawable(Color.TRANSPARENT)) }

        fun start() {
            faces.forEach(Face::apply)
            observer.addOnPreDrawListener(this)
        }

        override fun onPreDraw(): Boolean {
            if (shell.surface.isShown) faces.forEach { runCatching { it.apply() } }
            return true
        }

        fun close() {
            if (observer.isAlive) observer.removeOnPreDrawListener(this)
            faces.asReversed().forEach { runCatching { it.restore() } }
        }
    }

    private fun findRows(root: View, windowWidth: Int): List<Row> {
        val queue = ArrayDeque<View>()
        queue.addLast(root)
        val rows = mutableListOf<Row>()
        val bounds = Rect()
        repeat(240) {
            val view = queue.removeFirstOrNull() ?: return rows
            if (!view.isShown) return@repeat
            val type = generateSequence<Class<*>>(view.javaClass) { it.superclass }.firstOrNull { it.name == RECYCLER }
            if (type != null || view is HorizontalScrollView) {
                if (view.width < windowWidth * .72f || view.height <= 0 || !view.getGlobalVisibleRect(bounds) ||
                    bounds.height() < view.height * .75f) return@repeat
                var rowType = view.javaClass.name
                val role = if (type == null) ShareRowRole.OTHER else runCatching {
                    val adapter = type.getMethod("getAdapter").invoke(view) ?: return@runCatching null
                    val adapterName = adapter.javaClass.name
                    rowType = adapterName
                    when {
                        adapterName.startsWith(CONTACTS) && adapterName.contains("SharePanelHeadAdapter") -> ShareRowRole.CONTACTS
                        adapterName == ACTIONS -> ShareRowRole.ACTIONS
                        else -> {
                            val scrollable = view.canScrollHorizontally(1) || view.canScrollHorizontally(-1) || runCatching {
                                val layout = type.getMethod("getLayoutManager").invoke(view)
                                layout?.javaClass?.getMethod("canScrollHorizontally")?.invoke(layout) == true
                            }.getOrDefault(false)
                            ShareRowRole.OTHER.takeIf { scrollable }
                        }
                    }
                }.getOrNull() ?: return@repeat
                rows += Row(view, ShareRowBand(bounds.top, bounds.bottom, role), rowType)
            } else if (view is ViewGroup) {
                for (index in 0 until view.childCount) queue.addLast(view.getChildAt(index))
            }
        }
        return rows
    }

    private fun View.setBackgroundPreservingPadding(drawable: Drawable?) {
        val start = paddingStart
        val top = paddingTop
        val end = paddingEnd
        val bottom = paddingBottom
        background = drawable
        if (start != paddingStart || top != paddingTop || end != paddingEnd || bottom != paddingBottom) {
            setPaddingRelative(start, top, end, bottom)
        }
    }

    private data class BackgroundChange(val view: View, val native: Drawable?, val applied: Drawable,
        val clearedTint: Boolean, val nativeTint: ColorStateList?)

    private class RowClip(private val view: View, inset: Int, rowInset: Int, radius: Float, gap: Int) {
        private val nativeOutline = view.outlineProvider
        private val nativeClip = view.clipToOutline
        private val nativeStart = view.paddingStart
        private val nativeEnd = view.paddingEnd
        private val start = shareGroupPadding(nativeStart, inset, gap)
        private val end = shareGroupPadding(nativeEnd, inset, gap)
        private val outline = object : ViewOutlineProvider() {
            override fun getOutline(view: View, outline: android.graphics.Outline) {
                if (view.width > inset * 2 && view.height > rowInset * 2) {
                    outline.setRoundRect(inset, rowInset, view.width - inset, view.height - rowInset, radius)
                } else outline.setEmpty()
            }
        }

        fun install() {
            view.outlineProvider = outline
            view.clipToOutline = true
            if (view.paddingStart != start || view.paddingEnd != end) {
                view.setPaddingRelative(start, view.paddingTop, end, view.paddingBottom)
            }
        }

        fun restore() {
            if (view.outlineProvider === outline) {
                view.outlineProvider = nativeOutline
                view.clipToOutline = nativeClip
            }
            val currentStart = view.paddingStart
            val currentEnd = view.paddingEnd
            val restoreStart = if (currentStart == start) nativeStart else currentStart
            val restoreEnd = if (currentEnd == end) nativeEnd else currentEnd
            if (restoreStart != currentStart || restoreEnd != currentEnd) {
                view.setPaddingRelative(restoreStart, view.paddingTop, restoreEnd, view.paddingBottom)
            }
        }
    }

    private class SharePlatterDrawable(private val density: Float, private val material: ShareSheetMaterial, private val color: GlassColorChoice,
        private val dark: Boolean, private val handle: Int) : Drawable() {
        private val paint = Paint(Paint.ANTI_ALIAS_FLAG)
        private val path = Path()
        private val shape = ContinuousRoundedRectangle(topStart = 34.dp, topEnd = 34.dp, bottomStart = 30.dp, bottomEnd = 30.dp)
        private val backdrop = if (material.finish.samplesBackdrop) ShareSheetBackdrop(material, density) else null

        fun setBackdrop(bitmap: Bitmap): Int {
            backdrop?.update(bitmap, bounds.width(), bounds.height())
            invalidateSelf()
            return backdrop?.effectCode ?: 0
        }

        fun clearBackdrop() = backdrop?.update(null, 0, 0)

        override fun onBoundsChange(bounds: Rect) {
            backdrop?.resize(bounds.width(), bounds.height())
            val side = 8 * density
            path.rewind()
            val width = bounds.width() - side * 2
            if (width <= 0 || bounds.height() <= 0) return
            val outline = shape.createOutline(Size(width, bounds.height().toFloat()), LayoutDirection.Ltr, Density(density))
            if (outline is Outline.Generic) {
                path.set(outline.path.asAndroidPath())
                path.offset(bounds.left + side, bounds.top.toFloat())
            } else {
                path.addRoundRect(bounds.left + side, bounds.top.toFloat(), bounds.right - side, bounds.bottom.toFloat(),
                    30 * density, 30 * density, Path.Direction.CW)
            }
        }

        override fun draw(canvas: Canvas) {
            val saved = canvas.save()
            canvas.clipPath(path)
            val sampled = backdrop?.draw(canvas, bounds.left, bounds.top) == true
            paint.color = material.tint(dark, sampled, color)
            canvas.drawPath(path, paint)
            canvas.restoreToCount(saved)
            if (sampled && material.finish == CommentFinish.Liquid) {
                val rim = canvas.save()
                canvas.clipPath(path)
                paint.color = if (dark) 0x35ffffff else 0x60ffffff
                paint.style = Paint.Style.STROKE
                paint.strokeWidth = 1.5f * density
                canvas.drawPath(path, paint)
                paint.style = Paint.Style.FILL
                canvas.restoreToCount(rim)
            }
            paint.color = handle
            val center = bounds.exactCenterX()
            canvas.drawRoundRect(center - 29 * density, bounds.top + 6 * density, center + 29 * density,
                bounds.top + 10 * density, 2 * density, 2 * density, paint)
        }

        override fun setAlpha(alpha: Int) = Unit
        override fun setColorFilter(colorFilter: ColorFilter?) = Unit
        @Suppress("OVERRIDE_DEPRECATION")
        override fun getOpacity(): Int = PixelFormat.TRANSLUCENT
    }
}
