package io.github.cold577.sleepydouyin

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntRect
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class LayoutOptionsTest {
    @Test
    fun pickerNormalizesRgbAndOpaqueArgb() {
        assertEquals("8C2A75", LayoutOptions.rgbHex(" #ff8c2a75 "))
        assertEquals("8C2A75", LayoutOptions.rgbHex("#8c2a75"))
        assertNull(LayoutOptions.rgbHex("#808C2A75"))
        assertNull(LayoutOptions.rgbHex("#8Y2A75"))
        assertEquals("", LayoutOptions.normalized(LayoutOptions.ACCENT_COLOR, "invalid"))
        assertEquals(LayoutOptions.defaults.getValue(LayoutOptions.GLASS_TINT_COLOR),
            LayoutOptions.normalized(LayoutOptions.GLASS_TINT_COLOR, "invalid"))
    }

    @Test
    fun navigationUsesGrayWithoutAnEnabledValidAccent() {
        val grayOnLight = Color(0xFF5F5F5F)
        val grayOnDark = Color(0xFFB8B8B8)
        val enabled = mapOf("selected_accent" to "true")
        assertEquals(grayOnLight, LayoutOptions.navigationAccent(emptyMap(), dark = false))
        assertEquals(grayOnDark, LayoutOptions.navigationAccent(enabled, dark = true))
        assertEquals(grayOnLight, LayoutOptions.navigationAccent(enabled + (LayoutOptions.ACCENT_COLOR to "invalid"), dark = false))
        assertEquals(grayOnDark, LayoutOptions.navigationAccent(mapOf(LayoutOptions.ACCENT_COLOR to "FE2C55"), dark = true))
        assertEquals(Color(0xFFFE2C55),
            LayoutOptions.navigationAccent(enabled + (LayoutOptions.ACCENT_COLOR to "FE2C55"), dark = true))
    }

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
