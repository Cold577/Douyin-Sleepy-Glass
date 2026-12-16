package io.github.cold577.sleepydouyin

import android.view.View
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class GlassFrameRateTest {
    @Test
    fun unsetAndNonFiniteWindowVotesSerializeAsMissing() {
        assertNull(null.finiteDiagnosticValue())
        assertNull(Float.NaN.finiteDiagnosticValue())
        assertNull(Float.POSITIVE_INFINITY.finiteDiagnosticValue())
        assertNull(Float.NEGATIVE_INFINITY.finiteDiagnosticValue())
        assertEquals(120f, 120f.finiteDiagnosticValue()!!, 0f)
        assertEquals(0f, 0f.finiteDiagnosticValue()!!, 0f)
    }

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

}
