package io.github.cold577.sleepydouyin

import android.content.res.ColorStateList
import android.os.SystemClock
import android.view.View
import android.view.ViewGroup
import android.view.ViewTreeObserver
import android.widget.ImageView
import android.widget.TextView
import java.util.WeakHashMap

internal fun shareNeutralLightness(argb: Int, dark: Boolean): Float? {
    val red = (argb ushr 16) and 255
    val green = (argb ushr 8) and 255
    val blue = argb and 255
    if (argb ushr 24 < 64 || !isShareNeutral(argb)) return null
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
    private val actions: View, private val dark: Boolean) :
    ViewTreeObserver.OnPreDrawListener {
    private data class Change(val original: ColorStateList, val applied: ColorStateList)
    private data class Entry(val view: View, val inRow: Boolean)
    private val changes = WeakHashMap<View, Change>()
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
        changes.forEach { (view, change) ->
            if (view.colors() === change.applied) runCatching { view.setColors(change.original) }
        }
        changes.clear()
    }

    private fun update() {
        val queue = ArrayDeque<Entry>().apply { add(Entry(sheet, false)) }
        repeat(160) {
            val (view, insideRow) = queue.removeFirstOrNull() ?: return
            if (!view.isShown) return@repeat
            if (view is TextView || (view is ImageView && !insideRow && view.imageTintList != null)) {
                val source = view.colors() ?: return@repeat
                if (source === changes[view]?.applied) return@repeat
                val targetLightness = shareNeutralLightness(source.defaultColor, dark) ?: return@repeat
                if (source.isStateful && guardedStates.any { state ->
                        !isShareNeutral(source.getColorForState(state, source.defaultColor))
                    }) return@repeat
                val tint = source.withLStar(targetLightness)
                changes[view] = Change(source, tint)
                view.setColors(tint)
            } else if (view is ViewGroup) {
                val inRow = insideRow || view === contacts || view === actions
                for (index in 0 until view.childCount) queue.addLast(Entry(view.getChildAt(index), inRow))
            }
        }
    }

    private fun View.colors(): ColorStateList? = when (this) {
        is TextView -> textColors
        is ImageView -> imageTintList
        else -> null
    }

    private fun View.setColors(colors: ColorStateList) {
        when (this) {
            is TextView -> setTextColor(colors)
            is ImageView -> imageTintList = colors
        }
    }

    companion object {
        private val guardedStates = arrayOf(intArrayOf(-android.R.attr.state_enabled),
            intArrayOf(android.R.attr.state_enabled, android.R.attr.state_selected),
            intArrayOf(android.R.attr.state_enabled, android.R.attr.state_pressed))
    }
}
