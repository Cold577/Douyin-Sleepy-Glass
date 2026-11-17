package io.github.cold577.sleepydouyin

import android.content.Context
import android.util.AtomicFile
import android.util.Base64
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.util.concurrent.Executors

/** One user edit, including artwork. Runtime reports never replace the undo point. */
internal object SettingsHistory {
    private val booleanKeys = setOf(ModuleSettings.HIDE_CHANNELS, ModuleSettings.DIAGNOSTICS,
        ModuleSettings.TOP_GLASS, ModuleSettings.BOTTOM_GLASS, ModuleSettings.IMMERSIVE_NAVIGATION,
        ModuleSettings.RAISED_LABELS, ModuleSettings.RAISED_ICONS, ModuleSettings.RAISED_BADGES)
    private val keys get() = LayoutOptions.defaults.keys + booleanKeys + ModuleSettings.HIDDEN_LABELS
    private fun file(context: Context) = AtomicFile(File(context.filesDir, "settings-undo.json"))
    private data class Snapshot(val values: JSONObject, val artwork: ByteArray?)
    @Volatile private var latest: Snapshot? = null
    private val diskLock = Any()
    private val writer = Executors.newSingleThreadExecutor { task ->
        Thread(task, "sleepy-settings-undo").apply { isDaemon = true }
    }
    fun available(context: Context) = latest != null || file(context).baseFile.exists()

    @Synchronized fun checkpoint(context: Context) {
        val values = JSONObject()
        ModuleSettings.preferences(context).all.filterKeys { it in keys }.forEach { (key, value) ->
            values.put(key, if (value is Set<*>) JSONArray(value.toList()) else value)
        }
        // Capture the pre-edit state now, including the bounded thumbnail. Encoding,
        // JSON serialization and AtomicFile's fsync must not interrupt UI springs.
        val snapshot = Snapshot(values, DockArtwork.bytes(context))
        latest = snapshot
        val app = context.applicationContext
        writer.execute {
            synchronized(diskLock) {
                // A burst only needs its newest one-step undo point. Undo also
                // clears this reference, so queued writes cannot recreate it.
                if (latest !== snapshot) return@synchronized
                runCatching {
                    val packet = JSONObject().put("values", snapshot.values)
                    snapshot.artwork?.let { packet.put("artwork", Base64.encodeToString(it, Base64.NO_WRAP)) }
                    val target = file(app)
                    val output = target.startWrite()
                    try { output.write(packet.toString().toByteArray(Charsets.UTF_8)); target.finishWrite(output) }
                    catch (error: Throwable) { target.failWrite(output); throw error }
                }.onFailure { android.util.Log.w("SleepyLiquid", "Unable to persist settings undo", it) }
            }
        }
    }

    @Synchronized fun undo(context: Context) = synchronized(diskLock) {
        val target = file(context)
        val snapshot = latest ?: target.openRead().bufferedReader().use {
            val packet = JSONObject(it.readText())
            Snapshot(packet.getJSONObject("values"),
                if (packet.has("artwork")) Base64.decode(packet.getString("artwork"), Base64.NO_WRAP) else null)
        }
        val values = snapshot.values
        val image = snapshot.artwork
        require(image == null || DockArtwork.decode(image)?.let { it.recycle(); true } == true)
        DockArtwork.restoreBytes(context, image)
        val edit = ModuleSettings.preferences(context).edit()
        keys.forEach { edit.remove(it) }
        values.keys().forEach { key ->
            if (key in keys) when (val value = values.get(key)) {
                is Boolean -> edit.putBoolean(key, value)
                is String -> edit.putString(key, value)
                is JSONArray -> edit.putStringSet(key, (0 until value.length()).map { value.getString(it) }.toSet())
            }
        }
        check(edit.putString("dock_icon_revision", java.util.UUID.randomUUID().toString()).commit())
        latest = null
        target.delete()
    }
}
