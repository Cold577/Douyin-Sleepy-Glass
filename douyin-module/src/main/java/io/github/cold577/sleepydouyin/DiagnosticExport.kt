package io.github.cold577.sleepydouyin

import android.content.ClipData
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import androidx.core.content.FileProvider
import org.json.JSONArray
import org.json.JSONObject
import java.io.ByteArrayOutputStream
import java.io.File
import java.security.MessageDigest
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.Properties
import java.util.concurrent.FutureTask
import java.util.concurrent.TimeUnit
import java.util.zip.ZipEntry
import java.util.zip.ZipFile
import java.util.zip.ZipOutputStream

internal object DiagnosticExport {
    private val section = Regex("^==SLEEPY:([a-z_]+)==$", RegexOption.MULTILINE)
    private val url = Regex("(?i)(?:https?|wss?)://[^\\s\"<>]+")
    private val secret = Regex("(?i)\\b(token|cookie|authorization|sessionid|password)\\s*[:=]\\s*[^\\s,;\"\\\\]+")
    private val renderKeys = setOf("version", "message", "time", "hostVersion", "hostCode", "resourceProfile",
        "completedSamples",
        "topGlass", "bottomGlass", "topGlassEnabled", "bottomGlassEnabled",
        "immersiveNavigationEnabled", "immersiveStatusBarEnabled",
        "metrics", "windowFrameDurations", "topParts", "topDockBinding", "bottomDockBinding", "paneSources",
        "backgroundLayers", "discovery", "systemNavigation", "bottomReattachPending", "bottomFailure")
    private val crashLine = Regex("^(\\d{2}-\\d{2} \\d{2}:\\d{2}:\\d{2}\\.\\d{3})\\s+(\\d+)\\s+\\d+\\s+E\\s+AndroidRuntime\\s*:\\s?(.*)$")
    private val crashProcess = Regex("^Process: ([\\w.:]+), PID: (\\d+).*$")
    private val crashType = Regex("^((?:(?:Caused by|Suppressed): )?[\\w$]+(?:\\.[\\w$]+)+)(?::.*)?$")
    private val crashFrame = Regex("^at [\\w.$<>-]+\\((?:[\\w.$-]+(?::[0-9]+)?|Native Method|Unknown Source)\\)$")

    data class Archive(val file: File, val hasRoot: Boolean)
    private data class RootResult(val status: String, val parts: Map<String, String> = emptyMap())

