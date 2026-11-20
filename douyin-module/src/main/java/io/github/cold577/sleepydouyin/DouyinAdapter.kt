package io.github.cold577.sleepydouyin

import android.app.Activity
import android.graphics.Rect
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.MotionEvent
import android.view.SurfaceView
import android.view.TextureView
import android.view.View
import android.view.ViewGroup
import android.view.ViewConfiguration
import android.view.ViewTreeObserver
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.TextView
import java.io.File
import org.json.JSONObject
import kotlin.math.abs

/** Version-scoped host adapter, discovered from the supplied APK and the device's view contract. */
internal class DouyinAdapter(private val activity: Activity, private val framework: String, resolver: VideoSurfaceResolver?, private val report: (String) -> Unit) : HostGlassAdapter {
    private val root = activity.window.decorView
    private val hostIds = HostResources.ids(root.resources)
    private val hostPackage = activity.packageManager.getPackageInfo(DouyinModule.TARGET, 0)
    private val presentation = HostPresentationGate(root)
    private val handler = Handler(Looper.getMainLooper())
    private val sampler = VideoSampler(root, ::saveStatus, resolver, ::watchSources)
    private val edgeLayout = FeedEdgeLayout { mutation -> if (touchHeld) traceInteraction(mutation) }
    private val feedSuggestions = FeedSuggestionVisibility()
    private val feedEntries = FeedEntryVisibility(hostIds)
    private val feedSidebar = FeedSidebarGlass(activity, hostIds)
    private val systemNavigation = SystemNavigationLayout(activity.window)
    private val topLayout = TopBarLayout()
    private val drawer = ChannelDrawer(activity) { scheduleScan(0); sampler.request() }
    private val diagnostics = RenderDiagnostics(activity.filesDir)
    private val frameMetrics = HostFrameMetrics(activity.window)
    private var appearance = HostAppearanceReader.last ?: ModuleSettings.Appearance()
    private var settingsReady = HostAppearanceReader.last != null
    private var settingsEpoch = 0
    private var settingsLoadPending = false
    private var settingsReloadRequested = false
    private val retrySettings = Runnable { loadSettings() }
    private val settingsObserver: () -> Unit = { loadSettings() }
    private fun loadSettings() {
        if (!active || closed) return
        if (settingsLoadPending) { settingsReloadRequested = true; return }
        handler.removeCallbacks(retrySettings)
        settingsLoadPending = true
        val epoch = settingsEpoch
        HostAppearanceReader.load(activity, { message -> handler.post { traceStartup(message) } }) { value ->
            settingsLoadPending = false
            if (closed || !active) return@load
            if (epoch != settingsEpoch) { loadSettings(); return@load }
            if (value != null) {
                appearance = value
                settingsReady = true
                scheduleScan(0)
            } else {
                handler.postDelayed(retrySettings, 5000)
            }
            if (settingsReloadRequested) { settingsReloadRequested = false; loadSettings() }
        }
    }
    private val startupStages = HashSet<String>()
    private fun traceStartup(message: String) {
        if (startupStages.size < 24 && startupStages.add(message)) report("startup $message")
    }
    private var reportedLabels: Set<String> = emptySet()
    private var lastRuntimeReportAt = 0L
    private var reportedRuntime: Pair<Boolean, Boolean>? = null
    private var lastFeedLayoutReportAt = 0L
    private var lastFeedLayoutReport = ""
    private var bottom: GlassPane? = null
    private var bottomBinding: HostDockBinding? = null
    private var channelBinding: HostDockBinding? = null
    private var actionScene: View? = null
    // All three top parts follow host channel chrome, never their individual media crops.
    private val topAppearance = PaneAppearance(sampleMedia = false)
    private val topPanes = linkedMapOf<String, GlassPane>()
    private val top: GlassPane? get() = topPanes.values.firstOrNull()
    private var active = false
    private var closed = false
    private var layoutObserver: ViewTreeObserver? = null
    private var touchX = 0f
    private var touchY = 0f
    private var carouselGesture = false
    private var gestureEligible = false
    private var verticalGesture = false
    private var horizontalGesture = false
    private var verticalFromFeed = false
    private var touchHeld = false
    private var interactionStarted = 0L
    private var lastInteractionFrame = 0L
    private val interactionTrace = org.json.JSONArray()
    private var lastInteractionGeometry = ""
    private var scanDue = Long.MAX_VALUE
    private var watchedPagers: List<ViewGroup> = emptyList()
    private var pagerGeometry = 0L
    private var settleUntil = 0L
    private var lastScanAt = 0L
    private var scanCount = 0
    private var scanCostNs = 0L
    private var scanMaxNs = 0L
    private val settleScan = Runnable { scheduleScan(0) }
    private val scan = Runnable {
        scanDue = Long.MAX_VALUE
        if (active) {
            if (sampler.isCarouselMoving()) scheduleScan(150) else {
                val start = SystemClock.elapsedRealtimeNanos()
                lastScanAt = SystemClock.uptimeMillis()
                runCatching { discover() }.onFailure { saveStatus("discover failed: $it") }
                val cost = SystemClock.elapsedRealtimeNanos() - start
                scanCount++; scanCostNs += cost; scanMaxNs = maxOf(scanMaxNs, cost)
            }
        }
    }
    private val layoutListener = ViewTreeObserver.OnGlobalLayoutListener {
        presentation.onHostLayout()
        updatePresentation()
        scheduleScan(180)
    }
    private val drawListener = ViewTreeObserver.OnPreDrawListener {
        feedEntries.refresh()
        presentation.refreshChatVisibility()
        updatePresentation()
        if (appearance.diagnostics && touchHeld && SystemClock.uptimeMillis() - lastInteractionFrame >= 80) {
            lastInteractionFrame = SystemClock.uptimeMillis()
            val geometry = interactionGeometry()
            if (geometry != lastInteractionGeometry) {
                lastInteractionGeometry = geometry
                traceInteraction("geometry $geometry")
            }
        }
        bottomBinding?.refresh()
        channelBinding?.refresh()
        if (topPanes.isNotEmpty()) topLayout.updateForeground(topIsDark())
        topPanes.values.forEach { it.syncPlacement() }
        bottom?.syncPlacement()
        drawer.pane?.syncPlacement()
        feedSidebar.syncPlacement()
        // The three top panes share one native container. Clear it once per draw.
        top?.refreshNativeFills()
        bottom?.refreshNativeFills()
        watchSources()
        if (!presentation.hidden) sampler.onHostDraw()
        true
    }
    private var stationaryFeedTouch = false
    private var holdingPlayback = false
    private val holdPlayback = Runnable {
        if (active && stationaryFeedTouch) {
            holdingPlayback = true
            sampler.holdPlaybackBackdrop(true)
        }
    }
    private val reconcileFocus = Runnable { if (!root.hasWindowFocus() && !stationaryFeedTouch) pause() }
    private val focusListener = ViewTreeObserver.OnWindowFocusChangeListener { focused ->
        onWindowFocus(focused)
    }
    init { root.viewTreeObserver.addOnWindowFocusChangeListener(focusListener) }

