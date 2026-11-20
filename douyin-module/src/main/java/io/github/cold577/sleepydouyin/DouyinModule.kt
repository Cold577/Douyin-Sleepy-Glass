package io.github.cold577.sleepydouyin

import android.app.Activity
import android.graphics.Rect
import android.os.Handler
import android.os.Looper
import android.util.Log
import android.view.SurfaceView
import android.view.TextureView
import android.view.View
import android.view.ViewGroup
import android.view.MotionEvent
import android.widget.ImageView
import android.widget.TextView
import io.github.libxposed.api.XposedModule
import io.github.libxposed.api.XposedModuleInterface
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.lang.ref.WeakReference
import java.lang.reflect.Method
import java.lang.reflect.Modifier
import java.util.WeakHashMap
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicInteger

class DouyinModule : XposedModule() {
    private val adapters = WeakHashMap<Activity, HostGlassAdapter>()
    private var reportedAttach = false
    private val frameRates = WeakHashMap<Activity, GlassFrameRate>()
    private val activeChats = WeakHashMap<Any, WeakReference<Activity>>()
    private val hookedCallbacks = ConcurrentHashMap.newKeySet<Method>()
    private val mainHandler = Handler(Looper.getMainLooper())
    private val playerEvents = AtomicInteger()
    private val playerPostPending = AtomicBoolean()
    private val sourceChangePending = AtomicBoolean()