    /** Called off the UI thread, after an explicit export request. */
    fun create(context: Context): Archive {
        val root = readRoot()
        val pm = context.packageManager
        val targets = JSONObject()
        targets.put(HOST_PACKAGE, packageInfo(pm, HOST_PACKAGE, apkIdentity = true))
        val prefs = ModuleSettings.preferences(context)
        val runtime = JSONObject().put("lastReportTimeMs", prefs.getLong(ModuleSettings.RUNTIME_TIME, 0))
            .put("moduleVersion", prefs.getString(ModuleSettings.RUNTIME_MODULE, null) ?: JSONObject.NULL)
            .put("hostVersion", prefs.getString(ModuleSettings.RUNTIME_HOST_VERSION, null) ?: JSONObject.NULL)
            .put("hostCode", prefs.getLong(ModuleSettings.RUNTIME_HOST_CODE, 0))
            .put("framework", prefs.getString(ModuleSettings.RUNTIME_FRAMEWORK, null)?.let(::scrub) ?: JSONObject.NULL)
            .put("topMounted", prefs.getBoolean(ModuleSettings.RUNTIME_TOP, false))
            .put("bottomMounted", prefs.getBoolean(ModuleSettings.RUNTIME_BOTTOM, false))
            .put("completedSamples", prefs.getLong(ModuleSettings.RUNTIME_SAMPLES, -1).takeIf { it >= 0 } ?: JSONObject.NULL)
        prefs.getString(ModuleSettings.RUNTIME_FEED, null)?.let { feed ->
            runCatching { JSONObject(feed) }.getOrNull()?.let { runtime.put("feed", it) }
        }
        val attach = prefs.getString(ModuleSettings.DIAGNOSTIC_ATTACH, null)?.let { runCatching { JSONObject(it) }.getOrNull() }
        val report = JSONObject().put("schema", 1).put("exportTimeMs", System.currentTimeMillis())
            .put("module", JSONObject().put("package", BuildConfig.APPLICATION_ID)
                .put("versionName", BuildConfig.VERSION_NAME).put("versionCode", BuildConfig.VERSION_CODE))
            .put("device", JSONObject().put("manufacturer", Build.MANUFACTURER).put("model", Build.MODEL)
                .put("android", Build.VERSION.RELEASE).put("sdk", Build.VERSION.SDK_INT)
                .put("securityPatch", Build.VERSION.SECURITY_PATCH).put("abis", JSONArray(Build.SUPPORTED_ABIS.toList())))
            .put("packages", targets).put("lastAttachDecision", attach ?: JSONObject.NULL).put("lastRuntimeReport", runtime)
            .put("switches", JSONObject().put("topGlass", prefs.getBoolean(ModuleSettings.TOP_GLASS, true))
                .put("bottomGlass", prefs.getBoolean(ModuleSettings.BOTTOM_GLASS, true))
                .put("immersiveNavigation", prefs.getBoolean(ModuleSettings.IMMERSIVE_NAVIGATION, true))
                .put("immersiveStatusBar", prefs.getBoolean(ModuleSettings.IMMERSIVE_STATUS_BAR, true))
                .put("sidebarGlass", prefs.getString("sidebar_glass", "true") == "true")
                .put("sidebarAvatarGlass", prefs.getString("sidebar_avatar", "true") == "true")
                .put("hideAvatar", prefs.getString("hide_sidebar_avatar", "false") == "true")
                .put("alwaysTranslucent", prefs.getString("render_translucent_only", "false") == "true")
                .put("swipeSaver", prefs.getString("render_swipe_saver", "false") == "true")
                .put("commentBackground", prefs.getString("comment_background", "true") == "true")
                .put("commentFinish", prefs.getString("comment_finish", "frosted"))
                .put("fullscreenDoubleTapAction", prefs.getString("fullscreen_double_tap_action", "like"))
                .put("launcherIconVisible", ModuleSettings.launcherIconVisible(context))
                .put("layoutDiagnostics", prefs.getString("feed_layout_diagnostics", "false") == "true"))
            .put("rootStatus", root.status)
            .put("hostSettingsGrant", ModuleSettings.hostSettingsGrant)
            .put("frameworkSettingsPublish", FrameworkSettingsPublisher.status)
            .put("frameworkService", FrameworkSettingsPublisher.diagnostics())
        val dir = File(context.cacheDir, "diagnostic-exports").apply { mkdirs() }
        val expired = System.currentTimeMillis() - TimeUnit.DAYS.toMillis(1)
        dir.listFiles()?.filter { it.isFile && it.name.startsWith("SleepyLiquid-diagnostics-") && it.lastModified() < expired }
            ?.forEach { it.delete() }
        val date = SimpleDateFormat("yyyyMMdd-HHmmss", Locale.ROOT).format(Date())
        val file = File.createTempFile("SleepyLiquid-diagnostics-$date-", ".zip", dir)
        try {
            ZipOutputStream(file.outputStream().buffered()).use { zip ->
                val sources = JSONObject()
                fun add(name: String, text: String?) {
                    if (text.isNullOrBlank()) sources.put(name, "unavailable_or_empty") else {
                        zip.putNextEntry(ZipEntry(name))
                        zip.write(scrub(text).toByteArray(Charsets.UTF_8))
                        zip.closeEntry()
                        sources.put(name, "included")
                    }
                }
                add("feed-layout.txt", feedLayoutReport(prefs.getString(ModuleSettings.FEED_LAYOUT_REPORT, null)))
                add("lsposed-module.log", root.parts["module"])
                add("lsposed-framework.log", root.parts["framework"])
                add("douyin-crash.log", douyinCrashReport(root.parts["crash"]))
                add("filtered-logcat.log", root.parts["logcat"])
                add("framework-state.txt", root.parts["state"])
                add("render.json", renderReport(root.parts["render"]))
                add("layout-structure.json", layoutReport(root.parts["layout"]))
                add("report.json", report.put("sources", sources).toString(2))
            }
        } catch (error: Exception) {
            file.delete()
            throw error
        }
        return Archive(file, root.status == "granted")
    }

