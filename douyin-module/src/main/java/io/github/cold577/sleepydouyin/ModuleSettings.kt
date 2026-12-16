package io.github.cold577.sleepydouyin

import android.content.ContentProvider
import android.content.ContentValues
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.database.Cursor
import android.net.Uri
import android.os.Binder
import android.os.Bundle
import android.graphics.Bitmap

internal object ModuleSettings {
    private val launcherAlias: String = "${MainActivity::class.java.packageName}.LauncherActivity"
    private const val SIDEBAR_ICON_SCALE_MIGRATED = "sidebar_icon_scale_default_migrated_070"
    private val preferenceMigrationLock = Any()
    const val HIDE_CHANNELS = "hide_top_channels"
    const val HIDDEN_LABELS = "hidden_top_labels"
    const val KNOWN_LABELS = "known_top_labels"
    const val DIAGNOSTICS = "export_diagnostic_images"
    const val TOP_GLASS = "top_glass"
    const val BOTTOM_GLASS = "bottom_glass"
    const val IMMERSIVE_NAVIGATION = "immersive_navigation"
    const val IMMERSIVE_STATUS_BAR = "immersive_status_bar"
    const val RAISED_LABELS = "dock_raised_labels"
    const val RAISED_ICONS = "dock_raised_icons"
    const val RAISED_BADGES = "dock_raised_badges"
    private const val LAUNCHER_ICON_REVISION = "launcher_icon_revision"
    const val RUNTIME_FRAMEWORK = "runtime_framework"
    const val RUNTIME_TIME = "runtime_time"
    const val RUNTIME_MODULE = "runtime_module"
    const val RUNTIME_HOST_VERSION = "runtime_host_version"
    const val RUNTIME_HOST_CODE = "runtime_host_code"
    const val RUNTIME_TOP = "runtime_top"
    const val RUNTIME_BOTTOM = "runtime_bottom"
    const val RUNTIME_SAMPLES = "runtime_samples"
    const val RUNTIME_FEED = "runtime_feed"
    const val FEED_LAYOUT_REPORT = "feed_layout_report"
    const val DIAGNOSTIC_ATTACH = "diagnostic_attach"
    val defaultLabels = listOf("精选", "推荐", "关注", "朋友", "同城", "热点", "直播", "团购", "经验", "商城", "短剧", "听抖音")
    data class Appearance(val hideChannels: Boolean = false, val hiddenLabels: Set<String> = emptySet(),
        val diagnostics: Boolean = false, val topGlass: Boolean = true,
        val bottomGlass: Boolean = true, val immersiveNavigation: Boolean = true,
        val immersiveStatusBar: Boolean = true,
        val raisedLabels: Boolean = true, val raisedIcons: Boolean = true, val raisedBadges: Boolean = true,
        val options: Map<String, String> = emptyMap(), val dockArtwork: Bitmap? = null)
    private val uri: Uri = Uri.parse("content://${BuildConfig.APPLICATION_ID}.settings/host-settings")
    @Volatile var hostSettingsGrant: String = "not_attempted"
        private set

