package io.github.cold577.sleepydouyin

import android.app.Activity
import android.app.ActivityManager
import android.content.Context
import android.os.Process
import android.os.SystemClock
import android.util.Log
import org.json.JSONObject
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

internal enum class TraceLabel { NONE, SYMBOL, DOCK_TRIGGER, DOCK_PROBE }

internal enum class DockTraceTrigger { RESUME, PAUSE, FOCUS_RETURN, COVERED, UNCOVERED, SETTING, LOST_OWNER, INCOMPLETE_TABS, REPLACED, FAILED }
internal enum class DockTraceProbe { NO_BAR, BAR_GEOMETRY, NO_VALID_OWNER, OWNER_GEOMETRY, UNTRUSTED_TABS, AMBIGUOUS, MOTION, STABILIZING, CONFIRMED, QUARANTINED }

internal enum class TraceKind(val fields: List<String> = emptyList(), val label: TraceLabel = TraceLabel.NONE) {
    PROCESS_START(listOf("moduleCode")),
    PROCESS_EXIT(listOf("reason", "status", "importance", "pssKiB", "rssKiB"), TraceLabel.SYMBOL),
    ACTIVITY_RESUME(label = TraceLabel.SYMBOL),
    ACTIVITY_PAUSE(label = TraceLabel.SYMBOL),
    ACTIVITY_DESTROY(label = TraceLabel.SYMBOL),
    FOCUS(listOf("focused"), TraceLabel.SYMBOL),
    OVERLAY(listOf("chat", "ime", "comment", "closingComment", "hidden")),
    SHARE_SHEET(listOf("result", "rows", "contactRows", "actionRows", "widthPx", "heightPx"), TraceLabel.SYMBOL),
    SHARE_ROW(listOf("heightPx"), TraceLabel.SYMBOL),
    SHARE_FRAME(listOf("source", "effect"), TraceLabel.SYMBOL),
    DOCK_RESET(listOf("enabled"), TraceLabel.DOCK_TRIGGER),
    DOCK_PROBE(listOf("bars", "validOwners", "controls", "tabs", "topPx", "widthPx", "heightPx", "retryStopped"), TraceLabel.DOCK_PROBE),
    DOCK_STATE(listOf("placed", "nativeAlphaNonzero", "pending", "selectedTab", "layoutOnly")),
    DOCK_SURFACE(listOf("readiness")),
    SIDEBAR_STATE(listOf("owner", "targets", "shown")),
    FEED_SWIPE(listOf("phase", "direction")),
    FEED_CENTER(listOf("pager", "previousPage", "page", "scrollY", "pagerHeight", "sinceSwipeMs", "motion")),
    FEED_VIEWPORT(listOf("pager", "style", "operation", "heightPx", "nativeAnchor")),
    DISCOVERY_WAIT(listOf("settingsReady", "focused", "destroyed")),
    SOURCE_SIGNAL(listOf("page", "sinceSwipeMs", "motion")),
    DISCOVERY_ERROR(label = TraceLabel.SYMBOL),
    ADAPTER_RESUME_ERROR(label = TraceLabel.SYMBOL),
    ADAPTER_PAUSE_ERROR(label = TraceLabel.SYMBOL),
    SNAPSHOT_ERROR(label = TraceLabel.SYMBOL),
    DOCK_ATTACH_ERROR(label = TraceLabel.SYMBOL),
    DOCK_REFRESH_ERROR(label = TraceLabel.SYMBOL),
    DOCK_RELEASE_ERROR(label = TraceLabel.SYMBOL),
    ERROR_SITE(listOf("line"), TraceLabel.SYMBOL),
}

internal object TraceCodec {
    const val MAX_ROWS = 192
    const val MAX_BYTES = 64 * 1024
    const val RETAIN_MS = 15 * 60 * 1000L
    private val symbol = Regex("[A-Za-z_$][A-Za-z0-9_.$:]{0,159}")
    private val kinds = TraceKind.entries.associateBy { it.name }
    private val triggers = DockTraceTrigger.entries.mapTo(HashSet()) { it.name }
    private val probes = DockTraceProbe.entries.mapTo(HashSet()) { it.name }

    data class Row(val timeMs: Long, val uptimeMs: Long, val pid: Int, val window: Int,
        val kind: TraceKind, val label: String, val numbers: List<Int>) {
        fun wire(): String = buildString {
            append(timeMs).append('\t').append(uptimeMs).append('\t').append(pid).append('\t').append(window)
            append('\t').append(kind.name).append('\t').append(label)
            for (number in numbers) append('\t').append(number)
        }
    }

    fun parse(line: String, now: Long): Row? {
        if (line.length !in 1..384) return null
        val columns = line.split('\t')
        if (columns.size < 6) return null
        val time = columns[0].toLongOrNull()?.takeIf { it in now - RETAIN_MS..now + 5_000 } ?: return null
        val uptime = columns[1].toLongOrNull()?.takeIf { it >= 0 } ?: return null
        val pid = columns[2].toIntOrNull()?.takeIf { it > 0 } ?: return null
        val window = columns[3].toIntOrNull() ?: return null
        val kind = kinds[columns[4]] ?: return null
        val label = columns[5]
        val labelValid = when (kind.label) {
            TraceLabel.NONE -> label == "-"
            TraceLabel.SYMBOL -> symbol.matches(label)
            TraceLabel.DOCK_TRIGGER -> label in triggers
            TraceLabel.DOCK_PROBE -> label in probes
        }
        if (!labelValid || columns.size != 6 + kind.fields.size) return null
        val numbers = columns.drop(6).map { it.toIntOrNull() ?: return null }
        return Row(time, uptime, pid, window, kind, label, numbers)
    }

