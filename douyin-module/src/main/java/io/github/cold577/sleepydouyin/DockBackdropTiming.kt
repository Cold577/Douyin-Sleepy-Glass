package io.github.cold577.sleepydouyin

internal const val DOCK_SWITCH_SETTLE_MS = 80L

internal class DockBackdropTiming {
    var held = false
        private set
    private var deferredUntilMillis = 0L

    fun updateHold(held: Boolean): Boolean {
        if (this.held == held) return false
        this.held = held
        if (held) deferredUntilMillis = 0L
        return true
    }

    fun deferAfterSwitch(nowMillis: Long): Boolean {
        if (held) return false
        deferredUntilMillis = nowMillis + DOCK_SWITCH_SETTLE_MS
        return true
    }

    fun remainingDelayMillis(nowMillis: Long): Long = (deferredUntilMillis - nowMillis).coerceAtLeast(0L)

    fun reset() {
        held = false
        deferredUntilMillis = 0L
    }
}
