package io.github.cold577.sleepydouyin

import android.view.View
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class GlassFrameRateTest {
    @Test
    fun uiRateAllowsTheAvailableModeUpTo120Hz() {
        assertTrue(GlassFrameRate.supportsUiRate(119.88f))
        assertTrue(GlassFrameRate.supportsUiRate(120f))
        assertTrue(GlassFrameRate.supportsUiRate(90f))
        assertTrue(GlassFrameRate.supportsUiRate(59.94f))
        assertFalse(GlassFrameRate.supportsUiRate(144f))
        assertFalse(GlassFrameRate.supportsUiRate(0f))
        assertFalse(GlassFrameRate.supportsUiRate(Float.NaN))
    }

    @Test
    fun onlyLowerActiveUiVotesAreRaised() {
        assertEquals(120f, GlassFrameRate.raisedUiVote(60f, 120f)!!, 0f)
        assertEquals(90f, GlassFrameRate.raisedUiVote(View.REQUESTED_FRAME_RATE_CATEGORY_NORMAL, 90f)!!, 0f)
        assertEquals(120f, GlassFrameRate.raisedUiVote(View.REQUESTED_FRAME_RATE_CATEGORY_LOW, 120f)!!, 0f)
        assertNull(GlassFrameRate.raisedUiVote(View.REQUESTED_FRAME_RATE_CATEGORY_HIGH, 120f))
        assertNull(GlassFrameRate.raisedUiVote(View.REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE, 120f))
        assertNull(GlassFrameRate.raisedUiVote(Float.NaN, 120f))
        assertNull(GlassFrameRate.raisedUiVote(0f, 120f))
        assertNull(GlassFrameRate.raisedUiVote(120f, 120f))
    }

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
    fun idleBackdropCaptureIsCappedWhileGestureSamplingStaysAtIdleCeiling() {
        assertEquals(60f, GlassFrameRate.captureSamplingHz(120f), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(90f), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(60f), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(120f, gesture = true), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(90f, gesture = true), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(60f, gesture = true), 0f)
    }

    @Test
    fun backdropCaptureFollowsSlowerDisplayRates() {
        assertEquals(30f, GlassFrameRate.captureSamplingHz(30f), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(null), 0f)
        assertEquals(60f, GlassFrameRate.captureSamplingHz(Float.NaN), 0f)
    }
}
