package io.github.cold577.sleepydouyin

import java.time.LocalDateTime
import java.time.ZoneId
import java.time.format.DateTimeFormatter
import kotlin.math.abs

private val processSuffix = Regex("[A-Za-z0-9_.-]{1,64}")
internal fun isDouyinProcess(name: String): Boolean = name == HOST_PACKAGE ||
    name.startsWith("$HOST_PACKAGE:") && name.substringAfter(':').matches(processSuffix)

internal object DiagnosticCrashEvidence {
    private val timestamp = "(?:[0-9]{9,12}\\.[0-9]{3,6}|[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\\.[0-9]{3})"
    private val logLine = Regex("^\\s*($timestamp)\\s+(\\d+)\\s+\\d+\\s+([A-Z])\\s+(\\w+)\\s*:\\s?(.*)$")
    private val javaProcess = Regex("^Process: ([\\w.:-]+), PID: (\\d+).*$")
    private val javaType = Regex("^((?:(?:Caused by|Suppressed): )?[\\w$]+(?:\\.[\\w$]+)+)(?::(.*))?$")
    private val javaFrame = Regex("^at [\\w.$<>-]+\\((?:[\\w.$-]+(?::[0-9]+)?|Native [Mm]ethod|Unknown Source)\\)$")
    private val elision = Regex("^\\.\\.\\. \\d+ (?:more|common frames omitted)$")
    private val nativeProcess = Regex("^pid:\\s*(\\d+),\\s*tid:\\s*(\\d+),.*>>>\\s+([\\w.:-]+)\\s+<<<$")
    private val nativeUid = Regex("^uid:\\s*(\\d+)\\s*$")
    private val nativeSignal = Regex("^signal (\\d+) \\((SIG[A-Z0-9]+)\\), code (-?\\d+) \\(([A-Z0-9_]+)\\).*$")
    private val nativeFrameLine = Regex("^#(\\d{2,3}) pc\\s+([0-9a-fA-F]{4,16})\\s+(\\S+)(.*)$")
    private val library = Regex("[A-Za-z0-9_.+-]{1,128}")
    private val buildId = Regex("\\(BuildId: ([0-9a-fA-F]{8,64})\\)")
    private val function = Regex("^\\s+\\(([A-Za-z_.$][A-Za-z0-9_.$:+-]{0,119})\\)")
    private val anrHeader = Regex("^----- pid (\\d+) at ([0-9:/ .+_-]+) -----$")
    private val anrMain = Regex("^\"main\" prio=\\d+ tid=\\d+ (Runnable|Blocked|Waiting|TimedWaiting|Native|Sleeping|Suspended|Starting|Terminated|Unknown).*$")
    private val anrTimeFormat = DateTimeFormatter.ofPattern("uuuu-MM-dd HH:mm:ss")
    private val exitHeader = Regex("^ApplicationExitInfo #\\d+.*:$")
    private val exitPid = Regex("^timestamp=([0-9./ :-]{16,29}) pid=(\\d+).*\\buser=(\\d+).*$")
    private val exitReason = Regex("^process=([\\w.:-]+) reason=(\\d+) \\(([A-Z0-9_ ()-]{1,50})\\) subreason=(\\d+) \\(([A-Z0-9_ ()-]{1,70})\\) status=(-?\\d+).*$")
    private val exitMemory = Regex("^importance=(\\d+) pss=([0-9.]+[KMGTPkmgpt]?[bB]?) rss=([0-9.]+[KMGTPkmgpt]?[bB]?).*$")

    private data class LogRow(val time: String, val pid: String, val tag: String, val text: String)
    private data class ProcessEvent(val time: String, val tag: String, val pid: Int, val name: String, val fields: List<String>)

    private fun rows(raw: String?): Sequence<LogRow> = raw.orEmpty().lineSequence().mapNotNull { line ->
        val (time, pid, _, tag, text) = logLine.matchEntire(line)?.destructured ?: return@mapNotNull null
        LogRow(time, pid, tag, text.trim())
    }

    private class Stack(val header: String) {
        private val head = mutableListOf<String>()
        private val tail = ArrayDeque<String>()
        private var omitted = 0
        var matchesUser = true
        fun add(line: String) {
            if (head.size < 32) head += line else {
                if (tail.size == 64) {
                    tail.removeFirst()
                    omitted++
                }
                tail.addLast(line)
            }
        }

        fun text(): String = buildList {
            add(header)
            addAll(head)
            if (omitted > 0) add("    [omitted $omitted lines]")
            addAll(tail)
        }.joinToString("\n")
    }

