package io.github.cold577.sleepydouyin

internal enum class GlassColorMode(val key: String, val fixedDark: Boolean?) {
    Auto("auto", null), Light("light", false), Dark("dark", true);

    val adaptive: Boolean get() = fixedDark == null

    inline fun isDark(automatic: () -> Boolean): Boolean = fixedDark ?: automatic()

    companion object {
        fun from(key: String): GlassColorMode = when (key) {
            "light" -> Light
            "dark" -> Dark
            else -> Auto
        }
    }
}

internal enum class GlassUpdateRate(val key: String, private val fixedHz: Float?) {
    Display("display", null), Hz60("60", 60f), Hz90("90", 90f), Hz120("120", 120f);

    fun targetHz(displayHz: Float?): Float = fixedHz ?: displayHz?.takeIf { it.isFinite() && it >= 1f } ?: 60f

    companion object {
        fun from(key: String): GlassUpdateRate = when (key) {
            "60" -> Hz60
            "90" -> Hz90
            "120" -> Hz120
            else -> Display
        }
    }
}

internal class BackdropCadence {
    private var rate = 0f
    private var periodNanos = 0L
    private var nextDueNanos = 0L

    fun shouldCapture(frameTimeNanos: Long, targetHz: Float): Boolean {
        if (rate != targetHz || nextDueNanos == 0L) {
            rate = targetHz
            periodNanos = (1_000_000_000.0 / targetHz).toLong().coerceAtLeast(1L)
            nextDueNanos = frameTimeNanos + periodNanos
            return true
        }
        val elapsed = frameTimeNanos + 500_000L - nextDueNanos
        if (elapsed < 0L) return false
        nextDueNanos += (elapsed / periodNanos + 1L) * periodNanos
        return true
    }

    fun reset() { nextDueNanos = 0L }
}
