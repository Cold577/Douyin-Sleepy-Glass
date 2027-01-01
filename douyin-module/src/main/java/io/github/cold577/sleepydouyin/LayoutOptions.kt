package io.github.cold577.sleepydouyin

import org.json.JSONObject
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color
import android.content.Context
import androidx.compose.ui.graphics.Path
import io.github.neoruaa.glasmio.glass.render.BackdropEffectScope
import io.github.neoruaa.glasmio.ui.NavigationBarSurfaceHeight
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassCachedOutlineProfile
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassGlow
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassRim
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle
import com.lingion.sleepy.ui.component.liquidglass.androidBlurRadiusToSigma
import com.lingion.sleepy.ui.component.liquidglass.liquidGlass

internal val LocalGlassOptions = staticCompositionLocalOf<Map<String, String>> { emptyMap() }
internal fun LiquidGlassStyle.withEdgeDispersion(options: Map<String, String>): LiquidGlassStyle {
    if (dispersion <= 0.0) return this
    val percent = LayoutOptions.number(options, "material_dispersion", 0, 100)
    return when (percent) {
        0 -> copy(dispersion = 0.0, dispersionProfile = null)
        100 -> this
        else -> copy(dispersion = dispersion * percent / 100.0)
    }
}

internal fun LiquidGlassStyle.configured(options: Map<String, String>): LiquidGlassStyle {
    val radius = LayoutOptions.number(options, "material_blur", -1, 30)
    val strength = LayoutOptions.number(options, "material_refraction", 50, 150) / 100.0
    return when (LayoutOptions.value(options, "material_finish")) {
        "frosted" -> copy(
            blur = if (radius < 0) 9.0 else radius.toDouble(),
            haze = .60, hazeBlur = if (radius < 0) 17.0 else radius * 1.6,
            tint = tint.copy(alpha = tint.alpha.coerceIn(.20f, .48f)),
            saturation = .88, refraction = refraction * strength * .38,
            rim = rim * .55, rimWidth = rimWidth * 1.2, dispersion = 0.0, dispersionProfile = null,
        )
        "gaussian" -> copy(
            blur = if (radius < 0) 14.0 else radius.toDouble(), haze = 0.0, hazeBlur = 0.0,
            tint = tint.copy(alpha = tint.alpha.coerceIn(.12f, .44f)), saturation = 1.0, brightness = 1.0,
            refraction = 0.0, refractionShoulder = null, lateralRefractionGain = 0.0,
            edgeFrostWidth = 0.0, edgeFrostBlur = 0.0, frostBand = null, dispersion = 0.0,
            dispersionProfile = null, rim = rim * .36, rimAdded = 0.0, endShade = 0.0,
        )
        else -> copy(blur = if (radius < 0) blur else radius.toDouble(), refraction = refraction * strength)
            .withEdgeDispersion(options)
    }
}

/** Uniform Gaussian prefilter inside Sleepy's existing backdrop pipeline. */
internal fun BackdropEffectScope.renderModuleGlass(
    context: Context, style: LiquidGlassStyle, options: Map<String, String>, dark: Boolean,
    glow: LiquidGlassGlow = LiquidGlassGlow.None, outline: Path? = null,
    rim: LiquidGlassRim? = null, cachedOutlineProfile: LiquidGlassCachedOutlineProfile? = null,
    inputBlurPx: Float? = null,
) {
    val gaussian = LayoutOptions.value(options, "material_finish") == "gaussian"
    liquidGlass(context, style, dark = dark, glow = glow, outline = outline, rim = if (gaussian) null else rim,
        cachedOutlineProfile = cachedOutlineProfile,
        inputBlurPx = if (gaussian) androidBlurRadiusToSigma(style.blur.toFloat() * density) else inputBlurPx)
}

/** Shared, bounded settings contract for the app and the scoped host. */
internal object LayoutOptions {
    const val SIDEBAR_ICON_SCALE = "sidebar_icon_scale"
    const val DEFAULT_SIDEBAR_ICON_PERCENT = 70
    const val BOTTOM_ICON_SCALE = "bottom_icon_scale"
    const val DEFAULT_BOTTOM_ICON_PERCENT = 100
    const val BOTTOM_WIDTH = "bottom_width"
    const val MIN_BOTTOM_WIDTH_PERCENT = 85
    const val MAX_BOTTOM_WIDTH_PERCENT = 110
    const val DEFAULT_COMMENT_FINISH = "liquid"
    const val GLASS_UPDATE_RATE = "glass_update_rate"
    const val GLASS_TINT_COLOR = "glass_tint_color"
    const val ACCENT_COLOR = "accent_color"

    fun sidebarIconScaleToMigrate(savedValue: String?, alreadyMigrated: Boolean): String? = when {
        alreadyMigrated -> null
        savedValue == null || savedValue == "100" -> DEFAULT_SIDEBAR_ICON_PERCENT.toString()
        else -> savedValue
    }

