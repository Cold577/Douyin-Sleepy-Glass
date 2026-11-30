package io.github.cold577.sleepydouyin

import android.view.View
import android.view.ViewGroup
import android.graphics.Rect

/** Native 41.0.0 action containers from the supplied APK's device contract.
 * Resolve inside the current item and forward the host's own click only. */
internal object NativeFeedActions {
    private data class ActionSpec(val id: String, val label: String, val icon: Int)
    private val forwardingClick = ThreadLocal.withInitial { false }

    fun resolve(scene: () -> View?, action: String, hiddenAction: (String) -> View?,
        afterAction: () -> Unit): DockAction? {
        val spec = actionSpec(action) ?: return null
        return DockAction(spec.label, spec.icon) {
            val currentScene = scene()
            if (currentScene != null && findTarget(currentScene, action, hiddenAction)?.performForwardedClick() == true) {
                afterAction()
            } else {
                afterAction()
                currentScene?.postOnAnimation {
                    currentScene.let { findTarget(it, action, hiddenAction)?.performForwardedClick(); afterAction() }
                }
            }
        }
    }

    fun isForwardingClick(): Boolean = forwardingClick.get() == true

    fun available(scene: () -> View?, action: String, hiddenAction: (String) -> View?): Boolean {
        val currentScene = scene() ?: return false
        return findTarget(currentScene, action, hiddenAction) != null
    }

    private fun findTarget(scene: View, action: String, hiddenAction: (String) -> View?): View? {
        val spec = actionSpec(action) ?: return null
        fun clickableTarget(node: View): View? {
            if (node.isAttachedToWindow && node.isEnabled && node.isClickable) return node
            if (node is ViewGroup) for (index in 0 until node.childCount) {
                clickableTarget(node.getChildAt(index))?.let { return it }
            }
            return null
        }
        fun find(node: View, targetId: Int, hiddenByModule: Boolean = false): View? {
            if (!node.isAttachedToWindow) return null
            val hidden = hiddenByModule || node.visibility != View.VISIBLE
            if (!hidden && (node.visibility != View.VISIBLE || node.alpha <= 0f || !node.getGlobalVisibleRect(Rect()))) return null
            if (node.id == targetId && node.isEnabled) return node
            if (node is ViewGroup) for (i in node.childCount - 1 downTo 0) find(node.getChildAt(i), targetId, hidden)?.let { return it }
            return null
        }
        val root = scene.takeIf { it.isAttachedToWindow && it.isShown } ?: return null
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
        val targetId = root.hostId(spec.id)
        val identified = if (targetId != 0) find(activeItem, targetId) else null
        val candidate = identified ?: hiddenAction(action)?.takeIf {
            it.isAttachedToWindow && (it.isInside(activeItem) || activeItem.isInside(it))
        }
        return candidate?.let(::clickableTarget)
    }

    private fun actionSpec(action: String): ActionSpec? = when (action) {
        "like" -> ActionSpec("gv8", "点赞", 12)
        "comment" -> ActionSpec("comment_container", "评论", 5)
        "collect" -> ActionSpec("d_k", "收藏", 13)
        "share" -> ActionSpec("share_container", "分享", 14)
        else -> null
    }

    private fun View.isInside(ancestor: View): Boolean =
        generateSequence(this) { it.parent as? View }.any { it === ancestor }

    private fun View.performForwardedClick(): Boolean {
        val previous = forwardingClick.get()
        forwardingClick.set(true)
        return try {
            performClick() == true
        } finally {
            forwardingClick.set(previous)
        }
    }
}
