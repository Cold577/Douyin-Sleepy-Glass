package io.github.cold577.sleepydouyin

import android.content.ContentProvider
import android.content.ContentValues
import android.content.Context
import android.database.Cursor
import android.net.Uri
import android.os.Binder
import android.os.Bundle
import android.graphics.Bitmap

internal object ModuleSettings {
    const val HIDE_CHANNELS = "hide_top_channels"
    const val HIDDEN_LABELS = "hidden_top_labels"
    const val KNOWN_LABELS = "known_top_labels"
    const val DIAGNOSTICS = "export_diagnostic_images"
    const val TOP_GLASS = "top_glass"
    const val BOTTOM_GLASS = "bottom_glass"
    const val IMMERSIVE_NAVIGATION = "immersive_navigation"
    const val RAISED_LABELS = "dock_raised_labels"
    const val RAISED_ICONS = "dock_raised_icons"
    const val RAISED_BADGES = "dock_raised_badges"
    const val RUNTIME_TIME = "runtime_time"
    const val RUNTIME_MODULE = "runtime_module"
    const val RUNTIME_HOST_VERSION = "runtime_host_version"
    const val RUNTIME_HOST_CODE = "runtime_host_code"
    const val RUNTIME_TOP = "runtime_top"
    const val RUNTIME_BOTTOM = "runtime_bottom"
    val defaultLabels = listOf("精选", "推荐", "关注", "朋友", "同城", "热点", "直播", "团购", "经验", "商城", "短剧", "听抖音")
    data class Appearance(val hideChannels: Boolean = false, val hiddenLabels: Set<String> = emptySet(),
        val diagnostics: Boolean = false, val topGlass: Boolean = true,
        val bottomGlass: Boolean = true, val immersiveNavigation: Boolean = true,
        val raisedLabels: Boolean = true, val raisedIcons: Boolean = true, val raisedBadges: Boolean = true,
        val options: Map<String, String> = emptyMap(), val dockArtwork: Bitmap? = null)
    val uri: Uri = Uri.parse("content://io.github.cold577.sleepydouyin.settings")
    fun preferences(context: Context) = context.getSharedPreferences("appearance", Context.MODE_PRIVATE)
    private var artworkRevision = "0"
    private var artwork: Bitmap? = null
    fun readForHost(context: Context): Appearance? = runCatching {
        context.contentResolver.call(uri, "read", null, Bundle().apply {
            putString("known_icon_revision", artworkRevision)
        })?.let {
            val revision = it.getString("dock_icon_revision", "0")
            if (revision != artworkRevision) {
                artwork = DockArtwork.decode(it.getByteArray("dock_icon_png"))
                artworkRevision = revision
            }
            Appearance(hideChannels = it.getBoolean(HIDE_CHANNELS),
                hiddenLabels = it.getStringArrayList(HIDDEN_LABELS).orEmpty().toSet(),
                diagnostics = it.getBoolean(DIAGNOSTICS), topGlass = it.getBoolean(TOP_GLASS, true),
                bottomGlass = it.getBoolean(BOTTOM_GLASS, true),
                immersiveNavigation = it.getBoolean(IMMERSIVE_NAVIGATION, true),
                raisedLabels = it.getBoolean(RAISED_LABELS, true), raisedIcons = it.getBoolean(RAISED_ICONS, true),
                raisedBadges = it.getBoolean(RAISED_BADGES, true),
                options = LayoutOptions.defaults.mapValues { (key, default) -> it.getString(key, default) ?: default },
                dockArtwork = artwork)
        }
    }.getOrNull()
    fun reportLabels(context: Context, labels: Set<String>) {
        runCatching { context.contentResolver.call(uri, "report_channels", null,
            Bundle().apply { putStringArrayList(KNOWN_LABELS, ArrayList(labels)) }) }
    }
    fun reportBottomLabels(context: Context, labels: Set<String>) {
        runCatching { context.contentResolver.call(uri, "report_bottom", null,
            Bundle().apply { putStringArrayList(KNOWN_LABELS, ArrayList(labels)) }) }
    }
    fun reportRuntime(context: Context, top: Boolean, bottom: Boolean) {
        runCatching {
            val host = context.packageManager.getPackageInfo(context.packageName, 0)
            context.contentResolver.call(uri, "report_runtime", null, Bundle().apply {
                putString(RUNTIME_MODULE, BuildConfig.VERSION_NAME)
                putString(RUNTIME_HOST_VERSION, host.versionName)
                putLong(RUNTIME_HOST_CODE, host.longVersionCode)
                putBoolean(RUNTIME_TOP, top)
                putBoolean(RUNTIME_BOTTOM, bottom)
            })
        }
    }
}

