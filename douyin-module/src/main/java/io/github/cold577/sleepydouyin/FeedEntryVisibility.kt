package io.github.cold577.sleepydouyin

import android.view.View
import android.widget.TextView
import java.util.WeakHashMap

/** Hide only APK-verified feed controls; leave avatar, follow and music owners intact. */
internal class FeedEntryVisibility(private val ids: HostResourceIds) {
    private enum class Kind(val visibility: Int) {
        LIVE_AVATAR(View.GONE), DAILY_RING(View.INVISIBLE), DAILY_LABEL(View.INVISIBLE), LISTEN(View.GONE),
    }
    private data class Hidden(val kind: Kind, var hostVisibility: Int)
    private val hidden = WeakHashMap<View, Hidden>()
    private var hideAvatar = false
    private var hideDaily = false
    private var hideListen = false

    fun update(nodes: List<View>, hideAvatar: Boolean, hideDaily: Boolean, hideListen: Boolean) {
        this.hideAvatar = hideAvatar
        this.hideDaily = hideDaily
        this.hideListen = hideListen
        refresh()
        if (!hideAvatar && !hideDaily && !hideListen) return
        for (node in nodes) {
            if (node.visibility != View.VISIBLE || hidden.containsKey(node)) continue
            val kind = kind(node) ?: continue
            hidden[node] = Hidden(kind, node.visibility)
            node.visibility = kind.visibility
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
            } else if (view.visibility != state.kind.visibility) {
                state.hostVisibility = view.visibility
                if (view.visibility == View.VISIBLE) view.visibility = state.kind.visibility
            }
        }
    }

    private fun kind(view: View): Kind? {
        if (hideListen && ids.feedListenEntry != 0 && view.id == ids.feedListenEntry &&
            view.javaClass.name == "androidx.constraintlayout.widget.ConstraintLayout" &&
            ids.feedListenLabel != 0 && view.findViewById<View>(ids.feedListenLabel) is TextView &&
            inFeed(view, allowOverlay = true)) {
            return Kind.LISTEN
        }
        if (hideAvatar && view.javaClass.simpleName.contains("LiveCircleView") && inFeed(view)) return Kind.LIVE_AVATAR
        if (!hideDaily || ids.authorAvatarRoot == 0) return null
        val entry = when {
            view.id == ids.authorDailyRing &&
                view.javaClass.name == "com.ss.android.ugc.aweme.closefriends.colorring.ColorRingView" -> Kind.DAILY_RING
            view is TextView && view.text?.toString()?.trim() in dailyLabels -> Kind.DAILY_LABEL
            else -> return null
        }
        return entry.takeIf { inAuthorAvatar(view, ids) }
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

    private fun inFeed(view: View, allowOverlay: Boolean = false): Boolean {
        var parent = view.parent as? View
        while (parent != null) {
            if (parent.javaClass.name == "com.ss.android.ugc.aweme.common.widget.RTViewPager") return true
            if (allowOverlay && ids.homeFeedPager != 0 && ids.feedPagerParent != 0 &&
                parent.id == ids.feedPagerParent && parent.findViewById<View>(ids.homeFeedPager) != null) return true
            parent = parent.parent as? View
        }
        return false
    }

    private fun restoreView(view: View, state: Hidden) {
        if (view.visibility == state.kind.visibility) view.visibility = state.hostVisibility
    }

    fun restore() {
        hidden.forEach { (view, state) -> restoreView(view, state) }
        hidden.clear()
        hideAvatar = false
        hideDaily = false
        hideListen = false
    }

    private companion object {
        val dailyLabels = setOf("限时日常", "日常", "限时", "查看日常", "查看限时日常")
    }
}
