package io.github.cold577.sleepydouyin

import android.view.Window
import kotlin.math.abs

/** A request on this window only. The display policy retains the final decision. */
internal class GlassFrameRate(private val window: Window) {
    private val originalMode = window.attributes.preferredDisplayModeId
    private val originalRate = window.attributes.preferredRefreshRate
    private var requestedMode: Int? = null

    fun apply() {
        val display = window.decorView.display ?: return
        val current = display.mode
        val mode = display.supportedModes.firstOrNull {
            it.physicalWidth == current.physicalWidth && it.physicalHeight == current.physicalHeight &&
                abs(it.refreshRate - 90f) < .5f
        } ?: return
        val params = window.attributes
        if (params.preferredDisplayModeId == mode.modeId && params.preferredRefreshRate == 90f) return
        requestedMode = mode.modeId
        params.preferredDisplayModeId = mode.modeId
        params.preferredRefreshRate = 90f
        window.attributes = params
    }

    fun restore() {
        val mode = requestedMode ?: return
        val params = window.attributes
        if (params.preferredDisplayModeId == mode && params.preferredRefreshRate == 90f) {
            params.preferredDisplayModeId = originalMode
            params.preferredRefreshRate = originalRate
            window.attributes = params
        }
        requestedMode = null
    }
}
