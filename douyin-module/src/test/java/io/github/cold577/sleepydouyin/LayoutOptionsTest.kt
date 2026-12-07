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
    fun sidebarGlyphKeepsItsContourWhenThePaneIsOffset() {
        val glyph = SidebarIconBounds(SidebarIcon.Like, IntRect(130, 240, 158, 268))
        val local = glyph.relativeTo(IntOffset(122, 232))
        assertEquals(IntRect(8, 8, 36, 36), local.bounds)
    }

    @Test
    fun avatarOpeningMovesWithTheIconInsteadOfTheNativeBitmap() {
        val glyph = SidebarIconBounds(SidebarIcon.Avatar, IntRect(40, 80, 104, 144),
            foregroundBounds = IntRect(70, 122, 94, 146),
            avatarOpeningBounds = IntRect(47, 87, 97, 137))
        val local = glyph.relativeTo(IntOffset(40, 80))
        assertEquals(IntRect(7, 7, 57, 57), local.avatarOpeningBounds)
        assertEquals(IntRect(30, 42, 54, 66), local.foregroundBounds)
    }
}
