package io.github.cold577.sleepydouyin

import android.content.Context
import android.content.SharedPreferences
import android.content.pm.PackageManager
import android.os.Build
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.platform.LocalContext
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import androidx.lifecycle.compose.LocalLifecycleOwner
import java.text.DateFormat
import java.util.Date

internal const val HOST_PACKAGE = "com.ss.android.ugc.aweme"
internal data class InstalledHost(val name: String, val code: Long)
internal data class ModuleAppState(
    val context: Context,
    val preferences: SharedPreferences,
    val topGlass: Boolean,
    val bottomGlass: Boolean,
    val immersive: Boolean,
    val immersiveStatusBar: Boolean,
    val hideChannels: Boolean,
    val hiddenLabels: Set<String>,
    val labels: List<String>,
    val diagnostics: Boolean,
    val raisedLabels: Boolean,
    val raisedIcons: Boolean,
    val raisedBadges: Boolean,
    val options: Map<String, String>,
    val host: InstalledHost?,
    val statusTitle: String,
    val statusDetail: String,
    val confirmed: Boolean,
    val device: String,
    val feedLayoutReport: String,
) {
    fun setBoolean(key: String, value: Boolean) {
        if (preferences.getBoolean(key, true) == value && preferences.contains(key)) return
        SettingsHistory.checkpoint(context)
        preferences.edit().putBoolean(key, value).apply()
    }
    fun option(key: String) = LayoutOptions.value(options, key)
    fun setOption(key: String, value: String) = setOptions(mapOf(key to value))
    fun setOptions(values: Map<String, String>) {
        require(values.keys.all { it in LayoutOptions.defaults })
        val normalized = values.mapValues { (key, value) -> LayoutOptions.normalized(key, value) }
        if (normalized.all { (key, value) -> preferences.getString(key, LayoutOptions.defaults.getValue(key)) == value }) return
        SettingsHistory.checkpoint(context)
        val edit = preferences.edit()
        normalized.forEach { (key, value) -> edit.putString(key, value) }
        normalized["material_mode"]?.takeIf { it == "light" || it == "dark" }?.let { edit.putString("settings_theme", it) }
        if (normalized["feed_layout_diagnostics"] == "false") edit.remove(ModuleSettings.FEED_LAYOUT_REPORT)
        normalized["top_mode"]?.let { edit.putBoolean(ModuleSettings.HIDE_CHANNELS, it == "hidden") }
        edit.apply()
    }
    fun hideLabel(label: String, hide: Boolean) {
        val current = preferences.getStringSet(ModuleSettings.HIDDEN_LABELS, emptySet()).orEmpty().toSet()
        if ((label in current) == hide) return
        SettingsHistory.checkpoint(context)
        preferences.edit().putStringSet(ModuleSettings.HIDDEN_LABELS,
            if (hide) current + label else current - label).apply()
    }
}

@Composable
internal fun rememberModuleAppState(): ModuleAppState {
    val context = LocalContext.current
    val owner = LocalLifecycleOwner.current
    val prefs = remember(context) { ModuleSettings.preferences(context) }
    var revision by remember { mutableIntStateOf(0) }
    var hostRevision by remember { mutableIntStateOf(0) }
    DisposableEffect(prefs, owner) {
        val listener = SharedPreferences.OnSharedPreferenceChangeListener { _, key ->
            // Navigation is already observable Compose state. Persisting its
            // route must not reload every preference and recompose both pages.
            if (key == null || !key.startsWith("ui_")) revision++
        }
        val observer = LifecycleEventObserver { _, event -> if (event == Lifecycle.Event.ON_RESUME) {
            revision++; hostRevision++
        } }
        prefs.registerOnSharedPreferenceChangeListener(listener)
        owner.lifecycle.addObserver(observer)
        onDispose {
            prefs.unregisterOnSharedPreferenceChangeListener(listener)
            owner.lifecycle.removeObserver(observer)
        }
    }
    val host = remember(context, hostRevision) { installedHost(context) }
    return remember(context, prefs, revision, host) { loadState(context, prefs, host) }
}

private fun installedHost(context: Context): InstalledHost? = try {
        context.packageManager.getPackageInfo(HOST_PACKAGE, 0).let {
            InstalledHost(it.versionName ?: "未知版本", it.longVersionCode)
        }
    } catch (_: PackageManager.NameNotFoundException) { null }

private fun loadState(context: Context, prefs: SharedPreferences, host: InstalledHost?): ModuleAppState {
    val timestamp = prefs.getLong(ModuleSettings.RUNTIME_TIME, 0)
    val matching = timestamp > 0 && prefs.getString(ModuleSettings.RUNTIME_MODULE, null) == BuildConfig.VERSION_NAME &&
        host != null && prefs.getLong(ModuleSettings.RUNTIME_HOST_CODE, 0) == host.code
    val title = when {
        host == null -> "未检测到抖音"
        matching -> "已确认模块接入"
        timestamp > 0 -> "请重新打开抖音"
        else -> "等待抖音确认"
    }
    val detail = if (matching) {
        "框架：${prefs.getString(ModuleSettings.RUNTIME_FRAMEWORK, "未报告")} · 模块接入已由抖音进程回报\n最近报告：${DateFormat.getDateTimeInstance(DateFormat.SHORT, DateFormat.SHORT).format(Date(timestamp))}"
    } else if (host == null) "安装抖音后，在 LSPosed 中启用模块。"
    else "在 LSPosed 中启用模块并勾选抖音，重新打开抖音。"
    val hidden = prefs.getStringSet(ModuleSettings.HIDDEN_LABELS, emptySet()).orEmpty().toSet()
    return ModuleAppState(
        context = context, preferences = prefs,
        topGlass = prefs.getBoolean(ModuleSettings.TOP_GLASS, true),
        bottomGlass = prefs.getBoolean(ModuleSettings.BOTTOM_GLASS, true),
        immersive = prefs.getBoolean(ModuleSettings.IMMERSIVE_NAVIGATION, true),
        immersiveStatusBar = prefs.getBoolean(ModuleSettings.IMMERSIVE_STATUS_BAR, true),
        hideChannels = prefs.getBoolean(ModuleSettings.HIDE_CHANNELS, false),
        hiddenLabels = hidden,
        labels = (ModuleSettings.defaultLabels + prefs.getStringSet(ModuleSettings.KNOWN_LABELS, emptySet()).orEmpty().sorted() + hidden.sorted()).distinct(),
        diagnostics = prefs.getBoolean(ModuleSettings.DIAGNOSTICS, false),
        raisedLabels = prefs.getBoolean(ModuleSettings.RAISED_LABELS, true),
        raisedIcons = prefs.getBoolean(ModuleSettings.RAISED_ICONS, true),
        raisedBadges = prefs.getBoolean(ModuleSettings.RAISED_BADGES, true),
        options = LayoutOptions.defaults.mapValues { (key, default) ->
            if (key == "top_mode" && !prefs.contains(key) && prefs.getBoolean(ModuleSettings.HIDE_CHANNELS, false)) "hidden"
            else prefs.getString(key, default)?.takeUnless { key == "top_mode" && it == "native" } ?: default },
        host = host, statusTitle = title, statusDetail = detail, confirmed = matching,
        device = "${Build.MANUFACTURER} ${Build.MODEL} · Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})",
        feedLayoutReport = prefs.getString(ModuleSettings.FEED_LAYOUT_REPORT, "").orEmpty(),
    )
}
