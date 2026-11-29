package io.github.cold577.sleepydouyin

import android.graphics.Rect
import android.os.SystemClock
import android.view.View
import android.view.WindowInsets
import android.widget.EditText

/** Hide home-only controls while native input/sheets cover the retained home row.
 * A covered native row can still be attached, shown and fully opaque. */
internal class HostPresentationGate(private val root: View, private val onCommentChanged: () -> Unit) {
    private val hostIds = HostResources.ids(root.resources)
    private var inputSeenAt = Long.MIN_VALUE
    private var sheetSeenAt = Long.MIN_VALUE
    private var coveredByInput = false
    private var commentSheets: List<View> = emptyList()
    private var commentWasVisible = false
    private var commentExitPending = false
    private val commentAttachListener = object : View.OnAttachStateChangeListener {
        override fun onViewAttachedToWindow(view: View) = Unit
        override fun onViewDetachedFromWindow(view: View) {
            if (view !in commentSheets) return
            commentExitPending = true
            onCommentChanged()
        }
    }
    private var chatFragmentStarted = false
    private var chatPanels: List<View> = emptyList()
    private val chatEditId = hostIds.chatEdit
    private val chatInputId = hostIds.chatInput
    private val chatBottomId = hostIds.chatBottom
    var hidden = false
        private set
    var layoutFrozen = false
        private set

    fun setChatVisible(visible: Boolean) {
        chatFragmentStarted = visible
        refreshChatVisibility()
    }

    /** A layout event discovers a newly mounted chat immediately, even when the
     * bounded home discovery scan is occupied by retained offscreen feed items. */
    fun onHostLayout() {
        val input = if (chatEditId != 0) root.findViewById<View>(chatEditId) else null
        chatPanels = (chatPanels.filter { it.isAttachedToWindow } +
            listOfNotNull(root.findViewById<View>(hostIds.chatPanel), input)).filter { isChatPanel(it) }.distinct()
        refreshChatVisibility()
    }

    private fun isChatPanel(view: View): Boolean {
        if (view.id == hostIds.chatPanel &&
            view.javaClass.name == "com.ss.android.ugc.aweme.im.business.chat.feature.input.panel.SoftInputResizeFuncLayoutView") return true
        if (chatEditId == 0 || chatInputId == 0 || chatBottomId == 0 || view !is EditText || view.id != chatEditId) return false
        val ancestors = generateSequence(view.parent as? View) { it.parent as? View }.toList()
        return ancestors.any { it.id == chatInputId } && ancestors.any { it.id == chatBottomId }
    }

    fun update(nodes: List<View>) {
        val now = SystemClock.uptimeMillis()
        val rootBounds = ScreenGeometry.bounds(root) ?: return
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
        val sheet = sheets.isNotEmpty()
        commentWasVisible = sheet
        commentExitPending = false
        // Shared videos keep an inline reply editor on the feed even at rest.
        // Its presence must not hide the home glass. The actual IME and focused
        // editor together identify text entry; comment sheets have their own gate.
        val imeVisible = root.rootWindowInsets?.isVisible(WindowInsets.Type.ime()) == true
        val input = imeVisible && nodes.any { node -> node is EditText && node.isFocused &&
            Rect().let { node.getGlobalVisibleRect(it) && it.bottom > rootBounds.top + rootBounds.height() / 2 } }
        if (sheet) sheetSeenAt = now
        if (input) inputSeenAt = now
        fun recent(at: Long, duration: Long) = at != Long.MIN_VALUE && now - at < duration
        coveredByInput = input || recent(inputSeenAt, 900)
        refreshChatVisibility()
    }

    private fun isCommentVisible(view: View): Boolean =
        view.isAttachedToWindow && view.isShown &&
            Rect().let { view.getGlobalVisibleRect(it) && !it.isEmpty } &&
            generateSequence(view as View?) { it.parent as? View }.all { it.alpha > 0f }

    /** Recheck discovered overlays during transitions without walking the full tree. */
    fun refreshChatVisibility() {
        val comment = commentSheets.any(::isCommentVisible)
        if (commentWasVisible && !comment && !commentExitPending) {
            commentExitPending = true
            onCommentChanged()
        }
        commentWasVisible = comment
        if (comment) sheetSeenAt = SystemClock.uptimeMillis()
        val chat = chatPanels.any { panel ->
            panel.isAttachedToWindow && panel.isShown && Rect().let { panel.getGlobalVisibleRect(it) && !it.isEmpty } &&
                generateSequence(panel as View?) { it.parent as? View }.all { it.alpha > .01f }
        }
        hidden = comment || commentExitPending || coveredByInput || chatFragmentStarted || chat
        layoutFrozen = hidden || (sheetSeenAt != Long.MIN_VALUE && SystemClock.uptimeMillis() - sheetSeenAt < 1200)
    }

    fun close() {
        commentSheets.forEach { it.removeOnAttachStateChangeListener(commentAttachListener) }
        commentSheets = emptyList()
        commentWasVisible = false
        commentExitPending = false
    }
}