    // Also called from sampling ticks: video Surface updates need not invalidate the host view tree.
    private fun watchSources() {
        var geometry = 17L
        fun mix(value: Int) { geometry = geometry * 31 + value }
        for (pager in watchedPagers) {
            mix(System.identityHashCode(pager)); mix(pager.scrollY); mix(pager.scrollX)
            mix(pager.translationY.toInt()); mix(pager.translationX.toInt()); mix(pager.childCount)
            for (index in 0 until pager.childCount) {
                val child = pager.getChildAt(index)
                mix(System.identityHashCode(child)); mix(child.top); mix(child.left)
                mix(child.translationY.toInt()); mix(child.translationX.toInt()); mix(child.visibility)
            }
        }
        val now = SystemClock.uptimeMillis()
        if (geometry != pagerGeometry) {
            pagerGeometry = geometry
            settleUntil = now + 400
            // Geometry follows every host frame in VideoSampler. Full discovery
            // traverses thousands of host views and should not compete at 30Hz.
            scheduleScan((80 - (now - lastScanAt)).coerceAtLeast(0))
        } else if (sampler.needsSourceDiscovery() && now - lastScanAt >= 48 || now < settleUntil && now - lastScanAt >= 64 ||
            now - lastScanAt >= 750) scheduleScan(0)
    }

    private fun topIsDark(): Boolean = topAppearance.dark.value

    private fun updatePresentation() {
        val shown = !presentation.hidden
        topPanes.values.forEach { it.setPresentationVisible(shown) }
        bottom?.setPresentationVisible(shown)
        feedSidebar.setPresentationVisible(shown)
        if (shown) sampler.resume() else {
            drawer.close(immediate = true)
            sampler.pause()
        }
    }

    override fun setChatVisible(visible: Boolean) {
        presentation.setChatVisible(visible)
        if (active && !closed) {
            updatePresentation()
            if (!visible) scheduleScan(0)
        }
    }

    override fun onWindowFocus(focused: Boolean) {
        handler.removeCallbacks(reconcileFocus)
        if (focused) { resume(); sampler.request() }
        else if (!stationaryFeedTouch) pause()
    }

    private fun endPlaybackHold() {
        if (!stationaryFeedTouch && !holdingPlayback) return
        stationaryFeedTouch = false
        handler.removeCallbacks(holdPlayback)
        if (holdingPlayback) {
            holdingPlayback = false
            sampler.holdPlaybackBackdrop(false)
            scheduleScan(0)
        }
        if (!root.hasWindowFocus()) {
            handler.removeCallbacks(reconcileFocus)
            handler.postDelayed(reconcileFocus, 160L)
        }
    }

    override fun resume() {
        if (closed || active) return
        if (touchHeld) traceInteraction("resume focus=${root.hasWindowFocus()}")
        active = true
        lastRuntimeReportAt = 0L
        ++settingsEpoch
        HostAppearanceReader.observe(settingsObserver)
        loadSettings()
        presentation.onHostLayout()
        sampler.resume()
        updatePresentation()
        frameMetrics.resume()
        topPanes.values.forEach { it.resumePane() }
        bottom?.resumePane()
        feedSidebar.resumePane()
        if (layoutObserver?.isAlive != true) {
            layoutObserver = root.viewTreeObserver.also {
                it.addOnGlobalLayoutListener(layoutListener)
                it.addOnPreDrawListener(drawListener)
            }
        }
        scheduleScan(if (bottom == null) 200 else 0)
    }

