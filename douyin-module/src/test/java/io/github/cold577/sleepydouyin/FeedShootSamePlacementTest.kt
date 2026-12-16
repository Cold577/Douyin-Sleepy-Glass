package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Test

class FeedShootSamePlacementTest {
    @Test fun movesClippedActionsInsideTheActualViewportAtDifferentDensities() {
        for (scale in listOf(1f, 2f, 3f)) {
            assertEquals(19f * scale,
                shootSameHorizontalOffset(-11f * scale, 65f * scale, 0f, 392f * scale, 8f * scale), .01f)
            assertEquals(-16f * scale,
                shootSameHorizontalOffset(324f * scale, 400f * scale, 0f, 392f * scale, 8f * scale), .01f)
        }
    }

    @Test fun leavesInBoundsNativePlacementUntouchedAndHonorsParentClip() {
        assertEquals(0f, shootSameHorizontalOffset(20f, 96f, 20f, 390f, 8f), 0f)
        assertEquals(18f, shootSameHorizontalOffset(10f, 86f, 20f, 390f, 8f), 0f)
        assertEquals(8f, shootSameHorizontalOffset(10f, 90f, 16f, 100f, 8f), 0f)
        assertEquals(0f, shootSameHorizontalOffset(10f, 180f, 40f, 100f, 8f), 0f)
    }
}
