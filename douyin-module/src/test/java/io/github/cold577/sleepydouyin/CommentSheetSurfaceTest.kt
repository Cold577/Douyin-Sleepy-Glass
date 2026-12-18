package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class CommentSheetSurfaceTest {
    @Test
    fun reusesHostSideMarginsWithoutDoubleInsettingTheSheet() {
        assertEquals(8f, commentSheetSideInset(400f, 400f), 0f)
        assertEquals(4f, commentSheetSideInset(400f, 392f), 0f)
        assertEquals(0f, commentSheetSideInset(400f, 384f), 0f)
        assertEquals(0f, commentSheetSideInset(400f, 360f), 0f)
    }

    @Test
    fun tintOnlyFinishesDoNotReadTheFeed() {
        assertTrue(CommentFinish.from(emptyMap()).samplesBackdrop)
        assertTrue(CommentFinish.from(mapOf("comment_finish" to "liquid")).samplesBackdrop)
        assertFalse(CommentFinish.from(mapOf("comment_finish" to "translucent")).samplesBackdrop)
        assertFalse(CommentFinish.from(mapOf("comment_finish" to "opaque")).samplesBackdrop)
    }
}