    override fun pause() {
        if (!active) return
        if (touchHeld) traceInteraction("pause focus=${root.hasWindowFocus()}")
        active = false
        stationaryFeedTouch = false
        holdingPlayback = false
        touchHeld = false
        handler.removeCallbacks(holdPlayback)
        handler.removeCallbacks(reconcileFocus)
        sampler.holdPlaybackBackdrop(false)
        HostAppearanceReader.unobserve(settingsObserver)
        handler.removeCallbacks(retrySettings)
        topLayout.cancelPress()
        drawer.close(immediate = true)
        handler.removeCallbacks(scan)
        handler.removeCallbacks(settleScan)
        scanDue = Long.MAX_VALUE
        sampler.pause()
        frameMetrics.pause()
        // A comment/speed overlay can take focus during the native media animation.
        // Keep the established viewport: restoring pager rules or window insets here
        // changes the animation's coordinate space halfway through. Restore only
        // when the feature is disabled or this adapter is destroyed.
        topPanes.values.forEach { it.suspendPane() }
        bottom?.suspendPane()
        feedSidebar.suspendPane()
        layoutObserver?.takeIf { it.isAlive }?.let {
            it.removeOnGlobalLayoutListener(layoutListener)
            it.removeOnPreDrawListener(drawListener)
        }
        layoutObserver = null
    }

    override fun close() {
        if (closed) return
        pause()
        closed = true
        actionScene = null
        if (root.viewTreeObserver.isAlive) root.viewTreeObserver.removeOnWindowFocusChangeListener(focusListener)
        sampler.configure(null, emptyList())
        feedSuggestions.restore()
        feedEntries.restore()
        feedSidebar.close()
        edgeLayout.restore()
        systemNavigation.restore()
        topLayout.restore()
        channelBinding?.close(); channelBinding = null
        bottomBinding?.close(); bottomBinding = null
        topPanes.values.forEach { it.close() }
        topPanes.clear()
        bottom?.close()
        bottom = null
        diagnostics.close()
        frameMetrics.close()
    }

    override fun pulse(changed: Boolean) {
        if (Looper.myLooper() != Looper.getMainLooper()) { handler.post { pulse(changed) }; return }
        if (active) {
            if (changed) sampler.sourceChanged()
            if (changed || sampler.needsSourceDiscovery()) scheduleScan(0)
            sampler.pulse()
        }
    }
    override fun stopBurst() { sampler.stopBurst() }

