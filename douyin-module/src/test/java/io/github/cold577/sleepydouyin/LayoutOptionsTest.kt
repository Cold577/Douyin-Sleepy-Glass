package io.github.cold577.sleepydouyin

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntRect
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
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
        assertEquals(grayOnLight, LayoutOptions.hostNavigationAccent(emptyMap(), dark = false))
        assertEquals(grayOnDark, LayoutOptions.hostNavigationAccent(enabled, dark = true))
        assertEquals(grayOnLight, LayoutOptions.hostNavigationAccent(enabled + (LayoutOptions.ACCENT_COLOR to "invalid"), dark = false))
        assertEquals(grayOnDark, LayoutOptions.hostNavigationAccent(mapOf(LayoutOptions.ACCENT_COLOR to "FE2C55"), dark = true))
        assertEquals(Color(0xFFFE2C55),
            LayoutOptions.hostNavigationAccent(enabled + (LayoutOptions.ACCENT_COLOR to "FE2C55"), dark = true))
    }

    @Test
    fun settingsDoNotInheritDouyinTintOrAccent() {
        val host = mapOf("material_mode" to "custom", LayoutOptions.GLASS_TINT_COLOR to "272034",
            "selected_accent" to "true", LayoutOptions.ACCENT_COLOR to "FE2C55", "material_finish" to "frosted",
            "dock_haptics" to "false")
        val settings = LayoutOptions.settingsGlassOptions(host)
        assertEquals(GlassColorMode.Light, GlassColorChoice.from(settings).mode)
        assertEquals("liquid", settings["material_finish"])
        assertEquals("false", settings["dock_haptics"])
        assertFalse("selected_accent" in settings)
        assertFalse(LayoutOptions.ACCENT_COLOR in settings)
        assertFalse(LayoutOptions.GLASS_TINT_COLOR in settings)
        val darkSettings = LayoutOptions.settingsGlassOptions(host, dark = true)
        assertEquals(settings + ("material_mode" to "dark"), darkSettings)
        assertFalse("selected_accent" in darkSettings)
        assertEquals(GlassColorMode.Custom, GlassColorChoice.from(host).mode)
        assertEquals(Color(0xFFFE2C55), LayoutOptions.hostNavigationAccent(host, dark = true))
    }

    @Test
    fun bottomElementsDefaultToTheNewGlyphBaselineAndPreserveSavedScale() {
        assertEquals("100", LayoutOptions.value(emptyMap(), LayoutOptions.BOTTOM_ICON_SCALE))
        val host = mapOf(LayoutOptions.BOTTOM_ICON_SCALE to "75")
        assertEquals("75", LayoutOptions.value(host, LayoutOptions.BOTTOM_ICON_SCALE))
        assertEquals(.8f, DOCK_GLYPH_BASE_SCALE, .0001f)
    }

    @Test
    fun dockWidthKeepsExistingDefaultAndLeavesScreenMargins() {
        assertEquals(360f, bottomDockWidth(400f, emptyMap()), .01f)
        assertEquals(306f, bottomDockWidth(400f, mapOf(LayoutOptions.BOTTOM_WIDTH to "85")), .01f)
        assertEquals(384f, bottomDockWidth(400f, mapOf(LayoutOptions.BOTTOM_WIDTH to "110")), .01f)
        assertEquals(616f, bottomDockWidth(800f, mapOf(LayoutOptions.BOTTOM_WIDTH to "110")), .01f)
    }

    @Test
    fun friendsUseNativeDockWithoutDisablingTheInboxDock() {
        assertFalse(prefersNativeSocialDock("消息", null))
        assertEquals(true, prefersNativeSocialDock("朋友", null))
        assertEquals(true, prefersNativeSocialDock("首页", "朋友"))
        assertFalse(prefersNativeSocialDock("首页", "推荐"))
        assertFalse(prefersNativeSocialDock("商城", "朋友"))
    }

    @Test
    fun inboxOnlyReservesThePartOverlappingTheDock() {
        assertEquals(0, inboxDockOcclusion(700, 720, 6, 84))
        assertEquals(26, inboxDockOcclusion(740, 720, 6, 84))
        assertEquals(84, inboxDockOcclusion(900, 200, 6, 84))
        assertEquals(0, inboxDockOcclusion(900, 200, 6, 0))
    }

    @Test
    fun pageListMustCoverTheDockBeforeItCanBeSampled() {
        assertEquals(true, listCoversDockBackdrop(194, 2790, 2554, 2770, 12))
        assertEquals(true, listCoversDockBackdrop(194, 2761, 2554, 2770, 12))
        assertFalse(listCoversDockBackdrop(194, 2530, 2554, 2770, 12))
        assertFalse(listCoversDockBackdrop(194, 2650, 2554, 2770, 12))
        assertFalse(listCoversDockBackdrop(2570, 2790, 2554, 2770, 12))
        assertFalse(listCoversDockBackdrop(194, 2790, 2554, 2554, 12))
    }

    @Test
    fun commentDefaultsToLiquidWithoutOverwritingAnExplicitFinish() {
        assertEquals(CommentFinish.Liquid, CommentFinish.from(emptyMap()))
        assertEquals(CommentFinish.Frosted, CommentFinish.from(mapOf("comment_finish" to "frosted")))
        assertEquals(CommentFinish.Liquid, ShareSheetMaterial.from(emptyMap()).finish)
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
