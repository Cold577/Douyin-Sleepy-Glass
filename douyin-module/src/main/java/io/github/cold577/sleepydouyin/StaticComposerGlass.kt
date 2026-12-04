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

    fun attach(composer: View, parent: View?, field: View?, input: EditText?, dark: Boolean) {
        val currentViews = listOfNotNull(composer, parent, field).toSet()
        if (this.field !== field) restoreFieldOutline()
        val stale = fills.entries.iterator()
        while (stale.hasNext()) {
            val (view, saved) = stale.next()
            if (view in currentViews) continue
            if (view.background === saved.applied) view.background = saved.original
            stale.remove()
        }
        if (parent != null && parent !== composer && parent !== field) makeTransparent(parent)
        if (composer !== field) makeTransparent(composer)
        if (field != null) {
            if (this.field !== field) {
                this.field = field
                originalOutline = field.outlineProvider
                originalClip = field.clipToOutline
            }
            // The reference capture measures a pill about 14% lighter than the sheet behind it
            // (sheet ~#2B, bar ~#4A), which is white at 0x24 over that base. Below that the
            // field reads as bare video and stops looking like glass, so the bar keeps the
            // measured alpha and stays translucent rather than a solid plate.
            val color = if (dark) 0x24FFFFFF else 0x1CFFFFFF
            val current = fills[field]?.takeIf { field.background === it.applied }?.applied as? GradientDrawable
            if (current != null) {
                if (current.color?.defaultColor != color) current.setColor(color)
            } else {
                val density = field.resources.displayMetrics.density
                val surface = GradientDrawable().apply {
                    setColor(color)
                    cornerRadius = 24f * density
                    setStroke((density * .5f).toInt().coerceAtLeast(1), 0x28FFFFFF)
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
        if (saved != null && view.background === saved.applied) return
        replaceFill(view, ColorDrawable(Color.TRANSPARENT))
    }

    private fun replaceFill(view: View, applied: Drawable) {
        fills[view] = SavedFill(view.background, applied)
        view.background = applied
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
        val hint = if (dark) 0xADFFFFFF.toInt() else 0xA6242830.toInt()
        if (input.currentTextColor != text) input.setTextColor(text)
        if (input.currentHintTextColor != hint) input.setHintTextColor(hint)
        appliedText = input.textColors
        appliedHint = input.hintTextColors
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
