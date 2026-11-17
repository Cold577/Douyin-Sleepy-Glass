package io.github.cold577.sleepydouyin

import android.view.MotionEvent

internal interface HostGlassAdapter {
    fun resume()
    fun pause()
    fun close()
    fun pulse(changed: Boolean = false) {}
    fun stopBurst() {}
    fun touch(event: MotionEvent) {}
}
