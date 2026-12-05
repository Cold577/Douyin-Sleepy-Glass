package io.github.cold577.sleepydouyin

import android.view.Window
import android.view.View
import android.view.WindowManager

/** A request on this window only. The display policy retains the final decision. */
internal class GlassFrameRate(private val window: Window) {
    private val originalMode = window.attributes.preferredDisplayModeId
    private val originalRate = window.attributes.preferredRefreshRate
    private val originalViewRate = if (android.os.Build.VERSION.SDK_INT >= 35) window.decorView.requestedFrameRate else 0f
    private val originalMin = minField?.let { runCatching { it.getFloat(window.attributes) }.getOrNull() }
    private val originalMax = maxField?.let { runCatching { it.getFloat(window.attributes) }.getOrNull() }
    private var applied: Pair<Int, Float>? = null
    private var appliedRange = false

    fun apply() {
        val display = window.decorView.display ?: return
        val current = display.mode
        val mode = display.supportedModes.filter {
            it.physicalWidth == current.physicalWidth && it.physicalHeight == current.physicalHeight &&
                it.refreshRate >= MIN_HZ - .01f && it.refreshRate <= MAX_HZ + .01f
        }.maxByOrNull { it.refreshRate } ?: return
        val params = window.attributes
        // AOSP ignores min/max votes when preferredDisplayModeId is nonzero.
        // These optional fields are hidden on some releases/OEMs. If unavailable,
        // request the best supported in-range mode using public window attributes.
        val rangeWasCurrent = !appliedRange || (runCatching { minField?.getFloat(params) == MIN_HZ &&
            maxField?.getFloat(params) == applied?.second }.getOrDefault(false))
        val range = if (originalMin != null && originalMax != null) runCatching {
            minField!!.setFloat(params, MIN_HZ)
            maxField!!.setFloat(params, mode.refreshRate.coerceAtMost(MAX_HZ))
            true
        }.getOrDefault(false) else false
        if (!range && originalMin != null && originalMax != null) runCatching {
            minField!!.setFloat(params, originalMin!!); maxField!!.setFloat(params, originalMax!!)
        }
        val request = (if (range) 0 else mode.modeId) to mode.refreshRate.coerceAtMost(MAX_HZ)
        if (applied == request && params.preferredDisplayModeId == request.first &&
            params.preferredRefreshRate == request.second && appliedRange == range && rangeWasCurrent) {
            requestView(window.decorView, request.second)
            return
        }
        applied = request; appliedRange = range
        params.preferredDisplayModeId = request.first
        params.preferredRefreshRate = request.second
        window.attributes = params
        requestView(window.decorView, request.second)
    }

    fun restore() {
        val request = applied ?: return
        val params = window.attributes
        if (params.preferredDisplayModeId == request.first && params.preferredRefreshRate == request.second) {
            params.preferredDisplayModeId = originalMode
            params.preferredRefreshRate = originalRate
            window.attributes = params
        }
        if (appliedRange) runCatching {
            if (minField?.getFloat(params) == MIN_HZ) minField.setFloat(params, originalMin!!)
            if (maxField?.getFloat(params) == request.second) maxField.setFloat(params, originalMax!!)
            window.attributes = params
        }
        if (android.os.Build.VERSION.SDK_INT >= 35 && window.decorView.requestedFrameRate == request.second)
            window.decorView.setRequestedFrameRate(originalViewRate)
        applied = null; appliedRange = false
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
         * Ceiling while the finger is on the Dock. The lens follows the pointer at the display
         * rate, so a 60Hz capture made the glass arrive one or two frames behind the moving
         * platter on a 90/120Hz panel. Reads are the expensive part, so this only lifts while
         * a gesture is held and drops back the moment it ends.
         */
        const val CAPTURE_GESTURE_MAX_HZ = 120f
        private val minField = runCatching { WindowManager.LayoutParams::class.java.getField("preferredMinDisplayRefreshRate") }.getOrNull()
        private val maxField = runCatching { WindowManager.LayoutParams::class.java.getField("preferredMaxDisplayRefreshRate") }.getOrNull()

        fun requestView(view: View, rate: Float = MAX_HZ) {
            if (android.os.Build.VERSION.SDK_INT >= 35) view.setRequestedFrameRate(rate)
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
    }
}
