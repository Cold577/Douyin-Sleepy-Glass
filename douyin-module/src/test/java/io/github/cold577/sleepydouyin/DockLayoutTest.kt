package io.github.cold577.sleepydouyin

import io.github.neoruaa.glasmio.ui.NavigationBarSurfaceHeight
import org.junit.Assert.assertEquals
import org.junit.Test

class DockLayoutTest {
    @Test
    fun fourTabLayoutUsesResponsiveGlasmioGeometry() {
        val layout = tabViewDockLayout(fullWidth = 258f, count = 4)

        // Current device: (1274px - 2 * 20dp) / 3.5 - 58dp trailing - 8dp gap.
        assertEquals(75f, layout.lens, 0.001f)
        assertEquals(58.3333f, layout.pitch, 0.01f)
        assertEquals(8.3333f, layout.inset, 0.01f)
    }

    @Test
    fun widerDockGrowsLensInsteadOfReusingFourTabConstant() {
        val layout = tabViewDockLayout(fullWidth = 360f, count = 4)

        assertEquals(88f, layout.lens, 0.001f)
        assertEquals(88f, layout.pitch, 0.01f)
        assertEquals(0f, layout.inset, 0.01f)
    }

    @Test
    fun dockGeometryMatchesGlasmioDemo() {
        assertEquals(50f, GlasmioDockGeometry.SELECTED_HEIGHT_DP)
        assertEquals(28f, GlasmioDockGeometry.ICON_SIZE_DP)
        assertEquals(75f, GlasmioDockGeometry.ITEM_MIN_WIDTH_DP)
        assertEquals(4f, GlasmioDockGeometry.CONTENT_PADDING_DP)
        assertEquals(18f, GlasmioDockGeometry.protectedIconRadiusDp)
    }

    @Test
    fun bottomDockUsesSettingsHeightByDefaultAndHonorsSavedGeometry() {
        assertEquals(NavigationBarSurfaceHeight.value, hostBottomDockHeight(emptyMap()), 0f)
        assertEquals(60f, hostBottomDockHeight(mapOf("bottom_height" to "60")), 0f)
        assertEquals(45f, hostBottomDockHeight(mapOf("bottom_height" to "40")), 0f)
        assertEquals(76f, hostBottomDockHeight(mapOf("bottom_height" to "100")), 0f)
        assertEquals(8f, bottomDockClearance(emptyMap()), 0f)
        assertEquals(20f, bottomDockClearance(mapOf("bottom_offset" to "12")), 0f)
    }

    @Test
    fun singleChannelLensFitsAndDrawerGetsItsOwnSlot() {
        val body = TopChannelGeometry.singleChannelWidth(0)
        val layout = tabViewDockLayout(body, count = 1)
        assertEquals(body - 2 * GlasmioDockGeometry.CONTENT_PADDING_DP, layout.lens, 0f)
        assertEquals(0f, layout.inset, 0f)
        assertEquals(body, TopChannelGeometry.widthDp(1, drawer = false, adjustment = 0), 0f)
        assertEquals(body + TopChannelGeometry.SINGLE_DRAWER_DP + TopChannelGeometry.CONTROL_GAP_DP,
            TopChannelGeometry.widthDp(1, drawer = true, adjustment = 0), 0f)
    }

    @Test
    fun singleChannelCompactDockNeedsItsDrawerEntry() {
        assertEquals(true, canShowUnselectedCompactDock(
            compact = true,
            hasHomeFeedPager = true,
            channelCount = 1,
            drawerEnabled = true,
        ))
        assertEquals(false, canShowUnselectedCompactDock(
            compact = true,
            hasHomeFeedPager = true,
            channelCount = 1,
            drawerEnabled = false,
        ))
    }

    @Test
    fun oneShownChannelKeepsTheDrawerAndForwardsBothActions() {
        var drawerOpens = 0
        val tappedChannels = mutableListOf<Int>()
        val dock = PaneDockSpec(
            items = listOf(ModuleDockItem("推荐", -1)),
            selected = 0,
            compact = true,
            foreground = DockForeground(),
            onSelect = { tappedChannels.add(it) },
            onDrawer = { drawerOpens++ },
        )

        val inline = dock.withInlineChannelDrawer()
        inline.onSelect(0)
        inline.onSelect(1)

        assertEquals(listOf("全部频道", "推荐"), inline.items.map { it.label })
        assertEquals(1, inline.selected)
        assertEquals(1, drawerOpens)
        assertEquals(listOf(0), tappedChannels)
        assertEquals(dock.items, dock.copy(onDrawer = null).withInlineChannelDrawer().items)
    }

    @Test
    fun singleChannelTopDockUsesSeparateDrawerAndCompactChannelSlot() {
        val dock = PaneDockSpec(
            items = listOf(ModuleDockItem("推荐", -1)), selected = 0, compact = true,
            foreground = DockForeground(), onSelect = {}, onDrawer = {},
        )
        assertEquals(true, dock.onDrawer != null)
        assertEquals(1, dock.items.size)
        assertEquals(true, canShowUnselectedCompactDock(true, true, 1, true))
    }
}
