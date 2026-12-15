package io.github.cold577.sleepydouyin

import android.os.Build
import android.os.Handler
import android.os.Looper
import android.view.Display
import android.view.SurfaceView
import android.view.TextureView
import android.view.View
import android.view.Window
import android.view.WindowManager
import org.json.JSONObject
import java.lang.reflect.Field
import java.util.WeakHashMap

/** A request on this window only. The display policy retains the final decision. */
internal class GlassFrameRate(private val window: Window, private val onDetached: (() -> Unit)? = null) :
    View.OnAttachStateChangeListener {
    private val handler = Handler(Looper.getMainLooper())
    private val decor = window.decorView
    private val originalMode = window.attributes.preferredDisplayModeId
    private val originalRate = window.attributes.preferredRefreshRate
    private val restorePowerSavings = Build.VERSION.SDK_INT >= 35 && window.attributes.isFrameRatePowerSavingsBalanced
    private var restoreDecorRate = if (Build.VERSION.SDK_INT >= 35) decor.requestedFrameRate else 0f
    private val originalMin = readRate(minField, window.attributes)
    private val originalMax = readRate(maxField, window.attributes)
    private var rangeAvailable = originalMin != null && originalMax != null
    private data class Request(val modeId: Int, val rate: Float, val pinnedRange: Boolean)
    private data class ViewVote(val requested: Float, val applied: Float)
    private val overriddenVotes = WeakHashMap<View, ViewVote>()
    private var applied: Request? = null
    private var watching = false
    private var updating = false
    private val reapply = Runnable { runCatching { updateRequest() } }

    private val watchdog = object : Runnable {
        override fun run() {
            if (!watching) return
            reapply.run()
            if (watching) handler.postDelayed(this, REASSERT_MS)
        }
    }

    fun apply() {
        if (!watching) {
            watching = true
            decor.addOnAttachStateChangeListener(this)
            handler.postDelayed(watchdog, REASSERT_MS)
        }
        updateRequest()
    }

    fun reassert() {
        if (watching && !updating && !handler.hasCallbacks(reapply)) handler.postDelayed(reapply, 16L)
    }

    override fun onViewAttachedToWindow(view: View) = reassert()

    override fun onViewDetachedFromWindow(view: View) { onDetached?.invoke() }

    fun overrideViewVote(view: View, requested: Float): Float? {
        val target = applied?.rate ?: return null
        if (!watching || updating || view is SurfaceView || view is TextureView) return null
        if (view === decor) {
            restoreDecorRate = requested
            return target.takeUnless { it == requested }
        }
        val replacement = raisedUiVote(requested, target)
        if (replacement == null) overriddenVotes.remove(view)
        else overriddenVotes[view] = ViewVote(requested, replacement)
        return replacement
    }

    private fun updateRequest() {
        if (!watching || updating || decor.windowVisibility != View.VISIBLE) return
        @Suppress("DEPRECATION")
        val display = decor.display ?: window.windowManager.defaultDisplay
        val mode = highestMode(display) ?: return
        val target = mode.refreshRate
        val params = window.attributes
        val oldMin = readRate(minField, params)
        val oldMax = readRate(maxField, params)
        val supportsRange = rangeAvailable && oldMin != null && oldMax != null
        val rangeChanged = supportsRange && (oldMin != target || oldMax != target)
        val powerSavings = Build.VERSION.SDK_INT >= 35 && params.isFrameRatePowerSavingsBalanced
        val modeId = if (supportsRange) 0 else mode.modeId
        updating = true
        try {
            if (rangeChanged || powerSavings || params.preferredDisplayModeId != modeId || params.preferredRefreshRate != target) {
                val next = WindowManager.LayoutParams().apply { copyFrom(params) }
                val pinned = supportsRange && (!rangeChanged || runCatching {
                    minField!!.setFloat(next, target)
                    maxField!!.setFloat(next, target)
                }.isSuccess)
                if (rangeChanged && !pinned) {
                    rangeAvailable = false
                    next.copyFrom(params)
                }
                val request = Request(if (pinned) 0 else mode.modeId, target, pinned)
                next.preferredDisplayModeId = request.modeId
                next.preferredRefreshRate = target
                if (Build.VERSION.SDK_INT >= 35 && powerSavings) next.setFrameRatePowerSavingsBalanced(false)
                val powerChanged = Build.VERSION.SDK_INT >= 35 && powerSavings != next.isFrameRatePowerSavingsBalanced
                if (rangeChanged && pinned || powerChanged || params.preferredDisplayModeId != request.modeId ||
                    params.preferredRefreshRate != target) window.attributes = next
                applied = request
            } else {
                applied = Request(modeId, target, supportsRange)
            }
            requestView(decor, target)
        } finally {
            updating = false
        }
    }

    fun restore() {
        watching = false
        decor.removeOnAttachStateChangeListener(this)
        handler.removeCallbacks(watchdog)
        handler.removeCallbacks(reapply)
        val request = applied ?: return
        applied = null
        val params = window.attributes
        val restoreMode = params.preferredDisplayModeId == request.modeId && request.modeId != originalMode
        val restoreRate = params.preferredRefreshRate == request.rate && request.rate != originalRate
        val restoreMin = request.pinnedRange && readRate(minField, params) == request.rate && request.rate != originalMin
        val restoreMax = request.pinnedRange && readRate(maxField, params) == request.rate && request.rate != originalMax
        val restorePower = Build.VERSION.SDK_INT >= 35 && restorePowerSavings && !params.isFrameRatePowerSavingsBalanced
        if (restoreMode || restoreRate || restoreMin || restoreMax || restorePower) {
            val next = WindowManager.LayoutParams().apply { copyFrom(params) }
            if (restoreMode) next.preferredDisplayModeId = originalMode
            if (restoreRate) next.preferredRefreshRate = originalRate
            if (restoreMin) runCatching { minField!!.setFloat(next, originalMin!!) }
            if (restoreMax) runCatching { maxField!!.setFloat(next, originalMax!!) }
            if (Build.VERSION.SDK_INT >= 35 && restorePower) next.setFrameRatePowerSavingsBalanced(true)
            window.attributes = next
        }
        if (Build.VERSION.SDK_INT >= 35) {
            if (decor.requestedFrameRate == request.rate) requestView(decor, restoreDecorRate)
            for ((view, vote) in overriddenVotes) {
                if ((!view.isAttachedToWindow || view.rootView === decor) && view.requestedFrameRate == vote.applied) {
                    requestView(view, vote.requested)
                }
            }
        }
        overriddenVotes.clear()
    }

    private fun highestMode(display: Display): Display.Mode? {
        val current = display.mode
        return display.supportedModes.filter {
            it.physicalWidth == current.physicalWidth && it.physicalHeight == current.physicalHeight &&
                supportsUiRate(it.refreshRate)
        }.maxByOrNull { it.refreshRate }
    }

    companion object {
        const val MIN_HZ = 60f
        const val MAX_HZ = 120f
        const val COMMENT_MAX_HZ = 60f
        /**
         * Backdrop capture ceiling for the feed. Douyin's video and the page under the Dock
         * change at 30–60fps, so capturing every display tick bought no visible detail and
         * cost a Surface read plus a composition on each one; measured at ~114Hz that kept a
         * core busy and made the Dock stutter. The window still votes for the display rate.
         */
        const val CAPTURE_MAX_HZ = 60f
        /**
         * Kept for callers that still ask about gesture throttling; Dock gestures now
         * suppress sampling entirely and restore via explicit settle pulses.
         */
        const val CAPTURE_GESTURE_MAX_HZ = CAPTURE_MAX_HZ
        private const val REASSERT_MS = 1_000L
        private val minField = runCatching { WindowManager.LayoutParams::class.java.getField("preferredMinDisplayRefreshRate") }.getOrNull()
        private val maxField = runCatching { WindowManager.LayoutParams::class.java.getField("preferredMaxDisplayRefreshRate") }.getOrNull()

        private fun readRate(field: Field?, params: WindowManager.LayoutParams): Float? =
            field?.let { runCatching { it.getFloat(params) }.getOrNull() }

        internal fun supportsUiRate(rate: Float): Boolean = rate > 0f && rate <= MAX_HZ + .01f

        internal fun raisedUiVote(requested: Float, target: Float): Float? = target.takeIf {
            requested == View.REQUESTED_FRAME_RATE_CATEGORY_LOW ||
                requested == View.REQUESTED_FRAME_RATE_CATEGORY_NORMAL || requested > 0f && requested < target - .01f
        }

        fun requestView(view: View, rate: Float = MAX_HZ) {
            if (Build.VERSION.SDK_INT >= 35 && view.requestedFrameRate.toBits() != rate.toBits())
                view.setRequestedFrameRate(rate)
        }

        internal fun captureSamplingHz(refreshRate: Float?, gesture: Boolean = false): Float = (refreshRate
            ?.takeIf { it.isFinite() && it > 0f } ?: MIN_HZ)
            .coerceAtMost(if (gesture) CAPTURE_GESTURE_MAX_HZ else CAPTURE_MAX_HZ)

        fun captureSamplingHz(view: View, gesture: Boolean = false): Float =
            captureSamplingHz(view.display?.refreshRate, gesture)

        fun commentSamplingHz(view: View): Float = commentSamplingHz(view.display?.refreshRate)

        internal fun commentSamplingHz(refreshRate: Float?): Float = refreshRate
            ?.takeIf { it.isFinite() && it > 0f }
            ?.coerceAtMost(COMMENT_MAX_HZ) ?: MIN_HZ

        /** Runtime contract for the diagnostics page; no content or identifiers are recorded. */
        fun describe(window: Window): JSONObject {
            val display = window.decorView.display
            val params = window.attributes
            val current = display?.mode
            val supported = display?.supportedModes
            return JSONObject()
                .put("displayHz", display?.refreshRate ?: 0f)
                .put("displayModeId", current?.modeId ?: -1)
                .put("displayWidth", current?.physicalWidth ?: 0)
                .put("displayHeight", current?.physicalHeight ?: 0)
                .put("supportedMaxHz", supported?.maxOfOrNull { it.refreshRate } ?: 0f)
                .put("preferredModeId", params.preferredDisplayModeId)
                .put("preferredHz", params.preferredRefreshRate)
                .put("minHz", minField?.let { runCatching { it.getFloat(params) }.getOrNull() } ?: JSONObject.NULL)
                .put("maxHz", maxField?.let { runCatching { it.getFloat(params) }.getOrNull() } ?: JSONObject.NULL)
                .put("powerSavingsBalanced", if (Build.VERSION.SDK_INT >= 35) params.isFrameRatePowerSavingsBalanced else JSONObject.NULL)
                .put("viewRequestedHz", if (Build.VERSION.SDK_INT >= 35) window.decorView.requestedFrameRate else 0f)
        }
    }
}