    /** Expose just this provider to the scoped host using Android's URI grant API. */
    fun exposeSettingsToHost(context: Context) {
        if (context.packageName != BuildConfig.APPLICATION_ID) return
        hostSettingsGrant = runCatching {
            context.grantUriPermission(HOST_PACKAGE, uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
            "requested"
        }.getOrElse { it.javaClass.simpleName }
    }
    fun preferences(context: Context) = context.getSharedPreferences("appearance", Context.MODE_PRIVATE).also { prefs ->
        if (context.packageName != BuildConfig.APPLICATION_ID || prefs.getBoolean(SIDEBAR_ICON_SCALE_MIGRATED, false)) {
            return@also
        }
        synchronized(preferenceMigrationLock) {
            val scale = LayoutOptions.sidebarIconScaleToMigrate(
                prefs.getString(LayoutOptions.SIDEBAR_ICON_SCALE, null),
                prefs.getBoolean(SIDEBAR_ICON_SCALE_MIGRATED, false),
            ) ?: return@also
            prefs.edit().putString(LayoutOptions.SIDEBAR_ICON_SCALE, scale)
                .putBoolean(SIDEBAR_ICON_SCALE_MIGRATED, true).apply()
        }
    }
    fun launcherIconVisible(context: Context): Boolean = runCatching {
        val state = context.packageManager.getComponentEnabledSetting(ComponentName(context.packageName, launcherAlias))
        state == PackageManager.COMPONENT_ENABLED_STATE_DEFAULT ||
            state == PackageManager.COMPONENT_ENABLED_STATE_ENABLED
    }.getOrDefault(true)
    fun setLauncherIconVisible(context: Context, visible: Boolean) {
        val state = if (visible) PackageManager.COMPONENT_ENABLED_STATE_ENABLED
        else PackageManager.COMPONENT_ENABLED_STATE_DISABLED
        context.packageManager.setComponentEnabledSetting(
            ComponentName(context.packageName, launcherAlias),
            state,
            PackageManager.DONT_KILL_APP,
        )
        preferences(context).edit().putString(LAUNCHER_ICON_REVISION, java.util.UUID.randomUUID().toString()).apply()
    }
    /** Reset only user choices; retain discovered destinations and runtime reports. */
    fun restoreDefaults(context: Context) {
        SettingsHistory.checkpoint(context)
        DockArtwork.removeCustomImage(context)
        runCatching { setLauncherIconVisible(context, true) }
        val edit = preferences(context).edit()
        LayoutOptions.defaults.keys.forEach { edit.remove(it) }
        listOf(HIDE_CHANNELS, HIDDEN_LABELS, DIAGNOSTICS, TOP_GLASS, BOTTOM_GLASS,
            IMMERSIVE_NAVIGATION, IMMERSIVE_STATUS_BAR, RAISED_LABELS, RAISED_ICONS, RAISED_BADGES).forEach { edit.remove(it) }
        // A fresh revision also invalidates a host that still holds the custom bitmap.
        check(edit.putString("dock_icon_revision", java.util.UUID.randomUUID().toString()).commit()) {
            "Unable to persist default settings"
        }
    }
    private var artworkRevision = "0"
    private var artwork: Bitmap? = null
    private var artworkBytes: ByteArray? = null
    /** Host-private recovery packet; a provider cold-start failure must not reset the user's appearance. */
    private fun cachedPacket(context: Context): Bundle? = runCatching {
        val file = android.util.AtomicFile(java.io.File(context.filesDir, "sleepy-appearance-cache"))
        val bytes = file.readFully()
        require(bytes.size <= 1_048_576)
        val parcel = android.os.Parcel.obtain()
        try {
            parcel.unmarshall(bytes, 0, bytes.size); parcel.setDataPosition(0)
            parcel.readBundle(ModuleSettings::class.java.classLoader)
        } finally { parcel.recycle() }
    }.getOrNull()
    private fun savePacket(context: Context, packet: Bundle) {
        runCatching {
            val parcel = android.os.Parcel.obtain()
            val bytes = try { parcel.writeBundle(Bundle(packet).apply {
                artworkBytes?.let { putByteArray("dock_icon_png", it) }
            }); parcel.marshall() } finally { parcel.recycle() }
            val file = android.util.AtomicFile(java.io.File(context.filesDir, "sleepy-appearance-cache"))
            val stream = file.startWrite()
            try { stream.write(bytes); file.finishWrite(stream) } catch (failure: Exception) { file.failWrite(stream); throw failure }
        }
    }
    fun readForHost(context: Context, frameworkPacket: (() -> String?)?, diagnose: (String) -> Unit): Appearance? = runCatching {
        // Framework remote preferences are the API 102 path and are not subject to
        // OEM content-provider startup blocking. Prefer them, then try the provider.
        val remote = runCatching {
            frameworkPacket?.invoke()?.let(FrameworkSettingsPacket::decode)
        }.onFailure { diagnose("framework_settings=${it.javaClass.simpleName}") }.getOrNull()
        val live = if (remote != null) null else runCatching { context.contentResolver.call(uri, "read", null, Bundle().apply {
            putString("known_icon_revision", artworkRevision)
        }) }.onFailure { diagnose("provider_read=${providerFailure(it)}") }.getOrNull()
        val packet = remote ?: live ?: cachedPacket(context)
        diagnose("settings_source=${when {
            live != null -> "provider"
            remote != null -> "framework"
            packet != null -> "cache"
            else -> "missing"
        }}")
        packet?.let {
            val revision = it.getString("dock_icon_revision", "0")
            if (revision != artworkRevision) {
                artworkBytes = it.getByteArray("dock_icon_png")
                artwork = DockArtwork.decode(artworkBytes)
                artworkRevision = revision
            }
            if (live != null || remote != null) savePacket(context, it)
            Appearance(hideChannels = it.getBoolean(HIDE_CHANNELS),
                hiddenLabels = it.getStringArrayList(HIDDEN_LABELS).orEmpty().toSet(),
                diagnostics = it.getBoolean(DIAGNOSTICS), topGlass = it.getBoolean(TOP_GLASS, true),
                bottomGlass = it.getBoolean(BOTTOM_GLASS, true),
                immersiveNavigation = it.getBoolean(IMMERSIVE_NAVIGATION, true),
                immersiveStatusBar = it.getBoolean(IMMERSIVE_STATUS_BAR, true),
                raisedLabels = it.getBoolean(RAISED_LABELS, true), raisedIcons = it.getBoolean(RAISED_ICONS, true),
                raisedBadges = it.getBoolean(RAISED_BADGES, true),
                options = LayoutOptions.defaults.mapValues { (key, default) -> it.getString(key, default) ?: default },
                dockArtwork = artwork)
        }
    }.onFailure { diagnose("settings_decode=${it.javaClass.simpleName}") }.getOrNull()
    fun reportLabels(context: Context, labels: Set<String>) {
        runCatching { context.contentResolver.call(uri, "report_channels", null,
            Bundle().apply { putStringArrayList(KNOWN_LABELS, ArrayList(labels)) }) }
    }
    fun reportBottomLabels(context: Context, labels: Set<String>) {
        runCatching { context.contentResolver.call(uri, "report_bottom", null,
            Bundle().apply { putStringArrayList(KNOWN_LABELS, ArrayList(labels)) }) }
    }
    fun reportFeedLayout(context: Context, report: String) {
        runCatching { context.contentResolver.call(uri, "report_feed_layout", null, Bundle().apply {
            putString(FEED_LAYOUT_REPORT, report.take(12000))
        }) }
    }
    fun reportAttach(context: Context, host: android.content.pm.PackageInfo, profile: String, mode: DouyinCompatibility.AttachMode,
                     framework: String, surface: String): String =
        providerOutcome {
            context.contentResolver.call(uri, "report_attach", null, Bundle().apply {
                putString("module", BuildConfig.VERSION_NAME)
                putString("host", host.versionName)
                putLong("code", host.longVersionCode)
                putString("profile", profile)
                putBoolean("accepted", mode == DouyinCompatibility.AttachMode.Mapped)
                putString("mode", mode.reportValue)
                putString("framework", framework)
                putString("surface", surface)
            })
        }
    fun reportRuntime(context: Context, top: Boolean, bottom: Boolean, framework: String, completedSamples: Long,
                      feed: String?): String =
        providerOutcome {
            val host = context.packageManager.getPackageInfo(context.packageName, 0)
            context.contentResolver.call(uri, "report_runtime", null, Bundle().apply {
                putString(RUNTIME_MODULE, BuildConfig.VERSION_NAME)
                putString(RUNTIME_FRAMEWORK, framework.take(120))
                putString(RUNTIME_HOST_VERSION, host.versionName)
                putLong(RUNTIME_HOST_CODE, host.longVersionCode)
                putBoolean(RUNTIME_TOP, top)
                putBoolean(RUNTIME_BOTTOM, bottom)
                putLong(RUNTIME_SAMPLES, completedSamples)
                putString(RUNTIME_FEED, feed)
            })
        }

