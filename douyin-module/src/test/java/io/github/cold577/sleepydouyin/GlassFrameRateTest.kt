package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Test

class GlassFrameRateTest {
    @Test
    fun commentSamplingIsCappedAtSixtyHertz() {
        assertEquals(60f, GlassFrameRate.commentSamplingHz(120f), 0f)
        assertEquals(60f, GlassFrameRate.commentSamplingHz(90f), 0f)
        assertEquals(60f, GlassFrameRate.commentSamplingHz(60f), 0f)
    }

    @Test
    fun commentSamplingFollowsSlowerDisplayRates() {
        assertEquals(30f, GlassFrameRate.commentSamplingHz(30f), 0f)
        assertEquals(60f, GlassFrameRate.commentSamplingHz(null), 0f)
        assertEquals(60f, GlassFrameRate.commentSamplingHz(Float.NaN), 0f)
    }
}