    override fun onPackageReady(param: XposedModuleInterface.PackageReadyParam) {
        if (param.packageName != TARGET || !param.isFirstPackage || !installed.compareAndSet(false, true)) return
        runCatching {
            HostAppearanceReader.connectFramework(getRemotePreferences(FrameworkSettingsPacket.GROUP))
        }.onFailure { log(Log.WARN, TAG, "framework settings listener unavailable", it) }
        log(Log.INFO, TAG, "independent adapter loaded; framework=$frameworkName module=${BuildConfig.VERSION_NAME}/${BuildConfig.VERSION_CODE}")
        val resolver = runCatching {
            VideoSurfaceResolver(param.classLoader).also { log(Log.INFO, TAG, it.contractSummary()) }
        }.onFailure {
            log(Log.WARN, TAG, "player Surface binding unavailable; direct-holder mode only", it)
        }.getOrNull()
        if (resolver != null) runCatching {
            val client = Class.forName("com.bytedance.android.livesdk.player.LivePlayerClient", false, param.classLoader)
            // Both methods were read from 41.0.0. Observe host-owned objects after the
            // original operation; never create a Surface or change player configuration.
            for (method in client.declaredMethods.filter { it.name == "LLLZZIL" || it.name == "getRenderView" }) {
                hook(method).intercept { chain ->
                    val result = chain.proceed()
                    chain.thisObject?.let { resolver.observeLiveClient(it) }
                    result
                }
            }
            log(Log.INFO, TAG, "live client Surface binding observation registered")
        }.onFailure { log(Log.WARN, TAG, "live client observation unavailable", it) }
        runCatching { hookChatLifecycle(param.classLoader) }.onFailure {
            log(Log.WARN, TAG, "chat lifecycle observation unavailable", it)
        }
        runCatching { hookPlayerDispatchers(param.classLoader) }.onFailure {
            log(Log.WARN, TAG, "player event registration unavailable; initial samples only", it)
        }
        runCatching {
            val presenter = Class.forName("com.ss.android.ugc.aweme.feed.search_article.nativecard.LongArticleMiniAppCardPresenter", false, param.classLoader)
            val getView = presenter.getMethod("getView")
            // Both attachment paths and the bind lifecycle are present in the
            // supplied APK. Observe their exact card owner after host behavior.
            for (method in presenter.declaredMethods.filter { it.name in setOf("onBindSafe", "LLLJ", "LLLJIL", "unBindSafe") }) {
                hook(method).intercept { chain ->
                    val unbinding = method.name == "unBindSafe"
                    val previousCard = if (unbinding) runCatching { getView.invoke(chain.thisObject) as? View }.getOrNull() else null
                    val result = chain.proceed()
                    runCatching {
                        val card = previousCard ?: chain.thisObject?.let { getView.invoke(it) } as? View
                        if (card != null) {
                            fun register() {
                                if (unbinding) ArticleCardSources.remove(card) else ArticleCardSources.register(card)
                                adapters.values.forEach { it.pulse(changed = true) }
                            }
                            if (Looper.myLooper() == Looper.getMainLooper()) register() else mainHandler.post { register() }
                        }
                    }.onFailure { log(Log.WARN, TAG, "article card source observation failed", it) }
                    result
                }
            }
        }.onFailure { log(Log.WARN, TAG, "article card source registration unavailable", it) }
        hook(Activity::class.java.getDeclaredMethod("onResume")).intercept { chain ->
            val result = chain.proceed()
            val activity = chain.thisObject as? Activity
            if (activity?.packageName == TARGET) runCatching {
                frameRates.getOrPut(activity) { GlassFrameRate(activity.window) }.apply()
            }.onFailure { log(Log.WARN, TAG, "window frame-rate request unavailable", it) }
            if (activity != null && activity.javaClass.name in HOME_ACTIVITIES) {
                runCatching {
                    val host = activity.packageManager.getPackageInfo(TARGET, 0)
                    val resources = activity.window.decorView.resources
                    val accepted = DouyinCompatibility.supports(host.versionName) && HostResources.matches(resources, host.versionName)
                    if (!reportedAttach) {
                        reportedAttach = true
                        val outcome = ModuleSettings.reportAttach(activity, host, HostResources.describe(resources), accepted,
                            frameworkName, resolver?.contractSummary() ?: "resolver unavailable")
                        log(Log.INFO, TAG, "startup report_attach=$outcome activity=${activity.javaClass.simpleName}")
                    }
                    if (accepted) {
                        if (activity !in adapters) log(Log.INFO, TAG,
                            "adapter attach host=${host.versionName} code=${host.longVersionCode}")
                        if (activity !in adapters) log(Log.INFO, TAG, HostResources.describe(resources))
                        adapters.getOrPut(activity) {
                            if (activity.javaClass.name == ArticleGlassAdapter.ACTIVITY) ArticleGlassAdapter(activity) { message -> log(Log.INFO, TAG, message) }
                            else DouyinAdapter(activity, frameworkName, resolver) { message -> log(Log.INFO, TAG, message) }
                        }.also { it.setChatVisible(activeChats.values.any { owner -> owner.get() === activity }) }.resume()
                    } else log(Log.WARN, TAG,
                        "unrecognized target version=${host.versionName} code=${host.longVersionCode}; " +
                            HostResources.describe(resources) + "; native UI retained")
                }.onFailure { log(Log.ERROR, TAG, "adapter attach failed; native UI retained", it) }
                val weak = WeakReference(activity)
                for (delay in longArrayOf(700L, 2400L, 5500L)) {
                    Handler(Looper.getMainLooper()).postDelayed({
                        val current = weak.get()
                        if (current != null && !current.isFinishing && !current.isDestroyed && current.hasWindowFocus() &&
                            HostAppearanceReader.last?.options?.get("feed_layout_diagnostics") == "true") {
                            runCatching { dumpContract(current) }.onFailure {
                                log(Log.ERROR, TAG, "contract scan failed", it)
                            }
                        }
                    }, delay)
                }
            }
            result
        }
        hook(Activity::class.java.getDeclaredMethod("onPause")).intercept { chain ->
            val activity = chain.thisObject as? Activity
            runCatching { frameRates[activity]?.restore() }
            runCatching { adapters[activity]?.pause() }.onFailure { log(Log.ERROR, TAG, "adapter pause failed", it) }
            chain.proceed()
        }
        hook(Activity::class.java.getDeclaredMethod("dispatchTouchEvent", MotionEvent::class.java)).intercept { chain ->
            val activity = chain.thisObject as? Activity
            val event = chain.args[0] as? MotionEvent
            if (activity != null && event != null) runCatching { adapters[activity]?.touch(event) }
            chain.proceed()
        }
        hook(Activity::class.java.getDeclaredMethod("onDestroy")).intercept { chain ->
            val activity = chain.thisObject as? Activity
            runCatching { frameRates.remove(activity)?.restore() }
            runCatching { adapters.remove(activity)?.close() }.onFailure { log(Log.ERROR, TAG, "adapter cleanup failed", it) }
            chain.proceed()
        }
        hook(Activity::class.java.getDeclaredMethod("onWindowFocusChanged", Boolean::class.javaPrimitiveType)).intercept { chain ->
            val result = chain.proceed()
            val activity = chain.thisObject as? Activity
            if (activity?.packageName == TARGET) runCatching {
                if (chain.args[0] == true) frameRates.getOrPut(activity) { GlassFrameRate(activity.window) }.apply()
                else frameRates[activity]?.restore()
            }.onFailure { log(Log.WARN, TAG, "window frame-rate transition unavailable", it) }
            runCatching {
                adapters[activity]?.onWindowFocus(chain.args[0] == true)
            }.onFailure { log(Log.ERROR, TAG, "adapter focus transition failed", it) }
            result
        }
    }

