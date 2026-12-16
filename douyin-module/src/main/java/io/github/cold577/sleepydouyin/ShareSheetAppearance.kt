package io.github.cold577.sleepydouyin

import android.app.Dialog
import android.content.res.Configuration
import android.graphics.Canvas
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
import android.view.View
import android.view.ViewGroup
import android.view.ViewTreeObserver
import android.widget.FrameLayout
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Outline
import androidx.compose.ui.graphics.asAndroidPath
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import com.kyant.capsule.ContinuousRoundedRectangle

internal fun isPortraitShareSheet(width: Int, height: Int, windowWidth: Int, windowHeight: Int): Boolean =
    windowWidth > 0 && windowHeight > windowWidth && width >= windowWidth * .85f &&
        height in (windowHeight * .16f).toInt()..(windowHeight * .72f).toInt()

internal object ShareSheetAppearance {
    const val DIALOG = "com.ss.android.ugc.aweme.im.share.aweme.only.sharepanel.ui.SharePanelDialog"
    const val BOTTOM_SHEET = "com.google.android.material.bottomsheet.BottomSheetDialog"
    private const val ACTIONS = "com.ss.android.ugc.aweme.im.share.aweme.only.sharepanel.ui.ShareFunctionAdapter"
    private const val CONTACTS = "com.ss.android.ugc.aweme.im.sdk.share.panel.adapter."
    private const val RECYCLER = "androidx.recyclerview.widget.RecyclerView"

    fun install(dialog: Dialog, content: View) {
        if (dialog.javaClass.name != DIALOG || !dialog.isShowing || content.background is SharePlatterDrawable ||
            HostAppearanceReader.last?.flag("share_sheet_appearance") == false) return
        val windowRoot = dialog.window?.peekDecorView() ?: return
        val carrier = content.parent as? FrameLayout ?: return
        if (content.rootView !== windowRoot) return
        var attempts = 0
        val observer = windowRoot.viewTreeObserver
        observer.addOnPreDrawListener(object : ViewTreeObserver.OnPreDrawListener {
            override fun onPreDraw(): Boolean {
                val done = dialog.isShowing && runCatching { apply(content, carrier, windowRoot) }.getOrDefault(false)
                if ((done || !dialog.isShowing || ++attempts >= 12) && observer.isAlive) {
                    observer.removeOnPreDrawListener(this)
                }
                return true
            }
        })
    }

    private fun apply(content: View, carrier: FrameLayout, windowRoot: View): Boolean {
        if (content.background is SharePlatterDrawable) return true
        if (!content.isAttachedToWindow || content.parent !== carrier || !content.isShown ||
            !isPortraitShareSheet(content.width, content.height, windowRoot.width, windowRoot.height)) return false
        val rows = findRows(content)
        val contacts = rows.first ?: return false
        val actions = rows.second ?: return false
        if (contacts === actions || contacts.height == 0 || actions.height == 0) return false
        val actionAncestors = generateSequence(actions.parent as? View) { it.parent as? View }
            .takeWhile { it !== content }.toSet()
        val nestedFaces = generateSequence(contacts.parent as? View) { it.parent as? View }
            .takeWhile { it !== content }.filter { candidate ->
                candidate in actionAncestors && candidate.background != null &&
                    candidate.width >= content.width * .90f && candidate.height >= content.height * .85f
            }.toList()
        val changes = mutableListOf<BackgroundChange>()
        val nativeFill = sequenceOf(content.background).plus(nestedFaces.asSequence().map { it.background })
            .mapNotNull { background ->
                when (background) {
                    is ColorDrawable -> background.color
                    is GradientDrawable -> background.color?.defaultColor
                    else -> null
                }
            }.firstOrNull { Color.alpha(it) >= 0xcc }
        val dark = nativeFill?.let { Color.luminance(it) < .5f } ?: runCatching {
            Class.forName("com.ss.android.ugc.aweme.setting.TiktokSkinHelper", false, content.javaClass.classLoader)
                .getMethod("isNightMode").invoke(null) as Boolean
        }.getOrElse {
            content.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES
        }
        val density = content.resources.displayMetrics.density
        val contour = if (dark) 0xec222224.toInt() else 0xf5f2f2f7.toInt()
        val groupColor = if (dark) 0x22ffffff else 0xbdffffff.toInt()
        fun change(view: View, background: Drawable) {
            changes += BackgroundChange(view, view.background, background)
            view.setBackgroundPreservingPadding(background)
        }
        fun restore() {
            changes.asReversed().forEach { change ->
                if (change.view.background === change.applied) {
                    runCatching { change.view.setBackgroundPreservingPadding(change.native) }
                }
            }
            changes.clear()
        }
        try {
            change(carrier, ColorDrawable(Color.TRANSPARENT))
            change(content, SharePlatterDrawable(density, contour, if (dark) 0x669d9da5 else 0x55747480))
            nestedFaces.forEach { change(it, ColorDrawable(Color.TRANSPARENT)) }
            val inset = (12 * density).toInt()
            val rowInset = (2 * density).toInt()
            for (row in listOf(contacts, actions)) {
                val group = GradientDrawable().apply {
                    setColor(groupColor)
                    cornerRadius = 16 * density
                }
                change(row, InsetDrawable(group, inset, rowInset, inset, rowInset))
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
        return true
    }

    private fun findRows(root: View): Pair<View?, View?> {
        val queue = ArrayDeque<View>()
        queue.addLast(root)
        var contacts: View? = null
        var actions: View? = null
        repeat(160) {
            val view = queue.removeFirstOrNull() ?: return contacts to actions
            if (!view.isShown) return@repeat
            val type = generateSequence<Class<*>>(view.javaClass) { it.superclass }.firstOrNull { it.name == RECYCLER }
            if (type != null) {
                val adapter = type.getMethod("getAdapter").invoke(view)?.javaClass?.name.orEmpty()
                if (contacts == null && adapter.startsWith(CONTACTS) && adapter.contains("SharePanelHeadAdapter")) contacts = view
                if (actions == null && adapter == ACTIONS) actions = view
                if (contacts != null && actions != null) return contacts to actions
            } else if (view is ViewGroup) {
                for (index in 0 until view.childCount) queue.addLast(view.getChildAt(index))
            }
        }
        return contacts to actions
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

    private data class BackgroundChange(val view: View, val native: Drawable?, val applied: Drawable)

    private class SharePlatterDrawable(private val density: Float, private val fill: Int, private val handle: Int) : Drawable() {
        private val paint = Paint(Paint.ANTI_ALIAS_FLAG)
        private val path = Path()
        private val shape = ContinuousRoundedRectangle(topStart = 34.dp, topEnd = 34.dp, bottomStart = 30.dp, bottomEnd = 30.dp)

        override fun onBoundsChange(bounds: Rect) {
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
            paint.color = fill
            canvas.drawPath(path, paint)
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
