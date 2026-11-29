package io.github.cold577.sleepydouyin

import android.view.View
import android.view.ViewGroup
import java.util.WeakHashMap

/** Only suppress the observed feed recommendation row; preserve the host's other controls. */
internal class FeedSuggestionVisibility {
    private val hidden = WeakHashMap<View, Int>()
    fun update(nodes: List<View>, hideSuggestions: Boolean, hideCollections: Boolean) {
        fun shouldHide(row: View): Boolean = when (kind(row)) {
            Kind.SUGGESTION -> hideSuggestions
            Kind.COLLECTION -> hideCollections
            null -> false
        }
        // A recycled row can switch between collection and another recommendation.
        for (row in hidden.keys.toList()) {
            if (!row.isAttachedToWindow || !shouldHide(row)) restoreRow(row)
        }
        for (node in nodes) {
            if (node.visibility == View.VISIBLE && shouldHide(node)) {
                hidden.putIfAbsent(node, node.visibility)
                node.visibility = View.GONE
            }
        }
    }

    private enum class Kind { SUGGESTION, COLLECTION }

    private fun kind(view: View): Kind? {
        val ids = HostResources.ids(view.resources)
        val parent = view.parent as? View ?: return null
        val grandparent = parent.parent as? View ?: return null
        if (ids.suggestionRow != 0 && view.id == ids.suggestionRow && parent.id == ids.suggestionHost &&
            grandparent.javaClass.name == "com.ss.android.ugc.aweme.feed.ui.PenetrateTouchRelativeLayout") {
            return if (hasCollection(view)) Kind.COLLECTION else Kind.SUGGESTION
        }
        if (view.id != SEARCH_CARD_413 && view.id != CHAPTER_CARD_413) return null
        if (!HostResources.matches(view.resources, "41.3.0")) return null
        val feed = generateSequence(grandparent) { it.parent as? View }
            .firstOrNull { it.id == ids.feedForeground } ?: return null
        if (ids.feedForeground == 0 || feed.width <= 0) return null
        return when {
            view.id == SEARCH_CARD_413 && parent.id == SEARCH_HOST_413 && grandparent.id == SEARCH_GROUP_413 &&
                (grandparent.parent as? View)?.id == SEARCH_ROW_413 -> Kind.SUGGESTION
            view.id == CHAPTER_CARD_413 && view is android.widget.LinearLayout && parent.id == CHAPTER_HOST_413 &&
                grandparent.id == AUTHOR_ACCESSORIES_413 &&
                (grandparent.parent as? View)?.javaClass?.name == "com.ss.android.ugc.aweme.feed.ui.FeedAuthorInfoLayout" -> Kind.COLLECTION
            else -> null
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

    private companion object {
        const val SEARCH_CARD_413 = 0x7f0a2685
        const val SEARCH_HOST_413 = 0x7f0a154e
        const val SEARCH_GROUP_413 = 0x7f0a1664
        const val SEARCH_ROW_413 = 0x7f0a156f
        const val CHAPTER_CARD_413 = 0x7f0a2692
        const val CHAPTER_HOST_413 = 0x7f0a1e54
        const val AUTHOR_ACCESSORIES_413 = 0x7f0a67ad
    }
}
