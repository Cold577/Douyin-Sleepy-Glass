package io.github.cold577.sleepydouyin

import android.view.View
import android.widget.TextView
import java.util.WeakHashMap

/** Hide only APK-verified feed controls; leave avatar, follow and music owners intact. */
internal class FeedEntryVisibility(private val ids: HostResourceIds) {
    private enum class Kind { DAILY_RING, DAILY_LABEL, LISTEN }
    private data class Hidden(val kind: Kind, var hostVisibility: Int)
    private val hidden = WeakHashMap<View, Hidden>()
    private var hideDaily = false
    private var hideListen = false

    fun update(nodes: List<View>, hideDaily: Boolean, hideListen: Boolean) {
        this.hideDaily = hideDaily
        this.hideListen = hideListen
        refresh()
        if (!hideDaily && !hideListen) return
        for (node in nodes) {
            if (node.visibility != View.VISIBLE || hidden.containsKey(node)) continue
            val kind = kind(node) ?: continue
            hidden[node] = Hidden(kind, node.visibility)
            // INVISIBLE preserves the host's avatar/follow anchoring and feed geometry.
            node.visibility = View.INVISIBLE
        }
    }

    /** A recycled holder can re-show an entry between scans. Check only known targets. */
    fun refresh() {
        val iterator = hidden.entries.iterator()
        while (iterator.hasNext()) {
            val (view, state) = iterator.next()
            if (!view.isAttachedToWindow || kind(view) != state.kind) {
                restoreView(view, state)
                iterator.remove()
            } else if (view.visibility != View.INVISIBLE) {
                // Retain host-driven GONE during rebind; disabling must not revive it.
                state.hostVisibility = view.visibility
                if (view.visibility == View.VISIBLE) view.visibility = View.INVISIBLE
            }
        }
    }

    private fun kind(view: View): Kind? {
        if (hideListen && ids.feedListenEntry != 0 && view.id == ids.feedListenEntry &&
            view.javaClass.name == "androidx.constraintlayout.widget.ConstraintLayout" &&
            ids.feedListenLabel != 0 && view.findViewById<View>(ids.feedListenLabel) is TextView && inFeed(view)) {
            return Kind.LISTEN
        }
        if (!hideDaily || ids.authorAvatarRoot == 0 || !inAuthorAvatar(view, ids)) return null
        if (ids.authorDailyRing != 0 && view.id == ids.authorDailyRing &&
            view.javaClass.name == "com.ss.android.ugc.aweme.closefriends.colorring.ColorRingView") return Kind.DAILY_RING
        // Some host configurations add a text badge dynamically inside the same avatar.
        if (view is TextView && view.text?.toString()?.trim() in dailyLabels) return Kind.DAILY_LABEL
        return null
    }

    private fun inAuthorAvatar(view: View, ids: HostResourceIds): Boolean {
        var owner = view.parent as? View
        repeat(8) {
            val current = owner ?: return false
            if (current.id == ids.authorAvatarRoot) return ids.authorAvatar != 0 &&
                current.findViewById<View>(ids.authorAvatar) != null && inFeed(current)
            owner = current.parent as? View
        }
        return false
    }

    private fun inFeed(view: View): Boolean {
        var parent = view.parent as? View
        while (parent != null) {
            if (parent.javaClass.name == "com.ss.android.ugc.aweme.common.widget.RTViewPager") return true
            parent = parent.parent as? View
        }
        return false
    }

    private fun restoreView(view: View, state: Hidden) {
        if (view.visibility == View.INVISIBLE) view.visibility = state.hostVisibility
    }

    fun restore() {
        hidden.forEach { (view, state) -> restoreView(view, state) }
        hidden.clear()
        hideDaily = false
        hideListen = false
    }

    private companion object {
        val dailyLabels = setOf("限时日常", "日常", "限时", "查看日常", "查看限时日常")
    }
}