    fun share(context: Context, archive: Archive) {
        val uri = FileProvider.getUriForFile(context, "${BuildConfig.APPLICATION_ID}.diagnostics", archive.file)
        val send = Intent(Intent.ACTION_SEND).setType("application/zip")
            .putExtra(Intent.EXTRA_STREAM, uri)
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        send.clipData = ClipData.newUri(context.contentResolver, archive.file.name, uri)
        context.startActivity(Intent.createChooser(send, "分享诊断包").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
    }

    private fun packageInfo(pm: PackageManager, name: String, apkIdentity: Boolean): JSONObject {
        val info = try { pm.getPackageInfo(name, 0) } catch (_: PackageManager.NameNotFoundException) {
            return JSONObject().put("installed", false)
        }
        val result = JSONObject().put("installed", true).put("versionName", info.versionName)
            .put("versionCode", info.longVersionCode).put("lastUpdateTimeMs", info.lastUpdateTime)
            .put("installer", runCatching { pm.getInstallSourceInfo(name).installingPackageName }.getOrNull() ?: JSONObject.NULL)
            .put("splitNames", JSONArray(runCatching { info.splitNames.toList() }.getOrDefault(emptyList())))
        if (!apkIdentity) return result
        val app = info.applicationInfo ?: return result
        val apk = File(app.sourceDir)
        result.put("baseApkBytes", apk.length())
        result.put("baseApkSha256", runCatching {
            val digest = MessageDigest.getInstance("SHA-256")
            apk.inputStream().use { stream ->
                val buffer = ByteArray(128 * 1024)
                while (true) {
                    val count = stream.read(buffer)
                    if (count < 0) break
                    digest.update(buffer, 0, count)
                }
            }
            digest.digest().joinToString("") { "%02x".format(it) }
        }.getOrNull() ?: JSONObject.NULL)
        result.put("updateVersionCode", runCatching {
            ZipFile(apk).use { zip ->
                val entry = zip.getEntry("assets/ss.properties") ?: return@use null
                if (entry.size !in 1..65_536) return@use null
                zip.getInputStream(entry).use { stream ->
                    Properties().apply { load(stream) }.getProperty("update_version_code")?.takeIf { it.matches(Regex("[0-9]{1,16}")) }
                }
            }
        }.getOrNull() ?: JSONObject.NULL)
        if (name == HOST_PACKAGE) result.put("resourceTable", runCatching {
            HostResources.describe(pm.getResourcesForApplication(app))
        }.getOrNull() ?: JSONObject.NULL)
        return result
    }

    private fun scrub(s: String): String = s.replace(url, "[url]").replace(secret, "\$1=[redacted]")

    internal fun douyinCrashReport(raw: String?): String? {
        if (raw.isNullOrBlank()) return null
        val crashes = mutableListOf<MutableList<String>>()
        val active = mutableMapOf<String, MutableList<String>>()
        for (line in raw.lineSequence()) {
            val (time, pid, message) = crashLine.matchEntire(line)?.destructured ?: continue
            val text = message.trim()
            if (text.startsWith("FATAL EXCEPTION:")) active.remove(pid)
            val process = crashProcess.matchEntire(text)
            if (process != null) {
                active.remove(pid)
                val name = process.groupValues[1]
                if (process.groupValues[2] == pid && (name == HOST_PACKAGE || name.startsWith("$HOST_PACKAGE:"))) {
                    val stack = mutableListOf("$time Process: $name, PID: $pid")
                    active[pid] = stack
                    crashes += stack
                }
                continue
            }
            val stack = active[pid] ?: continue
            if (stack.size >= 41) continue
            val type = crashType.matchEntire(text)?.groupValues?.get(1)
            if (type != null) stack += type else if (crashFrame.matches(text)) stack += "    $text"
        }
        return crashes.takeLast(2).joinToString("\n\n") { it.joinToString("\n") }.ifBlank { null }
    }

    private fun renderReport(raw: String?): String? = runCatching {
        val source = JSONObject(raw ?: return null)
        JSONObject().apply { for (key in renderKeys) if (source.has(key)) put(key, source.get(key)) }.toString(2)
    }.getOrNull()

    private fun feedLayoutReport(raw: String?): String? {
        if (raw.isNullOrBlank()) return null
        val lines = raw.lineSequence().toList()
        val header = lines.firstOrNull()?.substringBefore("; candidates=")?.trim()
        val probeStart = lines.indexOfFirst { it.startsWith("sidebar-probe ") }
        val selected = buildList {
            header?.takeIf { it.isNotBlank() }?.let(::add)
            if (probeStart >= 0) addAll(lines.drop(probeStart).take(32))
        }
        return selected.joinToString("\n").take(8000).takeIf { it.isNotBlank() }
    }

    private fun layoutReport(raw: String?): String? = runCatching {
        val source = JSONObject(raw ?: return null)
        val nodes = source.optJSONArray("nodes") ?: return null
        val all = (0 until nodes.length()).mapNotNull { nodes.optJSONObject(it) }
        val byIndex = all.associateBy { it.optInt("index", -1) }
        val relevantResources = setOf("MainBottomTabContainer", "a99", "cta", "root_view", "BottomTab",
            "i4j", "i8+", "avatar_live_layout", "user_avatar", "follow_button", "music_entry", "music_cover",
            "gv8", "comment_action", "d_k", "share_action", "cu9")
        val selected = all.filter { node ->
            node.optString("resource").substringAfterLast('/') in relevantResources ||
                node.optString("class").contains("BottomTab") ||
                node.optString("class").contains("MainBottomTabContainer") ||
                node.optString("class").contains("LiveCircleView") ||
                node.optString("source") in setOf("surface", "texture", "image")
        }
        val retained = LinkedHashSet<Int>()
        for (node in selected) {
            var current: JSONObject? = node
            while (current != null) {
                val index = current.optInt("index", -1)
                if (index < 0 || !retained.add(index)) break
                current = byIndex[current.optInt("parent", -1)]
            }
        }
        val keys = listOf("index", "parent", "depth", "class", "id", "resource", "bounds", "xyxy",
            "visibility", "visibilityName", "isShown", "alpha", "selected", "activated", "clickable",
            "navLabel", "textColor", "source", "available", "listener", "viewSize", "surfaceFrame", "drawable")
        val structure = JSONArray()
        for (node in all) {
            if (node.optInt("index", -1) !in retained) continue
            structure.put(JSONObject().apply { for (key in keys) if (node.has(key)) put(key, node.get(key)) })
        }
        JSONObject().put("time", source.optLong("time")).put("version", source.optString("version"))
            .put("activity", source.optString("activity")).put("nodes", structure).toString(2)
    }.getOrNull()

    private fun readRoot(): RootResult {
        val su = listOf("/system/bin/su", "/system/xbin/su", "/debug_ramdisk/su").firstOrNull { File(it).canExecute() }
            ?: "su"
        // Android isolates package data by user. Only fixed filenames and package names reach the shell.
        val user = android.os.Process.myUid() / 100000
        val root = "/data/user/$user/$HOST_PACKAGE/files"
        val script = """
            [ "${'$'}(id -u)" = 0 ] || exit 13
            printf '%s\n' '==SLEEPY:state=='
            printf 'host_pid='; pidof $HOST_PACKAGE || echo unavailable
            for dir in /data/adb/lspd/log /data/adb/lspd/log.old; do
              [ ! -d "${'$'}dir" ] || printf 'log_directory=%s\n' "${'$'}dir"
            done
            for id in zygisk_lsposed rirulsposed zygisksu zygisknext; do
              f=/data/adb/modules/${'$'}id/module.prop
              [ ! -r "${'$'}f" ] || grep -E '^(id|version|versionCode)=' "${'$'}f"
            done
            db=/data/adb/lspd/config/modules_config.db
            if command -v sqlite3 >/dev/null && [ -r "${'$'}db" ]; then
              sqlite3 -readonly "${'$'}db" "SELECT 'module',module_pkg_name,user_id,enabled FROM modules_state WHERE module_pkg_name='${BuildConfig.APPLICATION_ID}' AND user_id=$user; SELECT 'scope',module_pkg_name,app_pkg_name,user_id FROM scope WHERE module_pkg_name='${BuildConfig.APPLICATION_ID}' AND app_pkg_name='$HOST_PACKAGE' AND user_id=$user;" 2>/dev/null || echo scope_query=unavailable
            else
              echo scope_query=unavailable
            fi
            printf '%s\n' '==SLEEPY:module=='
            for dir in /data/adb/lspd/log.old /data/adb/lspd/log; do
              ls -1t "${'$'}dir"/modules_*.log 2>/dev/null | head -n 1 | while IFS= read -r f; do
                tail -n 5000 "${'$'}f" | grep -F '[${BuildConfig.APPLICATION_ID},SleepyDouyin,' | grep -iE 'loaded|attach|resource profile|unrecognized|error|exception|failed|crash|surface' | tail -n 72 | cut -c 1-512
                grep -F 'Logd maybe crashed' "${'$'}f" | tail -n 4 | cut -c 1-256
              done
            done
            printf '%s\n' '==SLEEPY:framework=='
            for dir in /data/adb/lspd/log.old /data/adb/lspd/log; do
              ls -1t "${'$'}dir"/verbose_*.log 2>/dev/null | head -n 1 | while IFS= read -r f; do
                tail -n 5000 "${'$'}f" | grep -E 'SleepyDouyin|cold577\.sleepyliquid|ss\.android\.ugc\.aweme' | grep -iE 'inject|hook|scope|error|exception|failed|crash' | tail -n 48 | cut -c 1-512
              done
            done
            printf '%s\n' '==SLEEPY:crash=='
            logcat -d -b crash -t 600 -v threadtime 'AndroidRuntime:E' '*:S' 2>/dev/null | tail -n 240 | cut -c 1-512
            printf '%s\n' '==SLEEPY:logcat=='
            logcat -d -b main -t 1200 -v threadtime 'SleepyDouyin:V' 'LSPosed:V' 'LSPosed-Bridge:V' 'LSPosedFramework:V' '*:S' 2>/dev/null |
                grep -E 'SleepyDouyin|cold577\.sleepyliquid|ss\.android\.ugc\.aweme' | grep -iE 'fatal|exception|error|failed|crash|loaded|attach|source success|source unavailable' | tail -n 72 | cut -c 1-512
            printf '%s\n' '==SLEEPY:render=='
            [ ! -f '$root/sleepy-independent-render.json' ] || head -c 16384 '$root/sleepy-independent-render.json'
            printf '\n%s\n' '==SLEEPY:layout=='
            [ ! -f '$root/sleepy-independent-contract.json' ] || head -c 262144 '$root/sleepy-independent-contract.json'
            printf '\n%s\n' '==SLEEPY:end=='
        """.trimIndent()
        val process = try { ProcessBuilder(su, "-c", script).redirectErrorStream(true).start() }
            catch (_: Exception) { return RootResult("unavailable") }
        val reader = FutureTask {
            process.inputStream.use { stream ->
                val out = ByteArrayOutputStream()
                val buffer = ByteArray(8192)
                while (true) {
                    val n = stream.read(buffer)
                    if (n < 0) break
                    val kept = minOf(n, (2_500_000 - out.size()).coerceAtLeast(0))
                    if (kept > 0) out.write(buffer, 0, kept)
                }
                out.toString(Charsets.UTF_8.name())
            }
        }
        Thread(reader, "SleepyExportReader").apply { isDaemon = true }.start()
        return try {
            if (!process.waitFor(12, TimeUnit.SECONDS)) return RootResult("timed_out")
            val output = reader.get(2, TimeUnit.SECONDS)
            val marks = section.findAll(output).toList()
            if (marks.firstOrNull()?.groupValues?.get(1) != "state") return RootResult("denied_or_unavailable")
            val parts = marks.zipWithNext().associate { (mark, next) ->
                mark.groupValues[1] to output.substring(mark.range.last + 1, next.range.first).trim()
            }
            RootResult(if (marks.last().groupValues[1] == "end") "granted" else "partial", parts)
        } catch (_: Exception) {
            RootResult("read_failed")
        } finally {
            if (process.isAlive) process.destroyForcibly()
            reader.cancel(true)
        }
    }
}
