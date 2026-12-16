package io.github.cold577.sleepydouyin

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import java.time.LocalDateTime
import java.time.ZoneOffset

class DiagnosticCrashEvidenceTest {
    @Test fun keepsBothEndsOfALongJavaTraceAndOnlyAllowlistedHints() {
        val lines = buildList {
            add("1797400000.001 201 201 E AndroidRuntime: Process: com.ss.android.ugc.aweme, PID: 201")
            add("1797400000.002 201 201 E AndroidRuntime: java.lang.IllegalStateException: Cannot call this method while RecyclerView is computing a layout or scrolling; private detail")
            repeat(110) { index -> add("1797400000.100 201 201 E AndroidRuntime:     at demo.Dispatch.invoke(Dispatch.kt:$index)") }
            add("1797400000.200 201 201 E AndroidRuntime: Caused by: java.lang.IllegalArgumentException: hidden extra")
            add("1797400000.201 201 201 E AndroidRuntime:     at demo.Origin.end(Origin.kt:3)")
        }
        val output = DiagnosticCrashEvidence.java(lines.joinToString("\n")).orEmpty()
        assertTrue(output.contains("hint=recycler-layout-in-progress"))
        assertTrue(output.contains("Dispatch.kt:0"))
        assertTrue(output.contains("Origin.kt:3"))
        assertTrue(output.contains("Caused by: java.lang.IllegalArgumentException"))
        assertFalse(output.contains("private detail"))
        assertFalse(output.contains("hidden extra"))
    }

    @Test fun onlyKeepsNativeStackFromTheTargetProcessAndUser() {
        val raw = """
            1797400000.001 900 900 F DEBUG: *** *** *** *** ***
            1797400000.002 900 900 F DEBUG: pid: 201, tid: 204, name: random name  >>> com.ss.android.ugc.aweme <<<
            1797400000.003 900 900 F DEBUG: uid: 10221
            1797400000.004 900 900 F DEBUG: signal 11 (SIGSEGV), code 1 (SEGV_MAPERR), fault addr 0x1234
            1797400000.005 901 901 F DEBUG: pid: 202, tid: 202, name: main  >>> com.ss.android.ugc.aweme <<<
            1797400000.006 901 901 F DEBUG: uid: 110221
            1797400000.007 901 901 F DEBUG:     #00 pc 000000000002abcd /system/lib64/libotheruser.so
            1797400000.008 902 902 F DEBUG: pid: 203, tid: 203, name: main  >>> com.ss.android.ugc.aweme.impostor <<<
            1797400000.009 902 902 F DEBUG:     #00 pc 000000000002dddd /system/lib64/libotherapp.so
            1797400000.010 900 900 F DEBUG: Abort message: 'JNI DETECTED ERROR: text to ignore'
            1797400000.011 900 900 F DEBUG:     #00 pc 0000000000012345 /data/app/private-path/base.apk!libfoo.so (NativeEntry+24) (BuildId: abcdef00ff123456)
        """.trimIndent()
        val output = DiagnosticCrashEvidence.native(raw, hostUid = 10221)
        assertEquals("""
            1797400000.002 Process: com.ss.android.ugc.aweme, PID: 201, TID: 204
            signal=11 (SIGSEGV) code=1 (SEGV_MAPERR)
            hint=jni-error
            #00 pc 0000000000012345 libfoo.so symbol=NativeEntry+24 buildId=abcdef00ff123456
        """.trimIndent(), output)
    }