    fun reportHostTrace(context: Context, batch: String): Boolean = providerOutcome {
        context.contentResolver.call(uri, "report_host_trace", null, Bundle().apply { putString("rows", batch) })
    } == "ok"

    private inline fun providerOutcome(call: () -> Bundle?): String = runCatching {
        if (call() == null) "null_reply" else "ok"
    }.getOrElse(::providerFailure)

    private fun providerFailure(failure: Throwable): String = when {
        failure is IllegalArgumentException && failure.message == "Unknown authority ${uri.authority}" -> "unknown_authority"
        else -> failure.javaClass.simpleName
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
        if (method == "report_host_trace") {
            if (HOST_PACKAGE !in packages) throw SecurityException("Only the host reports diagnostic events")
            val batch = extras?.getString("rows") ?: return null
            return Bundle.EMPTY.takeIf { HostTraceStore.append(app, batch) }
        }
        if (method == "report_feed_layout") {
            if ("com.ss.android.ugc.aweme" !in packages) throw SecurityException("Only the host reports feed layout")
            val report = extras?.getString(ModuleSettings.FEED_LAYOUT_REPORT)?.take(12000) ?: return null
            ModuleSettings.preferences(app).edit().putString(ModuleSettings.FEED_LAYOUT_REPORT, report).apply()
            return Bundle.EMPTY
        }
        if (method == "report_attach") {
            if (HOST_PACKAGE !in packages) throw SecurityException("Only the host reports adapter decisions")
            val data = extras ?: return null
            val report = org.json.JSONObject().put("timeMs", System.currentTimeMillis())
                .put("hostCode", data.getLong("code")).put("profileAccepted", data.getBoolean("accepted"))
                .put("mode", data.getString("mode").orEmpty().take(24))
            for (key in listOf("module", "host", "profile", "framework", "surface")) {
                report.put(key, data.getString(key).orEmpty().take(220))
            }
            ModuleSettings.preferences(app).edit().putString(ModuleSettings.DIAGNOSTIC_ATTACH, report.toString()).apply()
            return Bundle.EMPTY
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
                .putString(ModuleSettings.RUNTIME_FRAMEWORK, extras.getString(ModuleSettings.RUNTIME_FRAMEWORK, "").take(120))
                .putString(ModuleSettings.RUNTIME_HOST_VERSION, host)
                .putLong(ModuleSettings.RUNTIME_HOST_CODE, code)
                .putBoolean(ModuleSettings.RUNTIME_TOP, extras.getBoolean(ModuleSettings.RUNTIME_TOP))
                .putBoolean(ModuleSettings.RUNTIME_BOTTOM, extras.getBoolean(ModuleSettings.RUNTIME_BOTTOM))
                .putLong(ModuleSettings.RUNTIME_SAMPLES, extras.getLong(ModuleSettings.RUNTIME_SAMPLES, -1))
                .putString(ModuleSettings.RUNTIME_FEED, extras.getString(ModuleSettings.RUNTIME_FEED)?.takeIf { it.length <= 4096 })
                .apply()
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
            putBoolean(ModuleSettings.IMMERSIVE_STATUS_BAR, prefs.getBoolean(ModuleSettings.IMMERSIVE_STATUS_BAR, true))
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