    fun merge(now: Long, vararg inputs: String?): List<Row> = inputs.asSequence().filterNotNull()
        .flatMap { it.takeLast(MAX_BYTES).lineSequence() }.mapNotNull { parse(it, now) }.distinct()
        .sortedWith(compareBy<Row> { it.timeMs }.thenBy { it.uptimeMs }).toList().takeLast(MAX_ROWS)
}

internal object HostTraceStore {
    private val lock = Any()
    private const val FILE = "host_diagnostic_timeline"
    private const val KEY = "rows"

    fun append(context: Context, batch: String): Boolean = synchronized(lock) {
        if (batch.length > TraceCodec.MAX_BYTES) return false
        val prefs = context.getSharedPreferences(FILE, Context.MODE_PRIVATE)
        val rows = TraceCodec.merge(System.currentTimeMillis(), prefs.getString(KEY, null), batch)
        val payload = rows.joinToString("\n") { it.wire() }.takeLast(TraceCodec.MAX_BYTES)
        prefs.edit().putString(KEY, payload).apply()
        true
    }

    fun export(context: Context, logcat: String?, now: Long): String? {
        val stored = context.getSharedPreferences(FILE, Context.MODE_PRIVATE).getString(KEY, null)
        return TraceCodec.merge(now, stored, logcat).joinToString("\n") { row ->
            JSONObject().put("timeMs", row.timeMs).put("uptimeMs", row.uptimeMs).put("pid", row.pid)
                .put("window", row.window).put("event", row.kind.name).apply {
                    if (row.label != "-") put("label", row.label)
                    row.kind.fields.zip(row.numbers).forEach { (name, value) -> put(name, value) }
                }.toString()
        }.ifBlank { null }
    }
}

internal object HostTrace {
    const val TAG = "SleepyEvidence"
    private val pid = Process.myPid()
    private val lock = Any()
    private val queued = ArrayDeque<String>()
    private val worker = Executors.newSingleThreadScheduledExecutor { task ->
        Thread(task, "SleepyEvidenceWriter").apply { isDaemon = true }
    }
    private var app: Context? = null
    private var scheduled = false
    private var retryAfter = 0L

    fun start(activity: Activity) {
        synchronized(lock) {
            if (app != null) return
            val context = activity.applicationContext ?: return
            app = context
            enqueue(TraceCodec.Row(System.currentTimeMillis(), SystemClock.uptimeMillis(), pid, 0,
                TraceKind.PROCESS_START, "-", listOf(BuildConfig.VERSION_CODE)))
            worker.schedule({ previousExits(context) }, 400, TimeUnit.MILLISECONDS)
        }
    }

    fun record(activity: Activity, kind: TraceKind, label: String = "-", vararg numbers: Int) {
        enqueue(TraceCodec.Row(System.currentTimeMillis(), SystemClock.uptimeMillis(), pid,
            System.identityHashCode(activity), kind, label, numbers.asList()))
    }

    fun recordWindow(owner: Any, kind: TraceKind, label: String, vararg numbers: Int) {
        enqueue(TraceCodec.Row(System.currentTimeMillis(), SystemClock.uptimeMillis(), pid,
            System.identityHashCode(owner), kind, label, numbers.asList()))
    }

    fun error(activity: Activity, kind: TraceKind, failure: Throwable) {
        record(activity, kind, failure.javaClass.name)
        val frames = failure.stackTrace
        val site = frames.firstOrNull { it.className.startsWith("io.github.cold577.") } ?: frames.firstOrNull() ?: return
        record(activity, TraceKind.ERROR_SITE, "${site.className}.${site.methodName.replace('<', '_').replace('>', '_')}", site.lineNumber)
    }

    private fun previousExits(context: Context) {
        runCatching {
            val manager = context.getSystemService(ActivityManager::class.java) ?: return
            val now = System.currentTimeMillis()
            for (exit in manager.getHistoricalProcessExitReasons(HOST_PACKAGE, 0, 8)) {
                val name = exit.processName
                if (!isDouyinProcess(name) || exit.timestamp < now - TraceCodec.RETAIN_MS) continue
                enqueue(TraceCodec.Row(exit.timestamp, 0, exit.pid, 0, TraceKind.PROCESS_EXIT, name,
                    listOf(exit.reason, exit.status, exit.importance, exit.pss.coerceIn(0, Int.MAX_VALUE.toLong()).toInt(),
                        exit.rss.coerceIn(0, Int.MAX_VALUE.toLong()).toInt())))
            }
        }
    }

    private fun enqueue(row: TraceCodec.Row) {
        val line = row.wire()
        synchronized(lock) {
            val context = app ?: return
            Log.i(TAG, line)
            if (queued.size >= TraceCodec.MAX_ROWS) queued.removeFirst()
            queued.addLast(line)
            if (scheduled) return
            scheduled = true
            val delay = maxOf(100L, retryAfter - SystemClock.uptimeMillis())
            worker.schedule({ flush(context) }, delay, TimeUnit.MILLISECONDS)
        }
    }

    private fun flush(context: Context) {
        val batch = synchronized(lock) {
            queued.toList().also { queued.clear() }
        }
        val written = ModuleSettings.reportHostTrace(context, batch.joinToString("\n").takeLast(TraceCodec.MAX_BYTES))
        synchronized(lock) {
            if (!written) {
                val newer = queued.toList()
                queued.clear()
                queued.addAll((batch + newer).takeLast(TraceCodec.MAX_ROWS))
            }
            retryAfter = if (written) 0L else SystemClock.uptimeMillis() + 5_000L
            if (queued.isNotEmpty() && written) {
                worker.schedule({ flush(context) }, 100, TimeUnit.MILLISECONDS)
            } else scheduled = false
        }
    }
}

internal fun Boolean.traceValue(): Int = if (this) 1 else 0
