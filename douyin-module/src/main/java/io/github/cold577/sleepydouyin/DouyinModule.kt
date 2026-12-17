package io.github.cold577.sleepydouyin

import android.app.Activity
import android.app.Dialog
import android.graphics.Rect
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.util.Log
import android.view.SurfaceView
import android.view.TextureView
import android.view.View
import android.view.ViewGroup
import android.view.MotionEvent
import android.view.Window
import android.view.WindowManager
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

class DouyinModule : XposedModule() {
    private val adapters = WeakHashMap<Activity, HostGlassAdapter>()
    private var reportedAttach: Pair<DouyinCompatibility.AttachMode, String>? = null
    private val frameRates = WeakHashMap<View, GlassFrameRate>()
    private var shareHostActivity = WeakReference<Activity>(null)
    private val commentShareDialogs = WeakHashMap<Dialog, Unit>()
    private data class ChatView(val activity: WeakReference<Activity>, val view: WeakReference<View>)
    private val activeChats = WeakHashMap<Any, ChatView>()
    private val hookedCallbacks = ConcurrentHashMap.newKeySet<Method>()
    private val mainHandler = Handler(Looper.getMainLooper())
    private val playerPostPending = AtomicBoolean()
    private val sourceChangePending = AtomicBoolean()
    private val nativeCollectStates = WeakHashMap<View, Boolean>()
    private var collectStateHookAttempted = false
    private var commentMotionHookAttempted = false

