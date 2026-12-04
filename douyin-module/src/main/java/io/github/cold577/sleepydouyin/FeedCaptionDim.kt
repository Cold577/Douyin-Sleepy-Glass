package io.github.cold577.sleepydouyin

import android.view.View
import android.widget.TextView
import java.util.WeakHashMap

/**
 * Fades the feed caption (文案) on its own. The author line, the counts and the right-side
 * controls keep their host alpha, and a caption the host re-animates is re-faded from its new
 * base value so recycled holders cannot leave one line brighter than the next.
 */
internal class FeedCaptionDim(private val ids: HostResourceIds) {
    private class Entry(var base: Float)
    private val dimmed = WeakHashMap<View, Entry>()
    private var target = 1f

    fun update(nodes: List<View>, dimPercent: Int) {
        target = (1f - dimPercent / 100f).coerceIn(0f, 1f)
        refresh()
        if (target >= 1f || ids.videoDesc == 0) return
        for (node in nodes) {
            if (node !is TextView || node.id != ids.videoDesc || !inFeed(node)) continue
            val entry = dimmed[node]
            if (entry == null) {
                if (node.alpha == target) continue
                dimmed[node] = Entry(node.alpha)
                node.alpha = target
            } else if (node.alpha != target) {
                entry.base = node.alpha
                node.alpha = target
            }
        }
    }

    /** A recycled holder can restore the caption between scans. Touch only known targets. */
    fun refresh() {
        if (dimmed.isEmpty()) return
        val iterator = dimmed.entries.iterator()
        while (iterator.hasNext()) {
            val (view, entry) = iterator.next()
            if (!view.isAttachedToWindow) { iterator.remove(); continue }
            if (target >= 1f) {
                view.alpha = entry.base
                iterator.remove()
            } else if (view.alpha != target) {
                entry.base = view.alpha
                view.alpha = target
            }
        }
    }

    fun restore() {
        target = 1f
        dimmed.forEach { (view, entry) -> view.alpha = entry.base }
        dimmed.clear()
    }

    private fun inFeed(view: View): Boolean = generateSequence(view.parent as? View) { it.parent as? View }.any {
        it.javaClass.name == "com.ss.android.ugc.aweme.common.widget.RTViewPager" ||
            (ids.homeFeedPager != 0 && it.id == ids.homeFeedPager)
    }
}