    override fun touch(event: MotionEvent) {
        topLayout.touch(event)
        when (event.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                // A new gesture supersedes the previous gesture's settling probes.
                // Reusing one cancellable task prevents rapid swipes stacking scans.
                handler.removeCallbacks(settleScan)
                endPlaybackHold()
                touchHeld = true
                interactionStarted = SystemClock.uptimeMillis()
                while (interactionTrace.length() > 0) interactionTrace.remove(0)
                if (appearance.diagnostics) {
                    lastInteractionGeometry = interactionGeometry()
                    traceInteraction("down geometry=$lastInteractionGeometry")
                }
                touchX = event.rawX; touchY = event.rawY
                carouselGesture = false
                verticalGesture = false
                horizontalGesture = false
                val topEdge = top?.bounds()?.bottom ?: 0
                val bottomEdge = bottom?.bounds()?.top ?: root.height
                gestureEligible = sampler.isPhotoPage() && touchY > topEdge && touchY < bottomEdge
                verticalFromFeed = !presentation.hidden && bottomBinding?.isHomeDestination() != false &&
                    sampler.hasFeedMedia() && touchY > topEdge && touchY < bottomEdge &&
                    bottom?.containsDockTouch(touchX, touchY) != true
                stationaryFeedTouch = !sampler.isPhotoPage() && !presentation.hidden &&
                    bottomBinding?.isHomeDestination() == true && touchY > topEdge && touchY < bottomEdge
                if (stationaryFeedTouch) handler.postDelayed(holdPlayback,
                    (ViewConfiguration.getLongPressTimeout().toLong() - 32L).coerceAtLeast(0L))
            }
            MotionEvent.ACTION_MOVE -> {
                val dx = abs(event.rawX - touchX)
                val dy = abs(event.rawY - touchY)
                if (stationaryFeedTouch && maxOf(dx, dy) > ViewConfiguration.get(root.context).scaledTouchSlop)
                    endPlaybackHold()
                val directionThreshold = 12 * root.resources.displayMetrics.density
                if (!verticalGesture && dx > directionThreshold && dx > dy * 1.3f) horizontalGesture = true
                if (!horizontalGesture && dy > dx * 1.3f && dy > directionThreshold) {
                    if (!verticalGesture) sampler.feedMotion(true, inFeed = verticalFromFeed)
                    verticalGesture = true
                    scheduleScan((50 - (SystemClock.uptimeMillis() - lastScanAt)).coerceAtLeast(0))
                }
                if (gestureEligible && !carouselGesture) {
                if (dy > dx && dy > 12 * root.resources.displayMetrics.density) gestureEligible = false
                if (dx > 12 * root.resources.displayMetrics.density && dx > dy * 1.3f) {
                    carouselGesture = true
                    sampler.carouselMotion(true)
                }
                }
            }
            MotionEvent.ACTION_POINTER_DOWN -> endPlaybackHold()
            MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                endPlaybackHold()
                if (appearance.diagnostics) traceInteraction("release action=${event.actionMasked} geometry=${interactionGeometry()}")
                if (appearance.diagnostics && SystemClock.uptimeMillis() - interactionStarted > 450) runCatching {
                    File(activity.filesDir, "sleepy-longpress-layout.json").writeText(JSONObject()
                        .put("version", BuildConfig.VERSION_NAME).put("events", interactionTrace).toString(2))
                }
                touchHeld = false
                if (carouselGesture) { sampler.carouselMotion(false); scheduleScan(32) }
                if (verticalGesture) {
                    sampler.feedMotion(false)
                    settleUntil = SystemClock.uptimeMillis() + 650
                    scheduleScan(0)
                    handler.removeCallbacks(settleScan)
                    for (delay in longArrayOf(80, 180, 360, 650)) handler.postDelayed(settleScan, delay)
                }
                carouselGesture = false; gestureEligible = false
                verticalGesture = false
            }
        }
    }

    private fun traceInteraction(message: String) {
        if (!appearance.diagnostics) return
        if (interactionTrace.length() < 240) interactionTrace.put(JSONObject()
            .put("ms", SystemClock.uptimeMillis() - interactionStarted).put("event", message))
    }

    private fun interactionGeometry(): String {
        val parts = ArrayList<String>()
        fun visit(node: View) {
            if (node.visibility != View.VISIBLE || node.tag?.toString()?.startsWith("sleepy-independent-pane-") == true) return
            if (node is SurfaceView || node is TextureView || node.javaClass.simpleName == "RTViewPager") {
                val bounds = Rect()
                if (node.getGlobalVisibleRect(bounds) && bounds.width() > root.width / 2) parts.add(
                    "${node.javaClass.simpleName}@${System.identityHashCode(node)}:${bounds.toShortString()}:" +
                        "${node.width}x${node.height}:s=${node.scaleX},${node.scaleY}:t=${node.translationX},${node.translationY}")
            }
            if (node is ViewGroup) for (i in 0 until node.childCount) visit(node.getChildAt(i))
        }
        visit(root)
        return parts.joinToString(";")
    }

    private fun scheduleScan(delay: Long) {
        if (!active) return
        val due = SystemClock.uptimeMillis() + delay
        if (handler.hasCallbacks(scan)) {
            if (scanDue <= due) return
            handler.removeCallbacks(scan)
        }
        scanDue = due
        handler.postDelayed(scan, delay)
    }

    private fun discover() {
        // Keep the existing pane and pixels through the native long-press layout transition.
        if (holdingPlayback) return
        if (!settingsReady || !root.hasWindowFocus() || activity.isDestroyed) {
            traceStartup("discover_wait settings=$settingsReady focused=${root.hasWindowFocus()} destroyed=${activity.isDestroyed}")
            return
        }
        sampler.setRenderingOptions(appearance)
        traceStartup("discover_entered")
        val nodes = ArrayList<View>()
        val sourceNodes = ArrayList<View>()
        val visibleBounds = Rect()
        fun visit(node: View, parentVisible: Boolean = true) {
            if (sourceNodes.size >= 6000 || node.visibility != View.VISIBLE || node.alpha <= 0f ||
                node.tag?.toString()?.startsWith("sleepy-independent-pane-") == true) return
            // Retain attached incoming feed sources even while clipped offscreen.
            // Only visible nodes participate in host layout/navigation discovery.
            sourceNodes.add(node)
            val visible = parentVisible && node.getGlobalVisibleRect(visibleBounds)
            if (visible) nodes.add(node)
            if (node is ViewGroup) for (i in 0 until node.childCount) visit(node.getChildAt(i), visible)
        }
        visit(root)
        watchedPagers = nodes.filterIsInstance<ViewGroup>().filter {
            it.javaClass.name == "com.ss.android.ugc.aweme.common.widget.RTViewPager" ||
                it.javaClass.name == "com.ss.android.ugc.aweme.homepage.perfopt.switchsmooth.ui.RTMainFlippableViewPager"
        }
        presentation.update(nodes)
        if (!touchHeld) {
            feedSuggestions.update(nodes, appearance.flag("hide_feed_suggestions"), appearance.flag("hide_feed_collections"))
            feedEntries.update(nodes, appearance.flag("hide_avatar_daily"), appearance.flag("hide_feed_listen"))
        }
        if (!appearance.flag("top_drawer") || !appearance.topGlass || appearance.topMode == "hidden") drawer.close()
        updatePresentation()
        if (presentation.hidden) {
            traceStartup("discover_hidden_by_presentation")
            drawer.close()
            // The host owns the comment transition. Keep the established feed
            // viewport throughout opening/closing; restoring it here changes the
            // animation's coordinate space and forces a second resize on return.
            scheduleScan(160)
            return
        }
        val freezeLayout = presentation.layoutFrozen || touchHeld
        val bottomBar = nodes.firstOrNull { it.javaClass.name == BOTTOM } as? FrameLayout
        if (appearance.immersiveNavigation && !freezeLayout) systemNavigation.apply(bottomBar, bottom?.appearance?.dark?.value ?: true)
        else if (!appearance.immersiveNavigation) systemNavigation.restore()
        // APK 41.0.0: a9= contains cfd (native backdrop) then cu9 (native controls).
        // Mount above cfd so host background updates cannot cover our material.
        val bottomContainer = bottomBar?.findViewById<FrameLayout>(hostIds.bottomContainer)
            ?: bottom?.container?.takeIf { it.isAttachedToWindow }
        val bottomControls = bottomContainer?.findViewById<View>(hostIds.bottomControls)
        // Speed press temporarily fades native bars. Retain their attached owners;
        // an invisible animation frame is not a page removal or a settings change.
        val title = (nodes.firstOrNull { it.javaClass.name == TITLE } ?: top?.container?.takeIf { it.isAttachedToWindow }
            ?.let { generateSequence<View>(it) { node -> node.parent as? View }.firstOrNull { node -> node.javaClass.name == TITLE } }) as? ViewGroup
        fun within(child: View, parent: View): Boolean {
            var current: View? = child
            while (current != null) {
                if (current === parent) return true
                current = current.parent as? View
            }
            return false
        }
        val topContainer = title?.findViewById<FrameLayout>(hostIds.topContainer) ?: (if (title == null) null else nodes.filterIsInstance<FrameLayout>().lastOrNull { candidate ->
            within(candidate, title) && candidate.width > root.width * 0.8 && candidate.height < root.height / 4 &&
                nodes.filterIsInstance<TextView>().count { it.text.toString() in DouyinModule.NAV_LABELS && within(it, candidate) } >= 3
        })
        var paneChanged = false
        val glassBottomContainer = bottomContainer.takeIf { appearance.bottomGlass }
        if (bottom?.container !== glassBottomContainer) {
            bottomBinding?.close(); bottomBinding = null
            bottom?.close()
            bottom = glassBottomContainer?.takeIf { bottomControls?.parent === it }?.let {
                GlassPane(it, activity, "bottom", it.indexOfChild(bottomControls))
            }
            paneChanged = true
        }
        val glassTopContainer = topContainer.takeIf { appearance.topGlass }
        if (top?.container !== glassTopContainer) {
            channelBinding?.close(); channelBinding = null
            topPanes.values.forEach { it.close() }
            topPanes.clear()
            topLayout.restore()
            paneChanged = true
        }
        if (title != null && topContainer != null && appearance.topGlass && !freezeLayout) {
            val regions = topLayout.apply(title, topContainer, appearance)
            for (name in topPanes.keys.filter { it !in regions }) {
                if (name == "top-channels") { channelBinding?.close(); channelBinding = null }
                topPanes.remove(name)?.close()
            }
            for ((name, region) in regions) {
                val pane = topPanes.getOrPut(name) {
                    paneChanged = true
                    GlassPane(topContainer, activity, name, separate = true, appearance = topAppearance,
                        nativePress = topLayout.motion(name))
                }
                pane.place(region)
                pane.setAppearance(appearance)
            }
            if (topLayout.labels.isNotEmpty() && reportedLabels != topLayout.labels) {
                reportedLabels = topLayout.labels
                ModuleSettings.reportLabels(activity, reportedLabels)
            }
        }
        for (pane in topPanes.values + listOfNotNull(bottom)) {
            pane.appearance.labels = nodes.filterIsInstance<TextView>().filter {
                within(it, pane.container) && (it.id == hostIds.topLabel || it.text.toString() in DouyinModule.NAV_LABELS)
            }
            pane.appearance.refresh(force = true)
        }
        bottom?.let { pane -> bottomControls?.let { native ->
            if (bottomBinding?.native !== native) {
                bottomBinding?.close()
                bottomBinding = HostDockBinding(native, pane, false) { scheduleScan(0); sampler.pulse() }
            }
            bottomBinding?.update(appearance, force = true)
        } }
        topPanes["top-channels"]?.let { pane -> title?.findViewById<View>(hostIds.topChannels)?.let { native ->
            if (channelBinding?.native !== native) {
                channelBinding?.close()
                channelBinding = HostDockBinding(native, pane, true, title.findViewById(hostIds.topIndicator), openDrawer = {
                    val anchor = pane.bodyBounds().apply {
                        val opticalInset = (8 * pane.container.resources.displayMetrics.density).toInt()
                        left += opticalInset
                        right = left + (40 * pane.container.resources.displayMetrics.density).toInt()
                    }
                    drawer.toggle(anchor, channelBinding?.drawerItems().orEmpty(), appearance, topAppearance)
                }) {
                    scheduleScan(0); sampler.pulse()
                }
            }
            channelBinding?.update(appearance, force = true)
        } }
        if (topPanes.isNotEmpty()) topLayout.updateForeground(topIsDark())
        // Only the currently visible channel branch supplies pixels. Other channels
        // can retain live SurfaceViews while being covered by the active page.
        val channelPager = nodes.firstOrNull {
            it.javaClass.name == "com.ss.android.ugc.aweme.homepage.perfopt.switchsmooth.ui.RTMainFlippableViewPager"
        } as? ViewGroup
        val channelPage = channelPager?.let { pager ->
            (0 until pager.childCount).map { pager.getChildAt(it) }.filter { it in nodes }
                .maxWithOrNull(compareBy<View> { node -> Rect().let { bounds ->
                    node.getGlobalVisibleRect(bounds); bounds.width().toLong() * bounds.height()
                } }.thenBy { pager.indexOfChild(it) })
        }
        // Bottom destinations mount under the native fragment content host, outside
        // the home channel pager. Scope to that host when no channel is displayed.
        val destination = nodes.firstOrNull { it.id == hostIds.dockDestination && it is ViewGroup &&
            it.childCount > 0 && bottomBar?.parent?.let { parent -> it.parent === parent } == true }
        val sceneRoot = channelPage ?: destination
        fun inScene(view: View): Boolean = sceneRoot != null && (view === channelPager || within(view, sceneRoot))
        val visibleScene = nodes.filter(::inScene)
        // Preloaded live items can remain shown during a swipe. In the vertical
        // feed, use only the child owning the viewport center, including its artwork.
        val livePager = visibleScene.asSequence().filterIsInstance<SurfaceView>()
            .filter { it.javaClass.name == SceneMediaReader.LIVE && it.width > root.width * .55f }
            .mapNotNull { live -> generateSequence(live.parent as? View) { it.parent as? View }
                .filterIsInstance<ViewGroup>()
                .firstOrNull { it.javaClass.name == "com.ss.android.ugc.aweme.common.widget.RTViewPager" && inScene(it) } }
            .firstOrNull()
        val liveFeedPage = livePager?.let(::centeredFeedPage)
        fun inActiveItem(view: View): Boolean = livePager == null || !within(view, livePager) ||
            view === livePager || (liveFeedPage != null && within(view, liveFeedPage))
        val sceneNodes = visibleScene.filter(::inActiveItem)
        val sceneSources = sourceNodes.filter { inScene(it) && inActiveItem(it) }
        // Prefer a large, currently visible video surface. Preloaded off-screen holders are excluded.
        val surface = sceneNodes.filterIsInstance<SurfaceView>().filter {
            val visible = Rect()
            (it.javaClass.name == SceneMediaReader.LIVE || it.holder.surface.isValid) && it.getGlobalVisibleRect(visible) &&
                visible.width() > root.width * 0.55 && visible.height() > root.height * 0.12
        }.maxWithOrNull(compareBy<SurfaceView> {
            val visible = Rect()
            it.getGlobalVisibleRect(visible)
            visible.width().toLong() * visible.height()
        }.thenBy { nodes.indexOf(it) })
        // 41.0.0's photo feed retains a valid but empty video holder behind its image.
        // Select only the observed content leaf, never avatars, covers or the window.
        val photo = sceneNodes.filterIsInstance<ImageView>().filter {
            ((it.id == hostIds.photoScale && it.javaClass.name == PHOTO) ||
                (it.id == hostIds.photoImage && it.javaClass.name == "com.bytedance.lighten.loader.SmartImageView")) &&
                Rect().let { bounds -> it.getGlobalVisibleRect(bounds) &&
                    bounds.width() > root.width * 0.55 && bounds.height() > root.height * 0.15 }
        }.maxByOrNull { image -> Rect().let { image.getGlobalVisibleRect(it); it.width().toLong() * it.height() } }
        val texture = sceneNodes.filterIsInstance<TextureView>().filter {
            it.isAvailable && Rect().let { bounds -> it.getGlobalVisibleRect(bounds) &&
                bounds.width() > root.width * 0.55 && bounds.height() > root.height * 0.15 }
        }.maxByOrNull { image -> Rect().let { image.getGlobalVisibleRect(it); it.width().toLong() * it.height() } }
        val content = photo ?: texture ?: surface
        if (appearance.bottomGlass && bottomBar != null && bottomContainer != null && !freezeLayout) {
            val seekInset = edgeLayout.seekForegroundInset(nodes, bottomBar)
            edgeLayout.apply(nodes, bottomBar, bottomContainer, systemNavigation.bottomInset,
                appearance.flag("control_drop"), seekInset)
        } else if (!appearance.bottomGlass) edgeLayout.restore()
        // Run the exact native seek-control correction after the viewport pass. This
        // keeps it above the Dock during touch freezes and prevents any general feed
        // geometry pass from overwriting its absolute target translation.
        if (appearance.bottomGlass && bottomBar != null) {
            edgeLayout.applySeekBar(nodes, bottomBar)
        }
        if (presentation.layoutFrozen) scheduleScan(160)
        val runtime = topPanes.isNotEmpty() to (bottom != null)
        val now = SystemClock.elapsedRealtime()
        traceStartup("mount topContainer=${topContainer != null} bottomContainer=${bottomContainer != null} " +
            "top=${runtime.first} bottom=${runtime.second}")
        if (runtime != reportedRuntime || now - lastRuntimeReportAt >= 10_000 || lastRuntimeReportAt == 0L) {
            reportedRuntime = runtime
            lastRuntimeReportAt = now
            val outcome = ModuleSettings.reportRuntime(activity, runtime.first, runtime.second, framework, sampler.completed.toLong())
            traceStartup("report_runtime=$outcome")
        }
        val ancestors = generateSequence(content) { it.parent as? View }.toSet()
        val item = ancestors.firstOrNull { (it.parent as? View)?.javaClass?.name == "com.ss.android.ugc.aweme.common.widget.RTViewPager" }
            ?: ancestors.firstOrNull { it.javaClass.name == "com.ss.android.ugc.aweme.ad.feed.VideoViewHolderRootView" }
        // Capture only technical geometry for thin, wide views near the lower feed
        // region. Never persist TextView.text, descriptions, content IDs or pixels.
        // This lets the module screen report real host class/resource IDs so the
        // seek control can be targeted instead of guessed from its name.
        if (appearance.flag("feed_layout_diagnostics") && item != null && now - lastFeedLayoutReportAt >= 1800L) {
            lastFeedLayoutReportAt = now
            val rootBounds = Rect()
            root.getGlobalVisibleRect(rootBounds)
            val density = root.resources.displayMetrics.density
            val minWidth = (root.width * .14f).toInt()
            val maxHeight = (56 * density).toInt().coerceAtLeast(1)
            // Bias the sample to the last quarter of the screen; the prior 32-row
            // cap filled with captions/actions and excluded the lowest seek controls.
            val minY = rootBounds.top + (rootBounds.height() * .75f).toInt()
            val dockBounds = Rect().takeIf { bottomBar?.getGlobalVisibleRect(it) == true }
            // Player controls may live in an activity-level overlay rather than in
            // the feed item. Scan the whole visible decor tree; keep narrow explicit
            // progress widgets as well as wide thin tracks in the bottom quarter.
            val candidates = nodes.filter { candidate ->
                val type = candidate.javaClass.name.lowercase()
                val seekWidget = type.contains("progress") || type.contains("seek")
                generateSequence(candidate as View?) { it.parent as? View }.any { it === root } &&
                    candidate.height in 1..maxHeight &&
                    (candidate.width >= minWidth || seekWidget) &&
                    Rect().let { bounds -> candidate.getGlobalVisibleRect(bounds) &&
                        bounds.bottom > minY && bounds.bottom <= rootBounds.bottom }
            }.sortedBy { candidate -> Rect().let { candidate.getGlobalVisibleRect(it); it.top } }
                .take(64)
            val layoutReport = buildString {
                append("feed-page=").append(item.javaClass.simpleName)
                append("; root=").append(rootBounds.toShortString())
                append("; dock=").append(dockBounds?.toShortString() ?: "-")
                append("; candidates=").append(candidates.size)
                for (candidate in candidates) {
                    val bounds = Rect()
                    candidate.getGlobalVisibleRect(bounds)
                    val resource = runCatching { candidate.resources.getResourceEntryName(candidate.id) }.getOrNull() ?: "-"
                    val parentName = (candidate.parent as? View)?.javaClass?.simpleName ?: "-"
                    append('\n').append(candidate.javaClass.simpleName)
                        .append(" id=").append(resource)
                        .append(" bounds=").append(bounds.toShortString())
                        .append(" transY=").append("%.1f".format(candidate.translationY))
                        .append(" dockOverlap=").append(dockBounds?.let { Rect.intersects(bounds, it) } ?: false)
                        .append(" parent=").append(parentName)
                }
            }.take(5500)
            if (layoutReport != lastFeedLayoutReport) {
                lastFeedLayoutReport = layoutReport
                ModuleSettings.reportFeedLayout(activity, layoutReport)
            }
        }
        actionScene = sceneRoot
        bottomBinding?.setShortcut(if (appearance.flag("shortcut_enabled") && bottomBinding?.isHomeDestination() == true)
            NativeFeedActions.resolve({ actionScene?.takeIf { active && bottomBinding?.isHomeDestination() == true } }, appearance.option("shortcut_action")) {
                scheduleScan(0); sampler.pulse()
            } else null)
        val sideCandidates = if (appearance.flag("sidebar_glass") && (channelPage != null || item != null))
            feedSidebar.candidates(sceneNodes, root.width) else emptyList()
        val sidebarItem = if (sideCandidates.isEmpty()) null else {
            val feedPagers = watchedPagers.filter { pager ->
                pager !== channelPager && inScene(pager) && sideCandidates.any { within(it, pager) }
            }
            if (feedPagers.isEmpty()) item?.takeIf { inScene(it) } ?: channelPage
            else feedPagers.firstNotNullOfOrNull { pager ->
                centeredFeedPage(pager)?.takeIf { page -> sideCandidates.any { within(it, page) } }
            }
        }
        if (feedSidebar.update(sidebarItem, sideCandidates, appearance)) paneChanged = true
        val currentPanes = topPanes.values.toList() + listOfNotNull(bottom, drawer.pane, feedSidebar.pane)
        val paneBounds = currentPanes.associateWith { it.bounds() }
        fun outsideBars(node: View): Boolean = (title == null || !within(node, title)) &&
            (bottomBar == null || !within(node, bottomBar)) && node.id != hostIds.bottomMask
        val mediaNodes = sceneSources.filter { (it is SurfaceView || it is TextureView) && outsideBars(it) &&
            it.width > root.width * .55f }
        // Each bar has its own producer. In a live list the bottom may intersect a
        // different visible player than the top; the largest global player is insufficient.
        val mediaForPane = currentPanes.associateWith { pane ->
            val bounds = paneBounds[pane]
            if (bounds == null) null else mediaNodes.lastOrNull { node -> pane.ownsSampleSource(node) && Rect().let {
                node.getGlobalVisibleRect(it) && Rect.intersects(it, bounds)
            } }
        }
        val contentRoots = sceneSources.filter {
            ArticleCardSources.contains(it) || it.javaClass.name in setOf("com.ss.android.ugc.aweme.o.c2feed.core.ui.C2FeedRecyclerView",
                "com.bytedance.locallife.groupon.guesslike.contain.GuessLikeRecyclerView",
                "com.bytedance.android.ec.hybrid.list.view.ECHybridRecyclerView",
                "com.ss.android.ugc.aweme.im.sdk.module.session.rips.list.SessionListCheckDrawRV",
                "com.ss.android.ugc.aweme.profile.ui.widget.FpsRecyclerViewTouchLog",
                "com.ss.android.ugc.aweme.c2page.impl.temp.C2RecommendBgMask")
        }.toSet()
        val backgroundLayers = sceneSources.filter { node ->
            if (!outsideBars(node)) false else if (node in mediaNodes || node in contentRoots) true
            else if (contentRoots.any { within(node, it) }) false else {
                val backgroundOnly = node.background != null &&
                    (title == null || !within(title, node)) && (bottomBar == null || !within(bottomBar, node))
                // Include actual page artwork and gradients even when they are siblings
                // of a retained video. Draw leaves/backgrounds only, never their subtree.
                (node is ImageView || backgroundOnly) && node.width > root.width * .8f
            }
        }
        val photoPage = photo != null || sceneNodes.any { it.javaClass.name.startsWith("com.bytedance.ies.ugc.aweme.photos.") }
        val sourceChanged = sampler.configure(content, currentPanes, backgroundLayers, liveFeedPage ?: item ?: sceneRoot,
            photoPage, mediaForPane, contentRoots, mediaNodes, liveFeedPage)
        if (sourceChanged || paneChanged) {
            if (appearance.diagnostics) runCatching {
                val rows = org.json.JSONArray()
                nodes.forEachIndexed { index, node ->
                    val bounds = Rect()
                    node.getGlobalVisibleRect(bounds)
                    if (bounds.width() > root.width * 0.5 && bounds.height() > root.height * 0.1) {
                        rows.put(JSONObject().put("index", index).put("parent", nodes.indexOf(node.parent as? View))
                            .put("class", node.javaClass.name).put("id", node.id).put("alpha", node.alpha)
                            .put("bounds", bounds.toShortString()).put("background", node.background?.javaClass?.name)
                            .put("drawable", (node as? ImageView)?.drawable?.javaClass?.name)
                            .put("source", node === content))
                    }
                }
                File(activity.filesDir, "sleepy-source-tree.json").writeText(JSONObject().put("time", System.currentTimeMillis()).put("nodes", rows).toString(2))
            }
            saveStatus("host found top=${top != null} bottom=${bottom != null} source=${content?.javaClass?.name}@${content?.let { System.identityHashCode(it) }}; awaiting source")
            sampler.request()
        }
    }

    private fun saveStatus(message: String) {
        report(message)
        val value = JSONObject().put("version", BuildConfig.VERSION_NAME).put("message", message)
            .put("activity", activity.javaClass.name)
            .put("activityInstance", System.identityHashCode(activity))
            .put("topGlass", paneStatus(top)).put("bottomGlass", paneStatus(bottom))
            .put("time", System.currentTimeMillis()).put("completedSamples", sampler.completed)
            .put("mapping", "local-screen-coordinates")
            .put("hideTopChannels", appearance.hideChannels)
            .put("topGlassEnabled", appearance.topGlass).put("bottomGlassEnabled", appearance.bottomGlass)
            .put("immersiveNavigationEnabled", appearance.immersiveNavigation)
            .put("hiddenTopLabels", org.json.JSONArray(appearance.hiddenLabels.toList()))
            .put("metrics", sampler.metrics())
            .put("windowFrameDurations", frameMetrics.describe())
            .put("topDockBinding", channelBinding?.describe())
            .put("bottomDockBinding", bottomBinding?.describe())
            .put("systemNavigation", systemNavigation.describe())
            .put("paneSources", sampler.describeSources())
            .put("topParts", org.json.JSONArray(topPanes.values.map { pane -> paneStatus(pane)
                .put("name", pane.name).put("bounds", pane.bounds()?.toShortString()) }))
            .put("backgroundLayers", sampler.describeLayers())
            .put("discovery", JSONObject().put("count", scanCount)
                .put("meanMs", scanCostNs / 1_000_000.0 / scanCount.coerceAtLeast(1))
                .put("maxMs", scanMaxNs / 1_000_000.0))
            .put("hostVersion", hostPackage.versionName).put("hostCode", hostPackage.longVersionCode)
            .put("resourceProfile", HostResources.describe(root.resources))
            .put("boundary", "Inspected resource contracts; this installation still requires scene verification")
        val export = appearance.diagnostics && message.startsWith("source success")
        val inputs = if (export) JSONObject().put("time", System.currentTimeMillis()).put("message", message)
            .put("layers", sampler.describeLayers()) else null
        val images = if (export) (topPanes.values + listOfNotNull(bottom)).mapNotNull { pane ->
            pane.lastBitmap?.let { pane.name to it }
        }.toMap() else emptyMap()
        diagnostics.write(value, inputs, images)
    }

    private fun paneStatus(pane: GlassPane?): JSONObject = JSONObject()
        .put("visible", pane?.view?.visibility == View.VISIBLE)
        .put("contentRevision", pane?.contentRevision ?: 0)
        .put("visibleResets", pane?.visibleResets ?: 0)
        .put("material", if (pane?.appearance?.dark?.value == false) "light" else "dark")

    companion object {
        private const val PHOTO = "com.bytedance.ies.ugc.aweme.photos.ui.scale.assemble.AssembleScaleView"
        private const val BOTTOM = "com.ss.android.ugc.aweme.homepage.tab.bottom.ui.tabbar.container.MainBottomTabContainer"
        private const val TITLE = "com.ss.android.ugc.aweme.homepage.tab.top.ui.titlebar.MainTitleBar"
    }
}
