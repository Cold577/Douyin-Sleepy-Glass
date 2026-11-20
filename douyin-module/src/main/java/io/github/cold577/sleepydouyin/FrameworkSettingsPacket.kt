package io.github.cold577.sleepydouyin

import android.content.Context
import android.os.Bundle
import android.util.Base64
import org.json.JSONArray
import org.json.JSONObject

/** Publish only the settings that the scoped host already receives from SettingsProvider. */
internal object FrameworkSettingsPacket {
    const val GROUP = "sleepy-host-appearance"
    const val KEY = "settings-v1"
    private const val MAX_PACKET = 512 * 1024
    private const val ARTWORK = "dock_icon_png"
    private val switches = mapOf(
        ModuleSettings.TOP_GLASS to true, ModuleSettings.BOTTOM_GLASS to true,
        ModuleSettings.IMMERSIVE_NAVIGATION to true, ModuleSettings.RAISED_LABELS to true,
        ModuleSettings.RAISED_ICONS to true, ModuleSettings.RAISED_BADGES to true,
        ModuleSettings.HIDE_CHANNELS to false, ModuleSettings.DIAGNOSTICS to false
    )
    val preferenceKeys = LayoutOptions.defaults.keys + switches.keys + ModuleSettings.HIDDEN_LABELS

    fun encode(context: Context): String {
        val prefs = ModuleSettings.preferences(context)
        val state = prefs.all
        return JSONObject().apply {
            put("schema", 1)
            LayoutOptions.defaults.forEach { (key, default) -> put(key, (state[key] as? String)?.take(4096) ?: default) }
            switches.forEach { (key, default) -> put(key, state[key] as? Boolean ?: default) }
            val labels = (state[ModuleSettings.HIDDEN_LABELS] as? Set<*>).orEmpty()
                .filterIsInstance<String>().filter { it.length <= 64 }.sorted().take(128)
            put(ModuleSettings.HIDDEN_LABELS, JSONArray(labels))
            DockArtwork.bytes(context)?.let { put(ARTWORK, Base64.encodeToString(it, Base64.NO_WRAP)) }
        }.toString().also { require(it.length <= MAX_PACKET) }
    }

    fun decode(raw: String): Bundle {
        require(raw.length <= MAX_PACKET)
        val state = JSONObject(raw)
        require(state.getInt("schema") == 1)
        return Bundle().apply {
            LayoutOptions.defaults.forEach { (key, default) -> putString(key, state.optString(key, default).take(4096)) }
            switches.forEach { (key, default) -> putBoolean(key, state.optBoolean(key, default)) }
            val labels = state.optJSONArray(ModuleSettings.HIDDEN_LABELS)
            if (labels != null) putStringArrayList(ModuleSettings.HIDDEN_LABELS,
                ArrayList((0 until minOf(labels.length(), 128)).mapNotNull { index ->
                    (labels.opt(index) as? String)?.takeIf { it.length <= 64 }
                }))
            val png = state.optString(ARTWORK)
            if (png.isNotEmpty() && png.length <= (DockArtwork.MAX_PNG + 2) / 3 * 4) {
                Base64.decode(png, Base64.NO_WRAP).takeIf { it.size <= DockArtwork.MAX_PNG }
                    ?.let { putByteArray(ARTWORK, it) }
            }
        }
    }
}
