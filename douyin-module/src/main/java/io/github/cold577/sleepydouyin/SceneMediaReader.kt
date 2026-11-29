package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Rect
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.PixelCopy
import android.view.SurfaceView
import android.view.TextureView
import android.view.View
import android.view.Surface
import java.util.WeakHashMap
import java.util.concurrent.Executors
import kotlin.math.roundToInt

/** Read each host-owned producer independently; one failed live tile cannot stall the other bar. */
internal class SceneMediaReader(private val resolver: VideoSurfaceResolver?, private val report: (String) -> Unit) {
    class Slot {
        var busy = false
        val buffers = HashMap<View, Bitmap>()
        fun retain(sources: List<View>) {
            val obsolete = buffers.keys.filter { it !in sources }
            obsolete.forEach { buffers.remove(it)?.recycle() }
        }
    }
    data class Result(val pixels: Bitmap?, val failed: Boolean, val stale: Boolean = false,
        val producer: Surface? = null, val liveBinding: VideoSurfaceResolver.LiveFrameReader? = null)
    private data class Retry(var failures: Int = 0, var after: Long = 0,
        var snapshotProducers: List<Surface>? = null, var lastEngine: String? = null)
    private val retries = WeakHashMap<View, Retry>()
    private val handler = Handler(Looper.getMainLooper())
    private val liveWorker = Executors.newSingleThreadExecutor { task ->
        Thread(task, "sleepy-live-frame").apply { isDaemon = true }
    }
    private var liveWorkerBusy = false
    var requested = 0
        private set

    fun sourceChanged() {
        // Player callbacks also fire for preloaded items. Keep a working live
        // route; every read still checks the current view and producer identity.
        retries.entries.removeAll { it.value.snapshotProducers == null }
    }
    fun retryDelay(view: View): Long = ((retries[view]?.after ?: 0) - SystemClock.uptimeMillis()).coerceAtLeast(0)
    fun stillBound(view: View, producer: Surface?): Boolean {
        if (!view.isAttachedToWindow) return false
        if (view !is SurfaceView) return view is TextureView && view.isAvailable
        if (producer?.isValid != true) return false
        return runCatching {
            if (view.javaClass.name == LIVE) resolver?.liveCandidates(view)?.any { it.surface === producer }
                ?: (view.holder.surface === producer)
            else (if (resolver == null) view.holder.surface else resolver.resolve(view)) === producer
        }.getOrDefault(false)
    }

