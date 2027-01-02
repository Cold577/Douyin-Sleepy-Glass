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
import org.json.JSONArray
import org.json.JSONObject
import kotlin.math.abs
import kotlin.math.roundToInt

/** Version-scoped host adapter, discovered from the supplied APK and the device's view contract. */
internal class DouyinAdapter(private val activity: Activity, private val framework: String, resolver: VideoSurfaceResolver?,
    nativeCollectState: (View) -> Boolean?, private val report: (String) -> Unit,
    private val bottomLayoutOnly: Boolean = false) : HostGlassAdapter {
    private val root = activity.window.decorView
    private val hostIds = HostResources.ids(root.resources)
    private val hostPackage = activity.packageManager.getPackageInfo(DouyinModule.TARGET, 0)
    private val presentation = HostPresentationGate(root) { scheduleScan(0) }
    private val handler = Handler(Looper.getMainLooper())
    private val sampler = VideoSampler(root, ::saveStatus, resolver, ::watchSources)
    private val edgeLayout = FeedEdgeLayout(
        audit = { mutation -> if (touchHeld) traceInteraction(mutation) },
        onViewportWrite = { pager, mapped, restoring, anchor ->
            HostTrace.record(activity, TraceKind.FEED_VIEWPORT, "-", System.identityHashCode(pager),
                mapped.traceValue(), restoring.traceValue(), pager.height, anchor)
        },
    )
    private val feedSuggestions = FeedSuggestionVisibility()
    private val feedEntries = FeedEntryVisibility(hostIds)
    private val shootSamePlacement = FeedShootSamePlacement(root, hostIds.feedForeground)
    private val captionDim = FeedCaptionDim(hostIds)
    private val feedSidebar = FeedSidebarGlass(activity, hostIds, nativeCollectState)
    private val commentAppearance = FeedCommentAppearance(activity, hostIds.commentHeader, hostIds.commentSheet)
    private val systemNavigation = SystemNavigationLayout(activity.window)
    private val topLayout = TopBarLayout()
    private val drawer = ChannelDrawer(activity) { scheduleScan(0); sampler.request() }
    private val diagnostics = RenderDiagnostics(activity.filesDir)
    private val frameMetrics = HostFrameMetrics(activity.window)
    private var appearance = HostAppearanceReader.last ?: ModuleSettings.Appearance()
    private var glassColor = GlassColorChoice.from(appearance.options)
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
                val bottomChanged = appearance.bottomGlass != value.bottomGlass
                appearance = value
                glassColor = GlassColorChoice.from(value.options)
                settingsReady = true
                if (bottomChanged) {
                    failedBottomHost = null
                    beginDockRecovery(DockTraceTrigger.SETTING)
                }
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
    private var lastRuntimeScene: String? = null
    private val recentRuntimeScenes = linkedMapOf<String, JSONObject>()
    private var reportedRuntime: Pair<Boolean, Boolean>? = null
    private var reportedBottomLayout: Boolean? = null
    private var lastFeedLayoutReportAt = 0L
    private var lastFeedLayoutReport = ""
    private val topAppearance = PaneAppearance(sampleMedia = false)
    private val navigationTone = NavigationTone(topAppearance)
    private val navigationDark = navigationTone.dark
    private var bottom: GlassPane? = null
        set(value) {
            field = value
            navigationTone.bottom = value?.appearance
        }
    private var bottomBinding: HostDockBinding? = null
    private var nativeSocialDock = false
    private data class BottomHost(val bar: FrameLayout, val container: FrameLayout, val controls: ViewGroup, val layoutOnly: Boolean)
    private data class DockAnchor(val host: BottomHost, val body: Rect, val controls: Rect, val tabs: List<Pair<View, String>>)
    private data class DockSearch(val anchor: DockAnchor?, val example: FrameLayout?, val bars: Int, val valid: Int,
        val reason: DockTraceProbe, val tabs: Int)
    private data class DockProbe(val state: DockTraceProbe, val bars: Int, val valid: Int, val owner: Int,
        val tabs: Int, val top: Int, val width: Int, val height: Int, val retryStopped: Boolean)
    private var mountedBottomHost: BottomHost? = null
    private var lastBoundAnchor: DockAnchor? = null
    private var failedBottomHost: BottomHost? = null
    private var bottomFailure: String? = null
    private val bottomVisibleBounds = Rect()
    private val dockReattach = DockReattachState<DockAnchor>()
    private val probeBarLocation = IntArray(2)
    private var dockWasCovered = false
    private var lastOverlayState = -1
    private var lastDockProbe: DockProbe? = null
    private var lastDockProbeAt = 0L
    private var lastDockState = -1
    private var lastDockReadiness = -1
    private var dockDrawn = false
    private var snapshotErrorReported = false
    private var lastDiscoveryWait = -1
    private var lastFeedPager = 0
    private var lastFeedPage = 0
    private var lastFeedSwipeAt = 0L
    private var lastSourceSignalAt = 0L
    private var feedSwipeDirection = 0
    private var channelBinding: HostDockBinding? = null
    private var actionScene: View? = null
    private data class CommentScene(
        val source: View?,
        val layers: List<View>,
        val owner: View?,
        val photoPage: Boolean,
        val contentRoots: Set<View>,
        val media: List<View>,
        val liveFeedPage: View?,
    )
    private var commentScene: CommentScene? = null
    private val topPanes = linkedMapOf<String, GlassPane>()
    private val top: GlassPane? get() = topPanes.values.firstOrNull()
    private var activityResumed = false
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
    private var dockTouch = false
    private var commentTouch = false
    private var interactionStarted = 0L
    private var lastInteractionFrame = 0L
    private val interactionTrace = org.json.JSONArray()
    private var lastInteractionGeometry = ""
    private var scanDue = Long.MAX_VALUE
    private var dockScanNotBefore = 0L
    private var scanDeferredForDock = false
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
        if (dockTouch && !dockReattach.pending) scanDeferredForDock = true
        else if (active) {
            if (SystemClock.uptimeMillis() < dockScanNotBefore) scheduleScan(0)
            else if (sampler.isCarouselMoving() && !dockReattach.pending) scheduleScan(150) else {
                val start = SystemClock.elapsedRealtimeNanos()
                lastScanAt = SystemClock.uptimeMillis()
                runCatching { discover() }.onFailure {
                    HostTrace.error(activity, TraceKind.DISCOVERY_ERROR, it)
                    saveStatus("discover failed: $it")
                }
                val cost = SystemClock.elapsedRealtimeNanos() - start
                scanCount++; scanCostNs += cost; scanMaxNs = maxOf(scanMaxNs, cost)
            }
        }
    }
    private val layoutListener = ViewTreeObserver.OnGlobalLayoutListener {
        presentation.onHostLayout()
        updatePresentation()
        val recovering = dockReattach.pending && !presentation.hidden && root.hasWindowFocus()
        scheduleScan(if (recovering) (24L - (SystemClock.uptimeMillis() - lastScanAt)).coerceAtLeast(0L) else 180)
    }
    private val drawListener = ViewTreeObserver.OnPreDrawListener {
        if (!bottomLayoutOnly) {
            feedEntries.refresh()
            captionDim.refresh()
            feedSidebar.refreshHiddenControls()
            commentAppearance.syncPresentation()
            updateCommentStatus()
            if (appearance.diagnostics && touchHeld && SystemClock.uptimeMillis() - lastInteractionFrame >= 80) {
                lastInteractionFrame = SystemClock.uptimeMillis()
                val geometry = interactionGeometry()
                if (geometry != lastInteractionGeometry) {
                    lastInteractionGeometry = geometry
                    traceInteraction("geometry $geometry")
                }
            }
        }
        presentation.refreshVisibility()
        updatePresentation()
        val previousChannel = channelBinding?.selectedChannel
        channelBinding?.refresh()
        channelBinding?.syncNativePresentation()
        refreshBottomPresentation()
        traceDockPresentation()
        if (previousChannel != channelBinding?.selectedChannel) scheduleScan(0)
        if (!bottomLayoutOnly) {
            if (topPanes.isNotEmpty()) topLayout.animateForeground(topTone())
            topPanes.values.forEach { it.syncPlacement() }
            drawer.pane?.syncPlacement()
            feedSidebar.syncPlacement()
            // The three top panes share one native container. Clear it once per draw.
            top?.refreshNativeFills()
            watchSources()
            if (!presentation.hidden || commentAppearance.pane?.samplesCommentBackdrop == true) sampler.onHostDraw()
        }
        true
    }
    private var stationaryFeedTouch = false
    private var heldThroughFocusLoss = false
    private var holdingPlayback = false
    private var actionTouchStart: View? = null
    private var actionTouchX = 0f
    private var actionTouchY = 0f
    private var armedActionControl: View? = null
    private var doubleTapActionControl: View? = null
    private var pendingActionControl: View? = null
    private var pendingActionAt = 0L
    private var fullScreenTapCandidate = false
    private var fullScreenTapMoved = false
    private var fullScreenTapStartedAt = 0L
    private var fullScreenTapDownX = 0f
    private var fullScreenTapDownY = 0f
    private var pendingFullScreenTapAt = 0L
    private var pendingFullScreenTapX = 0f
    private var pendingFullScreenTapY = 0f
    private var fullScreenDoubleTapConsuming = false
    private var fullScreenDoubleTapMoved = false
    private var fullScreenSecondTapDownX = 0f
    private var fullScreenSecondTapDownY = 0f
    private var fullScreenDoubleTapAction: DockAction? = null
    private val holdPlayback = Runnable {
        if (active && stationaryFeedTouch) {
            holdingPlayback = true
            sampler.holdPlaybackBackdrop(true)
        }
    }
    private val reconcileFocus = Runnable { if (!root.hasWindowFocus() && !stationaryFeedTouch) suspendWindow() }
    private val focusListener = ViewTreeObserver.OnWindowFocusChangeListener { focused ->
        onWindowFocus(focused)
    }
    init { root.viewTreeObserver.addOnWindowFocusChangeListener(focusListener) }

    // Also called from sampling ticks: video Surface updates need not invalidate the host view tree.
    private fun watchSources() {
        if (dockTouch || SystemClock.uptimeMillis() < dockScanNotBefore) return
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

    private fun settleDockSwitchNow() {
        if (!active) return
        val now = SystemClock.uptimeMillis()
        dockScanNotBefore = now + DOCK_SWITCH_SETTLE_MS
        scheduleScan(0)
        handler.removeCallbacks(settleScan)
        handler.postDelayed(settleScan, 240L)
        if (!bottomLayoutOnly) sampler.deferDockSampling()
    }

    /** Continuous light-to-dark weight for the top side glyphs; fixed modes snap to their palette. */
    private fun topTone(): Float = when (glassColor.mode) {
        GlassColorMode.Auto -> navigationTone.fraction.value
        GlassColorMode.Clear -> if (navigationDark.value) 1f else 0f
        else -> if (glassColor.isDark { false }) 1f else 0f
    }

    private fun updateCommentStatus() {
        systemNavigation.setCommentStatus(appearance.flag("comment_background") && commentAppearance.isVisible)
    }

    private fun updatePresentation() {
        val shown = !presentation.hidden && (root.hasWindowFocus() || stationaryFeedTouch)
        val flags = presentation.overlayFlags
        val overlayState = flags or (presentation.hidden.traceValue() shl 4)
        if (overlayState != lastOverlayState) {
            lastOverlayState = overlayState
            HostTrace.record(activity, TraceKind.OVERLAY, "-", flags and 1, (flags shr 1) and 1,
                (flags shr 2) and 1, (flags shr 3) and 1, presentation.hidden.traceValue())
        }
        if (dockWasCovered != presentation.hidden) {
            dockWasCovered = presentation.hidden
            resetInterruptedMotion()
            if (!presentation.hidden) failedBottomHost = null
            beginDockRecovery(if (presentation.hidden) DockTraceTrigger.COVERED else DockTraceTrigger.UNCOVERED)
            if (!presentation.hidden) scheduleScan(0)
        }
        if (bottomLayoutOnly) return
        topPanes.values.forEach { it.setPresentationVisible(shown) }
        feedSidebar.setPresentationVisible(shown)
        if (shown) {
            sampler.resume()
        } else {
            shootSamePlacement.restore()
            drawer.close(immediate = true)
            // Keep the sampler alive only for the in-process comment sheet pane;
            // chat/input overlays without a Sleepy pane still pause it.
            if (commentAppearance.pane?.samplesCommentBackdrop != true) sampler.pause()
        }
    }

    override fun setChatViews(views: List<View>) {
        presentation.setChatViews(views)
        if (active && !closed) {
            updatePresentation()
        }
    }

    override fun onWindowFocus(focused: Boolean) {
        if (closed) return
        // Focus can arrive before onResume sets activityResumed when returning
        // from background; treat a focus gain as resumed so the dock remounts.
        if (focused) activityResumed = true
        if (!activityResumed) return
        handler.removeCallbacks(reconcileFocus)
        if (focused) {
            if (heldThroughFocusLoss) {
                resetInterruptedMotion()
                beginDockRecovery(DockTraceTrigger.FOCUS_RETURN)
            }
            resumeWindow()
            if (!active || closed) return
            presentation.onHostLayout()
            updatePresentation()
            scheduleScan(0)
            sampler.request()
        } else if (stationaryFeedTouch) heldThroughFocusLoss = true else suspendWindow()
    }

    private fun beginDockRecovery(trigger: DockTraceTrigger? = null) {
        if (trigger != null) {
            lastDockProbe = null
            HostTrace.record(activity, TraceKind.DOCK_RESET, trigger.name, appearance.bottomGlass.traceValue())
        }
        if (appearance.bottomGlass) dockReattach.reset(SystemClock.uptimeMillis()) else dockReattach.clear()
        bottom?.setPresentationVisible(false)
        dockDrawn = false
        bottomBinding?.syncNativePresentation()
        edgeLayout.restoreBottomChrome()
        edgeLayout.restoreInboxViewport()
        traceDockPresentation()
    }

    private fun resetInterruptedMotion() {
        if (feedSwipeDirection != 0) finishTraceSwipe(cancelled = true)
        stationaryFeedTouch = false
        heldThroughFocusLoss = false
        holdingPlayback = false
        touchHeld = false
        dockTouch = false
        commentTouch = false
        carouselGesture = false
        gestureEligible = false
        horizontalGesture = false
        verticalGesture = false
        verticalFromFeed = false
        actionTouchStart = null
        armedActionControl = null
        doubleTapActionControl = null
        pendingActionControl = null
        pendingActionAt = 0L
        dockScanNotBefore = 0L
        scanDeferredForDock = false
        handler.removeCallbacks(holdPlayback)
        handler.removeCallbacks(settleScan)
        topLayout.cancelPress()
        resetFullScreenDoubleTap()
        sampler.cancelInputMotion()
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
        if (closed) return
        activityResumed = true
        if (root.hasWindowFocus()) resumeWindow()
        // Returning from background: window focus may lag onResume, and the
        // focus callback can be missed, leaving the native dock in place.
        // Retry remounting for a short window until focus arrives.
        for (delay in longArrayOf(120L, 350L, 800L, 1600L)) {
            handler.postDelayed({
                if (!closed && activityResumed && !active && root.hasWindowFocus()) {
                    resumeWindow()
                    if (active) { scheduleScan(0); sampler.request() }
                }
            }, delay)
        }
    }

    private fun resumeWindow() {
        if (closed || active) return
        if (touchHeld) traceInteraction("resume focus=${root.hasWindowFocus()}")
        active = true
        if (layoutObserver?.isAlive != true) {
            layoutObserver = root.viewTreeObserver.also {
                it.addOnGlobalLayoutListener(layoutListener)
                it.addOnPreDrawListener(drawListener)
            }
        }
        failedBottomHost = null
        beginDockRecovery(DockTraceTrigger.RESUME)
        lastRuntimeReportAt = 0L
        reportedBottomLayout = null
        ++settingsEpoch
        HostAppearanceReader.observe(settingsObserver)
        loadSettings()
        presentation.onHostLayout()
        bottom?.resumePane()
        feedSidebar.setPresentationVisible(!presentation.hidden && root.hasWindowFocus())
        feedSidebar.resumePane()
        topPanes.values.forEach { it.resumePane() }
        scheduleScan(0)
        if (!bottomLayoutOnly) {
            runCatching { frameMetrics.resume() }.onFailure { HostTrace.error(activity, TraceKind.SNAPSHOT_ERROR, it) }
        }
        updatePresentation()
    }

    override fun pause() {
        activityResumed = false
        suspendWindow()
    }

    private fun suspendWindow() {
        if (!active) return
        if (touchHeld) traceInteraction("pause focus=${root.hasWindowFocus()}")
        active = false
        handler.removeCallbacks(reconcileFocus)
        HostAppearanceReader.unobserve(settingsObserver)
        handler.removeCallbacks(retrySettings)
        handler.removeCallbacks(scan)
        scanDue = Long.MAX_VALUE
        layoutObserver?.takeIf { it.isAlive }?.let {
            it.removeOnGlobalLayoutListener(layoutListener)
            it.removeOnPreDrawListener(drawListener)
        }
        layoutObserver = null
        resetInterruptedMotion()
        // Keep glass dock visible in Recents/background
        // Keep visible in Recents/background: bottom?.suspendPane()
        // Keep visible in Recents/background: feedSidebar.suspendPane()
        // Keep visible in Recents/background: topPanes.values.forEach { it.suspendPane() }
        sampler.pause()
        shootSamePlacement.restore()
        drawer.close(immediate = true)
        commentAppearance.close()
        systemNavigation.setCommentStatus(false)
        runCatching { frameMetrics.pause() }.onFailure { HostTrace.error(activity, TraceKind.SNAPSHOT_ERROR, it) }
    }

    override fun close() {
        if (closed) return
        pause()
        closed = true
        actionScene = null
        commentScene = null
        if (root.viewTreeObserver.isAlive) root.viewTreeObserver.removeOnWindowFocusChangeListener(focusListener)
        sampler.configure(null, emptyList())
        presentation.close()
        feedSuggestions.restore()
        feedEntries.restore()
        captionDim.restore()
        shootSamePlacement.restore()
        feedSidebar.close()
        commentAppearance.close()
        edgeLayout.restore()
        systemNavigation.restore()
        topLayout.restore()
        channelBinding?.close(); channelBinding = null
        topPanes.values.forEach { it.close() }
        topPanes.clear()
        releaseBottomHost()
        diagnostics.close()
        frameMetrics.close()
    }

    override fun pulse(changed: Boolean) {
        if (bottomLayoutOnly) return
        if (Looper.myLooper() != Looper.getMainLooper()) { handler.post { pulse(changed) }; return }
        if (active) {
            if (changed && lastFeedPage != 0 && !presentation.hidden) {
                val now = SystemClock.uptimeMillis()
                if (now - lastSourceSignalAt >= 500L) {
                    lastSourceSignalAt = now
                    HostTrace.record(activity, TraceKind.SOURCE_SIGNAL, "-", lastFeedPage, sinceFeedSwipe(now), sampler.isFeedMoving().traceValue())
                }
            }
            if (changed) sampler.sourceChanged()
            if (changed || sampler.needsSourceDiscovery()) scheduleScan(0)
            sampler.pulse()
        }
    }

    override fun stopBurst() { sampler.stopBurst() }

    override fun touch(event: MotionEvent): Boolean {
        if (!active || closed || presentation.hidden) return false
        if (event.actionMasked == MotionEvent.ACTION_DOWN && (touchHeld || dockTouch || carouselGesture)) resetInterruptedMotion()
        if (bottomLayoutOnly) {
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    touchHeld = true
                    dockTouch = bottom?.containsDockTouch(event.rawX, event.rawY) == true
                }
                MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                    touchHeld = false
                    finishDockTouch()
                    if (dockReattach.pending) scheduleScan(0)
                }
            }
            return false
        }
        val consumed = trackFullScreenDoubleTap(event)
        trackActionConfirmationGesture(event)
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
                dockTouch = bottom?.containsDockTouch(touchX, touchY) == true
                sampler.dockGesture(dockTouch)
                commentTouch = commentAppearance.contains(touchX, touchY)
                carouselGesture = false
                verticalGesture = false
                horizontalGesture = false
                val topEdge = top?.bounds()?.bottom ?: 0
                val bottomEdge = bottom?.bounds()?.top ?: root.height
                gestureEligible = !dockReattach.pending && !dockTouch && !commentTouch && sampler.isPhotoPage() &&
                    touchY > topEdge && touchY < bottomEdge
                verticalFromFeed = !dockReattach.pending && bottomBinding?.isHomeDestination() != false &&
                    sampler.hasFeedMedia() && touchY > topEdge && touchY < bottomEdge &&
                    bottom?.containsDockTouch(touchX, touchY) != true
                stationaryFeedTouch = !dockReattach.pending && !dockTouch && !commentTouch && !sampler.isPhotoPage() &&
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
                if (!verticalGesture && !horizontalGesture && dx > directionThreshold && dx > dy * 1.3f) {
                    horizontalGesture = true
                }
                if (!dockTouch && !horizontalGesture && !verticalGesture && dy > dx * 1.3f && dy > directionThreshold) {
                    verticalGesture = true
                    if (!commentTouch && verticalFromFeed) {
                        if (lastFeedPage != 0) {
                            feedSwipeDirection = if (event.rawY < touchY) -1 else 1
                            lastFeedSwipeAt = SystemClock.uptimeMillis()
                            HostTrace.record(activity, TraceKind.FEED_SWIPE, "-", 1, feedSwipeDirection)
                        }
                        sampler.feedMotion(true, inFeed = true)
                        scheduleScan((50 - (SystemClock.uptimeMillis() - lastScanAt)).coerceAtLeast(0))
                    }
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
                if (feedSwipeDirection != 0) finishTraceSwipe(event.actionMasked == MotionEvent.ACTION_CANCEL)
                if (appearance.diagnostics) traceInteraction("release action=${event.actionMasked} geometry=${interactionGeometry()}")
                if (appearance.diagnostics && SystemClock.uptimeMillis() - interactionStarted > 450) runCatching {
                    File(activity.filesDir, "sleepy-longpress-layout.json").writeText(JSONObject()
                        .put("version", BuildConfig.VERSION_NAME).put("events", interactionTrace).toString(2))
                }
                touchHeld = false
                finishDockTouch()
                commentTouch = false
                if (carouselGesture) { sampler.carouselMotion(false); scheduleScan(32) }
                if (verticalGesture && verticalFromFeed) {
                    sampler.feedMotion(false)
                    settleUntil = SystemClock.uptimeMillis() + 650
                    scheduleScan(0)
                    handler.removeCallbacks(settleScan)
                    for (delay in longArrayOf(80, 180, 360, 650)) handler.postDelayed(settleScan, delay)
                }
                carouselGesture = false; gestureEligible = false
                verticalGesture = false
                if (dockReattach.pending) scheduleScan(0)
            }
        }
        return consumed
    }

    private fun finishTraceSwipe(cancelled: Boolean) {
        lastFeedSwipeAt = SystemClock.uptimeMillis()
        HostTrace.record(activity, TraceKind.FEED_SWIPE, "-", if (cancelled) 3 else 2, feedSwipeDirection)
        feedSwipeDirection = 0
    }

    private fun sinceFeedSwipe(now: Long): Int = if (lastFeedSwipeAt == 0L) -1
        else (now - lastFeedSwipeAt).coerceIn(0, Int.MAX_VALUE.toLong()).toInt()

    private fun traceFeedCenter(pager: ViewGroup?, page: View?) {
        val pagerId = pager?.let(System::identityHashCode) ?: 0
        val pageId = page?.let(System::identityHashCode) ?: 0
        if (pagerId == lastFeedPager && pageId == lastFeedPage) return
        HostTrace.record(activity, TraceKind.FEED_CENTER, "-", pagerId, lastFeedPage, pageId,
            pager?.scrollY ?: 0, pager?.height ?: 0, sinceFeedSwipe(SystemClock.uptimeMillis()),
            sampler.isFeedMoving().traceValue())
        lastFeedPager = pagerId
        lastFeedPage = pageId
    }

    private fun finishDockTouch() {
        if (!dockTouch) return
        dockTouch = false
        val resumeAt = SystemClock.uptimeMillis() + DOCK_SWITCH_SETTLE_MS
        dockScanNotBefore = maxOf(dockScanNotBefore, resumeAt)
        if (scanDeferredForDock) scheduleScan(0)
        scanDeferredForDock = false
        if (!bottomLayoutOnly) sampler.dockGesture(false)
    }

    private fun trackFullScreenDoubleTap(event: MotionEvent): Boolean {
        val action = appearance.option("fullscreen_double_tap_action")
            .takeIf { it == "comment" || it == "collect" || it == "share" }
        if (!active || closed || action == null) {
            resetFullScreenDoubleTap()
            return false
        }
        val now = SystemClock.uptimeMillis()
        val slop = ViewConfiguration.get(root.context).scaledTouchSlop.toFloat()
        when (event.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                if (fullScreenDoubleTapConsuming) return true
                if (pendingFullScreenTapAt > 0L &&
                    now - pendingFullScreenTapAt > ViewConfiguration.getDoubleTapTimeout()) {
                    pendingFullScreenTapAt = 0L
                }
                val eligible = fullScreenTapEligible(event.rawX, event.rawY)
                if (!eligible) pendingFullScreenTapAt = 0L
                val nearPrevious = pendingFullScreenTapAt > 0L &&
                    kotlin.math.hypot((event.rawX - pendingFullScreenTapX).toDouble(),
                        (event.rawY - pendingFullScreenTapY).toDouble()) <= 28 * root.resources.displayMetrics.density
                if (eligible && nearPrevious && NativeFeedActions.available(
                        scene = { actionScene?.takeIf { it.isAttachedToWindow && it.isShown } },
                        action = action,
                        hiddenAction = { requested -> feedSidebar.hiddenActionTarget(requested, actionScene) },
                    )) {
                    fullScreenDoubleTapAction = NativeFeedActions.resolve(
                        scene = { actionScene?.takeIf { it.isAttachedToWindow && it.isShown } },
                        action = action,
                        hiddenAction = { requested -> feedSidebar.hiddenActionTarget(requested, actionScene) },
                        afterAction = { scheduleScan(0); sampler.pulse() },
                    )
                    fullScreenTapCandidate = false
                    fullScreenTapMoved = false
                    pendingFullScreenTapAt = 0L
                    fullScreenDoubleTapConsuming = true
                    fullScreenDoubleTapMoved = false
                    fullScreenTapStartedAt = now
                    fullScreenSecondTapDownX = event.rawX
                    fullScreenSecondTapDownY = event.rawY
                    runCatching { root.performHapticFeedback(android.view.HapticFeedbackConstants.CONFIRM) }
                    return true
                }
                fullScreenTapCandidate = eligible
                fullScreenTapMoved = false
                fullScreenTapStartedAt = now
                fullScreenTapDownX = event.rawX
                fullScreenTapDownY = event.rawY
                return false
            }
            MotionEvent.ACTION_MOVE -> {
                if (fullScreenDoubleTapConsuming) {
                    if (kotlin.math.hypot((event.rawX - fullScreenSecondTapDownX).toDouble(),
                            (event.rawY - fullScreenSecondTapDownY).toDouble()) > slop) {
                        fullScreenDoubleTapMoved = true
                    }
                    return true
                }
                if (fullScreenTapCandidate &&
                    kotlin.math.hypot((event.rawX - fullScreenTapDownX).toDouble(),
                        (event.rawY - fullScreenTapDownY).toDouble()) > slop) {
                    fullScreenTapMoved = true
                    pendingFullScreenTapAt = 0L
                }
                return false
            }
            MotionEvent.ACTION_UP -> {
                if (fullScreenDoubleTapConsuming) {
                    val performAction = !fullScreenDoubleTapMoved && now - fullScreenTapStartedAt <=
                        ViewConfiguration.getLongPressTimeout()
                    val resolved = fullScreenDoubleTapAction
                    resetFullScreenDoubleTap()
                    if (performAction) resolved?.click()
                    return true
                }
                if (fullScreenTapCandidate && !fullScreenTapMoved &&
                    now - fullScreenTapStartedAt <= ViewConfiguration.getLongPressTimeout()) {
                    pendingFullScreenTapAt = now
                    pendingFullScreenTapX = fullScreenTapDownX
                    pendingFullScreenTapY = fullScreenTapDownY
                } else if (!fullScreenTapCandidate) {
                    pendingFullScreenTapAt = 0L
                }
                fullScreenTapCandidate = false
                fullScreenTapMoved = false
                return false
            }
            MotionEvent.ACTION_CANCEL -> {
                val consuming = fullScreenDoubleTapConsuming
                resetFullScreenDoubleTap()
                return consuming
            }
            MotionEvent.ACTION_POINTER_DOWN, MotionEvent.ACTION_POINTER_UP -> {
                val consuming = fullScreenDoubleTapConsuming
                if (consuming) fullScreenDoubleTapMoved = true else {
                    fullScreenTapMoved = true
                    pendingFullScreenTapAt = 0L
                }
                return consuming
            }
        }
        return if (fullScreenDoubleTapConsuming) true else false
    }

    private fun fullScreenTapEligible(x: Float, y: Float): Boolean {
        val scene = actionScene?.takeIf { it.isAttachedToWindow && it.isShown } ?: return false
        if (presentation.hidden || dockReattach.pending || bottomBinding?.isHomeDestination() != true) return false
        if (scene.width <= 0 || scene.height <= 0) return false
        if (commentAppearance.contains(x, y) || bottom?.containsDockTouch(x, y) == true) return false
        if (feedSidebar.controlAt(x, y) != null) return false
        val topEdge = top?.bounds()?.bottom ?: 0
        val bottomEdge = bottom?.bounds()?.top ?: root.height
        if (y <= topEdge || y >= bottomEdge) return false
        return sampler.isPhotoPage() || sampler.hasFeedMedia()
    }

    private fun resetFullScreenDoubleTap() {
        fullScreenTapCandidate = false
        fullScreenTapMoved = false
        fullScreenTapStartedAt = 0L
        pendingFullScreenTapAt = 0L
        fullScreenDoubleTapConsuming = false
        fullScreenDoubleTapMoved = false
        fullScreenDoubleTapAction = null
    }

    private fun trackActionConfirmationGesture(event: MotionEvent) {
        when (event.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                actionTouchStart = if (appearance.flag("double_tap_like_confirmation"))
                    feedSidebar.actionAt(event.rawX, event.rawY) else null
                actionTouchX = event.rawX
                actionTouchY = event.rawY
                armedActionControl = null
                // Only an expired confirmation or a tap outside the buttons cancels.
                // A slow second tap must still confirm, so no double-tap timeout applies.
                if (actionTouchStart == null) {
                    pendingActionControl = null
                    pendingActionAt = 0L
                } else if (pendingActionControl != null &&
                    SystemClock.uptimeMillis() - pendingActionAt > CONFIRM_WINDOW_MS) {
                    pendingActionControl = null
                    pendingActionAt = 0L
                }
            }
            MotionEvent.ACTION_UP -> {
                val start = actionTouchStart
                val slop = ViewConfiguration.get(root.context).scaledTouchSlop
                armedActionControl = start?.takeIf {
                    feedSidebar.actionAt(event.rawX, event.rawY) === it &&
                        abs(event.rawX - actionTouchX) <= slop && abs(event.rawY - actionTouchY) <= slop
                }
                if (start != null && armedActionControl == null) {
                    pendingActionControl = null
                    pendingActionAt = 0L
                    doubleTapActionControl = null
                }
                actionTouchStart = null
            }
            MotionEvent.ACTION_CANCEL -> {
                actionTouchStart = null
                armedActionControl = null
                doubleTapActionControl = null
                pendingActionControl = null
                pendingActionAt = 0L
            }
        }
    }

    override fun consumeActionClick(view: View): Boolean {
        if (bottomLayoutOnly) return false
        if (NativeFeedActions.isForwardingClick()) return false
        if (!active || closed || presentation.hidden || dockReattach.pending || !appearance.flag("double_tap_like_confirmation")) {
            pendingActionControl = null
            pendingActionAt = 0L
            return false
        }
        val control = feedSidebar.actionControlFor(view) ?: return false
        val now = SystemClock.uptimeMillis()
        // Second click inside the confirmation window passes through to Douyin.
        if (pendingActionControl === control && now - pendingActionAt <= CONFIRM_WINDOW_MS) {
            pendingActionControl = null
            pendingActionAt = 0L
            armedActionControl = null
            doubleTapActionControl = null
            return false
        }
        pendingActionControl = control
        pendingActionAt = now
        armedActionControl = null
        doubleTapActionControl = null
        announceConfirm(control)
        return true
    }

    /** Visible plus haptic hint so the first of two clicks never looks ignored. */
    private fun announceConfirm(control: View) {
        runCatching { control.performHapticFeedback(android.view.HapticFeedbackConstants.LONG_PRESS) }
        val name = feedSidebar.actionName(control) ?: "该操作"
        handler.post {
            runCatching {
                android.widget.Toast.makeText(activity, "再点一次确认$name", android.widget.Toast.LENGTH_SHORT).show()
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
        if (dockTouch && !dockReattach.pending) {
            scanDeferredForDock = true
            return
        }
        val due = maxOf(SystemClock.uptimeMillis() + delay, dockScanNotBefore)
        if (handler.hasCallbacks(scan)) {
            if (scanDue <= due) return
            handler.removeCallbacks(scan)
        }
        scanDue = due
        handler.postAtTime(scan, due)
    }

    private fun discoverBottomLayout(nodes: List<View>) {
        presentation.update(nodes)
        updatePresentation()
        if (!presentation.hidden) updateBottomHost(nodes)
        val mounted = bottom?.isDockPlaced() == true
        if (reportedBottomLayout != mounted) {
            reportedBottomLayout = mounted
            HostAppearanceReader.reportRuntime(activity, false, mounted, framework, 0L, null) { outcome ->
                if (active) traceStartup("report_bottom_layout=$outcome")
            }
        }
    }

    private fun isBottomBar(view: FrameLayout): Boolean =
        view.javaClass.name == BOTTOM || view.javaClass.simpleName == BOTTOM.substringAfterLast('.')

    private fun hasBottomBarGeometry(bar: FrameLayout): Boolean = bar.isAttachedToWindow && bar.rootView === root &&
        bar.width >= root.width * .65f && bar.height in 1..root.height / 4

    private fun nativeBottomBars(nodes: List<View>) = nodes.asSequence().filterIsInstance<FrameLayout>()
        .filter { isBottomBar(it) && hasBottomBarGeometry(it) }

    private fun BottomHost.isAttachedOwner(): Boolean {
        if (!bar.isAttachedToWindow || bar.rootView !== root || !controls.isAttachedToWindow) return false
        var owner: View? = controls.parent as? View
        while (owner != null && owner !== container && owner !== bar) owner = owner.parent as? View
        if (owner !== container) return false
        while (owner != null && owner !== bar) owner = owner.parent as? View
        return owner === bar
    }

    private inline fun resolveDockAnchor(host: BottomHost, rejected: (DockTraceProbe, Int) -> Unit): DockAnchor? {
        if (!host.isAttachedOwner() || !host.controls.isShown) {
            rejected(DockTraceProbe.NO_VALID_OWNER, 0)
            return null
        }
        val body = ScreenGeometry.bounds(host.container)
        val controls = ScreenGeometry.bounds(host.controls)
        if (body == null || controls == null || controls.width() < root.width * .55f || !Rect.intersects(body, controls)) {
            rejected(DockTraceProbe.OWNER_GEOMETRY, 0)
            return null
        }
        val tabs = HostDockBinding.readBottomTabs(host.controls, hostIds.bottomLabel).map { it.first to it.second }
        if (!HostDockBinding.isDistinctBottomCatalog(tabs.map { it.second })) {
            rejected(DockTraceProbe.UNTRUSTED_TABS, tabs.size)
            return null
        }
        return DockAnchor(host, body, controls, tabs)
    }

    private fun resolveBottomHost(nodes: List<View>): DockSearch {
        var bars = 0
        var example: FrameLayout? = null
        var seenTabs = 0
        var reason = DockTraceProbe.NO_BAR
        fun rejected(cause: DockTraceProbe, tabs: Int) {
            if (cause.ordinal >= reason.ordinal) reason = cause
            seenTabs = maxOf(seenTabs, tabs)
        }
        val candidates = nodes.asSequence().filterIsInstance<FrameLayout>().filter(::isBottomBar).mapNotNull { bar ->
            bars++
            if (example == null) example = bar
            if (!hasBottomBarGeometry(bar)) {
                rejected(DockTraceProbe.BAR_GEOMETRY, 0)
                return@mapNotNull null
            }
            val mappedContainer = if (bottomLayoutOnly || hostIds.bottomContainer == 0) null
                else bar.findViewById<View>(hostIds.bottomContainer) as? FrameLayout
            val mappedControls = if (hostIds.bottomControls == 0) null
                else mappedContainer?.findViewById<View>(hostIds.bottomControls) as? ViewGroup
            if (mappedContainer != null && mappedControls != null && mappedControls !== mappedContainer) {
                val mapped = BottomHost(bar, mappedContainer, mappedControls, layoutOnly = false)
                resolveDockAnchor(mapped, ::rejected)?.let { return@mapNotNull it }
            }
            val layout = HostDockBinding.findBottomLayout(bar, (root.width * .65f).toInt(), root.height / 4)
            if (layout == null) {
                rejected(DockTraceProbe.NO_VALID_OWNER, 0)
                return@mapNotNull null
            }
            resolveDockAnchor(BottomHost(bar, layout.container, layout.controls, layoutOnly = true), ::rejected)
        }.toList()
        return DockSearch(candidates.singleOrNull(), example, bars, candidates.size,
            if (candidates.size > 1) DockTraceProbe.AMBIGUOUS else reason, seenTabs)
    }

    private fun traceDockProbe(search: DockSearch, state: DockTraceProbe, retryStopped: Boolean = false) {
        val anchor = search.anchor
        val now = SystemClock.uptimeMillis()
        if (state == lastDockProbe?.state && retryStopped == lastDockProbe?.retryStopped && now - lastDockProbeAt < 200L) return
        val bar = search.example.takeIf { anchor == null }?.also { it.getLocationOnScreen(probeBarLocation) }
        val probe = DockProbe(state, search.bars, search.valid,
            anchor?.host?.controls?.let(System::identityHashCode) ?: 0, anchor?.tabs?.size ?: search.tabs,
            anchor?.body?.top ?: if (bar == null) 0 else probeBarLocation[1],
            anchor?.body?.width() ?: bar?.width ?: 0, anchor?.body?.height() ?: bar?.height ?: 0, retryStopped)
        if (probe == lastDockProbe) return
        lastDockProbe = probe
        lastDockProbeAt = now
        HostTrace.record(activity, TraceKind.DOCK_PROBE, state.name, probe.bars, probe.valid, probe.owner,
            probe.tabs, probe.top, probe.width, probe.height, probe.retryStopped.traceValue())
    }

    private fun traceDockPresentation() {
        val host = mountedBottomHost
        val placed = bottom?.isDockPlaced() == true
        val nativeAlpha = (host?.controls?.alpha ?: 0f) > 0f
        val pending = dockReattach.pending
        val selected = when (bottomBinding?.selectedDestination()) {
            "首页" -> 1; "朋友" -> 2; "商城" -> 3; "消息" -> 4; "我" -> 5; "团购" -> 6; else -> 0
        }
        val layoutOnly = host?.layoutOnly == true
        val readiness = bottom?.dockReadiness() ?: 0
        if (readiness != lastDockReadiness) {
            lastDockReadiness = readiness
            HostTrace.record(activity, TraceKind.DOCK_SURFACE, "-", readiness)
        }
        val state = placed.traceValue() or (nativeAlpha.traceValue() shl 1) or (pending.traceValue() shl 2) or
            (layoutOnly.traceValue() shl 3) or (selected shl 4)
        if (state == lastDockState) return
        lastDockState = state
        HostTrace.record(activity, TraceKind.DOCK_STATE, "-", placed.traceValue(), nativeAlpha.traceValue(),
            pending.traceValue(), selected, layoutOnly.traceValue())
    }

    private fun releaseBottomHost() {
        edgeLayout.restoreInboxViewport()
        val pane = bottom
        val binding = bottomBinding
        bottomBinding = null
        bottom = null
        mountedBottomHost = null
        lastBoundAnchor = null
        dockDrawn = false
        try {
            try { binding?.close() } finally { pane?.close() }
        } catch (error: RuntimeException) {
            recordBottomFailure("release", error)
        }
    }

    private fun recordBottomFailure(operation: String, error: RuntimeException) {
        val kind = when (operation) {
            "attach" -> TraceKind.DOCK_ATTACH_ERROR
            "refresh" -> TraceKind.DOCK_REFRESH_ERROR
            else -> TraceKind.DOCK_RELEASE_ERROR
        }
        HostTrace.error(activity, kind, error)
        bottomFailure = "$operation: ${error.javaClass.name} at ${error.stackTrace.firstOrNull()}"
        report("bottom $bottomFailure")
    }

    private fun refreshBottomPresentation() {
        val host = mountedBottomHost ?: return
        if (!appearance.bottomGlass || presentation.hidden || dockReattach.pending || host == failedBottomHost) return
        if (!host.isAttachedOwner() || !host.controls.isShown || !host.bar.getGlobalVisibleRect(bottomVisibleBounds)) {
            beginDockRecovery(DockTraceTrigger.LOST_OWNER)
            scheduleScan(0)
            return
        }
        val binding = bottomBinding ?: return
        try {
            val previous = binding.selectedDestination()
            val wasPresenting = binding.presenting
            binding.refresh()
            if (!binding.presenting) {
                if (wasPresenting) {
                    beginDockRecovery(DockTraceTrigger.INCOMPLETE_TABS)
                    scheduleScan(0)
                }
                return
            }
            val pane = bottom ?: return
            pane.resumePane()
            if (!syncBottomDestination(binding)) return
            pane.syncPlacement()
            pane.refreshNativeFills()
            binding.syncNativePresentation()
            val drawn = pane.isDockPlaced()
            if (drawn && !dockDrawn) scheduleScan(0)
            dockDrawn = drawn
            if (previous != binding.selectedDestination()) settleDockSwitchNow()
        } catch (error: RuntimeException) {
            failedBottomHost = host
            recordBottomFailure("refresh", error)
            beginDockRecovery(DockTraceTrigger.FAILED)
            scheduleScan(0)
        }
    }

    private fun syncBottomDestination(binding: HostDockBinding): Boolean {
        val destination = binding.selectedDestination()
        val useNative = if (destination == null) nativeSocialDock
            else prefersNativeSocialDock(destination, channelBinding?.selectedChannel)
        val changed = false != nativeSocialDock
        nativeSocialDock = false
        val allowed = !presentation.hidden && !dockReattach.pending
        bottom?.setPresentationVisible(allowed)
        if (!allowed || destination != "消息") edgeLayout.restoreInboxViewport()
        if (false) {
            binding.syncNativePresentation()
            if (changed) {
                dockDrawn = false
                edgeLayout.restore()
                scheduleScan(0)
            }
        } else if (changed) scheduleScan(0)
        return allowed
    }

    private fun updateBottomHost(nodes: List<View>): BottomHost? {
        if (!appearance.bottomGlass) {
            beginDockRecovery()
            releaseBottomHost()
            failedBottomHost = null
            return null
        }
        if (mountedBottomHost?.let { !it.isAttachedOwner() || it == failedBottomHost } == true) {
            if (!dockReattach.pending) beginDockRecovery(DockTraceTrigger.LOST_OWNER)
            releaseBottomHost()
        }
        val search = resolveBottomHost(nodes)
        val anchor = search.anchor
        val host = anchor?.host
        if (!dockReattach.pending && host != mountedBottomHost) beginDockRecovery(DockTraceTrigger.REPLACED)
        if (host != null && host == failedBottomHost) {
            traceDockProbe(search, DockTraceProbe.QUARANTINED, retryStopped = true)
            return null
        }
        val reattaching = dockReattach.pending
        if (dockReattach.pending) {
            val now = SystemClock.uptimeMillis()
            val motion = touchHeld || sampler.isFeedMoving() || sampler.isCarouselMoving()
            val prior = lastBoundAnchor
            val retained = anchor != null && prior != null && anchor.host == prior.host && anchor.tabs == prior.tabs
            if (!dockReattach.confirm(anchor.takeUnless { motion }, now, retainedOwner = retained)) {
                val delay = dockReattach.nextCheckDelay(now)
                val state = when {
                    anchor == null -> search.reason
                    motion -> DockTraceProbe.MOTION
                    else -> DockTraceProbe.STABILIZING
                }
                traceDockProbe(search, state, retryStopped = delay == null)
                delay?.let(::scheduleScan)
                return null
            }
            traceDockProbe(search, DockTraceProbe.CONFIRMED)
        }
        if (host == null) return null
        try {
            if (host != mountedBottomHost) {
                releaseBottomHost()
                val pane = GlassPane(host.container, activity, "bottom", initialLightweight = true,
                    preserveNativeFills = host.layoutOnly, navigationDark = navigationDark)
                bottom = pane
                pane.setPresentationVisible(false)
                val backdrop = if (host.layoutOnly) null else host.container.findViewById<View>(hostIds.bottomBackdrop)
                bottomBinding = HostDockBinding(host.controls, pane, false, backdrop) { settleDockSwitchNow() }
                mountedBottomHost = host
            }
            val binding = requireNotNull(bottomBinding)
            bottom?.resumePane()
            binding.update(appearance, force = true)
            if (!binding.presenting) {
                bottom?.setPresentationVisible(false)
                edgeLayout.restoreBottomChrome()
                traceDockPresentation()
                return host
            }
            if (reattaching) bottom?.showLightweight()
            syncBottomDestination(binding)
            binding.syncNativePresentation()
            lastBoundAnchor = anchor
            traceDockPresentation()
            return host
        } catch (error: RuntimeException) {
            failedBottomHost = host
            recordBottomFailure("attach", error)
            beginDockRecovery(DockTraceTrigger.FAILED)
            releaseBottomHost()
            return null
        }
    }

    private fun discover() {
        // Keep the existing pane and pixels through the native long-press layout transition.
        if (holdingPlayback && !dockReattach.pending) return
        if (!settingsReady || !root.hasWindowFocus() || activity.isDestroyed) {
            val focused = root.hasWindowFocus()
            val destroyed = activity.isDestroyed
            val state = settingsReady.traceValue() or (focused.traceValue() shl 1) or (destroyed.traceValue() shl 2)
            if (state != lastDiscoveryWait) {
                lastDiscoveryWait = state
                HostTrace.record(activity, TraceKind.DISCOVERY_WAIT, "-", settingsReady.traceValue(), focused.traceValue(), destroyed.traceValue())
            }
            traceStartup("discover_wait settings=$settingsReady focused=${root.hasWindowFocus()} destroyed=${activity.isDestroyed}")
            return
        }
        lastDiscoveryWait = -1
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
        if (bottomLayoutOnly) {
            discoverBottomLayout(nodes)
            return
        }
        sampler.setRenderingOptions(appearance)
        watchedPagers = nodes.filterIsInstance<ViewGroup>().filter {
            it.javaClass.name == "com.ss.android.ugc.aweme.common.widget.RTViewPager" ||
                it.javaClass.name == "com.ss.android.ugc.aweme.homepage.perfopt.switchsmooth.ui.RTMainFlippableViewPager"
        }
        presentation.update(nodes)
        commentAppearance.update(nodes, appearance)
        updatePresentation()
        val previousBottom = bottom
        val currentBottom = if (presentation.hidden) null else updateBottomHost(nodes)
        val systemBarsEnabled = appearance.immersiveNavigation || appearance.immersiveStatusBar
        if (systemBarsEnabled) systemNavigation.apply(
            null,
            navigationEnabled = appearance.immersiveNavigation,
            statusEnabled = appearance.immersiveStatusBar,
            navigationDark = true,
            statusDark = topAppearance.dark.value,
        ) else systemNavigation.restore()
        updateCommentStatus()
        if (!touchHeld) {
            feedSuggestions.update(nodes, appearance.flag("hide_feed_suggestions"), appearance.flag("hide_feed_collections"))
            feedEntries.update(
                nodes,
                hideAvatar = appearance.flag("hide_sidebar_avatar"),
                hideDaily = appearance.flag("hide_avatar_daily") || appearance.flag("hide_sidebar_avatar"),
                hideListen = appearance.flag("hide_feed_listen"),
            )
            captionDim.update(nodes, appearance.number("caption_dim", 0, 70))
        }
        if (!appearance.flag("top_drawer") || !appearance.topGlass) drawer.close()
        if (presentation.hidden) {
            traceStartup("discover_hidden_by_presentation")
            drawer.close()
            // Keep the page sources discovered before the sheet opened. Sampling
            // them at screen coordinates avoids capturing the sheet itself.
            commentAppearance.pane?.let { pane ->
                if (!pane.samplesCommentBackdrop) {
                    sampler.configure(null, emptyList(), preserveRemoved = true)
                    sampler.pause()
                } else commentScene?.let { scene ->
                    val sheet = generateSequence(pane.container as View?) { it.parent as? View }
                        .firstOrNull { it.javaClass.name == "com.ss.android.ugc.aweme.comment.widget.CommentNestedLayout" }
                        ?: pane.container
                    fun relatedToSheet(view: View): Boolean =
                        generateSequence(view as View?) { it.parent as? View }.any { it === sheet } ||
                            generateSequence(sheet as View?) { it.parent as? View }.any { it === view }
                    val layers = scene.layers.filterNot(::relatedToSheet)
                    val contentRoots = scene.contentRoots.filter { it in layers }.toSet()
                    val media = scene.media.filter { it in layers }
                    pane.setAppearance(appearance)
                    sampler.configure(scene.source, listOf(pane), layers, scene.owner, scene.photoPage,
                        emptyMap(), contentRoots, media, scene.liveFeedPage, preserveRemoved = true)
                    sampler.resume()
                }
            }
            // The host owns the comment transition. Keep the established feed
            // viewport throughout opening/closing; restoring it here changes the
            // animation's coordinate space and forces a second resize on return.
            // Layout events wake the scanner immediately; keep the fallback slow so a
            // long-lived comment sheet does not re-walk thousands of host views at 6Hz.
            scheduleScan(500)
            return
        }
        val freezeLayout = presentation.layoutFrozen || touchHeld || sampler.isFeedMoving() || sampler.isCarouselMoving()
        val freezeBottomLayout = freezeLayout || (appearance.bottomGlass && (currentBottom == null || bottom?.isDockPlaced() != true))
        val bottomBar = currentBottom?.bar ?: nativeBottomBars(nodes).singleOrNull()
        val bottomContainer = currentBottom?.container
        updateCommentStatus()
        // Speed press temporarily fades native bars. Retain their attached owners;
        // an invisible animation frame is not a page removal or a settings change.
        val destinationBeforeScan = bottomBinding?.selectedDestination().takeIf { currentBottom != null }
        fun isHomeTitle(view: View): Boolean =
            view.javaClass.name == TITLE || view.javaClass.simpleName == TITLE.substringAfterLast('.')
        val retainedTitle = top?.container?.takeIf { it.isAttachedToWindow }?.let { container ->
            generateSequence<View>(container) { it.parent as? View }.firstOrNull(::isHomeTitle)
                ?.takeIf { it.isAttachedToWindow && it.rootView === root.rootView }
        }
        val title = (retainedTitle?.takeIf { it.isShown } ?: nodes.firstOrNull(::isHomeTitle) ?: retainedTitle)
            ?.takeIf { destinationBeforeScan == null || destinationBeforeScan == "首页" } as? ViewGroup
        fun within(child: View, parent: View): Boolean {
            var current: View? = child
            while (current != null) {
                if (current === parent) return true
                current = current.parent as? View
            }
            return false
        }
        val retainedContainer = top?.container?.takeIf { title != null && it.isAttachedToWindow && within(it, title) }
        val topContainer = retainedContainer ?: title?.findViewById<FrameLayout>(hostIds.topContainer) ?: (if (title == null) null else nodes.filterIsInstance<FrameLayout>().lastOrNull { candidate ->
            within(candidate, title) && candidate.width > root.width * 0.8 && candidate.height < root.height / 4 &&
                nodes.filterIsInstance<TextView>().count { it.text.toString() in DouyinModule.NAV_LABELS && within(it, candidate) } >= 3
        })
        var paneChanged = previousBottom !== bottom
        val glassTopContainer = topContainer.takeIf { appearance.topGlass }
        if (top?.container !== glassTopContainer) {
            channelBinding?.close(); channelBinding = null
            topPanes.values.forEach { it.close() }
            topPanes.clear()
            topLayout.restore()
            paneChanged = true
        }
        val regions = if (title != null && topContainer != null && appearance.topGlass && !freezeLayout &&
            title in nodes && !presentation.hidden) topLayout.apply(title, topContainer, appearance) else null
        if (regions != null && topContainer != null) {
            for (name in topPanes.keys.filter { it !in regions }) {
                topPanes.remove(name)?.close()
                paneChanged = true
            }
            for ((name, region) in regions) {
                val pane = topPanes.getOrPut(name) {
                    paneChanged = true
                    GlassPane(topContainer, activity, name, separate = true, appearance = topAppearance,
                        nativePress = topLayout.motion(name), navigationDark = navigationDark)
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
        val channelHost = topLayout.channelsHost?.takeIf { title != null && within(it, title) }
            ?: title?.findViewById<View>(hostIds.topChannels)
        val channelPane = topPanes["top-channels"]
        if (channelBinding?.native !== channelHost || channelBinding?.pane !== channelPane) {
            channelBinding?.close()
            drawer.close()
            channelBinding = channelHost?.let { native ->
                val indicator = topContainer?.findViewById<View>(hostIds.topChannelOverflow413)?.takeIf {
                    it.parent === native.parent?.parent && it is ImageView
                } ?: title?.findViewById<View>(hostIds.topIndicator)?.takeIf {
                    it !== native && !within(it, native) && !within(native, it) &&
                        (topContainer == null || !within(topContainer, it))
                }
                HostDockBinding(native, channelPane, true, indicator, openDrawer = {
                    val pane = channelPane ?: return@HostDockBinding
                    val density = pane.container.resources.displayMetrics.density
                    val anchor = pane.bodyBounds().apply {
                        left += (8 * density).toInt()
                        right = left + (40 * density).toInt()
                    }
                    drawer.toggle(anchor, channelBinding?.drawerItems().orEmpty(), appearance, topAppearance, navigationDark)
                }) { scheduleScan(0); sampler.pulse() }
            }
        }
        channelBinding?.update(appearance, force = true)
        if (currentBottom != null) bottomBinding?.takeIf { it.presenting }?.let(::syncBottomDestination)
        if (topPanes.isNotEmpty()) topLayout.animateForeground(topTone())
        // Only the currently visible channel branch supplies pixels. Other channels
        // can retain live SurfaceViews while being covered by the active page.
        val channelPager = nodes.firstOrNull {
            it.javaClass.name == "com.ss.android.ugc.aweme.homepage.perfopt.switchsmooth.ui.RTMainFlippableViewPager"
        } as? ViewGroup
        val channelPage = channelPager?.let(::centeredFeedPage)
        // Bottom destinations mount under the native fragment content host, outside
        // the home channel pager. Scope to that host when no channel is displayed.
        val destinations = nodes.filterIsInstance<ViewGroup>().filter {
            (it.id == hostIds.dockDestination || it.id == hostIds.dockDestination413) &&
                it.childCount > 0 && it.width >= root.width * .8f && it.height >= root.height / 2
        }
        val destination = destinations.firstOrNull { bottomBar != null && it.parent === bottomBar.parent }
            ?: destinations.firstOrNull { it.id == hostIds.dockDestination413 }
            ?: destinations.firstOrNull { it.id == hostIds.dockDestination }
        val selectedDestination = bottomBinding?.selectedDestination().takeIf { currentBottom != null }
        val homeContent = selectedDestination == null || selectedDestination == "首页"
        fun grouponFragment(view: View): View? = generateSequence(view.parent as? View) { it.parent as? View }
            .take(3).firstOrNull { it.id == hostIds.grouponFragment413 }
        fun visibleAtScreenCenter(view: View): Boolean = Rect().let {
            view.getGlobalVisibleRect(it) && it.contains(root.width / 2, root.height / 2)
        }
        val grouponRoot = if (homeContent) nodes.firstOrNull { view ->
            view.javaClass.simpleName == "NearbyFragmentTouchEventLayout" &&
                (hostIds.grouponViewport413 != 0 && view.id == hostIds.grouponViewport413 &&
                    grouponFragment(view) != null &&
                    (channelPage == null || within(view, channelPage)) &&
                    visibleAtScreenCenter(view) ||
                    hostIds.grouponHost != 0 && view.findViewById<View>(hostIds.grouponHost) != null &&
                    (channelPage == null || within(view, channelPage)) &&
                    (destination == null || within(view, destination)))
        } else null
        val groupon = homeContent && (grouponRoot != null ||
            hostIds.grouponViewport413 == 0 && channelBinding?.selectedChannel in setOf("团购", "同城"))
        val friendsChannel = homeContent && channelBinding?.selectedChannel == "朋友"
        val pageKind = when {
            groupon -> "团购"
            friendsChannel -> "朋友"
            else -> selectedDestination
        }
        val sceneHost = when (pageKind) {
            "团购" -> grouponRoot?.takeIf { it.id == hostIds.grouponViewport413 }?.let(::grouponFragment)
                ?: channelPage ?: grouponRoot
            "朋友" -> if (friendsChannel) channelPage else destination
            "消息" -> nodes.firstOrNull { view ->
                (hostIds.inboxHost413 != 0 && view.id == hostIds.inboxHost413 ||
                    hostIds.inboxHost != 0 && view.id == hostIds.inboxHost) &&
                    view.width >= root.width * .75f && visibleAtScreenCenter(view)
            }
            "商城", "我" -> destination
            else -> null
        }
        val sceneClass = when (pageKind) {
            "团购" -> FeedEdgeLayout.GROUPON_LIST
            "商城" -> FeedEdgeLayout.MALL_LIST
            "消息" -> FeedEdgeLayout.INBOX_LIST
            "我" -> FeedEdgeLayout.PROFILE_LIST
            else -> null
        }
        val mallHost = nodes.firstOrNull { it.id == hostIds.mallHost && it.width >= root.width * .8f &&
            (sceneHost == null || within(it, sceneHost)) }
        val pageList = if (sceneClass != null || pageKind == "朋友") nodes.asSequence().filter { view ->
            view.width >= root.width * .75f && view.height >= root.height / 4 &&
                (sceneHost == null || within(view, sceneHost)) &&
                (view.javaClass.name == sceneClass || (pageKind == "商城" || pageKind == "朋友") &&
                    (sceneHost != null || pageKind == "商城" && mallHost != null && within(view, mallHost)) &&
                    generateSequence<Class<*>>(view.javaClass) { it.superclass }.any { it.name == "androidx.recyclerview.widget.RecyclerView" })
        }.maxWithOrNull(compareBy<View> { it.id == hostIds.profileMainList413 && pageKind == "我" }
            .thenBy { it.javaClass.name == sceneClass }.thenBy { view ->
            Rect().let { bounds -> if (view.getGlobalVisibleRect(bounds)) bounds.width().toLong() * bounds.height() else 0L }
        }) else null
        val pageBranch = pageList?.let { list ->
            generateSequence(list) { it.parent as? View }
                .takeWhile { it !== sceneHost && it !== root && it.width >= root.width * .75f }
                .takeWhile { candidate -> (bottomBar == null || !within(bottomBar, candidate)) &&
                    (channelPager == null || !within(channelPager, candidate)) }
                .lastOrNull()
        }
        val sceneRoot = when {
            groupon -> grouponRoot ?: channelPage ?: destination
            homeContent -> channelPage ?: destination
            pageBranch != null -> pageBranch
            else -> destination
        }
        fun inScene(view: View): Boolean = sceneRoot != null && within(view, sceneRoot)
        val visibleScene = nodes.filter(::inScene)
        val feedPager = watchedPagers.firstOrNull { pager ->
            homeContent && pager !== channelPager && inScene(pager) &&
                pager.javaClass.name == "com.ss.android.ugc.aweme.common.widget.RTViewPager" &&
                pager.width > root.width * .55f && pager.height > root.height * .5f
        }
        val feedPage = feedPager?.let(::centeredFeedPage)
        traceFeedCenter(feedPager, feedPage)
        fun inActiveItem(view: View): Boolean = feedPager == null || feedPage == null ||
            !within(view, feedPager) || view === feedPager || within(view, feedPage)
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
        val liveFeedPage = feedPage.takeIf { surface?.javaClass?.name == SceneMediaReader.LIVE }
        val dock = bottom?.takeIf { currentBottom != null && bottomBinding?.presenting == true && it.isDockPlaced() }
        val confirmedHomeFeed = selectedDestination == "首页" && !groupon && feedPage != null && visibleAtScreenCenter(feedPager)
        if (!freezeBottomLayout) {
            if (homeContent && !groupon && dock != null) shootSamePlacement.update(sceneNodes)
            else shootSamePlacement.restore()
        }
        val nativeInsetsOnly = currentBottom?.layoutOnly == true || selectedDestination == null
        val inbox = pageKind == "消息"
        if (dock != null && bottomBar != null && bottomContainer != null) {
            if (!freezeBottomLayout && !currentBottom.layoutOnly) edgeLayout.applyBottomChrome(nodes, bottomBar, bottomContainer)
            if (!freezeBottomLayout && nativeInsetsOnly) edgeLayout.restoreListViewports()
            if (!freezeBottomLayout && inbox) {
                if (nativeInsetsOnly) edgeLayout.applyInboxDockClearance(pageList, dock.bodyBounds().top)
                else edgeLayout.applyInboxViewport(pageList, sceneHost ?: pageBranch, bottomBar,
                    systemNavigation.bottomInset, dock.bodyBounds().top)
            }
        }
        if (dock != null && bottomBar != null && !nativeInsetsOnly && !inbox) {
            val dockTop = dock.bodyBounds().top
            val feedViewport = confirmedHomeFeed && (!friendsChannel || pageList == null)
            val seekInset = edgeLayout.seekForegroundInset(nodes, bottomBar)
            val barTop = IntArray(2).also(bottomBar::getLocationOnScreen)[1]
            val pageHost = mallHost?.takeIf { pageKind == "商城" && pageList != null && within(pageList, it) }
                ?: sceneHost ?: pageBranch
            if (!freezeBottomLayout) edgeLayout.apply(nodes, bottomBar, systemNavigation.bottomInset,
                appearance.flag("control_drop"), seekInset, (barTop - dockTop).coerceAtLeast(0), feedPager, feedViewport,
                pageList, pageHost, pageKind)
            if (confirmedHomeFeed && !freezeBottomLayout) edgeLayout.applySeekBar(nodes, bottomBar, dockTop)
        } else if (!appearance.bottomGlass && !freezeBottomLayout) {
            edgeLayout.restore()
        }
        if (!freezeBottomLayout) edgeLayout.applyPageSpacer(nodes, bottomBar.takeIf { dock != null && !nativeInsetsOnly && !inbox }, sceneHost, pageKind,
            systemNavigation.bottomInset)
        val listBackedDock = inbox || pageKind == "商城"
        val listCoversDock = listBackedDock && dock != null && pageList?.let(ScreenGeometry::visibleBounds)?.let { listBounds ->
            val body = dock.bodyBounds()
            val tolerance = (4 * root.resources.displayMetrics.density).roundToInt()
            listBounds.left <= body.left + tolerance && listBounds.right >= body.right - tolerance &&
                listCoversDockBackdrop(listBounds.top, listBounds.bottom, body.top, body.bottom, tolerance)
        } == true
        val lightweightDock = nativeInsetsOnly || listBackedDock && !listCoversDock
        if (lightweightDock) dock?.showLightweight()
        if (presentation.layoutFrozen) scheduleScan(160)
        val activeTopPanes = topPanes.values.toList()
        val runtime = activeTopPanes.any { it.view.visibility == View.VISIBLE } to (dock?.view?.visibility == View.VISIBLE)
        val now = SystemClock.elapsedRealtime()
        traceStartup("mount topContainer=${topContainer != null} bottomContainer=${bottomContainer != null} " +
            "top=${runtime.first} bottom=${runtime.second}")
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
            NativeFeedActions.resolve(
                scene = { actionScene?.takeIf { active && bottomBinding?.isHomeDestination() == true } },
                action = appearance.option("shortcut_action"),
                hiddenAction = { action -> feedSidebar.hiddenActionTarget(action, actionScene) },
                afterAction = { scheduleScan(0); sampler.pulse() },
            ) else null)
        val sideCandidates = if (homeContent && (channelPage != null || item != null))
            feedSidebar.candidates(sceneNodes, root.width) else emptyList()
        val sidebarItem = if (homeContent && !groupon) feedPage
            ?: item?.takeIf(::inScene)
            ?: channelPage?.takeIf { page -> sideCandidates.any { within(it, page) } }
        else null
        if (feedSidebar.update(sidebarItem, sideCandidates, appearance)) paneChanged = true
        if (appearance.flag("feed_layout_diagnostics") && sceneRoot != null) {
            fun resourceName(view: View?): String = view?.let {
                runCatching { it.resources.getResourceEntryName(it.id) }.getOrNull()
            } ?: "-"
            val probe = buildString {
                append("sidebar-probe scene=").append(sceneRoot.javaClass.simpleName)
                append('/').append(resourceName(sceneRoot)).append(" selectedDock=").append(selectedDestination ?: "-")
                append(" channelPage=").append(channelPage?.javaClass?.simpleName ?: "-")
                    .append(" destination=").append(destination?.javaClass?.simpleName ?: "-")
                append(" item=").append(item?.javaClass?.simpleName ?: "-")
                append(" content=").append(content?.javaClass?.simpleName ?: "-")
                append(" samplerSources=").append(sampler.describeSources())
                val mediaProbe = sceneSources.filter { it is SurfaceView || it is TextureView || it is ImageView && it.width > root.width * .55f }
                    .take(24)
                append(" mediaCandidates=[")
                mediaProbe.forEachIndexed { index, candidate ->
                    if (index > 0) append(';')
                    val bounds = Rect()
                    val visible = candidate.getGlobalVisibleRect(bounds)
                    val adequateSize = bounds.width() > root.width * .55 && bounds.height() > root.height * .12
                    val validProducer = when (candidate) {
                        is SurfaceView -> candidate.javaClass.name == SceneMediaReader.LIVE || candidate.holder.surface.isValid
                        is TextureView -> candidate.isAvailable
                        else -> candidate is ImageView && (candidate.id == hostIds.photoScale || candidate.id == hostIds.photoImage)
                    }
                    append(candidate.javaClass.simpleName).append('/').append(resourceName(candidate))
                        .append('@').append(bounds.toShortString()).append(" visible=").append(visible)
                        .append(" size=").append(adequateSize).append(" producer=").append(validProducer)
                }
                append(']')
                append(" sidebarItem=").append(sidebarItem?.javaClass?.simpleName ?: "-")
                append(" filteredCandidates=").append(sideCandidates.size)
                append(" adapter={").append(feedSidebar.diagnosticSummary).append('}')
                append(" topTitle=").append(title?.javaClass?.simpleName ?: "-")
                append(" topContainer=").append(topContainer?.javaClass?.simpleName ?: "-")
                    .append('/').append(resourceName(topContainer))
                append(" topMounted=").append(topPanes.isNotEmpty())
                append(" topLayout={").append(topLayout.diagnosticSummary).append('}')
                append(" topChannelBinding=").append(channelBinding?.describe()?.toString() ?: "null")
                append(" bottomBar=").append(bottomBar?.javaClass?.simpleName ?: "-")
                append(" bottomContainer=").append(bottomContainer?.javaClass?.simpleName ?: "-")
                    .append('/').append(resourceName(bottomContainer))
                append(" bottomControls=").append(currentBottom?.controls?.javaClass?.simpleName ?: "-")
                    .append('/').append(resourceName(currentBottom?.controls))
                append(" bottomDirect=").append(currentBottom?.controls?.parent === bottomContainer)
                append(" bottomReattachPending=").append(dockReattach.pending)
                append(" bottomMounted=").append(bottom != null)
                append(" bottomBinding=").append(bottomBinding?.describe()?.toString() ?: "null")
                append(" commentAppearance={").append(commentAppearance.diagnosticSummary).append('}')
                append(" backdropLayers=").append(sampler.describeLayers())
                for (candidate in sceneNodes.filter { it.id in feedSidebar.diagnosticIds }.take(24)) {
                    val bounds = Rect()
                    candidate.getGlobalVisibleRect(bounds)
                    val parent = candidate.parent as? View
                    append('\n').append(candidate.javaClass.simpleName)
                        .append(" id=").append(resourceName(candidate))
                        .append(" bounds=").append(bounds.toShortString())
                        .append(" inItem=").append(item?.let { within(candidate, it) } == true)
                        .append(" inScene=").append(within(candidate, sceneRoot))
                        .append(" visibility=").append(when (candidate.visibility) {
                            View.VISIBLE -> "VISIBLE"
                            View.INVISIBLE -> "INVISIBLE"
                            else -> "GONE"
                        })
                        .append(" shown=").append(candidate.isShown)
                        .append(" alpha=").append(candidate.alpha)
                        .append(" parent=").append(parent?.javaClass?.simpleName ?: "-")
                        .append('/').append(resourceName(parent))
                }
            }
            val base = lastFeedLayoutReport.substringBefore("\nsidebar-probe")
            val layoutReport = buildString {
                if (base.isNotBlank()) append(base).append('\n')
                append(probe)
            }.take(12000)
            if (layoutReport != lastFeedLayoutReport) {
                lastFeedLayoutReport = layoutReport
                ModuleSettings.reportFeedLayout(activity, layoutReport)
            }
        }
        val currentPanes = activeTopPanes + listOfNotNull(dock?.takeUnless { lightweightDock }, drawer.pane,
            feedSidebar.pane?.takeIf { it.requiresBackdrop }, commentAppearance.pane)
        val paneBounds = currentPanes.associateWith { it.bounds() }
        fun outsideBars(node: View): Boolean = (title == null || !within(node, title)) &&
            (bottomBar == null || !within(node, bottomBar)) && node.id != hostIds.bottomMask &&
            node.id != hostIds.bottomDivider && node.id != hostIds.bottomTabLine413
        val mediaNodes = sceneSources.filter { (it is SurfaceView || it is TextureView) && outsideBars(it) &&
            it.width > root.width * .55f }
        // Each bar has its own producer. In a live list the bottom may intersect a
        // different visible player than the top; the largest global player is insufficient.
        val mediaForPane = currentPanes.associateWith { pane ->
            val bounds = paneBounds[pane]
            if (bounds == null) null else mediaNodes.lastOrNull { node -> pane.ownsSampleSource(node) && Rect().let {
                node.getGlobalVisibleRect(it) && Rect.intersects(it, bounds)
            } }
        }.toMutableMap()
        val contentRoots = sceneSources.filter {
            ArticleCardSources.contains(it) || it.javaClass.name in setOf("com.ss.android.ugc.aweme.o.c2feed.core.ui.C2FeedRecyclerView",
                "com.ss.android.ugc.aweme.c2page.impl.temp.C2RecommendBgMask",
                "com.ss.android.ugc.aweme.profile.ui.view.ProfileSerialGradientView") || it === pageList
        }.toSet()
        val sceneParents = generateSequence(sceneRoot?.parent as? View) { it.parent as? View }
            .filter { it.background != null && it.width > root.width * .8f }.toSet()
        val backgroundLayers = sourceNodes.filter { node ->
            if (node in sceneParents) return@filter outsideBars(node)
            if (!inScene(node) || !inActiveItem(node)) return@filter false
            if (!outsideBars(node)) false else if (node in mediaNodes || node in contentRoots) true
            else if (contentRoots.any { within(node, it) }) false else {
                val backgroundOnly = node.background != null &&
                    (title == null || !within(title, node)) && (bottomBar == null || !within(bottomBar, node))
                // Include actual page artwork and gradients even when they are siblings
                // of a retained video. Draw leaves/backgrounds only, never their subtree.
                (node is ImageView || backgroundOnly) && node.width > root.width * .8f
            }
        }
        val photoPage = photo != null || (content == null && sceneNodes.any {
            (feedPage == null || within(it, feedPage)) && it.javaClass.name.startsWith("com.bytedance.ies.ugc.aweme.photos.")
        })
        // Text works use native TextViews as well as artwork. Keep only leaves
        // from the active page and avoid drawing descendants of an existing root twice.
        val pageText = sceneSources.filterIsInstance<TextView>().filter { view ->
            view.isShown && view.text.isNotEmpty() && outsideBars(view) &&
                (feedPage == null || within(view, feedPage)) &&
                contentRoots.none { within(view, it) } &&
                generateSequence(view as View?) { it.parent as? View }.none {
                    it.javaClass.name == "com.ss.android.ugc.aweme.comment.widget.CommentNestedLayout"
                }
        }.toSet()
        val commentLayers = sourceNodes.filter { it in backgroundLayers || it in pageText }
        commentScene = CommentScene(content, commentLayers, feedPage ?: item ?: sceneRoot,
            photoPage, contentRoots + pageText, mediaNodes, liveFeedPage)
        val sourceChanged = sampler.configure(content, currentPanes, backgroundLayers, feedPage ?: item ?: sceneRoot,
            photoPage, mediaForPane, contentRoots, mediaNodes, liveFeedPage, transparentBottomBase = listBackedDock)
        val sceneName = pageKind ?: "首页"
        val sceneChanged = sceneName != lastRuntimeScene
        val elapsedSinceReport = now - lastRuntimeReportAt
        val pendingBottom = recentRuntimeScenes[sceneName]?.optString("bottom") in setOf("-", "not-sampled", "waiting-for-frame")
        val paneFrames = if (pendingBottom && elapsedSinceReport >= 400) sampler.frameStatus() else null
        val bottomPublished = paneFrames?.optJSONObject("bottom")?.optString("status") in setOf("offered", "retained", "unchanged")
        if (runtime != reportedRuntime || sceneChanged || bottomPublished || elapsedSinceReport >= 10_000 || lastRuntimeReportAt == 0L) {
            reportedRuntime = runtime
            lastRuntimeScene = sceneName
            lastRuntimeReportAt = now
            val feed = JSONObject().put("destination", sceneName)
                .put("channel", channelBinding?.selectedChannel ?: JSONObject.NULL)
                .put("scene", sceneRoot?.javaClass?.simpleName ?: JSONObject.NULL)
                .put("sceneBounds", sceneRoot?.let(ScreenGeometry::bounds)?.toShortString() ?: JSONObject.NULL)
                .put("pageList", pageList?.javaClass?.simpleName ?: JSONObject.NULL)
                .put("pageListBounds", pageList?.let(ScreenGeometry::bounds)?.toShortString() ?: JSONObject.NULL)
                .put("pageInset", edgeLayout.pageInsetStatus)
                .put("bottomListBackdrop", listCoversDock)
                .put("pageListBottomGapPx", pageList?.let { list ->
                    val visible = Rect()
                    val window = Rect()
                    if (list.getGlobalVisibleRect(visible) && root.getGlobalVisibleRect(window))
                        (window.bottom - visible.bottom).coerceAtLeast(0) else null
                } ?: JSONObject.NULL)
                .put("paneFrames", paneFrames ?: sampler.frameStatus())
                .put("topBinding", channelBinding?.describe()?.optString("state") ?: JSONObject.NULL)
                .put("bottomBinding", bottomBinding?.describe()?.optString("state") ?: JSONObject.NULL)
                .put("bottomReattachPending", dockReattach.pending)
            feedPager?.let { pager ->
                val space = edgeLayout.homeBottomSpace(pager, hostIds)
                val viewport = Rect()
                val window = Rect()
                feed.put("viewportBottomGapPx", if (pager.getGlobalVisibleRect(viewport) && root.getGlobalVisibleRect(window))
                        window.bottom - viewport.bottom else JSONObject.NULL)
                    .put("viewportParentBounds", (pager.parent as? View)?.let(ScreenGeometry::bounds)?.toShortString() ?: JSONObject.NULL)
                    .put("viewportLayoutHeightPx", pager.layoutParams?.height ?: JSONObject.NULL)
                    .put("bottomSpaceHeightPx", space?.height ?: JSONObject.NULL)
                    .put("bottomSpaceLayoutHeightPx", space?.layoutParams?.height ?: JSONObject.NULL)
                    .put("bottomSpaceHidden", space?.let { it.alpha == 0f } ?: JSONObject.NULL)
            }
            recentRuntimeScenes[sceneName] = JSONObject()
                .put("scene", feed.opt("scene")).put("sceneBounds", feed.opt("sceneBounds"))
                .put("pageList", feed.opt("pageList"))
                .put("pageListBottomGapPx", feed.opt("pageListBottomGapPx"))
                .put("pageInset", edgeLayout.pageInsetStatus)
                .put("bottom", feed.optJSONObject("paneFrames")?.optJSONObject("bottom")?.optString("status") ?: "-")
                .put("top", runtime.first)
            feed.put("recentPages", JSONObject(recentRuntimeScenes))
            HostAppearanceReader.reportRuntime(activity, runtime.first, runtime.second, framework, sampler.completed.toLong(),
                feed.toString()) { outcome ->
                if (active) traceStartup("report_runtime=$outcome")
            }
        }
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
        try {
            writeStatus(message)
        } catch (error: RuntimeException) {
            if (!snapshotErrorReported) {
                snapshotErrorReported = true
                HostTrace.error(activity, TraceKind.SNAPSHOT_ERROR, error)
            }
        }
    }

    private fun writeStatus(message: String) {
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
            .put("immersiveStatusBarEnabled", appearance.immersiveStatusBar)
            .put("hiddenTopLabels", org.json.JSONArray(appearance.hiddenLabels.toList()))
            .put("metrics", sampler.metrics())
            .put("frameRate", GlassFrameRate.describe(activity.window))
            .put("windowFrameDurations", frameMetrics.describe())
            .put("topDockBinding", channelBinding?.describe())
            .put("bottomDockBinding", bottomBinding?.describe())
            .put("bottomReattachPending", dockReattach.pending)
            .put("bottomFailure", bottomFailure)
            .put("sidebar", feedSidebar.diagnosticSummary)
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
        /** Long enough for a deliberate second tap, short enough to avoid stale confirms. */
        const val CONFIRM_WINDOW_MS = 2000L
        private const val PHOTO = "com.bytedance.ies.ugc.aweme.photos.ui.scale.assemble.AssembleScaleView"
        private const val BOTTOM = "com.ss.android.ugc.aweme.homepage.tab.bottom.ui.tabbar.container.MainBottomTabContainer"
        private const val TITLE = "com.ss.android.ugc.aweme.homepage.tab.top.ui.titlebar.MainTitleBar"
    }
}
