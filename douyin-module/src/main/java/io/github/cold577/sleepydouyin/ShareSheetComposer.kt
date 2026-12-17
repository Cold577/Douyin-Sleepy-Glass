package io.github.cold577.sleepydouyin

import android.graphics.Color
import android.graphics.Rect
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.InsetDrawable
import android.view.View
import android.view.ViewGroup
import android.widget.EditText
import kotlin.math.roundToInt

internal fun withinShareView(view: View, ancestor: View): Boolean =
    generateSequence(view) { it.parent as? View }.any { it === ancestor }

internal fun isShareComposerBand(width: Int, height: Int, sheetWidth: Int, editorY: Int, contactsBottom: Int,
    density: Float): Boolean = density > 0f && sheetWidth > 0 && width >= sheetWidth * .85f && height >= 44 * density &&
    height <= 220 * density && editorY >= contactsBottom - 8 * density

internal class ShareSheetComposer(private val sheet: View, private val contacts: View, private val actions: View,
    private val dark: Boolean) {
    private data class Change(val view: View, val original: Drawable?, val applied: Drawable)
    private var current: View? = null
    private val changes = mutableListOf<Change>()

    fun update(): View? {
        val previous = current
        if (previous != null && previous.isAttachedToWindow && previous.isShown &&
            changes.firstOrNull()?.let { it.view.background === it.applied } == true) return previous
        close()
        val footer = find() ?: return null
        val density = sheet.resources.displayMetrics.density
        val panel = GradientDrawable().apply {
            cornerRadius = 18 * density
            setColor(if (dark) 0xf028282b.toInt() else 0xf4f2f2f6.toInt())
        }
        val margin = (12 * density).roundToInt()
        replace(footer, InsetDrawable(panel, margin, 0, margin, (3 * density).roundToInt()))
        if (footer is ViewGroup) for (index in 0 until footer.childCount) {
            val child = footer.getChildAt(index)
            if (child is ViewGroup && child.width >= footer.width * .93f && child.height >= footer.height * .82f &&
                neutralFill(child.background)) replace(child, ColorDrawable(Color.TRANSPARENT))
        }
        current = footer
        return footer
    }

    fun close() {
        changes.asReversed().forEach { if (it.view.background === it.applied) setBackground(it.view, it.original) }
        changes.clear()
        current = null
    }

    private fun find(): View? {
        val root = sheet.rootView
        val density = sheet.resources.displayMetrics.density
        val contactsBounds = Rect()
        if (!contacts.getGlobalVisibleRect(contactsBounds)) return null
        val editorBounds = Rect()
        fun valid(footer: View, editor: EditText): Boolean = footer !== sheet && footer !== root &&
            !withinShareView(contacts, footer) && !withinShareView(actions, footer) &&
            editor.getGlobalVisibleRect(editorBounds) && isShareComposerBand(footer.width, footer.height, sheet.width,
                editorBounds.centerY(), contactsBounds.bottom, density)
        val id = root.resources.getIdentifier("postscript_container", "id", sheet.context.packageName)
        if (id != 0) root.findViewById<View>(id)?.takeIf { it.isShown }?.let { known ->
            known.editor()?.takeIf { valid(known, it) }?.let { return known }
        }
        val editor = sheet.editor() ?: return null
        val candidates = generateSequence(editor.parent as? View) { it.parent as? View }
            .takeWhile { it !== sheet && it !== root }.filter { valid(it, editor) }.toList()
        return candidates.firstOrNull {
            it.javaClass.name == "com.ss.android.ugc.aweme.im.share.postscriptpanel.IMSharePostscriptPanel"
        } ?: candidates.lastOrNull { it.background != null }
    }

    private fun View.editor(): EditText? {
        val queue = ArrayDeque<View>().apply { add(this@editor) }
        repeat(120) {
            val view = queue.removeFirstOrNull() ?: return null
            if (!view.isShown || view === contacts || view === actions) return@repeat
            if (view is EditText && view.isEnabled && view.onCheckIsTextEditor()) return view
            if (view is ViewGroup) for (index in 0 until view.childCount) queue.addLast(view.getChildAt(index))
        }
        return null
    }

    private fun replace(view: View, drawable: Drawable) {
        changes += Change(view, view.background, drawable)
        setBackground(view, drawable)
    }

    private fun neutralFill(drawable: Drawable?): Boolean {
        val color = when (drawable) {
            is ColorDrawable -> drawable.color
            is GradientDrawable -> drawable.color?.defaultColor
            else -> null
        } ?: return false
        val red = Color.red(color)
        val green = Color.green(color)
        val blue = Color.blue(color)
        return Color.alpha(color) >= 0xc0 && maxOf(red, green, blue) - minOf(red, green, blue) <= 32
    }

    private fun setBackground(view: View, drawable: Drawable?) {
        val start = view.paddingStart
        val top = view.paddingTop
        val end = view.paddingEnd
        val bottom = view.paddingBottom
        view.background = drawable
        if (start != view.paddingStart || top != view.paddingTop || end != view.paddingEnd || bottom != view.paddingBottom) {
            view.setPaddingRelative(start, top, end, bottom)
        }
    }
}
