package io.github.cold577.sleepydouyin

import android.view.View
import android.view.ViewGroup
import android.graphics.Rect

/** Native 41.0.0 action containers from the supplied APK's device contract.
 * Resolve inside the current item and forward the host's own click only. */
internal object NativeFeedActions {
    fun resolve(scene: () -> View?, action: String, afterAction: () -> Unit): DockAction? {
        val (id, label, icon) = when (action) {
            "like" -> Triple("gv8", "点赞", 12)
            "comment" -> Triple("comment_container", "评论", 5)
            "collect" -> Triple("d_k", "收藏", 13)
            "share" -> Triple("share_container", "分享", 14)
            else -> return null
        }
        fun find(node: View, targetId: Int): View? {
            if (!node.isAttachedToWindow || node.visibility != View.VISIBLE || node.alpha <= 0f ||
                !node.getGlobalVisibleRect(Rect())) return null
            if (node.id == targetId && node.isClickable && node.isEnabled) return node
            if (node is ViewGroup) for (i in node.childCount - 1 downTo 0) find(node.getChildAt(i), targetId)?.let { return it }
            return null
        }
        fun target(): View? {
            val root = scene()?.takeIf { it.isAttachedToWindow && it.isShown } ?: return null
            // Read the pager's current geometry at tap time. A bitmap producer or
            // a previously scanned holder can still belong to the outgoing video.
            var pager: ViewGroup? = null
            fun visit(node: View) {
                if (pager != null || node.visibility != View.VISIBLE || node.alpha <= 0f ||
                    !node.getGlobalVisibleRect(Rect())) return
                if (node.javaClass.name == "com.ss.android.ugc.aweme.common.widget.RTViewPager" && node is ViewGroup) {
                    pager = node; return
                }
                if (node is ViewGroup) for (i in node.childCount - 1 downTo 0) visit(node.getChildAt(i))
            }
            visit(root)
            val activeItem = pager?.let { owner ->
                (0 until owner.childCount).map { owner.getChildAt(it) }
                    .filter { it.visibility == View.VISIBLE && it.alpha > 0f }
                    .maxByOrNull { child -> Rect().let { bounds ->
                        if (child.getGlobalVisibleRect(bounds)) bounds.width().toLong() * bounds.height() else 0L
                    } }
            } ?: root
            val targetId = root.hostId(id)
            return if (targetId != 0) find(activeItem, targetId) else null
        }
        // Keep the home shortcut tappable through a holder rebind. Resolve the
        // current native control now; never capture a feed item or cache a miss.
        return DockAction(label, icon) {
            if (target()?.performClick() == true) afterAction()
            else {
                afterAction()
                scene()?.postOnAnimation { target()?.performClick(); afterAction() }
            }
        }
    }
}
