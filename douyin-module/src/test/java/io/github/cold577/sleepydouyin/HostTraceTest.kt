package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class HostTraceTest {
    private val now = 1_797_400_000_000L

    private fun row(time: Long, pid: Int, kind: TraceKind, label: String = "-", vararg fields: Int) =
        TraceCodec.Row(time, 640, pid, 123, kind, label, fields.toList())

    @Test
    fun shareTraceAcceptsTechnicalIdentifiersButRejectsVisibleText() {
        val sheet = row(now, 401, TraceKind.SHARE_SHEET, "example.ShareDialog", 1, 2, 1, 0, 400, 900)
        val candidate = row(now, 401, TraceKind.SHARE_ROW, "X.1ContactAdapter", 70)
        assertEquals(sheet, TraceCodec.parse(sheet.wire(), now))
        assertEquals(candidate, TraceCodec.parse(candidate.wire(), now))
        assertNull(TraceCodec.parse(candidate.copy(label = "分享给：联系人").wire(), now))
    }

    @Test fun keepsTheProcessBeforeTheCrashAndDeduplicatesRootFallback() {
        val lost = row(now - 500, 401, TraceKind.DOCK_RESET, "UNCOVERED", 1)
        val probe = row(now - 460, 401, TraceKind.DOCK_PROBE, "UNTRUSTED_TABS", 1, 0, 0, 2, 0, 0, 0, 1)
        val restart = row(now - 200, 402, TraceKind.PROCESS_START, "-", 209)
        val stored = listOf(restart, lost).joinToString("\n") { it.wire() }
        val root = listOf(lost, probe).joinToString("\n") { it.wire() }
        assertEquals(listOf(lost, probe, restart), TraceCodec.merge(now, stored, root))
    }

    @Test fun ignoresUnrecognizedFieldsAndNonTechnicalLabels() {
        assertNull(TraceCodec.parse(row(now, 401, TraceKind.DOCK_RESET, "arbitrary-text", 0).wire(), now))
        assertNull(TraceCodec.parse(row(now, 401, TraceKind.ACTIVITY_RESUME, "chat content https://example.com").wire(), now))
        assertNull(TraceCodec.parse(row(now, 401, TraceKind.DOCK_STATE, "-", 1, 0, 0, 4, 0, 9).wire(), now))
        assertNull(TraceCodec.parse(row(now, 401, TraceKind.FOCUS, "example.Activity", 1).wire() + "\tprivate text", now))
        assertEquals("X.123Preview", TraceCodec.parse(row(now, 401, TraceKind.ACTIVITY_RESUME, "X.123Preview").wire(), now)?.label)
    }

    @Test fun capsHistoryByAgeAndCount() {
        val expired = row(now - TraceCodec.RETAIN_MS - 1, 401, TraceKind.PROCESS_START, "-", 209)
        val future = row(now + 5_001, 401, TraceKind.PROCESS_START, "-", 209)
        val events = (1..210).map { index -> row(now - 211 + index, 401, TraceKind.FOCUS, "example.Activity", index % 2) }
        val merged = TraceCodec.merge(now, (listOf(expired, future) + events).joinToString("\n") { it.wire() })
        assertEquals(events.takeLast(TraceCodec.MAX_ROWS), merged)
    }
}
