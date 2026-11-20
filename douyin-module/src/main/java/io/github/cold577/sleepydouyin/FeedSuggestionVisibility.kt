package io.github.cold577.sleepydouyin

import android.view.View
import android.view.ViewGroup
import java.util.WeakHashMap

/** Only suppress the observed feed recommendation row; preserve the host's other controls. */
internal class FeedSuggestionVisibility {
    private val hidden = WeakHashMap<View, Int>()
    fun update(nodes: List<View>, hideSuggestions: Boolean, hideCollections: Boolean) {
        fun shouldHide(row: View): Boolean = if (hasCollection(row)) hideCollections else hideSuggestions
        // A recycled row can switch between collection and another recommendation.
        for (row in hidden.keys.toList()) {
            if (!row.isAttachedToWindow || !shouldHide(row)) restoreRow(row)
        }
        for (node in nodes) {
            val hostIds = HostResources.ids(node.resources)
            if (hostIds.suggestionRow == 0 || node.id != hostIds.suggestionRow) continue
            val parent = node.parent as? View ?: continue
            if (parent.id != hostIds.suggestionHost || parent.parent !is View ||
                (parent.parent as View).javaClass.name != "com.ss.android.ugc.aweme.feed.ui.PenetrateTouchRelativeLayout") continue
            if (node.visibility == View.VISIBLE && shouldHide(node)) {
                hidden.putIfAbsent(node, node.visibility)
                node.visibility = View.GONE
            }
        }
    }

    private fun hasCollection(row: View): Boolean {
        fun visit(view: View): Boolean {
            if (view !== row && view.visibility != View.VISIBLE) return false
            if (view.id == HostResources.ids(view.resources).collectionRow && view is android.widget.LinearLayout && view.height > 0) return true
            if (view is ViewGroup) for (i in 0 until view.childCount) if (visit(view.getChildAt(i))) return true
            return false
        }
        return visit(row)
    }

    private fun restoreRow(view: View) {
        val visibility = hidden.remove(view) ?: return
        if (view.visibility == View.GONE) view.visibility = visibility
    }

    fun restore() { hidden.keys.toList().forEach(::restoreRow) }
}
