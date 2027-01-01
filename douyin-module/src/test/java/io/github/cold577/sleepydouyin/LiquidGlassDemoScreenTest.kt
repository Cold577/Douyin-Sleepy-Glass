package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Test

class LiquidGlassDemoScreenTest {
    @Test
    fun diffusionLabelMatchesTheGlasmioSample() {
        assertEquals("Clear", glassDiffusionLabel(0f))
        assertEquals("Clear", glassDiffusionLabel(0.15f))
        assertEquals("Default", glassDiffusionLabel(0.5f))
        assertEquals("Default", glassDiffusionLabel(0.48f))
        assertEquals("30%", glassDiffusionLabel(0.3f))
        assertEquals("Tinted", glassDiffusionLabel(0.85f))
        assertEquals("Tinted", glassDiffusionLabel(1f))
    }

    @Test
    fun diffusionOptionRoundTripsThroughTheStoredPercent() {
        for (percent in 0..100) {
            val normalized = percent / 100f
            assertEquals(percent.toString(), glassDiffusionOption(normalized))
        }
        assertEquals("0", glassDiffusionOption(-1f))
        assertEquals("100", glassDiffusionOption(2f))
        assertEquals("50", glassDiffusionOption(Float.NaN))
    }
}
