package io.github.cold577.sleepydouyin

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class ShareSheetAppearanceTest {
    @Test
    fun onlyRecognizesBottomSheetSizedPortraitContent() {
        assertTrue(isPortraitShareSheet(390, 300, 400, 900))
        assertFalse(isPortraitShareSheet(390, 860, 400, 900))
        assertFalse(isPortraitShareSheet(280, 300, 400, 900))
        assertFalse(isPortraitShareSheet(390, 300, 900, 400))
        assertFalse(isPortraitShareSheet(0, 0, 0, 0))
    }
}
