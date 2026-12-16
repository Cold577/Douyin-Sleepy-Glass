package io.github.cold577.sleepydouyin

import android.graphics.Rect
import android.os.SystemClock
import android.view.View
import android.view.WindowInsets
import android.widget.EditText
import java.lang.ref.WeakReference

/** Hide home-only controls while native input/sheets cover the retained home row.
 * A covered native row can still be attached, shown and fully opaque. */
internal class HostPresentationGate(private val root: View, private val onRescan: () -> Unit) {
    private val hostIds = HostResources.ids(root.resources)
    private val state = HostPresentationState()
    private val visibleBounds = Rect()
    private var commentSheets: List<View> = emptyList()
    private var commentWasVisible = false
    private var commentExitPending = false
    private val commentAttachListener = object : View.OnAttachStateChangeListener {
        override fun onViewAttachedToWindow(view: View) = Unit
        override fun onViewDetachedFromWindow(view: View) {
            if (view !in commentSheets) return
            commentExitPending = true
            onRescan()
        }
    }
    private var chatViews: List<WeakReference<View>> = emptyList()
    private var chatPanels: List<View> = emptyList()
    private val chatEditId = hostIds.chatEdit
    private val chatInputId = hostIds.chatInput
    private val chatBottomId = hostIds.chatBottom
    val hidden: Boolean get() = state.hidden
    val layoutFrozen: Boolean get() = state.layoutFrozen
    var overlayFlags: Int = 0
        private set

    fun setChatViews(views: List<View>) {
        chatViews = views.map { WeakReference(it) }
        refreshVisibility()
    }

    /** A layout event discovers a newly mounted chat immediately, even when the
     * bounded home discovery scan is occupied by retained offscreen feed items. */
    fun onHostLayout() {
        val input = if (chatEditId != 0) root.findViewById<View>(chatEditId) else null
        chatPanels = (chatPanels.filter { it.isAttachedToWindow } +
            listOfNotNull(root.findViewById<View>(hostIds.chatPanel), input)).filter { isChatPanel(it) }.distinct()
        refreshVisibility()
    }

    private fun isChatPanel(view: View): Boolean {
        if (view.id == hostIds.chatPanel &&
            view.javaClass.name == "com.ss.android.ugc.aweme.im.business.chat.feature.input.panel.SoftInputResizeFuncLayoutView") return true
        if (chatEditId == 0 || chatInputId == 0 || chatBottomId == 0 || view !is EditText || view.id != chatEditId) return false
        val ancestors = generateSequence(view.parent as? View) { it.parent as? View }.toList()
        return ancestors.any { it.id == chatInputId } && ancestors.any { it.id == chatBottomId }
    }

    fun update(nodes: List<View>) {
        // 41.0.0 InputPanelUI.onViewCreated binds this exact input-panel view.
        // It stays visible with the IME closed. Session-list avatars and the
        // feed's inline share editor are not chat-panel markers.
        chatPanels = (chatPanels.filter { it.isAttachedToWindow } + nodes.filter { isChatPanel(it) }).distinct()
        val sheets = (commentSheets + nodes.filter { node ->
            node.javaClass.name == "com.ss.android.ugc.aweme.comment.widget.CommentNestedLayout"
        }).distinct().filter(::isCommentVisible)
        commentSheets.filter { it !in sheets }.forEach { it.removeOnAttachStateChangeListener(commentAttachListener) }
        sheets.filter { it !in commentSheets }.forEach { it.addOnAttachStateChangeListener(commentAttachListener) }
        commentSheets = sheets
        commentWasVisible = sheets.isNotEmpty()
        commentExitPending = false
        refreshVisibility()
    }

    private fun isCommentVisible(view: View): Boolean =
        isVisibleInWindow(view, 0f)

    private fun isVisibleInWindow(view: View, minimumAlpha: Float): Boolean =
        view.isAttachedToWindow && view.rootView === root && view.isShown &&
            view.getGlobalVisibleRect(visibleBounds) && !visibleBounds.isEmpty &&
            generateSequence(view as View?) { it.parent as? View }.all { it.alpha > minimumAlpha }

    /** Recheck discovered overlays during transitions without walking the full tree. */
    fun refreshVisibility() {
        val comment = commentSheets.any(::isCommentVisible)
        if (commentWasVisible && !comment && !commentExitPending) {
            commentExitPending = true
            onRescan()
        }
        commentWasVisible = comment
        val chat = chatViews.any { it.get()?.let { view -> isVisibleInWindow(view, .01f) } == true } ||
            chatPanels.any { isVisibleInWindow(it, .01f) }
        val input = if (root.rootWindowInsets?.isVisible(WindowInsets.Type.ime()) == true) {
            val editor = root.findFocus() as? EditText
            editor != null && isVisibleInWindow(editor, 0f) && visibleBounds.bottom > root.height / 2
        } else false
        overlayFlags = chat.traceValue() or (input.traceValue() shl 1) or
            (comment.traceValue() shl 2) or (commentExitPending.traceValue() shl 3)
        if (state.update(SystemClock.uptimeMillis(), chat, input, comment, commentExitPending)) {
            onRescan()
        }
    }

    fun close() {
        commentSheets.forEach { it.removeOnAttachStateChangeListener(commentAttachListener) }
        commentSheets = emptyList()
        chatViews = emptyList()
        chatPanels = emptyList()
        commentWasVisible = false
        commentExitPending = false
    }
}

internal class HostPresentationState {
    private var inputSeenAt = Long.MIN_VALUE
    private var sheetSeenAt = Long.MIN_VALUE
    var hidden = false
        private set
    var layoutFrozen = false
        private set

    fun update(now: Long, chat: Boolean, input: Boolean, comment: Boolean, commentExitPending: Boolean): Boolean {
        if (input) inputSeenAt = now
        if (comment) sheetSeenAt = now
        val wasHidden = hidden
        hidden = chat || comment || commentExitPending || (inputSeenAt != Long.MIN_VALUE && now - inputSeenAt < 900L)
        layoutFrozen = hidden || (sheetSeenAt != Long.MIN_VALUE && now - sheetSeenAt < 1200L)
        return wasHidden && !hidden
    }
}
