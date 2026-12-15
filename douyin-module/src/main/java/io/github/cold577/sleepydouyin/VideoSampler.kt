package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Rect
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.Choreographer
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import org.json.JSONArray
import org.json.JSONObject
import java.util.IdentityHashMap
import kotlin.math.roundToInt

/** Resolve the current vertical feed item from the pager's own viewport. */
internal fun centeredFeedPage(pager: ViewGroup): View? {
    val viewport = Rect()
    if (!pager.getGlobalVisibleRect(viewport)) return null
    val centerX = viewport.centerX()
    val centerY = viewport.centerY()
    val bounds = Rect()
    var best: View? = null
    var bestArea = 0L
    for (index in 0 until pager.childCount) {
        val child = pager.getChildAt(index)
        if (!child.isShown || child.alpha <= 0f || !child.getGlobalVisibleRect(bounds) ||
            !bounds.contains(centerX, centerY)) continue
        val area = bounds.width().toLong() * bounds.height()
        if (area >= bestArea) { best = child; bestArea = area }
    }
    return best
}

/** Two read slots plus a retained completed slot per producer; geometry follows host frames. */
internal class VideoSampler(private val root: View, private val report: (String) -> Unit,
    resolver: VideoSurfaceResolver?, private val refreshSources: () -> Unit = {}) {
    private val handler = Handler(Looper.getMainLooper())
    private val choreographer = Choreographer.getInstance()
    private val reader = SceneMediaReader(resolver, report)
    private var source: View? = null // The owning feed item/photo, independent of each bar's producer.
    private var panes: List<GlassPane> = emptyList()
    private var paneMedia: Map<GlassPane, View?> = emptyMap()
    private var mediaCandidates: List<View> = emptyList()
    private var liveFeedPage: View? = null
    private var playbackBackdropHeld = false
    private var liveFrameReady = false
    private val liveGlass = LiveGlassScene()
    private val livePlaceholders = HashSet<GlassPane>()
    private var liveTranslucent = false
    private var reportedLiveEpoch = -1L
    private var liveBackdrop = LocalBackdrop(emptyList())
    private var liveBackdropSource: View? = null
    private var lastLiveComposeAt = 0L
    private var lastLiveJobs: List<Pair<GlassPane, Rect>> = emptyList()
    private var lastSources: List<View> = emptyList()
    private var backdrop = LocalBackdrop(emptyList())
    private var contentOwner: View? = null
    private var photoPage = false
    private var photoGapStarted = 0L
    private var lastPublishedOwner: View? = null
    private var carouselDragging = false
    private var carouselSettlesAt = 0L
    private var generation = 0
    private val producerSlots = IdentityHashMap<View, List<SceneMediaReader.Slot>>()
    private data class CompletedFrame(val slot: SceneMediaReader.Slot, val pixels: Bitmap,
        val epoch: Int, val producer: android.view.Surface?, val liveOwner: View?,
        val liveBinding: VideoSurfaceResolver.LiveFrameReader?, val liveEpoch: Long)
    private val completedFrames = IdentityHashMap<View, CompletedFrame>()
    private val completedSerial = IdentityHashMap<View, Long>()
    private var alwaysTranslucent = false
    private var swipeSaver = false
    private var swipeInFeed = false
    private var swipeResumeAt = 0L
    private var feedDragging = false
    private var feedSettlesAt = 0L
    private var dockGestureActive = false
    private var dockQuietUntil = 0L
    private val inFlight: Int get() = producerSlots.values.sumOf { slots -> slots.count { it.busy } }
    private var framePending = false
    private var dirty = false
    private var active = false
    private var nextFrameTime = 0L
    private var pulseUntil = 0L
    private var firstFrameReported = false
    var completed = 0
        private set
    private var sequence = 0L
    private val publishedSources = HashMap<GlassPane, View?>()
    private data class PaneFrameDiagnostic(
        val selected: View?,
        val bounds: Rect,
        val frameAvailable: Boolean,
        val frameSerial: Long,
        val publication: String,
        val retryDelayMs: Long,
    )
    private val paneFrameDiagnostics = HashMap<GlassPane, PaneFrameDiagnostic>()
    private data class PaneInput(val bounds: Rect, val media: View?, val serial: Long,
        val baseColor: Int, val scene: LocalBackdrop.Frame)
    private val publishedInputs = HashMap<GlassPane, PaneInput>()
    private val bands = HashMap<GlassPane, Bitmap>()
    private val paint = Paint(Paint.FILTER_BITMAP_FLAG)
    private var metricStart = 0L
    private var metricSamples = 0
    private var metricCaptureTicks = 0
    private var metricBottomUpdates = 0
    private var metricCost = 0L
    private var metricMaxCost = 0L
    private var metricUnavailable = 0
    private var producerCount = 0
    private var metricStaleReads = 0
    private var metricMotionUpdates = 0
    private var metricComposeNs = 0L
    private var metricPublications = 0
    private var metricCoveredPanes = 0
    private var lastMetrics = JSONObject()
    private val next = Runnable { request() }
    /**
     * Live mode keeps sampling stopped, so the plain [next] hop can never observe the room
     * ending: only [capture] re-evaluates the scene and clears [liveTranslucent]. Re-checking
     * through [request] dead-ends in that same throttle branch forever, which is why the bars
     * stayed translucent after leaving a live card.
     */
    private val liveRecheck: Runnable = Runnable {
        capture()
        if (liveTranslucent && !dockSamplingPaused() && !handler.hasCallbacks(liveRecheck)) {
            handler.postDelayed(liveRecheck, 250L)
        }
    }
    private val frame = Choreographer.FrameCallback { time ->
        framePending = false
        if (active && root.hasWindowFocus() && !dockSamplingPaused()) {
            val commentOnly = panes.size == 1 && panes.first().name == "comment-sheet"
            val samplingHz = if (commentOnly) GlassFrameRate.commentSamplingHz(root)
                else GlassFrameRate.captureSamplingHz(root)
            val frameNs = (1_000_000_000.0 / samplingHz).toLong()
            if (time + 500_000L < nextFrameTime) {
                if (commentOnly) {
                    handler.removeCallbacks(next)
                    handler.postDelayed(next, ((nextFrameTime - time) / 1_000_000L).coerceAtLeast(1L))
                } else request()
            } else {
                nextFrameTime = if (nextFrameTime == 0L || time - nextFrameTime > frameNs * 2)
                    time + frameNs else nextFrameTime + frameNs
                capture()
            }
        }
    }

    fun describeLayers(): JSONArray = backdrop.describe()
    fun metrics(): JSONObject = lastMetrics
    fun frameStatus(): JSONObject = JSONObject().also { result ->
        for (pane in panes) {
            val state = paneFrameDiagnostics[pane]
            val status = when {
                renderingSuppressed() -> "translucent"
                playbackBackdropHeld -> "paused"
                else -> state?.publication ?: "not-sampled"
            }
            result.put(pane.name, JSONObject()
                .put("source", state?.selected?.javaClass?.simpleName ?: paneMedia[pane]?.javaClass?.simpleName)
                .put("status", status)
                .put("suppressionReason", when {
                    alwaysTranslucent -> "always-translucent"
                    renderingSuppressed() -> "feed-swipe-saver"
                    else -> JSONObject.NULL
                })
                .put("frameAvailable", !renderingSuppressed() && state?.frameAvailable == true))
        }
    }
    fun describeSources(): JSONObject = JSONObject().also { result ->
        for (pane in panes) {
            val state = paneFrameDiagnostics[pane]
            result.put(pane.name, JSONObject()
                .put("configuredCandidate", sourceDescription(paneMedia[pane]))
                .put("selectedSource", sourceDescription(state?.selected))
                .put("publishedSource", sourceDescription(publishedSources[pane]))
                .put("bounds", state?.bounds?.toShortString())
                .put("frameAvailable", state?.frameAvailable ?: false)
                .put("frameSerial", state?.frameSerial ?: 0L)
                .put("publication", state?.publication ?: "not-sampled")
                .put("retryDelayMs", state?.retryDelayMs ?: 0L))
        }
    }
    private fun sourceDescription(media: View?): JSONObject = JSONObject()
        .put("class", media?.javaClass?.name)
        .put("identity", media?.let(System::identityHashCode))
        .put("bounds", media?.let { node -> Rect().also { node.getGlobalVisibleRect(it) }.toShortString() })
    fun needsSourceDiscovery(): Boolean = source?.let { !it.isShown || it.alpha <= 0f } == true ||
        paneMedia.any { (pane, media) -> media != null && (!media.isShown || !media.isAttachedToWindow ||
            pane.name != "comment-sheet" && pane.bounds()?.let { bounds ->
            Rect().let { visible -> !media.getGlobalVisibleRect(visible) || !Rect.intersects(bounds, visible) }
        } == true) }
    fun isPhotoPage(): Boolean = photoPage
    private fun isLive(view: View?): Boolean = view?.javaClass?.name == SceneMediaReader.LIVE
    fun holdPlaybackBackdrop(held: Boolean) {
        if (playbackBackdropHeld == held) return
        playbackBackdropHeld = held
        if (held) cancelScheduled() else { lastLiveComposeAt = 0L; request() }
    }
    fun hasFeedMedia(): Boolean = source != null || liveFeedPage != null || photoPage

    fun setRenderingOptions(settings: ModuleSettings.Appearance) {
        val flat = settings.flag("render_translucent_only")
        val saver = settings.flag("render_swipe_saver")
        if (flat == alwaysTranslucent && saver == swipeSaver) return
        val wasSuppressed = renderingSuppressed()
        alwaysTranslucent = flat
        swipeSaver = saver
        renderingModeChanged(wasSuppressed)
    }

    fun feedMotion(moving: Boolean, inFeed: Boolean = false) {
        val wasSuppressed = renderingSuppressed()
        val now = SystemClock.uptimeMillis()
        if (moving) swipeInFeed = inFeed
        swipeResumeAt = if (!moving && swipeInFeed) now + 64L else 0L
        feedDragging = moving
        feedSettlesAt = if (moving) 0L else now + 220L
        renderingModeChanged(wasSuppressed)
    }

    private fun renderingSuppressed(): Boolean = alwaysTranslucent ||
        (swipeSaver && swipeInFeed && (feedDragging || SystemClock.uptimeMillis() < swipeResumeAt))

    private fun renderingModeChanged(wasSuppressed: Boolean) {
        val suppressed = renderingSuppressed()
        if (!wasSuppressed && suppressed) {
            cancelScheduled()
            generation++ // An in-flight read can complete, but cannot publish after suspension.
            completedFrames.clear(); completedSerial.clear()
            publishedInputs.clear(); publishedSources.clear(); livePlaceholders.clear()
            liveGlass.reset()
            liveFrameReady = false
            nextFrameTime = 0L; lastLiveComposeAt = 0L
            panes.forEach { it.showLightweight() }
        }
        request()
    }
    fun isCarouselMoving(): Boolean = carouselDragging || SystemClock.uptimeMillis() < carouselSettlesAt
    fun carouselMotion(moving: Boolean) {
        if (!photoPage && moving) return
        carouselDragging = moving
        carouselSettlesAt = if (moving) 0L else SystemClock.uptimeMillis() + 32
        if (moving) cancelScheduled() else handler.postDelayed(next, 32)
    }

    fun configure(source: View?, panes: List<GlassPane>, backgroundLayers: List<View> = emptyList(),
        owner: View? = null, photoPage: Boolean = false, media: Map<GlassPane, View?> = emptyMap(),
        contentRoots: Set<View> = emptySet(), mediaCandidates: List<View> = emptyList(), liveFeedPage: View? = null,
        preserveRemoved: Boolean = false): Boolean {
        val changed = this.source !== source || this.panes != panes || backdrop.layers != backgroundLayers ||
            contentOwner !== owner || this.photoPage != photoPage || paneMedia != media || backdrop.contentRoots != contentRoots ||
            this.mediaCandidates != mediaCandidates || this.liveFeedPage !== liveFeedPage
        val sceneChanged = this.source !== source || contentOwner !== owner || this.photoPage != photoPage
        if (contentOwner !== owner) photoGapStarted = 0
        contentOwner = owner
        this.photoPage = photoPage
        if (!photoPage) { carouselDragging = false; carouselSettlesAt = 0 }
        if (changed) {
            // An ownership/geometry change is not a sampler pause. Retain completed
            // frames per producer; publication rechecks pane membership, live Surface
            // identity and intersection. Invalidating the whole epoch here starved
            // both bars during rapid feed changes and while opening the drawer.
            this.panes.filter { it !in panes }.forEach {
                if (!preserveRemoved) it.reset()
                bands.remove(it)?.recycle()
                publishedSources.remove(it)
                publishedInputs.remove(it)
                paneFrameDiagnostics.remove(it)
                livePlaceholders.remove(it)
            }
            this.source = source
            this.panes = panes
            if (liveTranslucent || renderingSuppressed()) panes.forEach { it.showLightweight() }
            this.paneMedia = media
            this.mediaCandidates = mediaCandidates
            this.liveFeedPage = liveFeedPage
            lastLiveComposeAt = 0L
            backdrop = LocalBackdrop(backgroundLayers, contentRoots)
            publishedInputs.clear()
            if (sceneChanged) {
                paneFrameDiagnostics.clear()
                nextFrameTime = 0
            }
        }
        return changed
    }

    fun resume() {
        if (!active) {
            metricStart = SystemClock.uptimeMillis()
            metricSamples = 0; metricBottomUpdates = 0; metricCost = 0; metricMaxCost = 0
            metricCaptureTicks = 0
            metricStaleReads = 0; metricMotionUpdates = 0; metricComposeNs = 0
            metricPublications = 0; metricCoveredPanes = 0; metricUnavailable = 0
        }
        active = true
        request()
    }
    fun onHostDraw() {
        dirty = true
        request()
    }

    fun dockGesture(held: Boolean) {
        if (dockGestureActive == held) return
        dockGestureActive = held
        if (held) cancelScheduled() else deferDockSampling()
    }

    fun deferDockSampling() {
        dockQuietUntil = SystemClock.uptimeMillis() + DOCK_SWITCH_SETTLE_MS
        nextFrameTime = 0L
        cancelScheduled()
        request()
    }

    private fun dockSamplingPaused(): Boolean = dockGestureActive || SystemClock.uptimeMillis() < dockQuietUntil

    private fun cancelScheduled() {
        handler.removeCallbacks(next)
        handler.removeCallbacks(liveRecheck)
        if (framePending) choreographer.removeFrameCallback(frame)
        framePending = false
    }
    fun pause() {
        if (!active) return
        active = false
        generation++
        completedFrames.clear(); completedSerial.clear()
        lastLiveComposeAt = 0L; lastLiveJobs = emptyList(); lastSources = emptyList()
        liveFrameReady = false
        liveTranslucent = false
        liveGlass.reset(); livePlaceholders.clear(); liveBackdropSource = null
        liveBackdrop = LocalBackdrop(emptyList())
        publishedInputs.clear()
        feedDragging = false; feedSettlesAt = 0L; swipeInFeed = false; swipeResumeAt = 0L
        dockGestureActive = false
        dockQuietUntil = 0L
        pulseUntil = 0
        carouselDragging = false
        carouselSettlesAt = 0
        nextFrameTime = 0
        cancelScheduled()
        // In-flight scratch remains owned until its callback; idle producer buffers can go now.
        retireProducers(emptyList())
        bands.values.forEach { it.recycle() }; bands.clear()
        report("sampling paused completed=$completed requested=${reader.requested} inFlight=$inFlight")
    }
    fun pulse() {
        if (Looper.myLooper() != Looper.getMainLooper()) { handler.post { pulse() }; return }
        if (!active || !root.hasWindowFocus()) return
        pulseUntil = SystemClock.uptimeMillis() + 420
        request()
    }
    fun stopBurst() {
        if (Looper.myLooper() != Looper.getMainLooper()) { handler.post { stopBurst() }; return }
        // Dispatchers also report stops from the outgoing/preloaded player. Visible
        // producers are authoritative; an unrelated stop cannot cancel their reads.
        request()
    }
    fun sourceChanged() {
        // Dispatcher events also come from outgoing/preloaded players. Actual
        // ownership changes are checked by configure and the Surface read token.
        if (alwaysTranslucent) return
        reader.sourceChanged()
        pulseUntil = SystemClock.uptimeMillis() + 420
        nextFrameTime = 0
        request()
    }
    fun request() {
        if (!active || framePending || panes.isEmpty() || !root.hasWindowFocus() || isCarouselMoving() ||
            playbackBackdropHeld || dockGestureActive) return
        val dockDelay = dockQuietUntil - SystemClock.uptimeMillis()
        if (dockDelay > 0L) {
            if (!handler.hasCallbacks(next)) handler.postDelayed(next, dockDelay)
            return
        }
        if (liveTranslucent) {
            if (!handler.hasCallbacks(liveRecheck)) handler.postDelayed(liveRecheck, 250L)
            return
        }
        if (renderingSuppressed()) {
            if (!alwaysTranslucent && !feedDragging && !handler.hasCallbacks(next))
                handler.postDelayed(next, (swipeResumeAt - SystemClock.uptimeMillis()).coerceAtLeast(1L))
            return
        }
        if (panes.size == 1 && panes.first().name == "comment-sheet") {
            val remaining = nextFrameTime - System.nanoTime()
            if (remaining > 500_000L) {
                if (!handler.hasCallbacks(next)) handler.postDelayed(next, (remaining / 1_000_000L).coerceAtLeast(1L))
                return
            }
        }
        handler.removeCallbacks(next)
        framePending = true
        choreographer.postFrameCallback(frame)
    }

    private fun band(pane: GlassPane, bounds: Rect): Bitmap {
        val maxHeight = when (pane.name) {
            FEED_SIDEBAR_PANE -> 384
            "comment-sheet" -> 576
            else -> 128
        }
        val paneWidth = bounds.width().coerceAtLeast(1)
        val paneHeight = bounds.height().coerceAtLeast(1)
        val maxWidth = if (pane.usesFrostedCommentBackdrop) 320 else 384
        val scale = minOf(1f, maxWidth.toFloat() / paneWidth, maxHeight.toFloat() / paneHeight)
        val width = (paneWidth * scale).roundToInt().coerceIn(1, maxWidth)
        val height = (paneHeight * scale).roundToInt().coerceIn(4, maxHeight)
        val previous = bands[pane]
        if (previous != null && previous.width == width && previous.height == height) return previous
        previous?.recycle()
        return Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888).also { bands[pane] = it }
    }

    private fun jobs(): List<Pair<GlassPane, Rect>> =
        panes.mapNotNull { pane -> pane.bounds()?.let { pane to it } }

    private fun publishLivePlaceholder(jobs: List<Pair<GlassPane, Rect>>) {
        for ((pane, _) in jobs) {
            if (pane in livePlaceholders) continue
            // Native content remains visible through the glass until this room owns a frame.
            pane.clearBackdrop()
            livePlaceholders.add(pane)
            publishedInputs.remove(pane)
            publishedSources.remove(pane)
        }
    }

    private fun usableFrame(source: View): CompletedFrame? = completedFrames[source]?.takeIf {
        it.epoch == generation && (!isLive(source) || (it.liveOwner === contentOwner && it.liveEpoch == liveGlass.epoch)) &&
            (it.liveBinding?.isBound?.invoke() ?: true) && reader.stillBound(source, it.producer)
    }

    /** Publish completed input for the current pane geometry. */
    private fun publish(jobs: List<Pair<GlassPane, Rect>>, media: Map<GlassPane, View?>,
        scene: LocalBackdrop.Frame, liveScene: Boolean) {
        if (jobs.isEmpty()) return
        val started = SystemClock.elapsedRealtimeNanos()
        try {
            metricPublications++
            val frames = media.values.filterNotNull().distinct().associateWith { source ->
                usableFrame(source)
            }
            val moving = feedDragging || SystemClock.uptimeMillis() < feedSettlesAt
            for ((pane, bounds) in jobs) {
                val source = media[pane]
                val frame = frames[source]
                var publication = if (source == null) "static-or-no-media" else if (frame == null) "frame-unavailable" else "pending"
                val retryDelay = source?.let(reader::retryDelay) ?: 0L
                val previousSource = publishedSources[pane]
                val liveChanged = (isLive(source) || isLive(previousSource)) && previousSource !== source
                val obsoleteLiveFrame = isLive(source) && completedFrames.containsKey(source) && frame == null
                if (source != null && frame == null && retryDelay == 0L && !liveChanged && !obsoleteLiveFrame) {
                    paneFrameDiagnostics[pane] = PaneFrameDiagnostic(source, Rect(bounds), false, 0L,
                        "waiting-for-frame", retryDelay)
                    continue
                }
                val localScene = LocalBackdrop.Frame(scene.layers.filter {
                    Rect.intersects(it.visible, bounds) && pane.acceptsBackdropLayer(it.view)
                })
                // The sheet floats over the live feed. When no producer resolves for it,
                // the theme base would be painted as an opaque plate and the sheet reads
                // as a black panel until the feed is re-sampled after it closes. Keep that
                // band clear so the real content stays visible through the glass instead.
                val fallbackBase = when {
                    liveScene -> Color.TRANSPARENT
                    pane.name == "comment-sheet" -> Color.TRANSPARENT
                    else -> pane.appearance.baseColor
                }
                val input = PaneInput(Rect(bounds), source, if (frame == null) 0L else completedSerial[source] ?: 0L,
                    fallbackBase, localScene)
                // Unknown/animated drawables and article subtrees never use this shortcut.
                // Exact matrices, clip rectangles, bitmap generations and producer serials
                // must all agree before an unchanged band can skip software drawing/copying.
                if (localScene.reusable && publishedInputs[pane] == input) {
                    pane.sampleRetainedAppearance()
                    publication = "retained"
                    paneFrameDiagnostics[pane] = PaneFrameDiagnostic(source, Rect(bounds), frame != null,
                        if (frame == null) 0L else completedSerial[source] ?: 0L, publication, retryDelay)
                    continue
                }
                runCatching {
                    val staging = band(pane, bounds)
                    localScene.renderInto(staging, bounds, source, frame?.pixels, paint, input.baseColor)
                    val offered = pane.offer(staging)
                    publication = if (offered) "offered" else "unchanged"
                    if (offered) {
                        if (moving) metricMotionUpdates++
                        if (pane.name == "bottom") metricBottomUpdates++
                    }
                    livePlaceholders.remove(pane)
                    publishedInputs[pane] = input
                    publishedSources[pane] = source
                    if (source == null || frame != null) lastPublishedOwner = contentOwner
                }.onFailure {
                    publication = "render-failed"
                    report("local scene render failed: $it")
                }
                paneFrameDiagnostics[pane] = PaneFrameDiagnostic(source, Rect(bounds), frame != null,
                    if (frame == null) 0L else completedSerial[source] ?: 0L, publication, retryDelay)
            }
        } finally { metricComposeNs += SystemClock.elapsedRealtimeNanos() - started }
    }

    private fun capture() {
        if (!active || !root.hasWindowFocus() || isCarouselMoving() || playbackBackdropHeld ||
            renderingSuppressed() || dockSamplingPaused()) return
        refreshSources()
        val jobs = jobs()
        if (jobs.isEmpty()) return
        metricCaptureTicks++
        val now = SystemClock.uptimeMillis()
        val page = liveFeedPage
        val pager = page?.parent as? ViewGroup
        val pageMismatch = page != null && (pager == null || centeredFeedPage(pager) !== page)
        val currentLivePage = page?.takeUnless { pageMismatch }
        val primaryLive = source?.takeIf {
            (page == null || currentLivePage != null) && isLive(it) && it.isShown && it.isAttachedToWindow
        }
        val liveScene = primaryLive != null
        val pendingLive = source == null &&
            ((page != null && currentLivePage != null) || mediaCandidates.any(::isLive))
        if (liveScene) {
            if (!liveTranslucent) {
                liveTranslucent = true
                generation++
                completedFrames.clear(); completedSerial.clear()
                publishedInputs.clear(); publishedSources.clear(); livePlaceholders.clear()
                liveGlass.reset()
                liveFrameReady = false
                nextFrameTime = 0L
                lastLiveComposeAt = 0L
                cancelScheduled()
                panes.forEach { it.showLightweight() }
                report("live translucent fallback page=${System.identityHashCode(page)} " +
                    "source=${System.identityHashCode(primaryLive)} panes=${panes.size}")
            }
            if (!handler.hasCallbacks(liveRecheck)) handler.postDelayed(liveRecheck, 250L)
            return
        }
        if (liveTranslucent) {
            liveTranslucent = false
            generation++
            completedFrames.clear(); completedSerial.clear()
            publishedInputs.clear(); publishedSources.clear()
            livePlaceholders.clear()
            liveGlass.reset()
            liveFrameReady = false
            nextFrameTime = 0L
            lastLiveComposeAt = 0L
        }
        val geometry = Rect()
        (currentLivePage ?: source)?.getGlobalVisibleRect(geometry)
        val viewport = geometry.hashCode().toLong() * 31L + (pager?.scrollY ?: 0)
        liveGlass.update(liveScene || pendingLive, contentOwner, primaryLive, viewport, feedDragging || pageMismatch, now)
        if (liveGlass.active && !liveGlass.canRead(now)) {
            publishLivePlaceholder(jobs)
            lastLiveComposeAt = 0L
            handler.removeCallbacks(next)
            handler.postDelayed(next, if (pendingLive && !feedDragging && !pageMismatch) 32L else 16L)
            return
        }
        if (liveBackdropSource !== primaryLive) {
            liveBackdropSource = primaryLive
            liveBackdrop = LocalBackdrop(listOfNotNull(primaryLive))
        }
        // Playback publishes immediately on new pixels. While geometry is
        // stable, repeated display ticks need not redraw the same live band.
        if (liveScene && !feedDragging && now >= feedSettlesAt && !liveFrameReady && jobs == lastLiveJobs &&
            now - lastLiveComposeAt < 33L && lastSources.none { media ->
                reader.retryDelay(media) == 0L && producerSlots[media]?.none { it.busy } != false
            }) {
            scheduleSources(lastSources)
            return
        }
        if (liveScene) { lastLiveComposeAt = now; lastLiveJobs = jobs } else lastLiveComposeAt = 0L
        liveFrameReady = false
        val photo = source?.takeIf { it.isShown && it.alpha > 0f }
        val photoBounds = Rect()
        photo?.getGlobalVisibleRect(photoBounds)
        val photoGap = photoPage && (photo !is ImageView || photoBounds.width() < photo.width * .96f)
        if (photoGap && contentOwner != null && lastPublishedOwner === contentOwner) {
            val now = SystemClock.uptimeMillis()
            if (photoGapStarted == 0L) photoGapStarted = now
            if (now - photoGapStarted < 500) { handler.postDelayed(next, 16); return }
        } else photoGapStarted = 0
        jobs.forEach { it.first.appearance.refresh() }
        // Read each producer's screen geometry once for this display tick, not
        // again for every pane, callback and publication.
        val prepareStarted = SystemClock.elapsedRealtimeNanos()
        val commentOnly = jobs.all { it.first.name == "comment-sheet" }
        val capturedBackdrop = backdrop
        val scene = backdrop.prepare(jobs.map { it.second })
        val nonLiveMedia = mediaCandidates.filterNot { isLive(it) }
        val sceneMedia = jobs.associate { (pane, bounds) ->
            val media = scene.mediaFor(bounds,
                if (pane.name == FEED_SIDEBAR_PANE) nonLiveMedia.filter(pane::ownsSampleSource) else nonLiveMedia)
            if (media == null && scene.layers.any { it.view in mediaCandidates && Rect.intersects(it.visible, bounds) })
                metricCoveredPanes++
            pane to media
        }
        // Include preparation/selection in the existing composition-cost metric
        // so moving work out of publish() cannot manufacture an apparent speedup.
        metricComposeNs += SystemClock.elapsedRealtimeNanos() - prepareStarted
        val sources = sceneMedia.values.filterNotNull().distinct()
        lastSources = sources
        producerCount = sources.size
        retireProducers(mediaCandidates)
        val serial = ++sequence
        val epoch = generation
        val sampledOwner = contentOwner
        val liveEpoch = liveGlass.epoch
        val started = SystemClock.uptimeMillis()
        dirty = false
        fun valid(): Boolean = active && root.hasWindowFocus() && epoch == generation &&
            !isCarouselMoving() && !renderingSuppressed()
        fun recordRead(failed: Boolean) {
            completed++
            metricSamples++
            if (failed) metricUnavailable++
            val cost = SystemClock.uptimeMillis() - started
            metricCost += cost; metricMaxCost = maxOf(metricMaxCost, cost)
            val now = SystemClock.uptimeMillis()
            if (!firstFrameReported || now - metricStart >= 10_000) {
                firstFrameReported = true
                val elapsed = (now - metricStart).coerceAtLeast(1)
                val requestedHz = if (commentOnly) GlassFrameRate.COMMENT_MAX_HZ else GlassFrameRate.MAX_HZ
                lastMetrics = JSONObject().put("targetHz", if (commentOnly)
                    GlassFrameRate.commentSamplingHz(root) else GlassFrameRate.captureSamplingHz(root))
                    .put("requestedMinHz", requestedHz).put("requestedMaxHz", requestedHz)
                    .put("displayRefreshHz", root.display?.refreshRate ?: 0f)
                    .put("displayModeId", root.display?.mode?.modeId ?: -1)
                    .put("windowMs", elapsed)
                    .put("captureTicks", metricCaptureTicks).put("captureHz", metricCaptureTicks * 1000.0 / elapsed)
                    .put("completedSamples", metricSamples).put("sampleHz", metricSamples * 1000.0 / elapsed)
                    .put("bottomChangedFrames", metricBottomUpdates).put("bottomUpdateHz", metricBottomUpdates * 1000.0 / elapsed)
                    .put("meanReadInputMs", metricCost.toDouble() / metricSamples.coerceAtLeast(1))
                    .put("maxReadInputMs", metricMaxCost).put("producerCount", producerCount)
                    .put("unavailableReads", metricUnavailable).put("inFlightReads", inFlight)
                    .put("staleReads", metricStaleReads).put("motionPaneUpdates", metricMotionUpdates)
                    .put("composeMsPerTick", metricComposeNs / 1_000_000.0 / metricCaptureTicks.coerceAtLeast(1))
                    .put("compositionPasses", metricPublications).put("fullyCoveredMediaPanes", metricCoveredPanes)
                    .put("sampleUnit", "completed producer reads; latest input composed once per sampling display tick, not display FPS")
                val status = if (metricSamples > metricUnavailable) "source success" else "source unavailable"
                report("$status source=${source?.javaClass?.name}@${System.identityHashCode(source)} completed=$completed metrics=$lastMetrics")
                metricStart = now; metricSamples = 0; metricBottomUpdates = 0; metricCost = 0; metricMaxCost = 0; metricUnavailable = 0
                metricCaptureTicks = 0
                metricStaleReads = 0; metricMotionUpdates = 0; metricComposeNs = 0
                metricPublications = 0; metricCoveredPanes = 0
            }
        }
        var directCommentRead = false
        for (media in sources) {
            if (reader.retryDelay(media) > 0) continue
            val slots = producerSlots.getOrPut(media) { List(3) { SceneMediaReader.Slot() } }
            // Latest-only: a second queued PixelCopy adds producer latency without a newer presentation.
            // Callback completion schedules the next read; displayed pixels retain their separate slot.
            if (slots.any { it.busy }) continue
            val slot = slots.firstOrNull { !it.busy && completedFrames[media]?.slot !== it } ?: continue
            slot.busy = true
            slot.retain(listOf(media))
            val liveRead = isLive(media)
            if (commentOnly && sources.size == 1) directCommentRead = true
            val readWidth = when {
                !commentOnly -> 256
                jobs.all { it.first.usesFrostedCommentBackdrop } -> 320
                else -> 384
            }
            reader.read(media, slot, readWidth, { valid() && (!liveRead || liveEpoch == liveGlass.epoch && !playbackBackdropHeld) }) { result ->
                // Retain the newest frame; publish using current host geometry.
                try {
                    val live = isLive(media)
                    if (result.stale || (live && (sampledOwner !== contentOwner || liveEpoch != liveGlass.epoch))) {
                        metricStaleReads++; return@read
                    }
                    val sceneCurrent = backdrop === capturedBackdrop && contentOwner === sampledOwner &&
                        this@VideoSampler.jobs() == jobs
                    if (valid() && result.pixels != null && serial >= (completedSerial[media] ?: 0L) &&
                        (!live || liveGlass.confirmFrame(liveEpoch, result.producer, result.liveBinding))) {
                        completedFrames[media] = CompletedFrame(slot, result.pixels, epoch, result.producer,
                            if (live) sampledOwner else null, result.liveBinding, liveEpoch)
                        completedSerial[media] = serial
                        if (live) liveFrameReady = true
                        // PixelCopy completes between sampling ticks. Publish the new
                        // comment frame immediately when its scene still matches,
                        // instead of displaying the previous frame for another tick.
                        if (commentOnly && sources.size == 1 && sceneCurrent && !dockSamplingPaused()) {
                            publish(jobs, sceneMedia, scene, liveScene)
                        }
                        request()
                    }
                    if (valid()) recordRead(result.failed)
                } finally {
                    slot.busy = false
                    if (active && root.hasWindowFocus()) {
                        retireProducers(mediaCandidates)
                        request()
                    } else retireProducers(emptyList())
                }
            }
        }
        // Latest completed pixels follow current host geometry at the requested
        // display cadence, including 24/30Hz video and transient copy failures.
        // A retained slot is excluded from new reads until it is superseded.
        if (!directCommentRead) {
            publish(jobs, sceneMedia, scene, liveScene = false)
        }
        scheduleSources(sources)
    }

    private fun retireProducers(retained: List<View>) {
        val obsolete = producerSlots.entries.filter { (source, slots) -> source !in retained && slots.none { it.busy } }
        for ((source, slots) in obsolete) {
            completedFrames.remove(source); completedSerial.remove(source)
            slots.forEach { it.retain(emptyList()) }
            producerSlots.remove(source)
        }
    }

    private fun scheduleSources(sources: List<View>) {
        if (!active || !root.hasWindowFocus() || isCarouselMoving() || playbackBackdropHeld) return
        if (sources.isNotEmpty()) {
            val delay = sources.minOf { reader.retryDelay(it) }
            if (delay == 0L) request() else {
                handler.removeCallbacks(next)
                handler.postDelayed(next, delay)
            }
        } else if (dirty || SystemClock.uptimeMillis() < pulseUntil) request()
    }

    companion object {
        const val DOCK_SWITCH_SETTLE_MS = 80L
    }
}
