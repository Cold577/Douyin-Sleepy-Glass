package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.PixelCopy
import android.view.SurfaceView
import android.view.TextureView
import android.view.View
import android.view.Surface
import java.util.WeakHashMap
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
        val producer: Surface? = null)
    private data class Retry(var failures: Int = 0, var after: Long = 0)
    private val retries = WeakHashMap<View, Retry>()
    private val handler = Handler(Looper.getMainLooper())
    var requested = 0
        private set

    fun sourceChanged() { retries.clear() }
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

    fun read(view: View, slot: Slot, valid: () -> Boolean, done: (Result) -> Unit) {
        val retry = retries.getOrPut(view) { Retry() }
        if (SystemClock.uptimeMillis() < retry.after) { done(Result(null, true)); return }
        val scale = minOf(256f / view.width, 512f / view.height, 1f)
        val width = (view.width * scale).roundToInt().coerceAtLeast(2)
        val height = (view.height * scale).roundToInt().coerceAtLeast(2)
        var bitmap = slot.buffers[view]
        if (bitmap == null || bitmap.width != width || bitmap.height != height) {
            bitmap?.recycle()
            bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
            slot.buffers[view] = bitmap
        }
        val scratch = bitmap
        fun finish(success: Boolean, producer: Surface? = null) {
            if (success) { retry.failures = 0; retry.after = 0 } else {
                retry.failures++
                // First frames commonly arrive shortly after the view is attached.
                // Retry promptly, then bound idle/empty-producer polling to 2Hz.
                retry.after = SystemClock.uptimeMillis() + minOf(500L, 16L shl (retry.failures - 1).coerceAtMost(5))
            }
            done(Result(if (success) scratch else null, !success, producer = producer))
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
        fun copy(index: Int) {
            try {
                val candidate = candidates[index]
                PixelCopy.request(candidate.surface, scratch, { code ->
                    if (!valid() || !stillBound(view, candidate.surface)) {
                        done(Result(null, false, stale = true)); return@request
                    }
                    if (code == PixelCopy.SUCCESS) {
                        finish(true, candidate.surface)
                    } else {
                        errors.add("${candidate.label}:$code")
                        if (index + 1 < candidates.size) copy(index + 1) else {
                            if (retry.failures == 0 || retry.failures == 2 || retry.failures % 30 == 0)
                                report("PixelCopy unavailable source=${view.javaClass.name}@${System.identityHashCode(view)} errors=$errors")
                            finish(false)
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
