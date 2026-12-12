package io.github.cold577.sleepydouyin

import android.view.MotionEvent
import android.view.View

internal interface HostGlassAdapter {
    fun resume()
    fun pause()
    fun onWindowFocus(focused: Boolean) { if (focused) resume() else pause() }
    fun close()
    fun setChatVisible(visible: Boolean) {}
    fun pulse(changed: Boolean = false) {}
    fun stopBurst() {}
    fun settleDockSwitch() {}
    fun touch(event: MotionEvent): Boolean = false
    fun consumeActionClick(view: View): Boolean = false
}
