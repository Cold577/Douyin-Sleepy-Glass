package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class DiagnosticExportCrashTest {
    @Test fun exportsOnlyTechnicalStackLinesForDouyinProcesses() {
        val raw = """
            12-16 10:35:00.001 101 101 E AndroidRuntime: FATAL EXCEPTION: main
            12-16 10:35:00.002 101 101 E AndroidRuntime: Process: com.ss.android.ugc.aweme, PID: 101
            12-16 10:35:00.003 101 101 E AndroidRuntime: java.lang.RuntimeException: private exception text
            12-16 10:35:00.004 102 102 E AndroidRuntime: Process: com.ss.android.ugc.aweme.other, PID: 102
            12-16 10:35:00.005 102 102 E AndroidRuntime: java.lang.NullPointerException: unrelated process
            12-16 10:35:00.006 101 101 E AndroidRuntime:     at io.github.cold577.sleepydouyin.Dock.test(Dock.kt:18)
            12-16 10:35:00.007 101 101 E AndroidRuntime: Caused by: java.lang.IllegalStateException: other exception text
            12-16 10:35:00.008 103 103 E AndroidRuntime: Process: com.ss.android.ugc.aweme:push, PID: 103
            12-16 10:35:00.009 103 103 E AndroidRuntime: java.lang.IndexOutOfBoundsException
        """.trimIndent()
        val expected = """
            12-16 10:35:00.002 Process: com.ss.android.ugc.aweme, PID: 101
            java.lang.RuntimeException
                at io.github.cold577.sleepydouyin.Dock.test(Dock.kt:18)
            Caused by: java.lang.IllegalStateException

            12-16 10:35:00.008 Process: com.ss.android.ugc.aweme:push, PID: 103
            java.lang.IndexOutOfBoundsException
        """.trimIndent()
        assertEquals(expected, DiagnosticExport.douyinCrashReport(raw))
    }

    @Test fun excludesEntriesWithoutAConfirmedDouyinProcess() {
        val raw = """
            12-16 10:35:00.000 100 100 E AndroidRuntime:     at unrelated.Crash.run(Crash.kt:42)
            12-16 10:35:00.001 101 101 E AndroidRuntime: Process: com.ss.android.ugc.aweme, PID: 102
            12-16 10:35:00.002 101 101 E AndroidRuntime: java.lang.RuntimeException: raw text
        """.trimIndent()
        assertNull(DiagnosticExport.douyinCrashReport(raw))
    }
}
