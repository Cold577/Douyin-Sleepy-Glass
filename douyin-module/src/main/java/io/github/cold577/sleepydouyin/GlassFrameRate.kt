package io.github.cold577.sleepydouyin

import android.os.Build
import android.view.SurfaceView
import android.view.TextureView
import android.os.Handler
import android.os.Looper
import android.view.Display
import android.view.View
import android.view.Window
import android.view.WindowManager
import org.json.JSONObject
import java.lang.reflect.Method

/** A request on this window only. The display policy retains the final decision. */
internal class GlassFrameRate(private val window: Window) {
    private val handler = Handler(Looper.getMainLooper())
    private val originalMode = window.attributes.preferredDisplayModeId
    private val originalRate = window.attributes.preferredRefreshRate
    private val originalViewRate = if (Build.VERSION.SDK_INT >= 35) window.decorView.requestedFrameRate else 0f
    private val originalMin = minField?.let { runCatching { it.getFloat(window.attributes) }.getOrNull() }
    private val originalMax = maxField?.let { runCatching { it.getFloat(window.attributes) }.getOrNull() }
    private var applied: Pair<Int, Float>? = null
    private var appliedRange = false
    private var watching = false

    /**
     * The host can rewrite its window attributes after resume, for example when a player
     * binds a new surface. Re-check once a second while the window has focus so the fixed
     * high-refresh request is not silently replaced by the host's 60Hz preference.
     */
    private val watchdog = object : Runnable {
        override fun run() {
            if (!watching) return
            if (window.decorView.hasWindowFocus()) runCatching { apply() }
            handler.postDelayed(this, REASSERT_MS)
        }
    }

    fun apply() {
        val display = window.decorView.display ?: return
        val mode = highestMode(display) ?: return
        val target = mode.refreshRate.coerceAtMost(MAX_HZ)
        val params = window.attributes
        // A 60..120 range lets the platform choose the lower bound and stay at 60Hz.
        // Pin both ends to the target so the request actually asks for the high-refresh mode.
        val range = if (minField != null && maxField != null) runCatching {
            minField.setFloat(params, target)
            maxField.setFloat(params, target)
            true
        }.getOrDefault(false) else false
        if (!range && originalMin != null && originalMax != null) runCatching {
            minField!!.setFloat(params, originalMin!!); maxField!!.setFloat(params, originalMax!!)
        }
        val request = (if (range) 0 else mode.modeId) to target
        val rangeCurrent = !range ||
            runCatching { minField?.getFloat(params) == target && maxField?.getFloat(params) == target }
                .getOrDefault(false)
        if (applied == request && params.preferredDisplayModeId == request.first &&
            params.preferredRefreshRate == request.second && appliedRange == range && rangeCurrent) {
            requestView(window.decorView, target)
            start()
            return
        }
        applied = request; appliedRange = range
        params.preferredDisplayModeId = request.first
        params.preferredRefreshRate = request.second
        window.attributes = params
        requestView(window.decorView, target)
        start()
    }

    fun restore() {
        stop()
        val request = applied ?: return
        val params = window.attributes
        if (params.preferredDisplayModeId == request.first && params.preferredRefreshRate == request.second) {
            params.preferredDisplayModeId = originalMode
            params.preferredRefreshRate = originalRate
            window.attributes = params
        }
        if (appliedRange) runCatching {
            if (minField?.getFloat(params) == request.second) minField.setFloat(params, originalMin!!)
            if (maxField?.getFloat(params) == request.second) maxField.setFloat(params, originalMax!!)
            window.attributes = params
        }
        if (Build.VERSION.SDK_INT >= 35 && window.decorView.requestedFrameRate == request.second)
            window.decorView.setRequestedFrameRate(originalViewRate)
        applied = null; appliedRange = false
    }

    private fun start() {
        if (watching) return
        watching = true
        handler.postDelayed(watchdog, REASSERT_MS)
    }

    private fun stop() {
        watching = false
        handler.removeCallbacks(watchdog)
    }

    private fun highestMode(display: Display): Display.Mode? {
        val current = display.mode
        return display.supportedModes.filter {
            it.physicalWidth == current.physicalWidth && it.physicalHeight == current.physicalHeight &&
                it.refreshRate >= MIN_HZ - .01f && it.refreshRate <= MAX_HZ + .01f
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

        fun requestView(view: View, rate: Float = MAX_HZ) {
            if (Build.VERSION.SDK_INT >= 35 && view.requestedFrameRate != rate) view.setRequestedFrameRate(rate)
        }

        /** Intercept host per-view rate votes so a new player surface cannot reset to 60Hz. */
        fun hookViewRateVotes(hook: (Method) -> Unit) {
            for (method in View::class.java.declaredMethods.filter {
                it.parameterCount == 1 && it.parameterTypes[0] == Float::class.javaPrimitiveType &&
                    it.name == "setRequestedFrameRate"
            }) runCatching {
                hook(method)
            }
            for (method in SurfaceView::class.java.declaredMethods.filter {
                it.parameterCount == 2 && it.parameterTypes[0] == Float::class.javaPrimitiveType &&
                    it.parameterTypes[1] == Int::class.javaPrimitiveType && it.name == "setFrameRate"
            }) runCatching {
                hook(method)
            }
            for (method in TextureView::class.java.declaredMethods.filter {
                it.parameterCount == 2 && it.parameterTypes[0] == Float::class.javaPrimitiveType &&
                    it.parameterTypes[1] == Int::class.javaPrimitiveType && it.name == "setFrameRate"
            }) runCatching {
                hook(method)
            }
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
                .put("viewRequestedHz", if (Build.VERSION.SDK_INT >= 35) window.decorView.requestedFrameRate else 0f)
        }
    }
}
