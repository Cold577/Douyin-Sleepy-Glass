package io.github.cold577.sleepydouyin

import android.content.res.ColorStateList
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Rect
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.VectorDrawable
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

internal fun isCommentShareGlyphLabel(label: CharSequence): Boolean = when (label.toString().trim()) {
    "复制该评论", "作品回复" -> true
    else -> false
}

private fun isShareNeutral(argb: Int): Boolean {
    val red = (argb ushr 16) and 255
    val green = (argb ushr 8) and 255
    val blue = argb and 255
    return maxOf(red, green, blue) - minOf(red, green, blue) <= 26
}

internal class ShareSheetForeground(private val sheet: View, private val contacts: View,
    private val actions: View, private val operationRows: List<View>, private val dark: Boolean, private val fixedColor: Boolean,
    private val verticalActions: Boolean = false) :
    ViewTreeObserver.OnPreDrawListener {
    private data class Change(val original: ColorStateList?, val applied: ColorStateList)
    private data class Entry(val view: View, val inRow: Boolean)
    private data class ChipChange(val background: Drawable, val originalTint: ColorStateList?, val appliedTint: ColorStateList)
    private val changes = WeakHashMap<View, Change>()
    private val hints = WeakHashMap<EditText, Change>()
    private val chips = WeakHashMap<View, ChipChange>()
    private val backgroundSamples = WeakHashMap<Drawable, Int>()
    private val iconSources = WeakHashMap<ImageView, Drawable>()
    private val iconSamples = WeakHashMap<Drawable, Int>()
    private var probe: Bitmap? = null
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
        backgroundSamples.clear()
        iconSources.clear()
        iconSamples.clear()
        probe?.recycle()
        probe = null
    }

    private fun update() {
        val footer = composer.update()
        if (!fixedColor && !dark && !verticalActions && footer == null) return
        val queue = ArrayDeque<Entry>().apply { add(Entry(sheet, false)) }
        if (footer != null && !withinShareView(footer, sheet)) queue.add(Entry(footer, false))
        val headerVisible = sheet.getGlobalVisibleRect(headerBounds)
        val density = sheet.resources.displayMetrics.density
        repeat(320) {
            val (view, insideRow) = queue.removeFirstOrNull() ?: return
            if (!view.isShown) return@repeat
            val inComposer = footer != null && withinShareView(view, footer)
            val inContacts = insideRow && withinShareView(view, contacts)
            val isOperationRow = view in operationRows
            val inActions = (insideRow || isOperationRow) && !inContacts && operationRows.any { withinShareView(view, it) }
            if (inActions && (dark || verticalActions)) {
                if (verticalActions && view is ViewGroup && view !== actions && view.width >= sheet.width * .75f &&
                    view.height >= 42 * density) styleActionGroup(view)
                if (view is ImageView) {
                    val recolored = styleNeutralActionIcon(view, density, verticalActions && isCommentShareGlyph(view, density))
                    if (!verticalActions) styleActionChip(view, density, recolored)
                }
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
            val verticalLabel = verticalActions && !inContacts
            if ((view is TextView && (fixedColor || dark || inComposer || verticalLabel)) || headerGlyph || verticalIcon) {
                val source = view.colors()
                if (source != null && source === changes[view]?.applied) return@repeat
                val tint = when {
                    (headerGlyph && source == null) || (view is EditText && inComposer) ->
                        ColorStateList.valueOf(if (dark) Color.WHITE else 0xff242429.toInt())
                    source == null -> return@repeat
                    view is TextView && dark && (inActions ||
                        verticalLabel && view.text.toString().trim() == "分享评论给") && isShareActionLabel(source.defaultColor) -> {
                        if (Color.luminance(source.defaultColor) > .56f && Color.alpha(source.defaultColor) >= 220) return@repeat
                        darkActionLabel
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
                val inRow = insideRow || view === contacts || isOperationRow
                for (index in 0 until view.childCount) queue.addLast(Entry(view.getChildAt(index), inRow))
            }
        }
    }

    private fun isShareActionLabel(color: Int): Boolean {
        val red = Color.red(color)
        val green = Color.green(color)
        val blue = Color.blue(color)
        return maxOf(red, green, blue) - minOf(red, green, blue) <= 48
    }

    private fun isCommentShareGlyph(view: ImageView, density: Float): Boolean {
        val row = generateSequence(view.parent as? ViewGroup) { it.parent as? ViewGroup }
            .take(3).firstOrNull { it.width >= sheet.width * .75f && it.height in (32 * density).toInt()..(72 * density).toInt() }
            ?: return false
        val queue = ArrayDeque<View>().apply { add(row) }
        repeat(24) {
            val child = queue.removeFirstOrNull() ?: return false
            if (child is TextView && isCommentShareGlyphLabel(child.text)) return true
            if (child is ViewGroup) for (index in 0 until child.childCount) queue.add(child.getChildAt(index))
        }
        return false
    }

    private fun styleNeutralActionIcon(view: ImageView, density: Float, confirmedGlyph: Boolean): Boolean {
        val drawable = view.drawable ?: return false
        val appliedInk = if (dark) lightActionInk else darkActionInk
        if (changes[view]?.applied === appliedInk && view.imageTintList === appliedInk) {
            if (iconSources[view] === drawable) return true
            view.imageTintList = changes.remove(view)?.original
        }
        val vector = drawable is VectorDrawable || drawable.javaClass.name == "androidx.vectordrawable.graphics.drawable.VectorDrawableCompat"
        if (!vector && !confirmedGlyph) return false
        if (view.width !in ((if (confirmedGlyph) 12 else 16) * density).toInt()..(72 * density).toInt()) return false
        val tint = view.imageTintList
        if (tint?.isStateful == true && guardedStates.any { !isShareNeutral(tint.getColorForState(it, tint.defaultColor)) }) return false
        val ink = tint?.defaultColor ?: iconSamples.getOrPut(drawable) { sample(drawable, icon = true) ?: 0 }
        if (!isShareNeutral(ink) || Color.alpha(ink) < 96) return false
        if (verticalActions && shareNeutralLightness(ink, dark) == null) return true
        changes[view] = Change(tint, appliedInk)
        iconSources[view] = drawable
        view.imageTintList = appliedInk
        return true
    }

    private fun styleActionGroup(view: View) {
        val background = view.background as? GradientDrawable ?: return
        if (background.cornerRadius <= 0f) return
        styleNeutralFill(view, background, if (dark) 0xff323236.toInt() else 0xfff2f2f5.toInt(), darken = dark)
    }

    private fun styleActionChip(view: ImageView, density: Float, lightIcon: Boolean) {
        val background = view.background ?: return
        if (view.width < 34 * density || view.width > 72 * density ||
            kotlin.math.abs(view.height - view.width) > 4 * density) return
        val knownCircle = background is GradientDrawable &&
            (background.shape == GradientDrawable.OVAL || background.cornerRadius >= view.width * .35f)
        if (!knownCircle && sample(background, icon = false) == null) return
        styleNeutralFill(view, background, shareActionChipTone(if (lightIcon) Color.WHITE else view.imageTintList?.defaultColor), darken = true)
    }

    private fun styleNeutralFill(view: View, background: Drawable, tone: Int, darken: Boolean) {
        val previous = chips[view]
        if (previous != null && view.backgroundTintList === previous.appliedTint) {
            if (background === previous.background) return
            view.backgroundTintList = previous.originalTint
        }
        chips.remove(view)
        val fill = view.backgroundTintList?.defaultColor ?: (background as? GradientDrawable)?.color?.defaultColor
            ?: sample(background, icon = false) ?: return
        val luminance = Color.luminance(fill)
        if (!isShareNeutral(fill) || Color.alpha(fill) < 0xc0 || (if (darken) luminance < .72f else luminance > .24f)) return
        val tint = ColorStateList.valueOf(tone)
        chips[view] = ChipChange(background, view.backgroundTintList, tint)
        view.backgroundTintList = tint
    }

    private fun sample(drawable: Drawable, icon: Boolean): Int? {
        if (!icon) backgroundSamples[drawable]?.let { return it.takeIf { color -> color != 0 } }
        val image = probe ?: Bitmap.createBitmap(16, 16, Bitmap.Config.ARGB_8888).also { probe = it }
        image.eraseColor(Color.TRANSPARENT)
        val bounds = Rect(drawable.bounds)
        try {
            drawable.setBounds(0, 0, 16, 16)
            drawable.draw(Canvas(image))
        } finally { drawable.bounds = bounds }
        if (!icon) {
            val center = image.getPixel(8, 8)
            val circle = Color.alpha(image.getPixel(0, 0)) < 96 && Color.alpha(center) >= 192 &&
                image.getPixel(8, 4) == center && image.getPixel(4, 8) == center
            val result = if (circle) center else 0
            backgroundSamples[drawable] = result
            return result.takeIf { it != 0 }
        }
        var ink: Int? = null
        for (row in 0..15) for (column in 0..15) {
            val color = image.getPixel(column, row)
            if (Color.alpha(color) < 96) continue
            if (!isShareNeutral(color)) return null
            ink = color
        }
        return ink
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
        private val darkActionLabel = ColorStateList(arrayOf(intArrayOf(-android.R.attr.state_enabled), intArrayOf()),
            intArrayOf(0xff919198.toInt(), 0xffececf0.toInt()))
        private val lightActionInk = ColorStateList.valueOf(0xffececf0.toInt())
        private val darkActionInk = ColorStateList.valueOf(0xff242429.toInt())
        private val guardedStates = arrayOf(intArrayOf(-android.R.attr.state_enabled),
            intArrayOf(android.R.attr.state_enabled, android.R.attr.state_selected),
            intArrayOf(android.R.attr.state_enabled, android.R.attr.state_pressed))
    }
}

internal fun shareActionChipTone(ink: Int?): Int {
    if (ink == null) return 0xff9999a2.toInt()
    val max = maxOf((ink ushr 16) and 255, (ink ushr 8) and 255, ink and 255)
    return if (max < 130) 0xffa4a4ab.toInt() else 0xff424249.toInt()
}
