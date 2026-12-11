package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Test

class GlassFrameRateTest {
    @Test
    fun commentSamplingIsCappedForSurfaceReadCost() {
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

    @Test
    fun idleBackdropCaptureIsCappedWhileGestureCaptureCanReachTheDisplayRate() {
        assertEquals(60f, GlassFrameRate.captureSamplingHz(120f), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(90f), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(60f), 0f)
        assertEquals(120f, GlassFrameRate.captureSamplingHz(120f, gesture = true), 0f)
        assertEquals(90f, GlassFrameRate.captureSamplingHz(90f, gesture = true), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(60f, gesture = true), 0f)
    }

    @Test
    fun backdropCaptureFollowsSlowerDisplayRates() {
        assertEquals(30f, GlassFrameRate.captureSamplingHz(30f), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(null), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(Float.NaN), 0f)
    }
}
