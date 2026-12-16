package io.github.cold577.sleepydouyin

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class HostPresentationStateTest {
    @Test fun returningToMessagesReopensDockOnceAfterChatLeavesTheWindow() {
        val state = HostPresentationState()
        assertFalse(state.update(100L, chat = true, input = false, comment = false, commentExitPending = false))
        assertTrue(state.hidden)
        assertTrue(state.update(150L, chat = false, input = false, comment = false, commentExitPending = false))
        assertFalse(state.hidden)
        assertFalse(state.layoutFrozen)
        assertFalse(state.update(166L, chat = false, input = false, comment = false, commentExitPending = false))
    }

    @Test fun replyKeyboardGraceExpiresOnFrameChecksAfterSharePreviewCloses() {
        val state = HostPresentationState()
        state.update(100L, chat = true, input = true, comment = false, commentExitPending = false)
        assertFalse(state.update(999L, chat = false, input = false, comment = false, commentExitPending = false))
        assertTrue(state.hidden)
        assertTrue(state.update(1000L, chat = false, input = false, comment = false, commentExitPending = false))
        assertFalse(state.hidden)
    }

    @Test fun commentKeepsViewportStableUntilAfterNativeExit() {
        val state = HostPresentationState()
        state.update(100L, chat = false, input = false, comment = true, commentExitPending = false)
        assertFalse(state.update(200L, chat = false, input = false, comment = false, commentExitPending = true))
        assertTrue(state.hidden)
        assertTrue(state.update(300L, chat = false, input = false, comment = false, commentExitPending = false))
        assertTrue(state.layoutFrozen)
        assertFalse(state.update(1300L, chat = false, input = false, comment = false, commentExitPending = false))
        assertFalse(state.layoutFrozen)
    }
}
