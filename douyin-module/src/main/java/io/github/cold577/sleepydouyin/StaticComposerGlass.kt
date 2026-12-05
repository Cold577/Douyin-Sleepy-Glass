package io.github.cold577.sleepydouyin

import android.content.res.ColorStateList
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.view.View
import android.view.ViewOutlineProvider
import android.widget.EditText

/** Keep the native input above the comment sheet's existing glass surface. */
internal class StaticComposerGlass {
    private data class SavedFill(val original: Drawable?, val applied: Drawable)
    private val fills = LinkedHashMap<View, SavedFill>()
    private var field: View? = null
    private var originalOutline: ViewOutlineProvider? = null
    private var originalClip = false
    private var edit: EditText? = null
    private var originalText: ColorStateList? = null
    private var originalHint: ColorStateList? = null
    private var appliedText: ColorStateList? = null
    private var appliedHint: ColorStateList? = null

    fun attach(composer: View, surrounds: List<View>, field: View?, input: EditText?, dark: Boolean) {
        val currentViews = (surrounds + listOfNotNull(composer, field, input)).toSet()
        if (this.field !== field) restoreFieldOutline()
        val stale = fills.entries.iterator()
        while (stale.hasNext()) {
            val (view, saved) = stale.next()
            if (view in currentViews) continue
            if (view.background === saved.applied) view.background = saved.original
            stale.remove()
        }
        surrounds.forEach { makeTransparent(it) }
        // Some 41.3 builds keep the white fill on the composer root and expose
        // no separate background field. Give the root a restrained translucent
        // surface as a fallback. When a field exists, keep the root transparent
        // so the root and field do not stack two translucent layers.
        if (field == null) applySurface(composer, dark) else makeTransparent(composer)
        if (input != null && input !== field) makeTransparent(input)
        if (field != null) {
            if (this.field !== field) {
                this.field = field
                originalOutline = field.outlineProvider
                originalClip = field.clipToOutline
            }
            val color = if (dark) 0x1FFFFFFF else 0x102C2C2E
            val current = fills[field]?.takeIf { field.background === it.applied }?.applied as? GradientDrawable
            if (current != null) {
                if (current.color?.defaultColor != color) current.setColor(color)
            } else {
                val density = field.resources.displayMetrics.density
                val surface = GradientDrawable().apply {
                    setColor(color)
                    cornerRadius = 16f * density
                }
                replaceFill(field, surface)
            }
            field.outlineProvider = ViewOutlineProvider.BACKGROUND
            field.clipToOutline = true
        }
        styleInput(input, dark)
    }

    fun clear() {
        restoreInput()
        restoreFieldOutline()
        fills.forEach { (view, saved) -> if (view.background === saved.applied) view.background = saved.original }
        fills.clear()
    }

    private fun makeTransparent(view: View) {
        val saved = fills[view]
        if (saved != null && view.background === saved.applied &&
            saved.applied is ColorDrawable && saved.applied.color == Color.TRANSPARENT) return
        replaceFill(view, ColorDrawable(Color.TRANSPARENT))
    }

    private fun applySurface(view: View, dark: Boolean) {
        val density = view.resources.displayMetrics.density
        val color = if (dark) 0x1AFFFFFF else 0x182C2C2E
        val current = fills[view]?.takeIf { view.background === it.applied }?.applied as? GradientDrawable
        if (current != null) {
            if (current.color?.defaultColor != color) current.setColor(color)
            current.cornerRadius = 16f * density
            return
        }
        replaceFill(view, GradientDrawable().apply {
            setColor(color)
            cornerRadius = 16f * density
        })
    }

    private fun replaceFill(view: View, applied: Drawable) {
        val saved = fills[view]
        val original = if (saved != null && view.background === saved.applied) saved.original else view.background
        fills[view] = SavedFill(original, applied)
        val left = view.paddingLeft
        val top = view.paddingTop
        val right = view.paddingRight
        val bottom = view.paddingBottom
        val relative = view.isPaddingRelative
        val start = view.paddingStart
        val end = view.paddingEnd
        view.background = applied
        if (view.paddingLeft != left || view.paddingTop != top || view.paddingRight != right || view.paddingBottom != bottom) {
            if (relative) view.setPaddingRelative(start, top, end, bottom)
            else view.setPadding(left, top, right, bottom)
        }
    }

    private fun restoreFieldOutline() {
        field?.let { view ->
            if (view.outlineProvider === ViewOutlineProvider.BACKGROUND) {
                view.outlineProvider = originalOutline
                view.clipToOutline = originalClip
            }
        }
        field = null
        originalOutline = null
    }

    private fun styleInput(input: EditText?, dark: Boolean) {
        if (edit !== input) {
            restoreInput()
            edit = input
            originalText = input?.textColors
            originalHint = input?.hintTextColors
        } else if (input != null) {
            if (appliedText != null && input.textColors !== appliedText) originalText = input.textColors
            if (appliedHint != null && input.hintTextColors !== appliedHint) originalHint = input.hintTextColors
        }
        if (input == null) return
        val text = if (dark) 0xE6FFFFFF.toInt() else 0xE6242830.toInt()
        val hint = if (dark) 0xC2FFFFFF.toInt() else 0xBD242830.toInt()
        if (input.currentTextColor != text) {
            input.setTextColor(text)
            appliedText = input.textColors
        }
        if (input.currentHintTextColor != hint) {
            input.setHintTextColor(hint)
            appliedHint = input.hintTextColors
        }
    }

    private fun restoreInput() {
        edit?.let { input ->
            if (input.textColors === appliedText) originalText?.let(input::setTextColor)
            if (input.hintTextColors === appliedHint) originalHint?.let(input::setHintTextColor)
        }
        edit = null
        originalText = null
        originalHint = null
        appliedText = null
        appliedHint = null
    }
}