/** Only our app and the scoped host can read appearance or report bounded channel names. */
class SettingsProvider : ContentProvider() {
    override fun onCreate() = true
    override fun call(method: String, arg: String?, extras: Bundle?): Bundle? {
        val app = context ?: return null
        val caller = Binder.getCallingUid()
        val packages = app.packageManager.getPackagesForUid(caller).orEmpty()
        if (caller != app.applicationInfo.uid && "com.ss.android.ugc.aweme" !in packages) {
            throw SecurityException("Settings are only available to the scoped host")
        }
        if (method == "report_runtime") {
            if ("com.ss.android.ugc.aweme" !in packages) throw SecurityException("Only the host reports runtime state")
            val module = extras?.getString(ModuleSettings.RUNTIME_MODULE)?.take(64) ?: return null
            val host = extras.getString(ModuleSettings.RUNTIME_HOST_VERSION)?.take(64) ?: return null
            val code = extras.getLong(ModuleSettings.RUNTIME_HOST_CODE)
            if (code <= 0) return null
            ModuleSettings.preferences(app).edit()
                .putLong(ModuleSettings.RUNTIME_TIME, System.currentTimeMillis())
                .putString(ModuleSettings.RUNTIME_MODULE, module)
                .putString(ModuleSettings.RUNTIME_HOST_VERSION, host)
                .putLong(ModuleSettings.RUNTIME_HOST_CODE, code)
                .putBoolean(ModuleSettings.RUNTIME_TOP, extras.getBoolean(ModuleSettings.RUNTIME_TOP))
                .putBoolean(ModuleSettings.RUNTIME_BOTTOM, extras.getBoolean(ModuleSettings.RUNTIME_BOTTOM)).apply()
            return Bundle.EMPTY
        }
        if (method == "report_channels" || method == "report_bottom") {
            val labels = extras?.getStringArrayList(ModuleSettings.KNOWN_LABELS).orEmpty()
                .take(32).filter { it.length in 1..16 && it.all { c -> c.isLetterOrDigit() || c == '·' } }.toSet()
            val prefs = ModuleSettings.preferences(app)
            val key = if (method == "report_bottom") "known_bottom_labels" else ModuleSettings.KNOWN_LABELS
            val known = prefs.getStringSet(key, emptySet()).orEmpty()
            val merged = (known + labels).take(64).toSet()
            if (merged != known) prefs.edit().putStringSet(key, merged).apply()
            return Bundle.EMPTY
        }
        if (method != "read") return null
        return Bundle().apply {
            val prefs = ModuleSettings.preferences(app)
            LayoutOptions.defaults.forEach { (key, default) -> putString(key, prefs.getString(key, default)?.take(4096) ?: default) }
            if (extras?.getString("known_icon_revision") != prefs.getString("dock_icon_revision", "0")) {
                DockArtwork.bytes(app)?.let { putByteArray("dock_icon_png", it) }
            }
            putBoolean(ModuleSettings.TOP_GLASS, prefs.getBoolean(ModuleSettings.TOP_GLASS, true))
            putBoolean(ModuleSettings.BOTTOM_GLASS, prefs.getBoolean(ModuleSettings.BOTTOM_GLASS, true))
            putBoolean(ModuleSettings.IMMERSIVE_NAVIGATION, prefs.getBoolean(ModuleSettings.IMMERSIVE_NAVIGATION, true))
            putBoolean(ModuleSettings.RAISED_LABELS, prefs.getBoolean(ModuleSettings.RAISED_LABELS, true))
            putBoolean(ModuleSettings.RAISED_ICONS, prefs.getBoolean(ModuleSettings.RAISED_ICONS, true))
            putBoolean(ModuleSettings.RAISED_BADGES, prefs.getBoolean(ModuleSettings.RAISED_BADGES, true))
            putBoolean(ModuleSettings.HIDE_CHANNELS,
                ModuleSettings.preferences(app).getBoolean(ModuleSettings.HIDE_CHANNELS, false))
            putStringArrayList(ModuleSettings.HIDDEN_LABELS, ArrayList(ModuleSettings.preferences(app)
                .getStringSet(ModuleSettings.HIDDEN_LABELS, emptySet()).orEmpty()))
            putBoolean(ModuleSettings.DIAGNOSTICS, ModuleSettings.preferences(app)
                .getBoolean(ModuleSettings.DIAGNOSTICS, false))
        }
    }
    override fun query(uri: Uri, projection: Array<out String>?, selection: String?,
        selectionArgs: Array<out String>?, sortOrder: String?): Cursor? = null
    override fun getType(uri: Uri): String? = null
    override fun insert(uri: Uri, values: ContentValues?): Uri? = throw UnsupportedOperationException()
    override fun delete(uri: Uri, selection: String?, selectionArgs: Array<out String>?): Int = throw UnsupportedOperationException()
    override fun update(uri: Uri, values: ContentValues?, selection: String?, selectionArgs: Array<out String>?): Int = throw UnsupportedOperationException()
}