    fun read(view: View, slot: Slot, maxWidth: Int, valid: () -> Boolean, done: (Result) -> Unit) {
        val retry = retries.getOrPut(view) { Retry() }
        if (SystemClock.uptimeMillis() < retry.after) { done(Result(null, true)); return }
        val scale = minOf(maxWidth.toFloat() / view.width, maxWidth * 2f / view.height, 1f)
        val width = (view.width * scale).roundToInt().coerceAtLeast(2)
        val height = (view.height * scale).roundToInt().coerceAtLeast(2)
        var bitmap = slot.buffers[view]
        if (bitmap == null || bitmap.width != width || bitmap.height != height) {
            bitmap?.recycle()
            bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
            slot.buffers[view] = bitmap
        }
        val scratch = bitmap
        fun finish(success: Boolean, producer: Surface? = null,
            liveBinding: VideoSurfaceResolver.LiveFrameReader? = null, nextReadAt: Long = 0) {
            if (success) { retry.failures = 0; retry.after = nextReadAt } else {
                retry.failures++
                // First frames commonly arrive shortly after the view is attached.
                // Retry promptly, then bound idle/empty-producer polling to 2Hz.
                retry.after = SystemClock.uptimeMillis() + minOf(500L, 16L shl (retry.failures - 1).coerceAtMost(5))
            }
            done(Result(if (success) scratch else null, !success, producer = producer, liveBinding = liveBinding))
        }
        requested++
        if (view is TextureView) {
            finish(runCatching { view.getBitmap(scratch) != null }.getOrDefault(false))
            return
        }
        if (view !is SurfaceView) { finish(false); return }
        val live = view.javaClass.name == LIVE
        val candidates = runCatching {
            if (live) resolver?.liveCandidates(view).orEmpty() else emptyList()
        }.getOrDefault(emptyList()).ifEmpty {
            runCatching { if (resolver == null) view.holder.surface else resolver.resolve(view) }.getOrNull()
                ?.takeIf { it.isValid }?.let { listOf(VideoSurfaceResolver.Candidate(it, "bound-player")) }.orEmpty()
        }
        if (candidates.isEmpty()) { finish(false); return }
        val errors = ArrayList<String>()
        val surfaces = candidates.map { it.surface }
        fun snapshot(producer: Surface, frameReader: VideoSurfaceResolver.LiveFrameReader) {
            // One snapshot in flight across live tiles. Do not queue an old room
            // behind a read already running when the user swipes to another room.
            if (liveWorkerBusy) {
                retry.after = SystemClock.uptimeMillis() + 8L
                done(Result(null, false, stale = true))
                return
            }
            liveWorkerBusy = true
            val started = SystemClock.uptimeMillis()
            liveWorker.execute {
                val frame = frameReader.readFrame()
                val copied = frame != null && runCatching {
                    Canvas(scratch).drawBitmap(frame, null, Rect(0, 0, scratch.width, scratch.height), null)
                }.isSuccess
                handler.post {
                    liveWorkerBusy = false
                    if (!valid() || !stillBound(view, producer) || !frameReader.isBound()) {
                        done(Result(null, false, stale = true))
                    } else if (copied) {
                        if (retry.snapshotProducers != surfaces || retry.lastEngine != frameReader.engine)
                            report("live snapshot route active engine=${frameReader.engine}")
                        retry.snapshotProducers = surfaces
                        retry.lastEngine = frameReader.engine
                        // Bound snapshot starts, rather than waiting a full interval
                        // after a slow read has already consumed the frame budget.
                        val interval = if (frameReader.engine == "X.0CTX") 33L else 66L
                        finish(true, producer, frameReader, started + interval)
                    } else {
                        retry.snapshotProducers = null // Probe PixelCopy again after the backoff.
                        if (retry.failures == 0 || retry.failures == 2 || retry.failures % 30 == 0)
                            report("live player frame unavailable errors=$errors ${resolver?.describeLive(view).orEmpty()}")
                        finish(false)
                    }
                }
            }
        }
        if (live && retry.snapshotProducers == surfaces) {
            val frameReader = resolver?.liveFrameReader(view)
            if (frameReader != null) {
                snapshot(surfaces.first(), frameReader)
                return
            }
            retry.snapshotProducers = null
        }
        fun copy(index: Int) {
            try {
                val candidate = candidates[index]
                PixelCopy.request(candidate.surface, scratch, { code ->
                    if (!valid() || !stillBound(view, candidate.surface)) {
                        done(Result(null, false, stale = true)); return@request
                    }
                    if (code == PixelCopy.SUCCESS) {
                        retry.snapshotProducers = null
                        finish(true, candidate.surface)
                    } else {
                        errors.add("${candidate.label}:$code")
                        if (index + 1 < candidates.size) copy(index + 1) else {
                            val frameReader = if (live && errors.all { it.endsWith(":${PixelCopy.ERROR_SOURCE_NO_DATA}") ||
                                    it.endsWith(":${PixelCopy.ERROR_TIMEOUT}") }) resolver?.liveFrameReader(view) else null
                            if (frameReader != null) snapshot(surfaces.first(), frameReader) else {
                                if (live && (retry.failures == 0 || retry.failures == 2 || retry.failures % 30 == 0))
                                    report("PixelCopy unavailable errors=$errors ${resolver?.describeLive(view).orEmpty()}")
                                finish(false)
                            }
                        }
                    }
                }, handler)
            } catch (failure: RuntimeException) {
                if (retry.failures == 0) report("producer copy failed: $failure")
                finish(false)
            }
        }
        copy(0)
    }
    companion object { const val LIVE = "com.bytedance.android.livesdkapi.view.SurfaceRenderView" }
}
