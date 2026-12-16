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
    private val edgeLayout = FeedEdgeLayout { mutation -> if (touchHeld) traceInteraction(mutation) }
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
                appearance = value
                glassColor = GlassColorChoice.from(value.options)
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
    private var bottomUsesLayout = false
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
        if (dockTouch) scanDeferredForDock = true
        else if (active) {
            if (SystemClock.uptimeMillis() < dockScanNotBefore) scheduleScan(0)
            else if (sampler.isCarouselMoving()) scheduleScan(150) else {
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
        val previousDestination = bottomBinding?.selectedDestination()
        val previousChannel = channelBinding?.selectedChannel
        bottomBinding?.refresh()
        channelBinding?.refresh()
        bottom?.syncPlacement()
        // Douyin can restore the native bar alpha mid-transition; re-assert the
        // hidden state in the same frame.
        bottomBinding?.syncNativePresentation()
        channelBinding?.syncNativePresentation()
        if (previousDestination != bottomBinding?.selectedDestination()) settleDockSwitchNow()
        else if (previousChannel != channelBinding?.selectedChannel) scheduleScan(0)
        if (!bottomLayoutOnly) {
            if (topPanes.isNotEmpty()) topLayout.updateForeground(topIsDark())
            topPanes.values.forEach { it.syncPlacement() }
            drawer.pane?.syncPlacement()
            feedSidebar.syncPlacement()
            // The three top panes share one native container. Clear it once per draw.
            top?.refreshNativeFills()
            bottom?.refreshNativeFills()
            watchSources()
            if (!presentation.hidden || commentAppearance.pane?.samplesCommentBackdrop == true) sampler.onHostDraw()
        }
        if (bottom != null && bottomBinding?.native?.isAttachedToWindow != true) {
            scheduleScan(0)
        }
        true
    }
    private var stationaryFeedTouch = false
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
    private val reconcileFocus = Runnable { if (!root.hasWindowFocus() && !stationaryFeedTouch) pause() }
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

    private fun topIsDark(): Boolean = glassColor.isDark { navigationDark.value }

    private fun updateCommentStatus() {
        systemNavigation.setCommentStatus(appearance.flag("comment_background") && commentAppearance.isVisible)
    }

    private fun updatePresentation() {
        val shown = !presentation.hidden
        bottom?.setPresentationVisible(shown)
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
            bottomBinding?.syncNativePresentation()
        }
    }

    override fun onWindowFocus(focused: Boolean) {
        handler.removeCallbacks(reconcileFocus)
        if (focused) { resume(); scheduleScan(0); sampler.request() }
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
        reportedBottomLayout = null
        ++settingsEpoch
        HostAppearanceReader.observe(settingsObserver)
        loadSettings()
        presentation.onHostLayout()
        if (!bottomLayoutOnly) {
            frameMetrics.resume()
        }
        updatePresentation()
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
        actionTouchStart = null
        armedActionControl = null
        doubleTapActionControl = null
        pendingActionControl = null
        pendingActionAt = 0L
        resetFullScreenDoubleTap()
        shootSamePlacement.restore()
        handler.removeCallbacks(holdPlayback)
        handler.removeCallbacks(reconcileFocus)
        sampler.holdPlaybackBackdrop(false)
        commentAppearance.close()
        dockTouch = false
        sampler.dockGesture(false)
        commentTouch = false
        HostAppearanceReader.unobserve(settingsObserver)
        handler.removeCallbacks(retrySettings)
        topLayout.cancelPress()
        drawer.close(immediate = true)
        handler.removeCallbacks(scan)
        handler.removeCallbacks(settleScan)
        scanDue = Long.MAX_VALUE
        dockScanNotBefore = 0L
        scanDeferredForDock = false
        sampler.pause()
        frameMetrics.pause()
        systemNavigation.setCommentStatus(false)
        // A comment/speed overlay can take focus during the native media animation.
        // Keep the established viewport: restoring pager rules or window insets here
        // changes the animation's coordinate space halfway through. Restore only
        // when the feature is disabled or this adapter is destroyed.
        topPanes.values.forEach { it.suspendPane() }
        bottom?.suspendPane()
        bottomBinding?.syncNativePresentation()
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
        bottomBinding?.close(); bottomBinding = null
        topPanes.values.forEach { it.close() }
        topPanes.clear()
        bottom?.close()
        bottom = null
        diagnostics.close()
        frameMetrics.close()
    }

    override fun pulse(changed: Boolean) {
        if (bottomLayoutOnly) return
        if (Looper.myLooper() != Looper.getMainLooper()) { handler.post { pulse(changed) }; return }
        if (active) {
            if (changed) sampler.sourceChanged()
            if (changed || sampler.needsSourceDiscovery()) scheduleScan(0)
            sampler.pulse()
        }
    }

    override fun stopBurst() { sampler.stopBurst() }

    override fun touch(event: MotionEvent): Boolean {
        if (bottomLayoutOnly) {
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> dockTouch = bottom?.containsDockTouch(event.rawX, event.rawY) == true
                MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> finishDockTouch()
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
                gestureEligible = !dockTouch && !commentTouch && sampler.isPhotoPage() && touchY > topEdge && touchY < bottomEdge
                verticalFromFeed = !presentation.hidden && bottomBinding?.isHomeDestination() != false &&
                    sampler.hasFeedMedia() && touchY > topEdge && touchY < bottomEdge &&
                    bottom?.containsDockTouch(touchX, touchY) != true
                stationaryFeedTouch = !dockTouch && !commentTouch && !sampler.isPhotoPage() && !presentation.hidden &&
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
            }
        }
        return consumed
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
        if (presentation.hidden || bottomBinding?.isHomeDestination() != true) return false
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
        if (!active || closed || !appearance.flag("double_tap_like_confirmation")) {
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
        if (dockTouch) {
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
        val bar = if (appearance.bottomGlass) findBottomBar(nodes) else null
        val minimumWidth = (root.width * .65f).toInt()
        val layout = bar?.let { HostDockBinding.findBottomLayout(it, minimumWidth, root.height / 4) }
        if (bottom?.container !== layout?.container || bottomBinding?.native !== layout?.controls) {
            bottomBinding?.close()
            bottom?.close()
            bottom = layout?.let {
                GlassPane(it.container, activity, "bottom", initialLightweight = true,
                    preserveNativeFills = true, navigationDark = navigationDark)
            }
            bottomBinding = bottom?.let { pane ->
                HostDockBinding(requireNotNull(layout).controls, pane, false) { settleDockSwitchNow() }
            }
        }
        bottomBinding?.update(appearance, force = true)
        bottom?.setPresentationVisible(!presentation.hidden)
        bottomBinding?.syncNativePresentation()
        val mounted = bottomBinding?.presenting == true
        if (reportedBottomLayout != mounted) {
            reportedBottomLayout = mounted
            HostAppearanceReader.reportRuntime(activity, false, mounted, framework, 0L, null) { outcome ->
                if (active) traceStartup("report_bottom_layout=$outcome")
            }
        }
    }

    private fun findBottomBar(nodes: List<View>): FrameLayout? = nodes.filterIsInstance<FrameLayout>().firstOrNull {
        it.javaClass.name == BOTTOM || it.javaClass.simpleName == BOTTOM.substringAfterLast('.')
    }

    private fun discover() {
        // Keep the existing pane and pixels through the native long-press layout transition.
        if (holdingPlayback) return
        if (!settingsReady || !root.hasWindowFocus() || activity.isDestroyed) {
            traceStartup("discover_wait settings=$settingsReady focused=${root.hasWindowFocus()} destroyed=${activity.isDestroyed}")
            return
        }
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
        updatePresentation()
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
        val freezeLayout = presentation.layoutFrozen || touchHeld
        val bottomBar = findBottomBar(nodes)
        updateCommentStatus()
        // APK 41.0.0: a9= contains cfd (native backdrop) then cu9 (native controls).
        // Mount above cfd so host background updates cannot cover our material.
        val mappedBottomContainer = bottomBar?.findViewById<FrameLayout>(hostIds.bottomContainer)
        val mappedBottomControls = mappedBottomContainer?.findViewById<View>(hostIds.bottomControls)
        val bottomLayout = if (mappedBottomControls == null && appearance.bottomGlass) {
            bottomBar?.let { HostDockBinding.findBottomLayout(it, (root.width * .65f).toInt(), root.height / 4) }
        } else null
        val retainedBottom = bottom?.container?.takeIf { bottomBar == null && it.isAttachedToWindow }
        val bottomContainer = bottomLayout?.container ?: mappedBottomContainer ?: retainedBottom
        val bottomControls = bottomLayout?.controls ?: mappedBottomControls
            ?: retainedBottom?.let { owner -> bottomBinding?.native?.takeIf { it.isAttachedToWindow && it.rootView === owner.rootView } }
        val usesLayout = bottomLayout != null || retainedBottom != null && bottomUsesLayout
        // Speed press temporarily fades native bars. Retain their attached owners;
        // an invisible animation frame is not a page removal or a settings change.
        val destinationBeforeScan = bottomBinding?.selectedDestination()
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
        var paneChanged = false
        val bottomControlBranch = generateSequence(bottomControls) { it.parent as? View }
            .firstOrNull { it.parent === bottomContainer }
        val glassBottomContainer = bottomContainer?.takeIf { appearance.bottomGlass && it.height > 0 && bottomControlBranch != null }
        if (bottom?.container !== glassBottomContainer || bottomUsesLayout != usesLayout) {
            bottomBinding?.close(); bottomBinding = null
            bottom?.close()
            if (!appearance.bottomGlass || !edgeLayout.hasHomeViewport()) edgeLayout.restore()
            bottomUsesLayout = usesLayout
            bottom = glassBottomContainer?.let {
                GlassPane(it, activity, "bottom", it.indexOfChild(bottomControlBranch), preserveNativeFills = usesLayout,
                    navigationDark = navigationDark)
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
        bottom?.let { pane -> bottomControls?.let { native ->
            if (bottomBinding?.native !== native) {
                bottomBinding?.close()
                val backdrop = if (usesLayout) null else pane.container.findViewById<View>(hostIds.bottomBackdrop)
                bottomBinding = HostDockBinding(native, pane, false, backdrop) { settleDockSwitchNow() }
            }
            bottomBinding?.update(appearance, force = true)
        } }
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
        if (topPanes.isNotEmpty()) topLayout.updateForeground(topIsDark())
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
        val selectedDestination = bottomBinding?.selectedDestination()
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
            "商城", "消息", "我" -> destination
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
        val dock = bottom?.takeIf { bottomBinding?.presenting == true }
        if (!freezeLayout) {
            if (homeContent && !groupon && dock?.view?.isShown == true) shootSamePlacement.update(sceneNodes)
            else shootSamePlacement.restore()
        }
        if (dock != null && bottomBar != null && bottomContainer != null) {
            val dockTop = dock.bodyBounds().top
            val feedViewport = homeContent && !groupon && (!friendsChannel || pageList == null)
            val seekInset = edgeLayout.seekForegroundInset(nodes, bottomBar)
            val barTop = IntArray(2).also(bottomBar::getLocationOnScreen)[1]
            if (!freezeLayout) edgeLayout.apply(nodes, bottomBar, bottomContainer, systemNavigation.bottomInset,
                appearance.flag("control_drop"), seekInset, (barTop - dockTop).coerceAtLeast(0), feedPager, feedViewport,
                pageList, sceneHost ?: pageBranch, pageKind)
            if (homeContent && !groupon) edgeLayout.applySeekBar(nodes, bottomBar, dockTop)
        } else if (!freezeLayout && (!appearance.bottomGlass || !homeContent || !edgeLayout.hasHomeViewport())) {
            edgeLayout.restore()
        }
        if (!freezeLayout) edgeLayout.applyPageSpacer(nodes, bottomBar.takeIf { dock != null }, sceneHost, pageKind,
            systemNavigation.bottomInset)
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
                append(" bottomControls=").append(bottomControls?.javaClass?.simpleName ?: "-")
                    .append('/').append(resourceName(bottomControls))
                append(" bottomDirect=").append(bottomControls?.parent === bottomContainer)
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
        val currentPanes = activeTopPanes + listOfNotNull(bottom, drawer.pane,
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
            photoPage, mediaForPane, contentRoots, mediaNodes, liveFeedPage)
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
                .put("pageListBottomGapPx", pageList?.let { list ->
                    val visible = Rect()
                    val window = Rect()
                    if (list.getGlobalVisibleRect(visible) && root.getGlobalVisibleRect(window))
                        (window.bottom - visible.bottom).coerceAtLeast(0) else null
                } ?: JSONObject.NULL)
                .put("paneFrames", paneFrames ?: sampler.frameStatus())
                .put("topBinding", channelBinding?.describe()?.optString("state") ?: JSONObject.NULL)
                .put("bottomBinding", bottomBinding?.describe()?.optString("state") ?: JSONObject.NULL)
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
