package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class DockBackdropTimingTest {
    @Test fun backdropCanKeepSamplingDuringHoldAndAfterCancel() {
        val timing = DockBackdropTiming()
        assertTrue(timing.updateHold(true))
        assertEquals(0L, timing.remainingDelayMillis(1_000L))
        assertEquals(0L, timing.remainingDelayMillis(6_000L))
        assertTrue(timing.updateHold(false))
        assertEquals(0L, timing.remainingDelayMillis(6_001L))
    }

    @Test fun aConfirmedSwitchDefersOnlyUntilTheSettleDeadline() {
        val timing = DockBackdropTiming()
        assertTrue(timing.deferAfterSwitch(1_000L))
        assertEquals(DOCK_SWITCH_SETTLE_MS, timing.remainingDelayMillis(1_000L))
        assertEquals(1L, timing.remainingDelayMillis(1_079L))
        assertEquals(0L, timing.remainingDelayMillis(1_080L))
    }

    @Test fun aNewHoldInterruptsSwitchDelayAndRejectsAnotherDelayUntilRelease() {
        val timing = DockBackdropTiming()
        timing.deferAfterSwitch(1_000L)
        assertTrue(timing.updateHold(true))
        assertFalse(timing.deferAfterSwitch(1_020L))
        assertEquals(0L, timing.remainingDelayMillis(1_021L))
        timing.updateHold(false)
        assertEquals(0L, timing.remainingDelayMillis(1_030L))
        assertTrue(timing.deferAfterSwitch(1_031L))
        assertEquals(DOCK_SWITCH_SETTLE_MS, timing.remainingDelayMillis(1_031L))
    }

    @Test fun pauseClearsTheDeadlineAndGestureState() {
        val timing = DockBackdropTiming()
        timing.deferAfterSwitch(1_000L)
        timing.reset()
        assertEquals(0L, timing.remainingDelayMillis(1_010L))
        timing.updateHold(true)
        timing.reset()
        assertFalse(timing.held)
        assertTrue(timing.deferAfterSwitch(1_011L))
    }
}
