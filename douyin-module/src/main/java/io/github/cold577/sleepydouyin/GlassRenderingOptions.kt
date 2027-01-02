package io.github.cold577.sleepydouyin

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.luminance
import androidx.compose.material3.ColorScheme
import io.github.neoruaa.glasmio.core.GlassColors

internal enum class GlassColorMode(val key: String) {
    /** Most transparent glass: no tint, no sampled color, no light/dark inversion. */
    Clear("clear"), Auto("auto"), Light("light"), Dark("dark"), Custom("custom");

    companion object {
        fun from(key: String): GlassColorMode = when (key) {
            "clear" -> Clear
            "light" -> Light
            "dark" -> Dark
            "custom" -> Custom
            else -> Auto
        }
    }
}

internal data class GlassColorChoice(val mode: GlassColorMode, val customColor: Color) {
    val adaptive: Boolean get() = mode == GlassColorMode.Auto
    val clearGlass: Boolean get() = mode == GlassColorMode.Clear

    inline fun isDark(automatic: () -> Boolean): Boolean = when (mode) {
        // Clear glass has no tint recipe of its own; only the foreground follows the content.
        GlassColorMode.Clear -> automatic()
        GlassColorMode.Auto -> automatic()
        GlassColorMode.Light -> false
        GlassColorMode.Dark -> true
        GlassColorMode.Custom -> customColor.luminance() < .24f
    }

    fun fixedTint(opacity: Float): Color? = when (mode) {
        GlassColorMode.Clear -> null
        GlassColorMode.Auto -> null
        GlassColorMode.Light -> Color(0xFFF8F8F8).copy(alpha = opacity)
        GlassColorMode.Dark -> Color.Black.copy(alpha = opacity)
        GlassColorMode.Custom -> customColor.copy(alpha = opacity)
    }

    val backdropTint: Color?
        get() = when (mode) {
            GlassColorMode.Clear -> null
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

/** Raw-sRGB luminance window used by the adaptive glass, matching the host's linear 0.17..0.19 thresholds. */
internal val GlassAdaptiveLuminanceRange = 0.45f..0.47f

/** Cross-fades the two glass palettes so automatic tone changes never jump. */
internal fun lerpGlassColors(start: GlassColors, stop: GlassColors, fraction: Float): GlassColors {
    val t = fraction.coerceIn(0f, 1f)
    fun mix(a: Color, b: Color): Color = androidx.compose.ui.graphics.lerp(a, b, t)
    return GlassColors(
        isDark = t >= .5f,
        accent = mix(start.accent, stop.accent),
        content = mix(start.content, stop.content),
        secondaryContent = mix(start.secondaryContent, stop.secondaryContent),
        container = mix(start.container, stop.container),
        prominentContainer = mix(start.prominentContainer, stop.prominentContainer),
        subtleStroke = mix(start.subtleStroke, stop.subtleStroke),
        groupedBackground = mix(start.groupedBackground, stop.groupedBackground),
        elevatedBackground = mix(start.elevatedBackground, stop.elevatedBackground),
        separator = mix(start.separator, stop.separator),
        tertiaryContent = mix(start.tertiaryContent, stop.tertiaryContent),
        destructive = mix(start.destructive, stop.destructive),
    )
}

/** Cross-fades the two Material palettes so automatic tone changes never jump. */
internal fun lerpGlassColorScheme(start: ColorScheme, stop: ColorScheme, fraction: Float): ColorScheme {
    val t = fraction.coerceIn(0f, 1f)
    fun mix(a: Color, b: Color): Color = androidx.compose.ui.graphics.lerp(a, b, t)
    return start.copy(
        primary = mix(start.primary, stop.primary),
        onPrimary = mix(start.onPrimary, stop.onPrimary),
        primaryContainer = mix(start.primaryContainer, stop.primaryContainer),
        onPrimaryContainer = mix(start.onPrimaryContainer, stop.onPrimaryContainer),
        secondaryContainer = mix(start.secondaryContainer, stop.secondaryContainer),
        onSecondaryContainer = mix(start.onSecondaryContainer, stop.onSecondaryContainer),
        background = mix(start.background, stop.background),
        onBackground = mix(start.onBackground, stop.onBackground),
        surface = mix(start.surface, stop.surface),
        onSurface = mix(start.onSurface, stop.onSurface),
        onSurfaceVariant = mix(start.onSurfaceVariant, stop.onSurfaceVariant),
        error = mix(start.error, stop.error),
        outlineVariant = mix(start.outlineVariant, stop.outlineVariant),
    )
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