    private fun nativeFrame(text: String): String? {
        val (index, pc, path, suffix) = nativeFrameLine.matchEntire(text)?.destructured ?: return null
        val name = path.substringAfterLast('!').substringAfterLast('/').takeIf(library::matches) ?: return null
        val symbol = function.find(suffix)?.groupValues?.get(1)?.let { " symbol=$it" }.orEmpty()
        val build = buildId.find(suffix)?.groupValues?.get(1)?.let { " buildId=$it" }.orEmpty()
        return "#$index pc $pc $name$symbol$build"
    }

    private fun hint(text: String): String? = when {
        text.contains("Original method call failed", true) -> "original-method-call-failed"
        text.contains("computing a layout or scrolling", true) -> "recycler-layout-in-progress"
        text.contains("already has a parent", true) -> "view-already-parented"
        text.contains("Only the original thread", true) -> "wrong-view-thread"
        text.contains("recycled bitmap", true) -> "recycled-bitmap"
        text.contains("Failed to allocate", true) -> "allocation-failed"
        text.contains("Input dispatching timed out", true) -> "input-dispatch-timeout"
        text.contains("JNI DETECTED ERROR", true) -> "jni-error"
        text.contains("Scudo ERROR", true) -> "allocator-error"
        text.contains("lmkd", true) || text.contains("low memory", true) -> "low-memory"
        else -> null
    }

    fun java(raw: String?): String? {
        val crashes = mutableListOf<Stack>()
        val active = mutableMapOf<String, Stack>()
        for ((time, pid, tag, text) in rows(raw)) {
            if (tag != "AndroidRuntime") continue
            if (text.startsWith("FATAL EXCEPTION:")) active.remove(pid)
            val process = javaProcess.matchEntire(text)
            if (process != null) {
                active.remove(pid)
                val (name, reportedPid) = process.destructured
                if (reportedPid == pid && isDouyinProcess(name)) {
                    val stack = Stack("$time Process: $name, PID: $pid")
                    active[pid] = stack
                    crashes += stack
                }
                continue
            }
            val stack = active[pid] ?: continue
            val type = javaType.matchEntire(text)
            if (type != null) {
                stack.add(type.groupValues[1])
                hint(type.groupValues[2])?.let { stack.add("    hint=$it") }
            } else if (javaFrame.matches(text) || elision.matches(text)) stack.add("    $text")
        }
        return crashes.takeLast(4).joinToString("\n\n", transform = Stack::text).ifBlank { null }
    }

    fun native(raw: String?, hostUid: Int?): String? {
        val crashes = mutableListOf<Stack>()
        val active = mutableMapOf<String, Stack>()
        for ((time, loggerPid, tag, text) in rows(raw)) {
            if (tag != "DEBUG") continue
            if (text.startsWith("*** *** ***")) active.remove(loggerPid)
            val process = nativeProcess.matchEntire(text)
            if (process != null) {
                active.remove(loggerPid)
                val (pid, tid, name) = process.destructured
                if (isDouyinProcess(name)) {
                    val stack = Stack("$time Process: $name, PID: $pid, TID: $tid")
                    active[loggerPid] = stack
                    crashes += stack
                }
                continue
            }
            val stack = active[loggerPid] ?: continue
            val uid = nativeUid.matchEntire(text)?.groupValues?.get(1)?.toIntOrNull()
            if (uid != null && hostUid != null && uid != hostUid) {
                stack.matchesUser = false
                active.remove(loggerPid)
                continue
            }
            nativeSignal.matchEntire(text)?.let { signal ->
                val (number, name, code, codeName) = signal.destructured
                stack.add("signal=$number ($name) code=$code ($codeName)")
            }
            if (text.startsWith("Abort message:")) hint(text)?.let { stack.add("hint=$it") }
            nativeFrame(text)?.let(stack::add)
        }
        return crashes.filter { it.matchesUser }.takeLast(4).joinToString("\n\n", transform = Stack::text).ifBlank { null }
    }

    private fun processEvents(raw: String?, user: Int): Sequence<ProcessEvent> = rows(raw).mapNotNull { (time, _, tag, text) ->
        if (tag !in PROCESS_EVENTS || !text.startsWith('[')) return@mapNotNull null
        val fields = text.removePrefix("[").removeSuffix("]").split(',', limit = 8)
        if (fields.firstOrNull()?.trim()?.toIntOrNull() != user) return@mapNotNull null
        val pid = fields.getOrNull(1)?.trim()?.toIntOrNull()?.takeIf { it > 0 } ?: return@mapNotNull null
        val processIndex = if (tag == "am_proc_start") 3 else 2
        val name = fields.getOrNull(processIndex)?.trim()?.takeIf(::isDouyinProcess) ?: return@mapNotNull null
        ProcessEvent(time, tag, pid, name, fields)
    }

