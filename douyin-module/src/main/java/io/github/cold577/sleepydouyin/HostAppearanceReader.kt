package io.github.cold577.sleepydouyin

import android.content.Context
import android.os.Handler
import android.os.Looper
import java.util.concurrent.Executors

/** One serial reader keeps Binder, provider cold starts and disk IO off the host UI thread. */
internal object HostAppearanceReader {
    private val worker = Executors.newSingleThreadExecutor { task -> Thread(task, "sleepy-settings").apply { isDaemon = true } }
    private val main = Handler(Looper.getMainLooper())
    @Volatile var last: ModuleSettings.Appearance? = null
        private set
    fun load(context: Context, accept: (ModuleSettings.Appearance?) -> Unit) {
        val app = context.applicationContext
        worker.execute {
            val value = ModuleSettings.readForHost(app)
            if (value != null) last = value
            main.post { accept(value ?: last) }
        }
    }
}