    @Test fun filtersProcessEventsByPackageAndUserWithoutKeepingFreeText() {
        val raw = """
            1797400000.001 99 99 I am_proc_start: [0,408,10240,com.ss.android.ugc.aweme,activity,hidden component]
            1797400000.002 99 99 I am_anr: [0,408,com.ss.android.ugc.aweme,0,Input dispatching timed out (secret context)]
            1797400000.003 99 99 I am_kill: [10,500,com.ss.android.ugc.aweme,700,profile kill,0]
            1797400000.004 99 99 I am_proc_died: [0,501,com.ss.android.ugc.aweme.lite,800,20]
            1797400000.005 99 99 I am_crash: [0,408,com.ss.android.ugc.aweme:worker,0,java.lang.Error,msg,File:line]
            1797400000.006 99 99 I am_proc_died: [0,408,com.ss.android.ugc.aweme,920,20]
        """.trimIndent()
        assertEquals("""
            1797400000.001 am_proc_start pid=408 process=com.ss.android.ugc.aweme
            1797400000.002 am_anr pid=408 process=com.ss.android.ugc.aweme hint=input-dispatch-timeout
            1797400000.005 am_crash pid=408 process=com.ss.android.ugc.aweme:worker exception=java.lang.Error
            1797400000.006 am_proc_died pid=408 process=com.ss.android.ugc.aweme oomAdj=920
        """.trimIndent(), DiagnosticCrashEvidence.events(raw, user = 0))
    }

    @Test fun recordsLowMemoryAndJavaExitWithoutTracePathsOrDescriptions() {
        val raw = """
            ApplicationExitInfo #0:
              timestamp=2026-12-16 14:32:46.121 pid=234 realUid=10221 packageUid=10221 definingUid=10221 user=0
              process=com.ss.android.ugc.aweme reason=3 (LOW_MEMORY) subreason=0 (UNKNOWN) status=0
              importance=100 pss=80MB rss=120MB description=private state=empty trace=/data/anr/internal
            ApplicationExitInfo #1:
              timestamp=2026-12-16 14:23:22.900 pid=231 realUid=10221 packageUid=10221 definingUid=10221 user=0
              process=com.ss.android.ugc.aweme:push reason=4 (APP CRASH(EXCEPTION)) subreason=0 (UNKNOWN) status=0
              importance=400 pss=20.0MB rss=40.4MB description=hidden state=empty trace=null
            ApplicationExitInfo #2:
              timestamp=2026-12-16 14:11:22.200 pid=201 realUid=110221 packageUid=110221 definingUid=110221 user=10
              process=com.ss.android.ugc.aweme reason=6 (ANR) subreason=0 (UNKNOWN) status=0
              importance=100 pss=5MB rss=10MB description=hidden state=empty trace=null
        """.trimIndent()
        assertEquals("""
            2026-12-16 14:32:46.121 pid=234 process=com.ss.android.ugc.aweme reason=3 (LOW_MEMORY) subreason=0 (UNKNOWN) status=0 importance=100 pss=80MB rss=120MB
            2026-12-16 14:23:22.900 pid=231 process=com.ss.android.ugc.aweme:push reason=4 (APP CRASH(EXCEPTION)) subreason=0 (UNKNOWN) status=0 importance=400 pss=20.0MB rss=40.4MB
        """.trimIndent(), DiagnosticCrashEvidence.exits(raw, user = 0))
    }

    @Test fun keepsOnlyTheMainThreadForACorrelatedAnr() {
        val time = LocalDateTime.of(2026, 12, 16, 14, 32, 46).toEpochSecond(ZoneOffset.UTC)
        val events = "$time.001 99 99 I am_anr: [0,408,com.ss.android.ugc.aweme,0,Input dispatching timed out]"
        val raw = """
            ----- pid 408 at 2026-12-15 14:32:46 -----
            Cmd line: com.ss.android.ugc.aweme
            "main" prio=5 tid=1 Blocked
              at unrelated.Old.frame(Old.java:9)
            ----- pid 408 at 2026-12-16 14:32:46.456 -----
            Cmd line: com.ss.android.ugc.aweme
            "main" prio=5 tid=1 Blocked
              | group="main" private data
              native: #00 pc 0000000000001122 /system/lib64/libart.so
              at android.os.MessageQueue.nativePollOnce(Native method)
            "other" prio=5 tid=2 Waiting
              at other.Worker.loop(Worker.kt:1)
            ----- end 408 -----
        """.trimIndent()
        assertEquals("""
            2026-12-16 14:32:46.456 pid=408 process=com.ss.android.ugc.aweme main=Blocked
            #00 pc 0000000000001122 libart.so
                at android.os.MessageQueue.nativePollOnce(Native method)
        """.trimIndent(), DiagnosticCrashEvidence.anr(raw, events, user = 0, zone = ZoneOffset.UTC))
    }
}
