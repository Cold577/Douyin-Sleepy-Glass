package io.github.cold577.sleepydouyin

import android.content.res.ColorStateList
import android.graphics.Color
import android.graphics.Rect
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.os.SystemClock
import android.view.View
import android.view.ViewGroup
import android.view.ViewTreeObserver
import android.widget.ImageView
import android.widget.EditText
import android.widget.TextView
import java.util.WeakHashMap

internal fun shareNeutralLightness(argb: Int, dark: Boolean): Float? {
    val red = (argb ushr 16) and 255
    val green = (argb ushr 8) and 255
    val blue = argb and 255
    if (argb ushr 24 < 36 || !isShareNeutral(argb)) return null
    val brightness = (red + green + blue) / 765f
    return when {
        dark && brightness < .54f -> 95f - brightness * 40f
        !dark && brightness > .46f -> 15f + (1f - brightness) * 52f
        else -> null
    }
}

private fun isShareNeutral(argb: Int): Boolean {
    val red = (argb ushr 16) and 255
    val green = (argb ushr 8) and 255
    val blue = argb and 255
    return maxOf(red, green, blue) - minOf(red, green, blue) <= 26
}

internal class ShareSheetForeground(private val sheet: View, private val contacts: View,
    private val actions: View, private val dark: Boolean, private val fixedColor: Boolean,
    private val verticalActions: Boolean = false) :
    ViewTreeObserver.OnPreDrawListener {
    private data class Change(val original: ColorStateList?, val applied: ColorStateList)
    private data class Entry(val view: View, val inRow: Boolean)
    private data class ChipChange(val background: Drawable, val originalTint: ColorStateList?, val appliedTint: ColorStateList)
    private val changes = WeakHashMap<View, Change>()
    private val hints = WeakHashMap<EditText, Change>()
    private val chips = WeakHashMap<View, ChipChange>()
    private val composer = ShareSheetComposer(sheet, contacts, actions, dark)
    private val headerBounds = Rect()
    private val iconBounds = Rect()
    private var nextScan = 0L

    fun start() {
        sheet.viewTreeObserver.addOnPreDrawListener(this)
        runCatching { update() }
    }

    override fun onPreDraw(): Boolean {
        val now = SystemClock.uptimeMillis()
        if (now >= nextScan && sheet.hasWindowFocus()) {
            nextScan = now + 160L
            runCatching { update() }
        }
        return true
    }

    fun close() {
        if (sheet.viewTreeObserver.isAlive) sheet.viewTreeObserver.removeOnPreDrawListener(this)
        composer.close()
        changes.forEach { (view, change) ->
            if (view.colors() === change.applied) runCatching { view.setColors(change.original) }
        }
        changes.clear()
        hints.forEach { (view, change) ->
            if (view.hintTextColors === change.applied) change.original?.let(view::setHintTextColor)
        }
        hints.clear()
        chips.forEach { (view, change) ->
            if (view.backgroundTintList === change.appliedTint) view.backgroundTintList = change.originalTint
        }
        chips.clear()
    }

    private fun update() {
        val footer = composer.update()
        if (!fixedColor && !dark && footer == null) return
        val queue = ArrayDeque<Entry>().apply { add(Entry(sheet, false)) }
        if (footer != null && !withinShareView(footer, sheet)) queue.add(Entry(footer, false))
        val headerVisible = sheet.getGlobalVisibleRect(headerBounds)
        val density = sheet.resources.displayMetrics.density
        repeat(160) {
            val (view, insideRow) = queue.removeFirstOrNull() ?: return
            if (!view.isShown) return@repeat
            val inComposer = footer != null && withinShareView(view, footer)
            val inContacts = insideRow && withinShareView(view, contacts)
            val inActions = (insideRow || view === actions) && !inContacts && withinShareView(view, actions)
            if (dark && inActions) {
                if (verticalActions && view is ViewGroup && view !== actions && view.width >= sheet.width * .75f &&
                    view.height >= 42 * density) styleActionGroup(view)
                else if (!verticalActions && view is ImageView) styleActionChip(view, density)
            }
            if (view is EditText && inComposer) {
                val nativeHint = view.hintTextColors
                if (nativeHint != null && nativeHint !== hints[view]?.applied) {
                    val tint = ColorStateList.valueOf(if (dark) 0xffb9b9be.toInt() else 0xff68686e.toInt())
                    hints[view] = Change(nativeHint, tint)
                    view.setHintTextColor(tint)
                }
            }
            val headerGlyph = (fixedColor || dark) && view is ImageView && !insideRow && !inComposer && headerVisible &&
                view.getGlobalVisibleRect(iconBounds) && iconBounds.height() <= 48 * density &&
                iconBounds.width() <= 48 * density && iconBounds.centerY() <= headerBounds.top + 52 * density &&
                iconBounds.centerX() >= headerBounds.right - 56 * density
            val verticalIcon = verticalActions && inActions && view is ImageView && view.imageTintList != null
            if ((view is TextView && (fixedColor || dark || inComposer)) || headerGlyph || verticalIcon) {
                val source = view.colors()
                if (source != null && source === changes[view]?.applied) return@repeat
                val tint = when {
                    (headerGlyph && source == null) || (view is EditText && inComposer) ->
                        ColorStateList.valueOf(if (dark) Color.WHITE else 0xff242429.toInt())
                    source == null -> return@repeat
                    inActions && dark && view is TextView && isShareNeutral(source.defaultColor) -> {
                        if (Color.luminance(source.defaultColor) > .56f && Color.alpha(source.defaultColor) >= 220) return@repeat
                        ColorStateList.valueOf(0xffececf0.toInt())
                    }
                    headerGlyph && isShareNeutral(source.defaultColor) ->
                        ColorStateList.valueOf(if (dark) 0xffececf0.toInt() else 0xff242429.toInt())
                    source.isStateful && guardedStates.any { !isShareNeutral(source.getColorForState(it, source.defaultColor)) } -> return@repeat
                    else -> {
                        val target = shareNeutralLightness(source.defaultColor, dark) ?: return@repeat
                        source.withLStar(target)
                    }
                }
                changes[view] = Change(source, tint)
                view.setColors(tint)
            } else if (view is ViewGroup) {
                val inRow = insideRow || view === contacts || view === actions
                for (index in 0 until view.childCount) queue.addLast(Entry(view.getChildAt(index), inRow))
            }
        }
    }

    private fun styleActionGroup(view: View) {
        val background = view.background as? GradientDrawable ?: return
        if (background.cornerRadius <= 0f) return
        styleLightFill(view, background, 0xff323236.toInt())
    }

    private fun styleActionChip(view: ImageView, density: Float) {
        val background = view.background as? GradientDrawable ?: return
        if (view.width < 34 * density || view.width > 72 * density ||
            kotlin.math.abs(view.height - view.width) > 4 * density ||
            (background.shape != GradientDrawable.OVAL && background.cornerRadius < view.width * .35f)) return
        styleLightFill(view, background, shareActionChipTone(view.imageTintList?.defaultColor))
    }

    private fun styleLightFill(view: View, background: GradientDrawable, tone: Int) {
        val previous = chips[view]
        if (previous != null && view.backgroundTintList === previous.appliedTint) {
            if (background === previous.background) return
            view.backgroundTintList = previous.originalTint
        }
        chips.remove(view)
        val fill = view.backgroundTintList?.defaultColor ?: background.color?.defaultColor ?: return
        if (!isShareNeutral(fill) || Color.luminance(fill) < .72f || Color.alpha(fill) < 0xc0) return
        val tint = ColorStateList.valueOf(tone)
        chips[view] = ChipChange(background, view.backgroundTintList, tint)
        view.backgroundTintList = tint
    }

    private fun View.colors(): ColorStateList? = when (this) {
        is TextView -> textColors
        is ImageView -> imageTintList
        else -> null
    }

    private fun View.setColors(colors: ColorStateList?) {
        when (this) {
            is TextView -> if (colors != null) setTextColor(colors)
            is ImageView -> imageTintList = colors
        }
    }

    companion object {
        private val guardedStates = arrayOf(intArrayOf(-android.R.attr.state_enabled),
            intArrayOf(android.R.attr.state_enabled, android.R.attr.state_selected),
            intArrayOf(android.R.attr.state_enabled, android.R.attr.state_pressed))
    }
}

internal fun shareActionChipTone(ink: Int?): Int {
    if (ink == null) return 0xffb8b8bf.toInt()
    val max = maxOf((ink ushr 16) and 255, (ink ushr 8) and 255, ink and 255)
    return if (max < 130) 0xffa4a4ab.toInt() else 0xff424249.toInt()
}