    private fun hookChatLifecycle(loader: ClassLoader) {
        val type = Class.forName("com.ss.android.ugc.aweme.im.business.chat.root.RipsChatRoomFragment", false, loader)
        val getActivity = type.getMethod("getActivity")
        for (name in listOf("onStart", "onStop")) {
            val method = type.getDeclaredMethod(name)
            hook(method).intercept { chain ->
                val fragment = chain.thisObject
                val activity = if (fragment != null) runCatching { getActivity.invoke(fragment) as? Activity }.getOrNull() else null
                val result = chain.proceed()
                if (fragment != null) runCatching {
                    if (name == "onStart" && activity != null) activeChats[fragment] = WeakReference(activity)
                    val previous = if (name == "onStop") activeChats.remove(fragment)?.get() else null
                    val owner = activity ?: previous
                    if (owner != null) adapters[owner]?.setChatVisible(activeChats.values.any { it.get() === owner })
                }.onFailure { log(Log.WARN, TAG, "chat visibility transition unavailable", it) }
                result
            }
        }
    }

    private fun hookPlayerDispatchers(loader: ClassLoader) {
        // Both concrete dispatchers are present in the supplied 41.0.0 APK. The legacy
        // FeedPlayerWrapper registration methods are not used by this device's feed path.
        for (name in listOf(
            "com.ss.android.ugc.aweme.o.oplayer.util.DIPlayListenerDispatcher",
            "com.ss.android.ugc.aweme.video.simplayer.listener.base.OnUIPlayListenerList"
        )) {
            runCatching { hookListenerClass(Class.forName(name, false, loader)) }
                .onFailure { log(Log.WARN, TAG, "dispatcher unavailable: $name", it) }
        }
    }

    private fun hookListenerClass(listenerClass: Class<*>) {
        var added = 0
        for (method in listenerClass.declaredMethods) {
            val name = method.name
            val stop = name in STOP_EVENTS
            if (!stop && name !in FRAME_REQUEST_EVENTS) continue
            if (Modifier.isAbstract(method.modifiers) || method.declaringClass.isInterface || !hookedCallbacks.add(method)) continue
            runCatching {
                hook(method).intercept { chain ->
                    val result = chain.proceed()
                    val event = playerEvents.incrementAndGet()
                    if (event == 1 || event % 120 == 0) log(Log.INFO, TAG, "player event=$name count=$event")
                    // Never log content IDs or other business arguments.
                    if (name in SOURCE_CHANGE_EVENTS) sourceChangePending.set(true)
                    if (playerPostPending.compareAndSet(false, true)) mainHandler.post {
                        playerPostPending.set(false)
                        val changed = sourceChangePending.getAndSet(false)
                        for (adapter in adapters.values.toList()) runCatching {
                            adapter.pulse(changed)
                        }.onFailure { log(Log.WARN, TAG, "source event handling failed", it) }
                    }
                    result
                }
                added++
            }.onFailure { log(Log.WARN, TAG, "callback unavailable: ${method.name}", it) }
        }
        if (added > 0) log(Log.INFO, TAG, "dispatcher mapped class=${listenerClass.name} callbacks=$added")
    }

