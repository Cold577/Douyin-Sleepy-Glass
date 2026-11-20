package io.github.cold577.sleepydouyin

import android.app.Application
import android.content.ContentProvider
import android.content.ContentValues
import android.content.SharedPreferences
import android.database.Cursor
import android.net.Uri
import android.os.Binder
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import io.github.libxposed.service.XposedProvider
import io.github.libxposed.service.XposedService
import io.github.libxposed.service.XposedServiceHelper
import org.json.JSONArray
import org.json.JSONObject
import java.util.concurrent.FutureTask
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

class ModuleApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        // The framework receiver is direct-boot aware; preferences are loaded only after unlock.
        if (getSystemService(android.os.UserManager::class.java)?.isUserUnlocked == true) {
            FrameworkSettingsPublisher.start(this)
        }
    }
}

/** Only system/root framework callers may deliver the service Binder to the library receiver. */
class FrameworkServiceProvider : ContentProvider() {
    private val delegate = XposedProvider()
    override fun onCreate(): Boolean = true
    override fun call(method: String, arg: String?, extras: Bundle?): Bundle? {
        val uid = Binder.getCallingUid()
        if (uid != 0 && uid != 1000) return null
        return delegate.call(method, arg, extras)
    }
    override fun query(uri: Uri, projection: Array<out String>?, selection: String?,
        selectionArgs: Array<out String>?, sortOrder: String?): Cursor? = null
    override fun getType(uri: Uri): String? = null
    override fun insert(uri: Uri, values: ContentValues?): Uri? = throw UnsupportedOperationException()
    override fun delete(uri: Uri, selection: String?, selectionArgs: Array<out String>?): Int = throw UnsupportedOperationException()
    override fun update(uri: Uri, values: ContentValues?, selection: String?, selectionArgs: Array<out String>?): Int = throw UnsupportedOperationException()
}

internal object FrameworkSettingsPublisher : XposedServiceHelper.OnServiceListener {
    private val main = Handler(Looper.getMainLooper())
    private val worker = Executors.newSingleThreadExecutor { task -> Thread(task, "sleepy-framework-settings").apply { isDaemon = true } }
    private lateinit var app: Application
    @Volatile private var service: XposedService? = null
    @Volatile var status = "waiting_for_service"
        private set
    // Accessed only by worker. A reconnect must publish even if the settings did not change.
    private var lastService: XposedService? = null
    private var lastPacket: String? = null
    private val publish = Runnable {
        worker.execute {
            val target = service ?: return@execute
            val result = runCatching {
                val packet = FrameworkSettingsPacket.encode(app)
                if (target !== lastService || packet != lastPacket) {
                    target.getRemotePreferences(FrameworkSettingsPacket.GROUP).edit()
                        .putString(FrameworkSettingsPacket.KEY, packet).let { check(it.commit()) }
                    lastService = target
                    lastPacket = packet
                }
                "published"
            }.getOrElse { it.javaClass.simpleName }
            if (target === service) status = result
        }
    }
    private val changes = SharedPreferences.OnSharedPreferenceChangeListener { _, key ->
        if (key == null || key in FrameworkSettingsPacket.preferenceKeys) refresh()
    }

    fun start(application: Application) {
        if (::app.isInitialized) return
        app = application
        ModuleSettings.preferences(app).registerOnSharedPreferenceChangeListener(changes)
        XposedServiceHelper.registerListener(this)
    }

    fun refresh() {
        main.removeCallbacks(publish)
        main.postDelayed(publish, 120)
    }

    /** Ask the framework directly when system log collection is unavailable. */
    fun diagnostics(): JSONObject {
        val target = service ?: return JSONObject().put("service", "unavailable")
        val task = FutureTask {
            val result = JSONObject().put("service", "connected").put("api", target.apiVersion)
            runCatching { target.scope.contains(HOST_PACKAGE) }
                .onSuccess { result.put("douyinInScope", it) }
                .onFailure { result.put("scopeError", it.javaClass.simpleName) }
            if (target.apiVersion >= XposedService.API_102) {
                runCatching {
                    val rows = target.runningTargets.filter { it.processName.substringBefore(':') == HOST_PACKAGE }
                    JSONArray(rows.map { item -> JSONObject().put("process", item.processName.take(160))
                        .put("pid", item.pid).put("state", item.state.toString())
                        .put("loadedVersionCode", item.loadedVersionCode) })
                }.onSuccess { result.put("douyinTargets", it) }
                    .onFailure { result.put("targetsError", it.javaClass.simpleName) }
            } else result.put("targetsError", "unsupported_api")
            result
        }
        Thread(task, "sleepy-framework-diagnostic").apply { isDaemon = true; start() }
        return runCatching { task.get(3, TimeUnit.SECONDS) }
            .getOrElse { task.cancel(true); JSONObject().put("service", "query_failed").put("error", it.javaClass.simpleName) }
    }

    override fun onServiceBind(service: XposedService) {
        main.post {
            status = "connected"
            this.service = service
            refresh()
        }
    }

    override fun onServiceDied(service: XposedService) {
        main.post {
            if (this.service === service) {
                this.service = null
                status = "disconnected"
            }
        }
    }
}
