package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.graphics.Paint
import android.graphics.Rect
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.Choreographer
import android.view.View
import android.widget.ImageView
import org.json.JSONArray
import org.json.JSONObject
import java.util.IdentityHashMap
import kotlin.math.roundToInt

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
        val epoch: Int, val producer: android.view.Surface?)
    private val completedFrames = IdentityHashMap<View, CompletedFrame>()
    private val completedSerial = IdentityHashMap<View, Long>()
    private var feedDragging = false
    private var feedSettlesAt = 0L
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
    private val frame = Choreographer.FrameCallback { time ->
        framePending = false
        if (active && root.hasWindowFocus()) {
            if (time + 500_000L < nextFrameTime) request() else {
                nextFrameTime = if (nextFrameTime == 0L || time - nextFrameTime > FRAME_NS * 2)
                    time + FRAME_NS else nextFrameTime + FRAME_NS
                capture()
            }
        }
    }

    fun describeLayers(): JSONArray = backdrop.describe()
    fun metrics(): JSONObject = lastMetrics
    fun describeSources(): JSONObject = JSONObject().also { result ->
        for (pane in panes) {
            val media = publishedSources[pane]
            result.put(pane.name, JSONObject().put("class", media?.javaClass?.name)
                .put("identity", media?.let { System.identityHashCode(it) })
                .put("bounds", media?.let { node -> Rect().also { node.getGlobalVisibleRect(it) }.toShortString() }))
        }
    }
    fun needsSourceDiscovery(): Boolean = source?.let { !it.isShown || it.alpha <= 0f } == true ||
        paneMedia.any { (pane, media) -> media != null && (!media.isShown || pane.bounds()?.let { bounds ->
            Rect().let { visible -> !media.getGlobalVisibleRect(visible) || !Rect.intersects(bounds, visible) }
        } == true) }
    fun isPhotoPage(): Boolean = photoPage
    fun feedMotion(moving: Boolean) {
        feedDragging = moving
        feedSettlesAt = if (moving) 0L else SystemClock.uptimeMillis() + 220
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
        contentRoots: Set<View> = emptySet(), mediaCandidates: List<View> = emptyList()): Boolean {
        val changed = this.source !== source || this.panes != panes || backdrop.layers != backgroundLayers ||
            contentOwner !== owner || this.photoPage != photoPage || paneMedia != media || backdrop.contentRoots != contentRoots ||
            this.mediaCandidates != mediaCandidates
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
                it.reset(); bands.remove(it)?.recycle()
                publishedSources.remove(it)
                publishedInputs.remove(it)
            }
            this.source = source
            this.panes = panes
            this.paneMedia = media
            this.mediaCandidates = mediaCandidates
            backdrop = LocalBackdrop(backgroundLayers, contentRoots)
            publishedInputs.clear()
            if (sceneChanged) nextFrameTime = 0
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
    fun onHostDraw() { dirty = true; request() }
    private fun cancelScheduled() {
        handler.removeCallbacks(next)
        if (framePending) choreographer.removeFrameCallback(frame)
        framePending = false
    }
    fun pause() {
        if (!active) return
        active = false
        generation++
        completedFrames.clear(); completedSerial.clear()
        publishedInputs.clear()
        feedDragging = false; feedSettlesAt = 0L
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
        reader.sourceChanged()
        pulseUntil = SystemClock.uptimeMillis() + 420
        nextFrameTime = 0
        request()
    }
    fun request() {
        if (!active || framePending || panes.isEmpty() || !root.hasWindowFocus() || isCarouselMoving()) return
        handler.removeCallbacks(next)
        framePending = true
        choreographer.postFrameCallback(frame)
    }

    private fun band(pane: GlassPane, bounds: Rect): Bitmap {
        val width = bounds.width().coerceAtMost(384)
        val height = (bounds.height().toFloat() * width / bounds.width()).roundToInt().coerceIn(4, 128)
        val previous = bands[pane]
        if (previous != null && previous.width == width && previous.height == height) return previous
        previous?.recycle()
        return Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888).also { bands[pane] = it }
    }

    private fun jobs(): List<Pair<GlassPane, Rect>> = panes.mapNotNull { pane ->
        pane.bounds()?.let { pane to it }
    }

    /** One composition/publication per display tick. Callbacks only replace the
     * completed input mailbox; they never compose an intermediate, unpresented band. */
    private fun publish(jobs: List<Pair<GlassPane, Rect>>, media: Map<GlassPane, View?>, scene: LocalBackdrop.Frame) {
        if (jobs.isEmpty()) return
        val started = SystemClock.elapsedRealtimeNanos()
        try {
            metricPublications++
            val frames = media.values.filterNotNull().distinct().associateWith { source ->
                completedFrames[source]?.takeIf { it.epoch == generation && reader.stillBound(source, it.producer) }
            }
            val moving = feedDragging || SystemClock.uptimeMillis() < feedSettlesAt
            for ((pane, bounds) in jobs) {
                val source = media[pane]
                val frame = frames[source]
                if (source != null && frame == null && reader.retryDelay(source) == 0L) continue
                val localScene = LocalBackdrop.Frame(scene.layers.filter { Rect.intersects(it.visible, bounds) })
                val input = PaneInput(Rect(bounds), source, if (frame == null) 0L else completedSerial[source] ?: 0L,
                    pane.appearance.baseColor, localScene)
                // Unknown/animated drawables and article subtrees never use this shortcut.
                // Exact matrices, clip rectangles, bitmap generations and producer serials
                // must all agree before an unchanged band can skip software drawing/copying.
                if (localScene.reusable && publishedInputs[pane] == input) {
                    pane.sampleRetainedAppearance()
                    continue
                }
                runCatching {
                    val staging = band(pane, bounds)
                    localScene.renderInto(staging, bounds, source, frame?.pixels, paint, input.baseColor)
                    if (pane.offer(staging)) {
                        if (moving) metricMotionUpdates++
                        if (pane.name == "bottom") metricBottomUpdates++
                    }
                    publishedInputs[pane] = input
                    publishedSources[pane] = source
                    if (source == null || frame != null) lastPublishedOwner = contentOwner
                }.onFailure { report("local scene render failed: $it") }
            }
        } finally { metricComposeNs += SystemClock.elapsedRealtimeNanos() - started }
    }

    private fun capture() {
        if (!active || !root.hasWindowFocus() || isCarouselMoving()) return
        refreshSources()
        val jobs = jobs()
        if (jobs.isEmpty()) return
        metricCaptureTicks++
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
        val scene = backdrop.prepare(jobs.map { it.second })
        val sceneMedia = jobs.associate { (pane, bounds) ->
            val media = scene.mediaFor(bounds, mediaCandidates)
            if (media == null && scene.layers.any { it.view in mediaCandidates && Rect.intersects(it.visible, bounds) })
                metricCoveredPanes++
            pane to media
        }
        // Include preparation/selection in the existing composition-cost metric
        // so moving work out of publish() cannot manufacture an apparent speedup.
        metricComposeNs += SystemClock.elapsedRealtimeNanos() - prepareStarted
        val sources = sceneMedia.values.filterNotNull().distinct()
        producerCount = sources.size
        retireProducers(mediaCandidates)
        val serial = ++sequence
        val epoch = generation
        val started = SystemClock.uptimeMillis()
        dirty = false
        fun valid(): Boolean = active && root.hasWindowFocus() && epoch == generation && !isCarouselMoving()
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
                lastMetrics = JSONObject().put("targetHz", TARGET_HZ)
                    .put("displayRefreshHz", root.display?.refreshRate ?: 0f).put("windowMs", elapsed)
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
                report("source success source=${source?.javaClass?.name}@${System.identityHashCode(source)} completed=$completed metrics=$lastMetrics")
                metricStart = now; metricSamples = 0; metricBottomUpdates = 0; metricCost = 0; metricMaxCost = 0; metricUnavailable = 0
                metricCaptureTicks = 0
                metricStaleReads = 0; metricMotionUpdates = 0; metricComposeNs = 0
                metricPublications = 0; metricCoveredPanes = 0
            }
        }
        for (media in sources) {
            if (reader.retryDelay(media) > 0) continue
            val slots = producerSlots.getOrPut(media) { List(3) { SceneMediaReader.Slot() } }
            // Latest-only: a second queued PixelCopy adds producer latency without a newer presentation.
            // Callback completion schedules the next read; displayed pixels retain their separate slot.
            if (slots.any { it.busy }) continue
            val slot = slots.firstOrNull { !it.busy && completedFrames[media]?.slot !== it } ?: continue
            slot.busy = true
            slot.retain(listOf(media))
            reader.read(media, slot, ::valid) { result ->
                // Retain the newest frame; publish using current host geometry.
                try {
                    if (result.stale) { metricStaleReads++; return@read }
                    if (valid() && result.pixels != null && serial >= (completedSerial[media] ?: 0L)) {
                        completedFrames[media] = CompletedFrame(slot, result.pixels, epoch, result.producer)
                        completedSerial[media] = serial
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
        publish(jobs, sceneMedia, scene)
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
        if (!active || !root.hasWindowFocus() || isCarouselMoving()) return
        if (sources.isNotEmpty()) {
            val delay = sources.minOf { reader.retryDelay(it) }
            if (delay == 0L) request() else {
                handler.removeCallbacks(next)
                handler.postDelayed(next, delay)
            }
        } else if (dirty || SystemClock.uptimeMillis() < pulseUntil) request()
    }

    companion object {
        private const val TARGET_HZ = 90
        private const val FRAME_NS = 1_000_000_000L / TARGET_HZ
    }
}
