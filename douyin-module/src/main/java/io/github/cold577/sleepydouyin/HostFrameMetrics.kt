package io.github.cold577.sleepydouyin

import android.os.Handler
import android.os.HandlerThread
import android.view.FrameMetrics
import android.view.Window
import org.json.JSONObject

/** Window frame durations, independent of producer reads and sampler target Hz.
 * Listener work stays off the UI thread; no screenshot or content is collected. */
internal class HostFrameMetrics(private val window: Window) {
    private val thread = HandlerThread("SleepyFrameMetrics").apply { start() }
    private val handler = Handler(thread.looper)
    private val lock = Any()
    private var running = false
    private var count = 0L
    private var overDeadline = 0L
    private var totalNs = 0L
    private var maxNs = 0L
    private var missingReports = 0L
    private val histogram = LongArray(101)
    private val listener = Window.OnFrameMetricsAvailableListener { _, metrics, missed ->
        val duration = metrics.getMetric(FrameMetrics.TOTAL_DURATION)
        val deadline = metrics.getMetric(FrameMetrics.DEADLINE).takeIf { it > 0 } ?: 16_666_667L
        if (duration > 0) synchronized(lock) {
            count++; totalNs += duration; maxNs = maxOf(maxNs, duration)
            if (duration > deadline) overDeadline++
            missingReports += missed
            histogram[(duration / 1_000_000).toInt().coerceIn(0, 100)]++
        }
    }

    fun resume() {
        if (running) return
        synchronized(lock) { count = 0; overDeadline = 0; totalNs = 0; maxNs = 0; missingReports = 0; histogram.fill(0) }
        window.addOnFrameMetricsAvailableListener(listener, handler)
        running = true
    }

    fun pause() {
        if (!running) return
        window.removeOnFrameMetricsAvailableListener(listener)
        running = false
    }

    fun describe(): JSONObject = synchronized(lock) {
        fun percentile(fraction: Double): Int {
            var cumulative = 0L
            for (i in histogram.indices) { cumulative += histogram[i]; if (count > 0 && cumulative >= count * fraction) return i }
            return 0
        }
        JSONObject().put("frames", count).put("overNativeDeadline", overDeadline)
            .put("meanMs", totalNs / 1_000_000.0 / count.coerceAtLeast(1))
            .put("p50MsBucket", percentile(.5)).put("p90MsBucket", percentile(.9))
            .put("maxMs", maxNs / 1_000_000.0).put("missingMetricReports", missingReports)
            .put("scope", "focused host activity window since resume; not display FPS or comment-dialog frames")
    }

    fun close() { pause(); thread.quitSafely() }
}
