package io.github.cold577.sleepydouyin

import android.view.View
import android.view.ViewGroup

/** Native 41.0.0 action containers from the supplied APK's device contract.
 * Resolve inside the current item and forward the host's own click only. */
internal object NativeFeedActions {
    fun resolve(item: View?, action: String, afterAction: () -> Unit): DockAction? {
        if (item == null) return null
        val (id, label, icon) = when (action) {
            "like" -> Triple(2131374302, "点赞", 12)
            "comment" -> Triple(2131371378, "评论", 5)
            "collect" -> Triple(2131371037, "收藏", 13)
            "share" -> Triple(2131401927, "分享", 14)
            else -> return null
        }
        fun find(node: View): View? {
            if (!node.isShown || node.alpha <= 0f || ScreenGeometry.bounds(node) == null) return null
            if (node.id == id && node.isClickable && node.isEnabled) return node
            if (node is ViewGroup) for (i in node.childCount - 1 downTo 0) find(node.getChildAt(i))?.let { return it }
            return null
        }
        if (find(item) == null) return null
        return DockAction(label, icon) { find(item)?.performClick(); afterAction() }
    }
}
