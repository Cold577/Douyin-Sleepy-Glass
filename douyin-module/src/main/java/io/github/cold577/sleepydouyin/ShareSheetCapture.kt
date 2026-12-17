package io.github.cold577.sleepydouyin

import android.app.Activity
import android.app.Dialog
import android.content.ContextWrapper
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Rect
import android.graphics.RectF
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.PixelCopy
import android.view.SurfaceView
import android.view.Surface
import android.view.View
import android.view.ViewGroup
import android.view.ViewTreeObserver
import android.view.Window
import android.view.WindowManager
import kotlin.math.roundToInt

internal fun shareSampleDelay(elapsed: Long, failures: Int): Long =
    if (failures == 0) (42L - elapsed).coerceAtLeast(0L) else (84L shl (failures - 1).coerceIn(0, 3)).coerceAtMost(500L)

internal class ShareSheetCapture(
    private val dialog: Dialog,
    private val sheet: View,
    private val fallbackActivity: Activity?,
    private val resolver: VideoSurfaceResolver?,
    private val ownsSheet: () -> Boolean,
    private val onFrame: (Bitmap) -> Int,
) : Runnable, ViewTreeObserver.OnWindowFocusChangeListener {
    private val handler = Handler(Looper.getMainLooper())
    private val sheetScreen = IntArray(2)
    private val rootScreen = IntArray(2)
    private val rootWindow = IntArray(2)
    private val destination = RectF()
    private val paint = Paint(Paint.FILTER_BITMAP_FLAG)
    private var closed = false
    private var inFlight = false
    private var generation = 0
    private var failures = 0
    private var windowFrame: Bitmap? = null
    private var videoFrame: Bitmap? = null
    private var lastFrame: Bitmap? = null
    private var video: SurfaceView? = null
    private var nextDiscovery = 0L
    private var retryVideoAt = 0L
    private var firstFrameReported = false
    private var fallbackReported = false
    private var currentEffect = 0

    fun start() {
        sheet.viewTreeObserver.addOnWindowFocusChangeListener(this)
        schedule(0L)
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        generation++
        handler.removeCallbacks(this)
        if (hasFocus) {
            failures = 0
            nextDiscovery = 0L
            retryVideoAt = 0L
            schedule(0L)
        }
    }

    fun close() {
        if (closed) return
        closed = true
        handler.removeCallbacks(this)
        if (sheet.viewTreeObserver.isAlive) sheet.viewTreeObserver.removeOnWindowFocusChangeListener(this)
        lastFrame = null
        video = null
        if (!inFlight) releaseScratch()
    }

    private fun canSample(): Boolean = !closed && dialog.isShowing && sheet.isAttachedToWindow &&
        sheet.isShown && sheet.hasWindowFocus() && ownsSheet()

    private fun schedule(delay: Long) {
        if (canSample() && !inFlight && !handler.hasCallbacks(this)) handler.postDelayed(this, delay)
    }

    override fun run() {
        if (!canSample() || inFlight) return
        val started = SystemClock.uptimeMillis()
        val window = hostWindow() ?: return finish(started, false)
        val root = window.peekDecorView() ?: return finish(started, false)
        if (!root.isAttachedToWindow || !root.isShown || root.display?.displayId != sheet.display?.displayId) {
            return finish(started, false)
        }
        sheet.getLocationOnScreen(sheetScreen)
        root.getLocationOnScreen(rootScreen)
        root.getLocationInWindow(rootWindow)
        val screenBand = Rect(sheetScreen[0], sheetScreen[1], sheetScreen[0] + sheet.width, sheetScreen[1] + sheet.height)
        val source = Rect(screenBand).apply { offset(rootWindow[0] - rootScreen[0], rootWindow[1] - rootScreen[1]) }
        val available = Rect(rootWindow[0], rootWindow[1], rootWindow[0] + root.width, rootWindow[1] + root.height)
        if (source.isEmpty || !available.contains(source)) return finish(started, false)
        val scratch = fittedBitmap(windowFrame, source.width(), source.height())
        windowFrame = scratch
        val epoch = generation
        inFlight = true
        try {
            PixelCopy.request(window, source, scratch, { status ->
                if (!valid(epoch, screenBand)) return@request finish(started, false)
                val hasWindow = status == PixelCopy.SUCCESS && hasWindowPixels(scratch)
                if (!hasWindow) scratch.eraseColor(Color.TRANSPARENT)
                runCatching { copyVisibleVideo(root, screenBand, scratch, started, epoch, hasWindow) }
                    .onFailure { finish(started, false) }
            }, handler)
        } catch (_: RuntimeException) {
            finish(started, false)
        }
    }

    private fun copyVisibleVideo(root: View, band: Rect, scratch: Bitmap, started: Long, epoch: Int, hasWindow: Boolean) {
        fun publishWithoutVideo() {
            if (hasWindow) publish(scratch, started, false) else finish(started, false)
        }
        if (started < retryVideoAt) return publishWithoutVideo()
        if (started >= nextDiscovery) {
            video = findVisibleVideo(root, band)
            nextDiscovery = started + 640L
        }
        val view = video?.takeIf { it.isAttachedToWindow && it.isShown } ?: return publishWithoutVideo()
        val bounds = ScreenGeometry.bounds(view) ?: return publishWithoutVideo()
        if (!Rect.intersects(bounds, band)) return publishWithoutVideo()
        val producer = boundSurface(view)
        if (producer?.isValid != true) return publishWithoutVideo()
        val pixels = fittedBitmap(videoFrame, bounds.width(), bounds.height())
        videoFrame = pixels
        try {
            PixelCopy.request(producer, pixels, { status ->
                if (!valid(epoch, band)) return@request finish(started, false)
                val mediaReady = status == PixelCopy.SUCCESS && view.isAttachedToWindow && view.isShown &&
                    ScreenGeometry.bounds(view) == bounds && boundSurface(view) === producer
                if (mediaReady) {
                    val scaleX = scratch.width.toFloat() / band.width()
                    val scaleY = scratch.height.toFloat() / band.height()
                    destination.set((bounds.left - band.left) * scaleX, (bounds.top - band.top) * scaleY,
                        (bounds.right - band.left) * scaleX, (bounds.bottom - band.top) * scaleY)
                    val drawn = runCatching { Canvas(scratch).drawBitmap(pixels, null, destination, paint) }.isSuccess
                    if (drawn) return@request publish(scratch, started, true)
                }
                retryVideoAt = SystemClock.uptimeMillis() + 350L
                publishWithoutVideo()
            }, handler)
        } catch (_: RuntimeException) {
            retryVideoAt = SystemClock.uptimeMillis() + 350L
            publishWithoutVideo()
        }
    }

    private fun valid(epoch: Int, band: Rect): Boolean {
        if (epoch != generation || !canSample() || sheet.width != band.width() || sheet.height != band.height()) return false
        sheet.getLocationOnScreen(sheetScreen)
        return sheetScreen[0] == band.left && sheetScreen[1] == band.top
    }

    private fun publish(scratch: Bitmap, started: Long, fromVideo: Boolean) {
        val succeeded = runCatching {
            if (lastFrame?.sameAs(scratch) != true) {
                scratch.copy(Bitmap.Config.ARGB_8888, false)?.let { bitmap ->
                    currentEffect = onFrame(bitmap)
                    lastFrame = bitmap
                }
            }
            if (!firstFrameReported) {
                firstFrameReported = true
                HostTrace.recordWindow(sheet.rootView, TraceKind.SHARE_FRAME, dialog.javaClass.name, if (fromVideo) 2 else 1, currentEffect)
            }
        }.isSuccess
        finish(started, succeeded)
    }

    private fun boundSurface(view: SurfaceView): Surface? = runCatching {
        if (resolver != null) resolver.resolve(view) else view.holder.surface
    }.getOrNull()

    private fun hasWindowPixels(bitmap: Bitmap): Boolean {
        val column = bitmap.width / 2
        return Color.alpha(bitmap.getPixel(column, bitmap.height / 2)) != 0 ||
            Color.alpha(bitmap.getPixel(column, bitmap.height / 8)) != 0 ||
            Color.alpha(bitmap.getPixel(column, bitmap.height - 1)) != 0
    }

    private fun finish(started: Long, success: Boolean) {
        inFlight = false
        if (closed) return releaseScratch()
        failures = if (success) 0 else (failures + 1).coerceAtMost(5)
        if (failures >= 4 && !fallbackReported && !firstFrameReported && canSample()) {
            fallbackReported = true
            HostTrace.recordWindow(sheet.rootView, TraceKind.SHARE_FRAME, dialog.javaClass.name, 0, 0)
        }
        schedule(shareSampleDelay(SystemClock.uptimeMillis() - started, failures))
    }

    private fun hostWindow(): Window? {
        val activity = dialog.ownerActivity ?: generateSequence(dialog.context) { context ->
            (context as? ContextWrapper)?.baseContext?.takeUnless { it === context }
        }.filterIsInstance<Activity>().firstOrNull() ?: fallbackActivity ?: return null
        if (activity.packageName != dialog.context.packageName || activity.isFinishing || activity.isDestroyed) return null
        return activity.window?.takeIf {
            it !== dialog.window && it.attributes.flags and WindowManager.LayoutParams.FLAG_SECURE == 0
        }
    }

    private fun releaseScratch() {
        windowFrame?.recycle()
        videoFrame?.recycle()
        windowFrame = null
        videoFrame = null
    }

    private fun fittedBitmap(old: Bitmap?, width: Int, height: Int): Bitmap {
        val scale = minOf(1f, 384f / maxOf(width, height))
        val targetWidth = (width * scale).roundToInt().coerceAtLeast(1)
        val targetHeight = (height * scale).roundToInt().coerceAtLeast(1)
        if (old?.width == targetWidth && old.height == targetHeight) return old
        old?.recycle()
        return Bitmap.createBitmap(targetWidth, targetHeight, Bitmap.Config.ARGB_8888)
    }

    private fun findVisibleVideo(root: View, band: Rect): SurfaceView? {
        val queue = ArrayDeque<View>().apply { add(root) }
        var best: SurfaceView? = null
        var bestArea = 0L
        repeat(520) {
            val view = queue.removeFirstOrNull() ?: return best
            if (!view.isShown || view.alpha < .10f) return@repeat
            if (view is SurfaceView && view.width >= root.width / 2) {
                val bounds = ScreenGeometry.bounds(view) ?: return@repeat
                if (!bounds.intersect(band)) return@repeat
                val area = bounds.width().toLong() * bounds.height()
                if (area > bestArea) {
                    best = view
                    bestArea = area
                }
            } else if (view is ViewGroup) {
                for (index in 0 until view.childCount) queue.addLast(view.getChildAt(index))
            }
        }
        return best
    }
}