    val defaults = linkedMapOf(
        "top_mode" to "collapsed", "top_count" to "2", "top_menu" to "true", "top_search" to "true",
        "top_width" to "0", "top_scale" to "100", "top_offset" to "0", "top_order" to "", "top_drawer" to "true",
        "drawer_order" to "", "bottom_style" to "both",
        "bottom_height" to NavigationBarSurfaceHeight.value.toInt().toString(), "bottom_offset" to "0",
        BOTTOM_WIDTH to "100",
        BOTTOM_ICON_SCALE to DEFAULT_BOTTOM_ICON_PERCENT.toString(),
        "hidden_bottom" to "", "label_overrides" to "{}", "material_mode" to "auto",
        GLASS_TINT_COLOR to "8B96A3",
        "material_finish" to "liquid", "material_blur" to "-1", "material_refraction" to "100",
        "material_dispersion" to "50", "material_diffusion" to "50", "dock_haptics" to "true",
        "render_swipe_saver" to "false", "render_translucent_only" to "false",
        GLASS_UPDATE_RATE to GlassUpdateRate.Display.key,
        "publish_button" to "true", "selected_accent" to "false", ACCENT_COLOR to "",
        "control_drop" to "false", "publish_as_profile" to "false", "dock_icon_revision" to "0",
        "shortcut_enabled" to "false", "shortcut_action" to "share",
        "sidebar_glass" to "true", "sidebar_avatar" to "true", "sidebar_like" to "true",
        "sidebar_comment" to "true", "sidebar_collect" to "true", "sidebar_share" to "true",
        "sidebar_music" to "true", "follow_translucent" to "true", "comment_background" to "true",
        SIDEBAR_ICON_SCALE to DEFAULT_SIDEBAR_ICON_PERCENT.toString(),
        "caption_dim" to "0",
        "comment_finish" to DEFAULT_COMMENT_FINISH, "comment_opacity" to "30", "comment_blur" to "9",
        "share_sheet_appearance" to "true",
        "hide_sidebar_avatar" to "false", "hide_sidebar_follow" to "false",
        "hide_sidebar_like" to "false", "hide_sidebar_comment" to "false",
        "hide_sidebar_collect" to "false", "hide_sidebar_share" to "false",
        "hide_sidebar_music" to "true", "double_tap_like_confirmation" to "false",
        "fullscreen_double_tap_action" to "like",
        "hide_feed_suggestions" to "true",
        "hide_feed_collections" to "false", "feed_layout_diagnostics" to "false",
        "hide_avatar_daily" to "false", "hide_feed_listen" to "true",
    )
    val numericRanges = mapOf("top_count" to 1..4, "top_width" to -20..20,
        "top_scale" to 85..110, "top_offset" to -15..15, "bottom_height" to 45..76,
        "bottom_icon_scale" to 60..100, "bottom_offset" to -15..45, "material_blur" to -1..30,
        "material_refraction" to 50..150,
        "material_dispersion" to 0..100, "material_diffusion" to 0..100, "comment_opacity" to 0..100, "comment_blur" to 0..30,
        SIDEBAR_ICON_SCALE to 70..130, "caption_dim" to 0..70)
    fun normalized(key: String, raw: String): String = when (key) {
        GLASS_UPDATE_RATE -> GlassUpdateRate.from(raw).key
        "material_mode" -> GlassColorMode.from(raw).key
        GLASS_TINT_COLOR, ACCENT_COLOR -> rgbHex(raw) ?: defaults.getValue(key)
        else -> numericRanges[key]?.let { range ->
            (raw.toLongOrNull() ?: defaults.getValue(key).toLong()).coerceIn(range.first.toLong(), range.last.toLong()).toString()
        } ?: raw.take(4096)
    }
    fun value(options: Map<String, String>, key: String) = options[key] ?: defaults.getValue(key)
    fun number(options: Map<String, String>, key: String, min: Int, max: Int) =
        (value(options, key).toIntOrNull() ?: defaults.getValue(key).toInt()).coerceIn(min, max)
    fun ordered(options: Map<String, String>, key: String) = value(options, key).split('|').filter { it.isNotBlank() }.distinct()
    fun rgbHex(value: String): String? = value.trim().removePrefix("#").uppercase(java.util.Locale.ROOT)
        .let { if (it.length == 8 && it.startsWith("FF")) it.substring(2) else it }
        .takeIf { it.length == 6 && it.all { c -> c in '0'..'9' || c in 'A'..'F' } }
    fun rgbColor(value: String): Color? = rgbHex(value)?.toIntOrNull(16)?.let { Color(0xFF000000.toInt() or it) }

    fun settingsGlassOptions(options: Map<String, String>, dark: Boolean = false): Map<String, String> =
        options - setOf("selected_accent", ACCENT_COLOR, GLASS_TINT_COLOR) +
            mapOf("material_mode" to (if (dark) GlassColorMode.Dark else GlassColorMode.Light).key, "material_finish" to "liquid")

    fun hostNavigationAccent(options: Map<String, String>, dark: Boolean): Color =
        (if (value(options, "selected_accent") == "true") rgbColor(value(options, ACCENT_COLOR)) else null)
            ?: if (dark) Color(0xFFB8B8B8) else Color(0xFF5F5F5F)
    fun renamed(options: Map<String, String>, label: String): String = runCatching {
        JSONObject(value(options, "label_overrides")).optString(label).trim().take(8).ifBlank { label }
    }.getOrDefault(label)
}

internal val ModuleSettings.Appearance.topMode get() = if (hideChannels) "hidden" else
    LayoutOptions.value(options, "top_mode").takeIf { it in setOf("expanded", "collapsed", "hidden") } ?: "expanded"
internal fun ModuleSettings.Appearance.option(key: String) = LayoutOptions.value(options, key)
internal fun ModuleSettings.Appearance.number(key: String, min: Int, max: Int) = LayoutOptions.number(options, key, min, max)
internal fun ModuleSettings.Appearance.flag(key: String) = option(key) == "true"
