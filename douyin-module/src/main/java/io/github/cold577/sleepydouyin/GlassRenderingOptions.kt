package io.github.cold577.sleepydouyin

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.luminance

internal enum class GlassColorMode(val key: String) {
    Auto("auto"), Light("light"), Dark("dark"), Custom("custom");

    companion object {
        fun from(key: String): GlassColorMode = when (key) {
            "light" -> Light
            "dark" -> Dark
            "custom" -> Custom
            else -> Auto
        }
    }
}

internal data class GlassColorChoice(val mode: GlassColorMode, val customColor: Color) {
    val adaptive: Boolean get() = mode == GlassColorMode.Auto

    inline fun isDark(automatic: () -> Boolean): Boolean = when (mode) {
        GlassColorMode.Auto -> automatic()
        GlassColorMode.Light -> false
        GlassColorMode.Dark -> true
        GlassColorMode.Custom -> customColor.luminance() < .24f
    }

    fun fixedTint(opacity: Float): Color? = when (mode) {
        GlassColorMode.Auto -> null
        GlassColorMode.Light -> Color(0xFFF8F8F8).copy(alpha = opacity)
        GlassColorMode.Dark -> Color.Black.copy(alpha = opacity)
        GlassColorMode.Custom -> customColor.copy(alpha = opacity)
    }

    val backdropTint: Color?
        get() = when (mode) {
            GlassColorMode.Auto -> null
            GlassColorMode.Light -> fixedTint(.16f)
            GlassColorMode.Dark -> fixedTint(.68f)
            GlassColorMode.Custom -> fixedTint(.40f - .24f * customColor.luminance())
        }

    companion object {
        private val defaultTint = requireNotNull(LayoutOptions.rgbColor(LayoutOptions.defaults.getValue(LayoutOptions.GLASS_TINT_COLOR)))

        fun from(options: Map<String, String>): GlassColorChoice {
            val mode = GlassColorMode.from(LayoutOptions.value(options, "material_mode"))
            val tint = if (mode == GlassColorMode.Custom) {
                LayoutOptions.rgbColor(LayoutOptions.value(options, LayoutOptions.GLASS_TINT_COLOR)) ?: defaultTint
            } else defaultTint
            return GlassColorChoice(mode, tint)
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
