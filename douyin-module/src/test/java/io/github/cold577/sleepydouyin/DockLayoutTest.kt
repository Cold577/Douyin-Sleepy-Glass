package io.github.cold577.sleepydouyin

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
        assertEquals(58f, GlasmioDockGeometry.SURFACE_HEIGHT_DP)
        assertEquals(76f, GlasmioDockGeometry.TOP_SINGLE_CHANNEL_WIDTH_DP)
        assertEquals(44f, GlasmioDockGeometry.DRAWER_SINGLE_ROW_HEIGHT_DP)
        assertEquals(16f, GlasmioDockGeometry.DRAWER_SINGLE_ROW_CORNER_DP)
        assertEquals(50f, GlasmioDockGeometry.SELECTED_HEIGHT_DP)
        assertEquals(28f, GlasmioDockGeometry.ICON_SIZE_DP)
        assertEquals(75f, GlasmioDockGeometry.ITEM_MIN_WIDTH_DP)
        assertEquals(4f, GlasmioDockGeometry.CONTENT_PADDING_DP)
        assertEquals(18f, GlasmioDockGeometry.protectedIconRadiusDp)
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
