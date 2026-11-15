package io.github.cold577.sleepydouyin

import android.graphics.Rect
import android.os.SystemClock
import android.view.View
import android.widget.EditText

/** Hide home-only controls while native input/sheets cover the retained home row.
 * A covered native row can still be attached, shown and fully opaque. */
internal class HostPresentationGate(private val root: View) {
    private var inputSeenAt = Long.MIN_VALUE
    private var sheetSeenAt = Long.MIN_VALUE
    var hidden = false
        private set
    var layoutFrozen = false
        private set

    fun update(nodes: List<View>) {
        val now = SystemClock.uptimeMillis()
        val rootBounds = ScreenGeometry.bounds(root) ?: return
        val sheet = nodes.any { node ->
            node.javaClass.name == "com.ss.android.ugc.aweme.comment.widget.CommentNestedLayout" &&
                Rect().let { node.getGlobalVisibleRect(it) && it.height() >= node.height * .25f && node.alpha >= .05f }
        }
        val input = nodes.any { node -> node is EditText &&
            Rect().let { node.getGlobalVisibleRect(it) && it.bottom > rootBounds.top + rootBounds.height() / 2 } }
        if (sheet) sheetSeenAt = now
        if (input) inputSeenAt = now
        fun recent(at: Long, duration: Long) = at != Long.MIN_VALUE && now - at < duration
        hidden = sheet || input || recent(inputSeenAt, 900)
        layoutFrozen = hidden || recent(sheetSeenAt, 1200)
    }
}
