package io.github.cold577.sleepydouyin

import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntRect
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class SidebarActionGeometryTest {
    @Test
    fun fourActionsUseTheSameScaledSide() {
        assertEquals(92.4f, SidebarActionGeometry.side(3f, 70), .001f)
        assertEquals(115.5f, SidebarActionGeometry.side(2.625f, 100), .001f)
        assertEquals(SidebarActionGeometry.side(3f, 70), SidebarActionGeometry.side(3f, 20), 0f)
        assertEquals(SidebarActionGeometry.side(3f, 130), SidebarActionGeometry.side(3f, 200), 0f)
        val bounds = SidebarActionGeometry.boundsForRow(1073f, 1621f, 207f, 242f, 1775f,
            1176.5f, 1712f, SidebarActionGeometry.side(3f, 70), 3f)!!
        assertEquals(92, bounds.width)
        assertEquals(bounds.width, bounds.height)
        assertEquals(bounds.width, bounds.translate(-IntOffset(100, 200)).width)
    }

    @Test
    fun inspectedFeedRowsKeepUniformSidesAboveCounts() {
        val heights = listOf(242f, 242f, 236f, 242f)
        val labelOffsets = listOf(154f, 154f, 155f, 154f)
        val tops = listOf(1379f, 1621f, 1863f, 2099f)
        val capacities = heights.indices.map { index ->
            SidebarActionGeometry.capacity(207f, heights[index], tops[index], tops[index] + labelOffsets[index], 3f)!!
        }
        assertEquals(listOf(147f, 147f, 148f, 147f), capacities)
        val sharedSide = SidebarActionGeometry.side(3f, 130, capacities.minOrNull())
        assertEquals(147f, sharedSide, 0f)
        val bounds = heights.indices.map { index ->
            SidebarActionGeometry.boundsForRow(1073f, tops[index], 207f, heights[index], tops[index] + labelOffsets[index],
                1176.5f, tops[index] + heights[index] / 2f, sharedSide, 3f)!!
        }
        assertEquals(listOf(147, 147, 147, 147), bounds.map { it.width })
        bounds.forEachIndexed { index, rectangle ->
            assertTrue(rectangle.top >= tops[index])
            assertTrue(rectangle.bottom <= tops[index] + labelOffsets[index] - 6f)
            assertTrue(rectangle.left >= 1073)
            assertTrue(rectangle.right <= 1280)
        }
    }

    @Test
    fun invalidRowsCannotReduceAllActionsToZero() {
        val heights = listOf(242f, 0f, 236f, 242f)
        val labelOffsets = listOf(154f, 2f, 155f, 154f)
        val capacities = heights.indices.map { index ->
            SidebarActionGeometry.capacity(207f, heights[index], 100f, 100f + labelOffsets[index], 3f)
        }
        assertNull(capacities[1])
        val sharedSide = SidebarActionGeometry.side(3f, 130, capacities.filterNotNull().minOrNull())
        assertEquals(147f, sharedSide, 0f)
        val bounds = heights.indices.map { index ->
            SidebarActionGeometry.boundsForRow(10f, 100f, 207f, heights[index], 100f + labelOffsets[index],
                113.5f, 190f, sharedSide, 3f)
        }
        assertEquals(3, bounds.count { it != null })
        assertNull(bounds[1])
        assertNull(SidebarActionGeometry.capacity(207f, 242f, 100f, 102f, 3f))
        assertNull(SidebarActionGeometry.capacity(207f, 242f, 100f, 106f, 3f))
        assertNull(SidebarActionGeometry.capacity(65f, 242f, 100f, 254f, 3f))
    }

    @Test
    fun unknownCountsUseConservativeRowArea() {
        val capacity = SidebarActionGeometry.capacity(207f, 242f, 100f, null, 3f)!!
        assertEquals(149.04f, capacity, .001f)
        val bounds = SidebarActionGeometry.boundsForRow(10f, 100f, 207f, 242f, null,
            999f, 999f, 132f, 3f)!!
        assertEquals(IntRect(85, 118, 217, 250), bounds)
        assertEquals(capacity, SidebarActionGeometry.capacity(207f, 242f, 100f, Float.NaN, 3f)!!, 0f)
        assertEquals(capacity, SidebarActionGeometry.capacity(207f, 242f, 100f, 99f, 3f)!!, 0f)
    }

    @Test
    fun rowCenterClampsToSafeBoundsAndOversizedRowFallsBackLocally() {
        val nearTop = SidebarActionGeometry.boundsForRow(10f, 100f, 207f, 242f, 254f,
            -500f, -500f, 132f, 3f)!!
        assertEquals(IntRect(10, 100, 142, 232), nearTop)
        val nearBottom = SidebarActionGeometry.boundsForRow(10f, 100f, 207f, 242f, 254f,
            999f, 999f, 132f, 3f)!!
        assertEquals(IntRect(85, 116, 217, 248), nearBottom)
        assertNull(SidebarActionGeometry.boundsForRow(10f, 100f, 207f, 242f, 254f,
            110f, 180f, 149f, 3f))
        assertEquals(132, nearTop.width)
        assertEquals(132, nearBottom.width)
    }

    @Test
    fun invalidGeometryDoesNotHideNativeIcons() {
        assertEquals(0f, SidebarActionGeometry.side(Float.NaN, 70), 0f)
        assertNull(SidebarActionGeometry.capacity(207f, Float.NaN, 100f, 254f, 3f))
        assertNull(SidebarActionGeometry.boundsForRow(Float.NaN, 100f, 207f, 242f, 254f,
            110f, 180f, 132f, 3f))
        assertNull(SidebarActionGeometry.boundsForRow(10f, 100f, 207f, 242f, 254f,
            110f, Float.NaN, 132f, 3f))
        assertNull(SidebarActionGeometry.boundsForRow(10f, 100f, 207f, 242f, 254f,
            110f, 180f, 0f, 3f))
    }

    @Test
    fun fractionalFeedPositionKeepsUniformIconsVisible() {
        val capacity = SidebarActionGeometry.capacity(207f, 242f, 100.25f, 254.25f, 3f)!!
        val side = SidebarActionGeometry.side(3f, 130, capacity)
        val bounds = SidebarActionGeometry.boundsForRow(10.25f, 100.25f, 207f, 242f, 254.25f,
            113.75f, 200f, side, 3f)!!
        assertEquals(147, bounds.width)
        assertTrue(bounds.top >= 100.25f)
        assertTrue(bounds.bottom <= 248.25f)
        assertTrue(bounds.left >= 10.25f)
        assertTrue(bounds.right <= 217.25f)
    }

    @Test
    fun nativeFallbackNeverDrawsASecondIcon() {
        val normal = SidebarIconBounds(SidebarIcon.Like, IntRect(0, 0, 32, 32))
        val animated = normal.copy(showNative = true)
        assertTrue(normal.replacesNative)
        assertFalse(animated.replacesNative)
        assertFalse(SidebarIconBounds(SidebarIcon.Avatar, normal.bounds).replacesNative)
    }
}
