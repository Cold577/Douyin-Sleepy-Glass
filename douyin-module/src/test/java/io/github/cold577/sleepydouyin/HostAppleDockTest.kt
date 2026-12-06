package io.github.cold577.sleepydouyin

import io.github.neoruaa.glasmio.glass.LiquidMenuSpring
import io.github.neoruaa.glasmio.glass.LiquidMenuSpringSpec
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class HostAppleDockTest {
    @Test fun dragKeepsTheInitialGrabOffsetInBothDirections() {
        for (rtl in listOf(false, true)) {
            val track = HostDockTrack(800f, 4, 2f, rtl)
            val down = track.mirror(track.center(1) + 10f)
            val grab = track.grabOffset(down)
            val target = (track.center(1) + track.center(2)) / 2f
            assertEquals(track.center(1), track.dragCenter(down, grab), .001f)
            assertEquals(target, track.dragCenter(track.mirror(target + 10f), grab), .001f)
            assertEquals(track.center(3), track.dragCenter(track.mirror(900f), grab), .001f)
        }
    }

    @Test fun compactSwipePagesOnceAndBottomDragSelectsTheReleasedTab() {
        val track = HostDockTrack(320f, 4, 2f, false)
        val x = track.center(2)
        assertEquals(DockRelease.Window(1), track.release(x, 20f, -48f, 5f, 64f, true))
        assertEquals(DockRelease.Window(-1), track.release(x, 20f, 48f, 5f, 64f, true))
        assertEquals(DockRelease.Item(2), track.release(x, 20f, -47f, 5f, 64f, true))
        assertEquals(DockRelease.Item(2), track.release(x, 20f, -48f, 5f, 64f, false))
        assertEquals(DockRelease.Cancel, track.release(x, -1f, 70f, -21f, 64f, true))
        assertEquals(DockRelease.Cancel, track.release(321f, 20f, 10f, 0f, 64f, false))
    }

    @Test fun aSingleVisibleChannelCanStillPageInRtl() {
        val track = HostDockTrack(62f, 1, 1f, true)
        assertEquals(31f, track.dragCenter(57f, 0f), .001f)
        assertEquals(DockRelease.Window(1), track.release(55f, 16f, 24f, 0f, 32f, true))
        assertEquals(DockRelease.Item(0), track.release(55f, 16f, 24f, 0f, 32f, false))
    }

    @Test fun platterMatchesGlasmioAtPhoneAndButtonSizesAndCanBeRegrabbed() {
        for (width in listOf(44f, 280f)) {
            val driver = HostDockPress()
            val reference = LiquidMenuSpring(.001f, .015f)
            val pressSpec = LiquidMenuSpringSpec(.625f, if (width < 120f) .262f else .314f)
            val releaseSpec = if (width < 120f) LiquidMenuSpringSpec(.375f, .4f) else LiquidMenuSpringSpec(.6f, .36f)
            fun advance(frames: Int) = repeat(frames) {
                reference.advance(1f / 120f)
                driver.advance(1f / 120f, 1f)
                assertEquals(reference.value, driver.progress, .0001f)
            }
            driver.press(width)
            reference.target(1f, pressSpec)
            advance(10)
            val atRelease = driver.progress
            driver.release()
            reference.target(0f, releaseSpec)
            assertEquals(atRelease, driver.progress, 0f)
            advance(5)
            driver.press(width)
            reference.target(1f, pressSpec)
            advance(120)
            assertFalse(driver.running)
            driver.release()
            reference.target(0f, releaseSpec)
            advance(240)
            assertEquals(0f, driver.progress, 0f)
            assertFalse(driver.running)
        }
    }

    @Test fun onlyThePressedControlMovesAndZeroDurationScaleSettlesImmediately() {
        val left = HostDockPress()
        val right = HostDockPress()
        left.press(40f)
        left.advance(1f / 60f, 1f)
        assertTrue(left.progress > 0f)
        assertEquals(0f, right.progress, 0f)
        assertFalse(right.running)
        left.advance(0f, 0f)
        assertEquals(1f, left.progress, 0f)
        left.release()
        left.advance(0f, 0f)
        assertEquals(0f, left.progress, 0f)
        assertFalse(left.running)
    }
}
