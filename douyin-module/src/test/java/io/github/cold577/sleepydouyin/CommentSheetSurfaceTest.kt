package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class CommentSheetSurfaceTest {
    @Test
    fun partialSheetKeepsItsContourAndLargeSheetReachesTheEdges() {
        assertEquals(0f, commentSheetExpansion(590f, 1000f), 0f)
        assertTrue(commentSheetExpansion(800f, 1000f) in 0.01f..0.99f)
        assertEquals(1f, commentSheetExpansion(950f, 1000f), 0f)
        assertEquals(0f, commentSheetExpansion(590f, 0f), 0f)
    }

    @Test
    fun tintOnlyFinishesDoNotReadTheFeed() {
        assertTrue(CommentFinish.from(emptyMap()).samplesBackdrop)
        assertTrue(CommentFinish.from(mapOf("comment_finish" to "liquid")).samplesBackdrop)
        assertFalse(CommentFinish.from(mapOf("comment_finish" to "translucent")).samplesBackdrop)
        assertFalse(CommentFinish.from(mapOf("comment_finish" to "opaque")).samplesBackdrop)
    }
}
