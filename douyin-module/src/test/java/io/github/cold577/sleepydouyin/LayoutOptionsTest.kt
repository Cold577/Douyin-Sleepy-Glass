package io.github.cold577.sleepydouyin

import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntRect
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class LayoutOptionsTest {
    @Test
    fun missingIconScaleUsesTheNewDefault() {
        assertEquals(70, LayoutOptions.number(emptyMap(), LayoutOptions.SIDEBAR_ICON_SCALE, 70, 130))
        assertEquals("70", LayoutOptions.sidebarIconScaleToMigrate(null, alreadyMigrated = false))
    }

    @Test
    fun formerDefaultIconScaleMigratesToTheNewDefault() {
        assertEquals("70", LayoutOptions.sidebarIconScaleToMigrate("100", alreadyMigrated = false))
    }

    @Test
    fun firstUpgradePreservesAnExistingCustomIconScale() {
        assertEquals("85", LayoutOptions.sidebarIconScaleToMigrate("85", alreadyMigrated = false))
    }

    @Test
    fun completedMigrationPreservesTheSavedIconScale() {
        assertNull(LayoutOptions.sidebarIconScaleToMigrate("100", alreadyMigrated = true))
        assertEquals(100, LayoutOptions.number(mapOf(LayoutOptions.SIDEBAR_ICON_SCALE to "100"),
            LayoutOptions.SIDEBAR_ICON_SCALE, 70, 130))
    }

    @Test
    fun smallerGlyphAndPlateStayConcentricInAnOffsetPane() {
        val glyph = SidebarIconBounds(SidebarIcon.Like, IntRect(130, 240, 158, 268),
            plateBounds = IntRect(122, 232, 166, 276))
        val local = glyph.relativeTo(IntOffset(122, 232))
        assertEquals(IntRect(8, 8, 36, 36), local.bounds)
        assertEquals(IntRect(0, 0, 44, 44), local.plateBounds)
        assertEquals(local.bounds.center, local.plateBounds!!.center)
    }
}
