package io.github.cold577.sleepydouyin

import org.json.JSONObject
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle

internal val LocalGlassOptions = staticCompositionLocalOf<Map<String, String>> { emptyMap() }
internal fun LiquidGlassStyle.configured(options: Map<String, String>): LiquidGlassStyle {
    val radius = LayoutOptions.number(options, "material_blur", -1, 30)
    val strength = LayoutOptions.number(options, "material_refraction", 50, 150) / 100.0
    return copy(blur = if (radius < 0) blur else radius.toDouble(), refraction = refraction * strength)
}

/** Shared, bounded settings contract for the app and the scoped host. */
internal object LayoutOptions {
    val defaults = linkedMapOf(
        "top_mode" to "collapsed", "top_count" to "2", "top_menu" to "true", "top_search" to "true",
        "top_width" to "0", "top_scale" to "100", "top_offset" to "0", "top_order" to "", "top_drawer" to "true",
        "drawer_order" to "", "bottom_style" to "both", "bottom_height" to "60", "bottom_offset" to "0",
        "hidden_bottom" to "", "label_overrides" to "{}", "material_mode" to "auto",
        "material_blur" to "-1", "material_refraction" to "100", "dock_haptics" to "true",
        "render_swipe_saver" to "false", "render_translucent_only" to "false",
        "publish_button" to "true", "selected_accent" to "false", "accent_color" to "FE2C55",
        "control_drop" to "false", "publish_as_profile" to "false", "dock_icon_revision" to "0",
        "shortcut_enabled" to "false", "shortcut_action" to "share",
        "hide_feed_suggestions" to "true",
        "hide_feed_collections" to "false", "feed_layout_diagnostics" to "false",
        "hide_avatar_daily" to "false", "hide_feed_listen" to "false",
    )
    val numericRanges = mapOf("top_count" to 1..4, "top_width" to -20..20,
        "top_scale" to 85..110, "top_offset" to -15..15, "bottom_height" to 45..76,
        "bottom_offset" to -15..45, "material_blur" to -1..30, "material_refraction" to 50..150)
    fun normalized(key: String, raw: String): String = numericRanges[key]?.let { range ->
        (raw.toLongOrNull() ?: defaults.getValue(key).toLong()).coerceIn(range.first.toLong(), range.last.toLong()).toString()
    } ?: raw.take(4096)
    fun value(options: Map<String, String>, key: String) = options[key] ?: defaults.getValue(key)
    fun number(options: Map<String, String>, key: String, min: Int, max: Int) =
        (value(options, key).toIntOrNull() ?: defaults.getValue(key).toInt()).coerceIn(min, max)
    fun ordered(options: Map<String, String>, key: String) = value(options, key).split('|').filter { it.isNotBlank() }.distinct()
    fun accentHex(value: String): String? = value.trim().removePrefix("#").uppercase(java.util.Locale.ROOT)
        .takeIf { it.length == 6 && it.all { c -> c in '0'..'9' || c in 'A'..'F' } }
    fun accent(options: Map<String, String>): Color {
        val hex = accentHex(value(options, "accent_color")) ?: defaults.getValue("accent_color")
        return Color(android.graphics.Color.parseColor("#$hex"))
    }
    fun renamed(options: Map<String, String>, label: String): String = runCatching {
        JSONObject(value(options, "label_overrides")).optString(label).trim().take(8).ifBlank { label }
    }.getOrDefault(label)
}

internal val ModuleSettings.Appearance.topMode get() = if (hideChannels) "hidden" else
    LayoutOptions.value(options, "top_mode").takeIf { it in setOf("expanded", "collapsed", "hidden") } ?: "collapsed"
internal fun ModuleSettings.Appearance.option(key: String) = LayoutOptions.value(options, key)
internal fun ModuleSettings.Appearance.number(key: String, min: Int, max: Int) = LayoutOptions.number(options, key, min, max)
internal fun ModuleSettings.Appearance.flag(key: String) = option(key) == "true"
