package io.github.cold577.sleepydouyin

import androidx.compose.ui.graphics.Color
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class GlassRenderingOptionsTest {
    @Test fun manualColorsKeepTheirPaletteAcrossChangingBackgrounds() {
        val dark = GlassColorChoice.from(mapOf("material_mode" to "dark"))
        val light = GlassColorChoice.from(mapOf("material_mode" to "light"))
        val auto = GlassColorChoice.from(emptyMap())
        for (backgroundIsDark in listOf(false, true)) {
            assertTrue(dark.isDark { backgroundIsDark })
            assertFalse(light.isDark { backgroundIsDark })
            assertEquals(backgroundIsDark, auto.isDark { backgroundIsDark })
        }
        assertFalse(dark.adaptive)
        assertFalse(light.adaptive)
        assertTrue(auto.adaptive)
        assertEquals(Color.Black.copy(alpha = .68f), dark.backdropTint)
        assertEquals(Color(0xFFF8F8F8).copy(alpha = .16f), light.backdropTint)
        assertNull(auto.backdropTint)
    }

    @Test fun clearGlassHasNoTintAndSitsLeftOfAuto() {
        assertEquals(listOf("clear", "auto", "light", "dark", "custom"), GlassColorMode.entries.map { it.key })
        val clear = GlassColorChoice.from(mapOf("material_mode" to "clear"))
        assertTrue(clear.clearGlass)
        assertFalse(clear.adaptive)
        assertNull(clear.fixedTint(1f))
        assertNull(clear.backdropTint)
        // The clear preset follows the content for foreground contrast, never a fixed tint.
        assertTrue(clear.isDark { true })
        assertFalse(clear.isDark { false })
        assertEquals(GlassColorMode.Clear, GlassColorMode.from("clear"))
        assertEquals("clear", LayoutOptions.normalized("material_mode", "clear"))
        assertEquals(GlassColorMode.Auto, GlassColorMode.from("unknown"))
    }

    @Test fun lightGlassCanSampleADarkHostBackground() {
        val pane = PaneAppearance()
        val light = GlassColorChoice.from(mapOf("material_mode" to "light"))
        val dark = GlassColorChoice.from(mapOf("material_mode" to "dark"))
        assertFalse(light.isDark { pane.dark.value })
        assertEquals(android.graphics.Color.BLACK, pane.baseColor)
        pane.dark.value = false
        assertTrue(dark.isDark { pane.dark.value })
        assertEquals(android.graphics.Color.WHITE, pane.baseColor)
    }

    @Test fun sharedNavigationFollowsBottomWhenPresentAndFallsBackToTop() {
        val top = PaneAppearance(sampleMedia = false)
        val bottom = PaneAppearance().apply { dark.value = false }
        val navigation = NavigationTone(top)
        assertTrue(navigation.dark.value)
        navigation.bottom = bottom
        assertFalse(navigation.dark.value)
        bottom.dark.value = true
        top.dark.value = false
        assertTrue(navigation.dark.value)
        navigation.bottom = null
        assertFalse(navigation.dark.value)
    }

    @Test fun customTintIsFixedAndIndependentOfNavigationAccent() {
        val options = mapOf("material_mode" to "custom", LayoutOptions.GLASS_TINT_COLOR to "#FF8C2A75",
            "selected_accent" to "true", LayoutOptions.ACCENT_COLOR to "50A0B0")
        val tint = GlassColorChoice.from(options)
        assertFalse(tint.adaptive)
        assertTrue(tint.isDark { false })
        val picked = Color(0xFF8C2A75)
        assertEquals(picked, tint.fixedTint(1f))
        assertEquals(picked, tint.backdropTint?.copy(alpha = 1f))
        assertTrue(requireNotNull(tint.backdropTint).alpha in .15f.. .41f)
        assertEquals(Color(0xFF50A0B0), LayoutOptions.hostNavigationAccent(options, dark = true))
        val pale = GlassColorChoice.from(options + (LayoutOptions.GLASS_TINT_COLOR to "FFFFFF"))
        assertFalse(pale.isDark { true })
        assertEquals(Color.White.copy(alpha = .16f), pale.backdropTint)
        assertEquals("custom", LayoutOptions.normalized("material_mode", "custom"))
    }

    @Test fun globalModeUsesTheDisplayRateWithoutA60HzCeiling() {
        for (rate in listOf(30f, 60f, 90f, 119.88f, 120f, 144f)) {
            assertEquals(rate, GlassUpdateRate.Display.targetHz(rate), 0f)
        }
        assertEquals(60f, GlassUpdateRate.Display.targetHz(null), 0f)
        assertEquals(60f, GlassUpdateRate.Display.targetHz(Float.NaN), 0f)
    }

    @Test fun explicitFrequenciesRemainTheChosenTarget() {
        for (displayHz in listOf(null, 60f, 90f, 120f, 144f)) {
            assertEquals(60f, GlassUpdateRate.Hz60.targetHz(displayHz), 0f)
            assertEquals(90f, GlassUpdateRate.Hz90.targetHz(displayHz), 0f)
            assertEquals(120f, GlassUpdateRate.Hz120.targetHz(displayHz), 0f)
        }
        assertEquals("display", LayoutOptions.value(emptyMap(), LayoutOptions.GLASS_UPDATE_RATE))
        assertEquals("display", LayoutOptions.normalized(LayoutOptions.GLASS_UPDATE_RATE, "100"))
        assertEquals("90", LayoutOptions.normalized(LayoutOptions.GLASS_UPDATE_RATE, "90"))
    }

    @Test fun cadenceMatchesAllThreeFixedTargetsOnAnIdeal120HzDisplay() {
        for (rate in listOf(60, 90, 120)) {
            assertEquals(rate * 10, captureCount(displayHz = 120, targetHz = rate))
        }
        assertEquals(600, captureCount(displayHz = 90, targetHz = 60))
        assertEquals(900, captureCount(displayHz = 144, targetHz = 90))
        assertEquals(600, captureCount(displayHz = 60, targetHz = 120))
    }

    @Test fun missedDisplayTicksDoNotProduceCatchUpCaptures() {
        val cadence = BackdropCadence()
        assertTrue(cadence.shouldCapture(1_000_000_000L, 60f))
        assertTrue(cadence.shouldCapture(2_000_000_000L, 60f))
        assertFalse(cadence.shouldCapture(2_000_000_000L, 60f))
        assertFalse(cadence.shouldCapture(2_008_333_333L, 60f))
        assertTrue(cadence.shouldCapture(2_016_666_666L, 60f))
    }

    private fun captureCount(displayHz: Int, targetHz: Int): Int {
        val cadence = BackdropCadence()
        return (0 until displayHz * 10).count { frame ->
            cadence.shouldCapture(1_000_000_000L + frame * 1_000_000_000L / displayHz, targetHz.toFloat())
        }
    }
}
