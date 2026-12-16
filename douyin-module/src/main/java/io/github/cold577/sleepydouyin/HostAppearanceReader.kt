package io.github.cold577.sleepydouyin

import android.content.Context
import android.content.SharedPreferences
import android.os.Handler
import android.os.Looper
import java.util.concurrent.Executors

/** One serial reader keeps Binder, provider cold starts and disk IO off the host UI thread. */
internal object HostAppearanceReader {
    private val worker = Executors.newSingleThreadExecutor { task -> Thread(task, "sleepy-settings").apply { isDaemon = true } }
    private val main = Handler(Looper.getMainLooper())
    @Volatile var frameworkPacket: (() -> String?)? = null
    private val observers = mutableSetOf<() -> Unit>()
    private var frameworkPreferences: SharedPreferences? = null
    private val frameworkListener = SharedPreferences.OnSharedPreferenceChangeListener { _, key ->
        if (key == null || key == FrameworkSettingsPacket.KEY) main.post {
            observers.toList().forEach { it() }
        }
    }
    fun connectFramework(preferences: SharedPreferences) {
        frameworkPreferences = preferences
        frameworkPacket = { preferences.getString(FrameworkSettingsPacket.KEY, null) }
        preferences.registerOnSharedPreferenceChangeListener(frameworkListener)
    }
    fun observe(observer: () -> Unit) { observers.add(observer) }
    fun unobserve(observer: () -> Unit) { observers.remove(observer) }
    @Volatile var last: ModuleSettings.Appearance? = null
        private set
    fun load(context: Context, diagnose: (String) -> Unit = {}, accept: (ModuleSettings.Appearance?) -> Unit) {
        val app = context.applicationContext
        worker.execute {
            val value = ModuleSettings.readForHost(app, frameworkPacket, diagnose)
            if (value != null) last = value
            main.post { accept(value ?: last) }
        }
    }

    fun reportRuntime(context: Context, top: Boolean, bottom: Boolean, framework: String, completed: Long,
        feed: String?, onReported: (String) -> Unit) {
        val app = context.applicationContext
        worker.execute {
            val outcome = ModuleSettings.reportRuntime(app, top, bottom, framework, completed, feed)
            main.post { onReported(outcome) }
        }
    }
}
