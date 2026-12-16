package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class DockReattachStateTest {
    private data class Anchor(val container: String, val top: Int, val controls: String = "tabs")

    @Test fun movingOrReplacedBarCannotReclaimTheNativeDockEarly() {
        val state = DockReattachState<Anchor>()
        val old = Anchor("previous", 980)
        val returning = Anchor("current", 1000)
        state.reset(100)
        assertFalse(state.confirm(old, 100))
        assertFalse(state.confirm(returning, 170))
        assertFalse(state.confirm(returning.copy(top = 1010), 200))
        val settled = returning.copy(top = 1010, controls = "recreated")
        assertFalse(state.confirm(settled, 280))
        assertFalse(state.confirm(settled, 359))
        assertEquals(1L, state.nextCheckDelay(359))
        assertTrue(state.confirm(settled, 360))
        assertFalse(state.pending)
    }

    @Test fun missingDockStopsProbingAndCanRecoverOnALaterLayoutEvent() {
        val state = DockReattachState<Anchor>()
        state.reset(100)
        assertFalse(state.confirm(null, 100))
        assertEquals(80L, state.nextCheckDelay(100))
        assertFalse(state.confirm(null, 1300))
        assertNull(state.nextCheckDelay(1300))
        val bar = Anchor("message list", 1000)
        assertFalse(state.confirm(bar, 2400))
        assertEquals(80L, state.nextCheckDelay(2400))
        assertTrue(state.confirm(bar, 2480))
        assertNull(state.nextCheckDelay(2480))
    }

    @Test fun interruptedReturnMustReconfirmEvenTheSameAnchor() {
        val state = DockReattachState<Anchor>()
        val bar = Anchor("message list", 1000)
        state.reset(100)
        assertFalse(state.confirm(bar, 120))
        assertFalse(state.confirm(null, 160))
        assertFalse(state.confirm(bar, 200))
        assertTrue(state.confirm(bar, 280))
        state.reset(300)
        assertFalse(state.confirm(bar, 500))
        assertTrue(state.confirm(bar, 580))
    }

    @Test fun disablingGlassClearsRecoveryWithoutKeepingARetryAlive() {
        val state = DockReattachState<Anchor>()
        state.reset(100)
        val bar = Anchor("main", 1000)
        assertFalse(state.confirm(bar, 100))
        state.clear()
        assertFalse(state.pending)
        assertNull(state.nextCheckDelay(140))
        state.reset(200)
        assertFalse(state.confirm(bar, 200))
        assertTrue(state.confirm(bar, 280))
    }

    @Test fun identicalRetainedOwnerCanReturnAfterAShortRecheck() {
        val state = DockReattachState<Anchor>()
        val returning = Anchor("messages", 2637)
        state.reset(100)
        assertFalse(state.confirm(returning, 100, retainedOwner = true))
        assertEquals(24L, state.nextCheckDelay(100))
        assertFalse(state.confirm(returning, 123, retainedOwner = true))
        assertTrue(state.confirm(returning, 124, retainedOwner = true))
    }

    @Test fun changedTargetsRevertToFullStabilityCheck() {
        val state = DockReattachState<Anchor>()
        val before = Anchor("messages", 2637)
        val replaced = before.copy(controls = "new-tabs")
        state.reset(100)
        assertFalse(state.confirm(before, 100, retainedOwner = true))
        assertFalse(state.confirm(replaced, 120))
        assertFalse(state.confirm(replaced, 199))
        assertTrue(state.confirm(replaced, 200))
    }
}