    private fun dumpContract(activity: Activity) {
        val root = activity.window.decorView
        val nodes = JSONArray()
        var count = 0
        fun visit(view: View, parent: Int, depth: Int) {
            if (count >= 6000 || depth > 64 || view.visibility != View.VISIBLE || view.alpha <= 0f ||
                view.tag?.toString()?.startsWith("sleepy-independent-pane-") == true) return
            val bounds = Rect()
            if (!view.getGlobalVisibleRect(bounds)) return
            val index = count++
            val row = JSONObject().put("index", index).put("parent", parent).put("depth", depth)
                .put("class", view.javaClass.name).put("id", view.id)
                .put("resource", runCatching { view.resources.getResourceName(view.id) }.getOrNull())
                .put("xyxy", JSONArray(listOf(bounds.left, bounds.top, bounds.right, bounds.bottom)))
                .put("background", view.background?.javaClass?.name).put("clickable", view.isClickable)
                .put("selected", view.isSelected).put("activated", view.isActivated).put("alpha", view.alpha)
                .put("visibility", view.visibility).put("isShown", view.isShown)
                .put("backgroundColor", (view.background as? android.graphics.drawable.ColorDrawable)?.color)
                .put("layoutSize", JSONArray(listOf(view.layoutParams?.width, view.layoutParams?.height)))
                .put("padding", JSONArray(listOf(view.paddingLeft, view.paddingTop, view.paddingRight, view.paddingBottom)))
            (view.layoutParams as? ViewGroup.MarginLayoutParams)?.let {
                row.put("margins", JSONArray(listOf(it.leftMargin, it.topMargin, it.rightMargin, it.bottomMargin)))
            }
            (view.layoutParams as? android.widget.RelativeLayout.LayoutParams)?.let {
                row.put("relativeRules", JSONArray(it.rules.toList()))
            }
            if (view is TextureView) {
                row.put("source", "texture").put("available", view.isAvailable)
                    .put("listener", view.surfaceTextureListener?.javaClass?.name)
            } else if (view is SurfaceView) {
                row.put("source", "surface").put("available", view.holder.surface.isValid)
                    .put("viewSize", JSONArray(listOf(view.width, view.height)))
                    .put("surfaceFrame", view.holder.surfaceFrame.toShortString())
            } else if (view is ImageView && bounds.width() > root.width * 0.55 && bounds.height() > root.height * 0.15) {
                row.put("source", "image").put("drawable", view.drawable?.javaClass?.name)
            }
            if (view is TextView && view.text.toString() in NAV_LABELS) row.put("navLabel", view.text.toString())
                .put("textColor", view.currentTextColor).put("textSize", view.textSize)
                .put("bold", view.typeface?.isBold).put("fakeBold", view.paint.isFakeBoldText)
            nodes.put(row)
            if (view is ViewGroup) for (i in 0 until view.childCount) visit(view.getChildAt(i), index, depth + 1)
        }
        visit(root, -1, 0)
        val result = JSONObject().put("target", TARGET).put("activity", activity.javaClass.name)
            .put("version", activity.packageManager.getPackageInfo(TARGET, 0).versionName)
            .put("time", System.currentTimeMillis()).put("nodes", nodes)
        File(activity.filesDir, "sleepy-independent-contract.json").writeText(result.toString(2))
        log(Log.INFO, TAG, "contract saved; nodes=$count sources=" + (0 until nodes.length()).count {
            nodes.getJSONObject(it).has("source")
        })
    }

    companion object {
        const val TARGET = "com.ss.android.ugc.aweme"
        const val MAIN = "com.ss.android.ugc.aweme.main.MainActivity"
        private val HOME_ACTIVITIES = setOf(MAIN, "com.ss.android.ugc.aweme.splash.SplashActivity", ArticleGlassAdapter.ACTIVITY)
        const val TAG = "SleepyDouyin"
        private val installed = AtomicBoolean(false)
        private val FRAME_REQUEST_EVENTS = setOf("onPlayProgressChange", "onPlaying", "onResumePlay", "onRenderFirstFrame", "onRenderFirstFrameFromResume", "onSeekEnd")
        private val SOURCE_CHANGE_EVENTS = setOf("onResumePlay", "onRenderFirstFrame", "onRenderFirstFrameFromResume")
        private val STOP_EVENTS = setOf("onPausePlay", "onPlayPause", "onPlayStop", "onPlayRelease", "onPlayFailed")
        val NAV_LABELS = setOf("首页", "商城", "朋友", "消息", "我", "推荐", "同城", "关注", "精选", "经验", "搜索", "热点", "直播", "团购", "短剧", "听抖音")
    }
}