    fun events(raw: String?, user: Int): String? = processEvents(raw, user).map { (time, tag, pid, name, fields) ->
        val details = when (tag) {
            "am_proc_died", "am_kill" -> fields.getOrNull(3)?.trim()?.toIntOrNull()?.let { " oomAdj=$it" }
            "am_anr" -> fields.getOrNull(4)?.let(::hint)?.let { " hint=$it" }
            "am_crash" -> fields.getOrNull(4)?.trim()?.let { javaType.matchEntire(it)?.groupValues?.get(1) }
                ?.let { " exception=$it" }
            else -> null
        }
        "$time $tag pid=$pid process=$name${details.orEmpty()}"
    }.toList().takeLast(60).joinToString("\n").ifBlank { null }

    fun anr(raw: String?, events: String?, user: Int, zone: ZoneId = ZoneId.systemDefault()): String? {
        val subjects = processEvents(events, user).filter { it.tag == "am_anr" }.mapNotNull { event ->
            event.time.substringBefore('.').toLongOrNull()?.let { (event.pid to event.name) to it }
        }.toList().groupBy({ it.first }, { it.second })
        if (subjects.isEmpty()) return null
        val stacks = mutableListOf<Stack>()
        var identity: Pair<Int, String>? = null
        var process: String? = null
        var main: Stack? = null
        for (line in raw.orEmpty().lineSequence()) {
            val text = line.trim()
            val header = anrHeader.matchEntire(text)
            if (header != null) {
                identity = header.groupValues[1].toIntOrNull()?.let { it to header.groupValues[2] }
                process = null
                main = null
                continue
            }
            val record = identity ?: continue
            if (text.startsWith("----- end ")) { identity = null; process = null; main = null; continue }
            if (text.startsWith("Cmd line: ")) {
                val traceTime = runCatching { LocalDateTime.parse(record.second.take(19), anrTimeFormat).atZone(zone).toEpochSecond() }.getOrNull()
                process = text.removePrefix("Cmd line: ").takeIf { name -> traceTime != null &&
                    subjects[record.first to name]?.any { abs(it - traceTime) <= 120 } == true }
                main = null
                continue
            }
            val name = process ?: continue
            if (text.startsWith('"')) {
                val state = anrMain.matchEntire(text)?.groupValues?.get(1)
                main = state?.let { Stack("${record.second} pid=${record.first} process=$name main=$it").also(stacks::add) }
                continue
            }
            val stack = main ?: continue
            if (javaFrame.matches(text)) stack.add("    $text")
            else if (text.startsWith("native: ")) nativeFrame(text.removePrefix("native: "))?.let(stack::add)
        }
        return stacks.take(3).joinToString("\n\n", transform = Stack::text).ifBlank { null }
    }

    fun exits(raw: String?, user: Int): String? {
        val records = mutableListOf<String>()
        var timeAndPid: Pair<String, String>? = null
        var header: String? = null
        fun finish() {
            header?.let(records::add)
            timeAndPid = null
            header = null
        }
        for (line in raw.orEmpty().lineSequence()) {
            val text = line.trim()
            if (exitHeader.matches(text)) { finish(); continue }
            val pid = exitPid.matchEntire(text)
            if (pid != null) {
                finish()
                val (time, number, recordUser) = pid.destructured
                if (recordUser.toIntOrNull() == user) timeAndPid = time to number
                continue
            }
            val identity = timeAndPid ?: continue
            val details = exitReason.matchEntire(text)
            if (details != null) {
                val (name, reason, reasonName, subreason, subreasonName, status) = details.destructured
                if (isDouyinProcess(name)) header = "${identity.first} pid=${identity.second} process=$name reason=$reason ($reasonName) subreason=$subreason ($subreasonName) status=$status"
                continue
            }
            val memory = exitMemory.matchEntire(text)
            if (header != null && memory != null) {
                val (importance, pss, rss) = memory.destructured
                header += " importance=$importance pss=$pss rss=$rss"
            }
        }
        finish()
        return records.take(12).joinToString("\n").ifBlank { null }
    }

    private val PROCESS_EVENTS = setOf("am_anr", "am_kill", "am_crash", "am_proc_start", "am_proc_died")
}