    override fun onPackageReady(param: XposedModuleInterface.PackageReadyParam) {
        if (param.packageName != TARGET || !installed.compareAndSet(false, true)) return
        runCatching {
            HostAppearanceReader.connectFramework(getRemotePreferences(FrameworkSettingsPacket.GROUP))
        }.onFailure { log(Log.WARN, TAG, "framework settings listener unavailable", it) }
        val resolver = runCatching {
            VideoSurfaceResolver(param.classLoader)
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
        }.onFailure { log(Log.WARN, TAG, "live client observation unavailable", it) }
        runCatching { hookChatLifecycle(param.classLoader) }.onFailure {
            log(Log.WARN, TAG, "chat lifecycle observation unavailable", it)
        }
        runCatching { hookPlayerDispatchers(param.classLoader) }.onFailure {
            log(Log.WARN, TAG, "player event registration unavailable; initial samples only", it)
        }
        runCatching {
            if (Build.VERSION.SDK_INT >= 35) {
                val method = View::class.java.getMethod("setRequestedFrameRate", Float::class.javaPrimitiveType)
                hook(method).intercept { chain ->
                    val view = chain.thisObject as? View
                    if (view == null || !view.isAttachedToWindow || Looper.myLooper() != Looper.getMainLooper()) {
                        return@intercept chain.proceed()
                    }
                    val requested = chain.args[0] as Float
                    val replacement = frameRates[view.rootView]?.overrideViewVote(view, requested)
                    if (replacement == null) chain.proceed() else chain.proceed(arrayOf<Any>(replacement))
                }
            }
        }.onFailure { log(Log.WARN, TAG, "host per-view frame-rate interception unavailable", it) }
        runCatching {
            hook(Window::class.java.getMethod("setAttributes", WindowManager.LayoutParams::class.java)).intercept { chain ->
                val result = chain.proceed()
                if (Looper.myLooper() == Looper.getMainLooper()) {
                    val decor = (chain.thisObject as? Window)?.peekDecorView()
                    frameRates[decor]?.reassert()
                }
                result
            }
        }.onFailure { log(Log.WARN, TAG, "window frame-rate change observation unavailable", it) }
        runCatching {
            val fragment = Class.forName(ShareSheetAppearance.COMMENT_ACTION_FRAGMENT, false, param.classLoader)
            hook(fragment.getDeclaredMethod("onCreateDialog", Bundle::class.java)).intercept { chain ->
                val result = chain.proceed()
                if (result is Dialog && Looper.myLooper() == Looper.getMainLooper()) commentShareDialogs[result] = Unit
                result
            }
        }.onFailure { log(Log.WARN, TAG, "comment action sheet binding unavailable", it) }
        runCatching {
            hook(Dialog::class.java.getMethod("show")).intercept { chain ->
                val result = chain.proceed()
                val dialog = chain.thisObject as? Dialog
                if (dialog != null && dialog.isShowing && dialog.context.packageName == TARGET) {
                    if (Looper.myLooper() == Looper.getMainLooper()) runCatching {
                        ShareSheetAppearance.install(dialog, shareHostActivity.get(), resolver, dialog in commentShareDialogs)
                    }.onFailure { log(Log.WARN, TAG, "share sheet appearance unavailable", it) }
                    requestWindowRate(dialog.window, restoreOnDetach = true)
                }
                result
            }
            hook(Dialog::class.java.getDeclaredMethod("onStop")).intercept { chain ->
                restoreWindowRate((chain.thisObject as? Dialog)?.window)
                chain.proceed()
            }
        }.onFailure { log(Log.WARN, TAG, "dialog frame-rate observation unavailable", it) }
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
            if (activity?.packageName == TARGET) {
                shareHostActivity = WeakReference(activity)
                HostTrace.start(activity)
                HostTrace.record(activity, TraceKind.ACTIVITY_RESUME, activity.javaClass.name)
                requestWindowRate(activity.window)
                if (activity.isHostHome() || activity.javaClass.name in HOME_ACTIVITIES) {
                    attachHome(activity, resolver, param.classLoader)
                }
            }
            result
        }
        runCatching {
            hook(Activity::class.java.getDeclaredMethod("onPostResume")).intercept { chain ->
                val result = chain.proceed()
                val activity = chain.thisObject as? Activity
                if (activity?.packageName == TARGET && activity.isHostHome() && activity !in adapters) {
                    attachHome(activity, resolver, param.classLoader)
                }
                result
            }
        }.onFailure { log(Log.WARN, TAG, "post-resume adapter observation unavailable", it) }
        hook(Activity::class.java.getDeclaredMethod("onPause")).intercept { chain ->
            val activity = chain.thisObject as? Activity
            if (shareHostActivity.get() === activity) shareHostActivity.clear()
            if (activity?.packageName == TARGET) HostTrace.record(activity, TraceKind.ACTIVITY_PAUSE, activity.javaClass.name)
            restoreWindowRate(activity?.window)
            runCatching { adapters[activity]?.pause() }.onFailure {
                if (activity != null) HostTrace.error(activity, TraceKind.ADAPTER_PAUSE_ERROR, it)
                log(Log.ERROR, TAG, "adapter pause failed", it)
            }
            chain.proceed()
        }
        hook(Activity::class.java.getDeclaredMethod("dispatchTouchEvent", MotionEvent::class.java)).intercept { chain ->
            val activity = chain.thisObject as? Activity
            val event = chain.args[0] as? MotionEvent
            val consumed = if (activity != null && event != null) {
                runCatching { adapters[activity]?.touch(event) == true }.getOrDefault(false)
            } else false
            if (consumed) true else chain.proceed()
        }
        hook(View::class.java.getDeclaredMethod("performClick")).intercept { chain ->
            val view = chain.thisObject as? View
            if (view == null || Looper.myLooper() != Looper.getMainLooper()) return@intercept chain.proceed()
            val root = view.rootView
            val adapter = adapters.entries.firstOrNull { it.key.window.peekDecorView() === root }?.value
            if (adapter?.consumeActionClick(view) == true) true else chain.proceed()
        }
        hook(Activity::class.java.getDeclaredMethod("onDestroy")).intercept { chain ->
            val activity = chain.thisObject as? Activity
            if (activity?.packageName == TARGET) HostTrace.record(activity, TraceKind.ACTIVITY_DESTROY, activity.javaClass.name)
            restoreWindowRate(activity?.window)
            runCatching { adapters.remove(activity)?.close() }.onFailure { log(Log.ERROR, TAG, "adapter cleanup failed", it) }
            chain.proceed()
        }
        hook(Activity::class.java.getDeclaredMethod("onWindowFocusChanged", Boolean::class.javaPrimitiveType)).intercept { chain ->
            val result = chain.proceed()
            val activity = chain.thisObject as? Activity
            if (activity?.packageName == TARGET) {
                HostTrace.record(activity, TraceKind.FOCUS, activity.javaClass.name, (chain.args[0] == true).traceValue())
            }
            if (chain.args[0] == true) frameRates[activity?.window?.peekDecorView()]?.reassert()
            runCatching {
                adapters[activity]?.onWindowFocus(chain.args[0] == true)
            }.onFailure {
                if (activity != null) HostTrace.error(activity,
                    if (chain.args[0] == true) TraceKind.ADAPTER_RESUME_ERROR else TraceKind.ADAPTER_PAUSE_ERROR, it)
                log(Log.ERROR, TAG, "adapter focus transition failed", it)
            }
            result
        }
    }

    private fun Activity.isHostHome(): Boolean = generateSequence<Class<*>>(javaClass) { it.superclass }.any { it.name == MAIN }

    private fun chatViews(activity: Activity): List<View> = activeChats.values.mapNotNull { chat ->
        chat.view.get().takeIf { chat.activity.get() === activity }
    }

    private fun attachHome(activity: Activity, resolver: VideoSurfaceResolver?, loader: ClassLoader) {
        adapters[activity]?.let { adapter ->
            runCatching {
                adapter.setChatViews(chatViews(activity))
                adapter.resume()
            }.onFailure {
                HostTrace.error(activity, TraceKind.ADAPTER_RESUME_ERROR, it)
                log(Log.ERROR, TAG, "adapter resume failed", it)
            }
            return
        }
        runCatching {
            val host = activity.packageManager.getPackageInfo(TARGET, 0)
            val resources = activity.window.decorView.resources
            val article = activity.javaClass.name == ArticleGlassAdapter.ACTIVITY
            val splash = activity.javaClass.name == SPLASH
            val mapped = DouyinCompatibility.supports(host.versionName) && HostResources.compatible(resources, host.versionName)
            val mode = DouyinCompatibility.attachmentMode(host.versionName, mapped, activity.isHostHome())
            val summary = HostResources.describe(resources)
            val decision = mode to summary
            if (!splash && !article && reportedAttach != decision) {
                val outcome = ModuleSettings.reportAttach(activity, host, summary, mode,
                    frameworkName, resolver?.contractSummary() ?: "resolver unavailable")
                if (outcome == "ok") reportedAttach = decision
                else log(Log.WARN, TAG, "adapter decision report failed: $outcome")
            }
            if (mode == DouyinCompatibility.AttachMode.Native) {
                log(Log.WARN, TAG, "unrecognized target version=${host.versionName} code=${host.longVersionCode}; $summary")
                return@runCatching
            }
            val exact413 = mode == DouyinCompatibility.AttachMode.Mapped && host.longVersionCode == 410301L &&
                host.versionName == "41.3.0" && HostResources.matches(resources, "41.3.0") && !article && !splash
            if (exact413 && !commentMotionHookAttempted) {
                commentMotionHookAttempted = true
                runCatching { hookCommentVideoMotion(loader) }
            }
            if (exact413 && !collectStateHookAttempted) {
                collectStateHookAttempted = true
                runCatching { hookNativeCollectState(loader) }
                    .onFailure { log(Log.WARN, TAG, "native collect state unavailable", it) }
            }
            adapters.getOrPut(activity) {
                if (article) ArticleGlassAdapter(activity, ::reportRuntime)
                else if (mode == DouyinCompatibility.AttachMode.Mapped) {
                    DouyinAdapter(activity, frameworkName, resolver, nativeCollectStates::get, ::reportRuntime)
                } else {
                    DouyinAdapter(activity, frameworkName, null, { null }, ::reportRuntime, bottomLayoutOnly = true)
                }
            }.also { it.setChatViews(chatViews(activity)) }.resume()
        }.onFailure { log(Log.ERROR, TAG, "adapter attach failed; native UI retained", it) }
        if (activity.javaClass.name != SPLASH) {
            val weak = WeakReference(activity)
            for (delay in longArrayOf(700L, 2400L, 5500L)) {
                mainHandler.postDelayed({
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
    }

    private fun requestWindowRate(window: Window?, restoreOnDetach: Boolean = false) {
        if (window == null || Looper.myLooper() != Looper.getMainLooper()) return
        runCatching {
            frameRates.getOrPut(window.decorView) {
                GlassFrameRate(window, onDetached = if (restoreOnDetach) ({ restoreWindowRate(window) }) else null)
            }.apply()
        }.onFailure { log(Log.WARN, TAG, "window frame-rate request unavailable", it) }
    }

    private fun restoreWindowRate(window: Window?) {
        if (Looper.myLooper() != Looper.getMainLooper()) return
        runCatching { frameRates.remove(window?.peekDecorView())?.restore() }
    }

    private fun reportRuntime(message: String) {
        if (BuildConfig.DEBUG) log(Log.INFO, TAG, message)
    }

    private fun hookChatLifecycle(loader: ClassLoader) {
        val type = Class.forName("com.ss.android.ugc.aweme.im.business.chat.root.RipsChatRoomFragment", false, loader)
        val getActivity = type.getMethod("getActivity")
        val getView = type.getMethod("getView")
        for (name in listOf("onStart", "onStop")) {
            val method = type.getDeclaredMethod(name)
            hook(method).intercept { chain ->
                val fragment = chain.thisObject
                val activity = if (fragment != null) runCatching { getActivity.invoke(fragment) as? Activity }.getOrNull() else null
                val result = chain.proceed()
                if (fragment != null) runCatching {
                    val previous = activeChats.remove(fragment)?.activity?.get()
                    if (name == "onStart" && activity != null) {
                        (getView.invoke(fragment) as? View)?.let { view ->
                            activeChats[fragment] = ChatView(WeakReference(activity), WeakReference(view))
                        }
                    }
                    val owner = activity ?: previous
                    if (owner != null) adapters[owner]?.setChatViews(chatViews(owner))
                }.onFailure { log(Log.WARN, TAG, "chat visibility transition unavailable", it) }
                result
            }
        }
    }

    private fun hookCommentVideoMotion(loader: ClassLoader) {
        val service = loader.loadClass(
            "com.ss.android.ugc.aweme.feed.plato.business.contentconsumption.generalvideoscaling.VideoScaleServiceImpl",
        )
        val itemParams = loader.loadClass("com.ss.android.ugc.aweme.feed.model.VideoItemParams")
        val panelType = loader.loadClass("X.16Ff")
        val comment = panelType.getDeclaredField("COMMENT").get(null) ?: return
        val scaleParams = loader.loadClass("X.16Fi")
        val translationParams = loader.loadClass("X.16F8")
        val scale = service.getDeclaredMethod("LIZJ", itemParams, scaleParams)
        val translate = service.getDeclaredMethod("LIZ", itemParams, translationParams)
        val scalePanel = scaleParams.getDeclaredMethod("LIZJ")
        val translationPanel = translationParams.getDeclaredMethod("LIZLLL")
        for ((method, panelOf) in listOf(scale to scalePanel, translate to translationPanel)) {
            if (method.returnType != Void.TYPE || panelOf.returnType != panelType) continue
            hook(method).intercept { chain ->
                val translucent = HostAppearanceReader.last?.flag("comment_background")
                    ?: LayoutOptions.defaults.getValue("comment_background").toBoolean()
                val isComment = translucent && runCatching {
                    panelOf.invoke(chain.args[1]) === comment
                }.getOrDefault(false)
                if (isComment) null else chain.proceed()
            }
        }
    }

    private fun hookNativeCollectState(loader: ClassLoader) {
        val feedBinding = Class.forName("X.16wo", false, loader)
        val collectView = feedBinding.getMethod("LJII")
        if (!ImageView::class.java.isAssignableFrom(collectView.returnType)) return
        for ((name, selected) in mapOf("LIZLLL" to true, "LIZJ" to false)) {
            val method = feedBinding.getMethod(name, Boolean::class.javaPrimitiveType)
            if (method.returnType != Void.TYPE) continue
            hook(method).intercept { chain ->
                val result = chain.proceed()
                val binding = chain.thisObject
                if (binding != null && binding.javaClass === feedBinding) {
                    fun publish(target: Any) = runCatching {
                        val icon = collectView.invoke(target) as? ImageView
                        if (icon != null && nativeCollectStates.put(icon, selected) != selected) icon.invalidate()
                    }
                    if (Looper.myLooper() == Looper.getMainLooper()) publish(binding)
                    else {
                        val pending = WeakReference(binding)
                        mainHandler.post { pending.get()?.let { publish(it) } }
                    }
                }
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
        for (method in listenerClass.declaredMethods) {
            val name = method.name
            val stop = name in STOP_EVENTS
            if (!stop && name !in FRAME_REQUEST_EVENTS) continue
            if (Modifier.isAbstract(method.modifiers) || method.declaringClass.isInterface || !hookedCallbacks.add(method)) continue
            runCatching {
                hook(method).intercept { chain ->
                    val result = chain.proceed()
                    // Never log content IDs or other business arguments.
                    if (name in SOURCE_CHANGE_EVENTS) sourceChangePending.set(true)
                    if (playerPostPending.compareAndSet(false, true)) mainHandler.post {
                        playerPostPending.set(false)
                        val changed = sourceChangePending.getAndSet(false)
                        if (changed) frameRates.values.forEach { it.reassert() }
                        for (adapter in adapters.values.toList()) runCatching {
                            adapter.pulse(changed)
                        }.onFailure { log(Log.WARN, TAG, "source event handling failed", it) }
                    }
                    result
                }
            }.onFailure { log(Log.WARN, TAG, "callback unavailable: ${method.name}", it) }
        }
    }

    private fun dumpContract(activity: Activity) {
        val root = activity.window.decorView
        val ids = HostResources.ids(root.resources)
        val relevantIds = setOf(
            ids.authorAvatarRoot, ids.authorAvatar, ids.authorLiveAvatar, ids.followButton,
            ids.musicEntry, ids.musicCover, ids.like, ids.commentAction, ids.collect, ids.share,
            ids.bottomContainer, ids.bottomControls, ids.topContainer, ids.topChannels, ids.topIcon,
            ids.topLeftHost, ids.topRightHost, ids.bottomLabel, ids.dockDestination,
        ).filter { it != 0 }.toSet()
        val subtreeIds = setOf(
            ids.authorAvatarRoot, ids.authorAvatar, ids.authorLiveAvatar, ids.followButton,
            ids.musicEntry, ids.like, ids.commentAction, ids.collect, ids.share,
        ).filter { it != 0 }.toSet()
        val rows = ArrayList<JSONObject>()
        val selected = LinkedHashSet<Int>()
        var count = 0
        fun visit(view: View, parent: Int, depth: Int, inTargetSubtree: Boolean) {
            if (count >= 6000 || depth > 64 ||
                view.tag?.toString()?.startsWith("sleepy-independent-pane-") == true) return
            val bounds = Rect()
            val visible = view.getGlobalVisibleRect(bounds)
            if (!visible) {
                val location = IntArray(2)
                view.getLocationOnScreen(location)
                bounds.set(location[0], location[1], location[0] + view.width, location[1] + view.height)
            }
            val index = count++
            val resource = runCatching { view.resources.getResourceName(view.id) }.getOrNull()
            val simpleClass = view.javaClass.simpleName
            val bottomTab = simpleClass == "BottomTab" || simpleClass == "HomeTopTabItemViewNew"
            val liveAvatar = simpleClass.contains("LiveCircleView")
            val subtree = inTargetSubtree || view.id in subtreeIds || bottomTab || liveAvatar
            val mediaBounds = visible && bounds.width() > root.width * 0.55 && bounds.height() > root.height * 0.15
            val mediaSource = mediaBounds && (view is SurfaceView || view is TextureView || view is ImageView)
            val navLabel = (view as? TextView)?.text?.toString()?.takeIf { it in NAV_LABELS }
            val row = JSONObject().put("index", index).put("parent", parent).put("depth", depth)
                .put("class", view.javaClass.name).put("id", view.id).put("resource", resource)
                .put("xyxy", JSONArray(listOf(bounds.left, bounds.top, bounds.right, bounds.bottom)))
                .put("clickable", view.isClickable).put("selected", view.isSelected)
                .put("activated", view.isActivated).put("alpha", view.alpha)
                .put("visibility", view.visibility)
                .put("visibilityName", when (view.visibility) {
                    View.VISIBLE -> "VISIBLE"
                    View.INVISIBLE -> "INVISIBLE"
                    else -> "GONE"
                })
                .put("isShown", view.isShown)
            if (navLabel != null) {
                row.put("navLabel", navLabel).put("textColor", view.currentTextColor).put("textSize", view.textSize)
            }
            if (view is TextureView) {
                if (mediaSource || subtree) row.put("source", "texture").put("available", view.isAvailable)
                    .put("listener", view.surfaceTextureListener?.javaClass?.name)
            } else if (view is SurfaceView) {
                if (mediaSource || subtree) row.put("source", "surface").put("available", view.holder.surface.isValid)
                    .put("viewSize", JSONArray(listOf(view.width, view.height)))
                    .put("surfaceFrame", view.holder.surfaceFrame.toShortString())
            } else if (view is ImageView && mediaSource) {
                row.put("source", "image").put("drawable", view.drawable?.javaClass?.name)
            }
            rows.add(row)
            if (subtree || view.id in relevantIds || navLabel != null || mediaSource ||
                simpleClass.contains("MainBottomTabContainer")) selected.add(index)
            if (view is ViewGroup) for (i in 0 until view.childCount)
                visit(view.getChildAt(i), index, depth + 1, subtree)
        }
        visit(root, -1, 0, false)
        val byIndex = rows.associateBy { it.optInt("index", -1) }
        val retained = LinkedHashSet<Int>()
        for (selectedIndex in selected) {
            var current: JSONObject? = byIndex[selectedIndex]
            while (current != null) {
                val index = current.optInt("index", -1)
                if (index < 0 || !retained.add(index)) break
                current = byIndex[current.optInt("parent", -1)]
            }
        }
        val nodes = JSONArray()
        rows.filter { it.optInt("index", -1) in retained }.forEach(nodes::put)
        val result = JSONObject().put("target", TARGET).put("activity", activity.javaClass.name)
            .put("version", activity.packageManager.getPackageInfo(TARGET, 0).versionName)
            .put("time", System.currentTimeMillis()).put("nodeCount", count)
            .put("capturedNodeCount", nodes.length()).put("nodes", nodes)
        File(activity.filesDir, "sleepy-independent-contract.json").writeText(result.toString(2))
    }

    companion object {
        const val TARGET = "com.ss.android.ugc.aweme"
        const val MAIN = "com.ss.android.ugc.aweme.main.MainActivity"
        private const val SPLASH = "com.ss.android.ugc.aweme.splash.SplashActivity"
        private val HOME_ACTIVITIES = setOf(SPLASH, ArticleGlassAdapter.ACTIVITY)
        const val TAG = "SleepyDouyin"
        private val installed = AtomicBoolean(false)
        private val FRAME_REQUEST_EVENTS = setOf("onPlayProgressChange", "onPlaying", "onResumePlay", "onRenderFirstFrame", "onRenderFirstFrameFromResume", "onSeekEnd")
        private val SOURCE_CHANGE_EVENTS = setOf("onResumePlay", "onRenderFirstFrame", "onRenderFirstFrameFromResume")
        private val STOP_EVENTS = setOf("onPausePlay", "onPlayPause", "onPlayStop", "onPlayRelease", "onPlayFailed")
        val NAV_LABELS = setOf("首页", "商城", "朋友", "消息", "我", "推荐", "同城", "关注", "精选", "经验", "搜索", "热点", "直播", "团购", "短剧", "听抖音")
    }
}
