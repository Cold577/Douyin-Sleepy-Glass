package io.github.cold577.sleepydouyin

import org.json.JSONObject
import androidx.compose.runtime.staticCompositionLocalOf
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
        "top_width" to "0", "top_scale" to "100", "top_offset" to "0", "top_order" to "",
        "drawer_order" to "", "bottom_style" to "both", "bottom_height" to "60", "bottom_offset" to "0",
        "hidden_bottom" to "", "label_overrides" to "{}", "material_mode" to "auto",
        "material_blur" to "-1", "material_refraction" to "100", "dock_haptics" to "true",
        "publish_button" to "true", "selected_accent" to "false",
        "control_drop" to "false", "publish_as_profile" to "false", "dock_icon_revision" to "0",
        "shortcut_enabled" to "false", "shortcut_action" to "share",
    )
    fun value(options: Map<String, String>, key: String) = options[key] ?: defaults.getValue(key)
    fun number(options: Map<String, String>, key: String, min: Int, max: Int) =
        (value(options, key).toIntOrNull() ?: defaults.getValue(key).toInt()).coerceIn(min, max)
    fun ordered(options: Map<String, String>, key: String) = value(options, key).split('|').filter { it.isNotBlank() }.distinct()
    fun renamed(options: Map<String, String>, label: String): String = runCatching {
        JSONObject(value(options, "label_overrides")).optString(label).trim().take(8).ifBlank { label }
    }.getOrDefault(label)
}

internal val ModuleSettings.Appearance.topMode get() = if (hideChannels) "hidden" else
    LayoutOptions.value(options, "top_mode").takeIf { it in setOf("expanded", "collapsed", "hidden") } ?: "collapsed"
internal fun ModuleSettings.Appearance.option(key: String) = LayoutOptions.value(options, key)
internal fun ModuleSettings.Appearance.number(key: String, min: Int, max: Int) = LayoutOptions.number(options, key, min, max)
internal fun ModuleSettings.Appearance.flag(key: String) = option(key) == "true"
