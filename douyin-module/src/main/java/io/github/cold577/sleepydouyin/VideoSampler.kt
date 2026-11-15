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

/** Two bounded slots per producer; each completed producer publishes its own panes immediately. */
internal class VideoSampler(private val root: View, private val report: (String) -> Unit,
    resolver: VideoSurfaceResolver?) {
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
    private val publishedSequence = HashMap<GlassPane, Long>()
    private val publishedSources = HashMap<GlassPane, View?>()
    private val publishedEpoch = HashMap<GlassPane, Int>()
    private val bands = HashMap<GlassPane, Bitmap>()
    private val paint = Paint(Paint.FILTER_BITMAP_FLAG)
    private var metricStart = 0L
    private var metricSamples = 0
    private var metricBottomUpdates = 0
    private var metricCost = 0L
    private var metricMaxCost = 0L
    private var metricUnavailable = 0
    private var producerCount = 0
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
    fun isCarouselMoving(): Boolean = carouselDragging || SystemClock.uptimeMillis() < carouselSettlesAt
    fun carouselMotion(moving: Boolean) {
        if (!photoPage && moving) return
        carouselDragging = moving
        carouselSettlesAt = if (moving) 0L else SystemClock.uptimeMillis() + 120
        if (moving) cancelScheduled() else handler.postDelayed(next, 120)
    }

    fun configure(source: View?, panes: List<GlassPane>, backgroundLayers: List<View> = emptyList(),
        owner: View? = null, photoPage: Boolean = false, media: Map<GlassPane, View?> = emptyMap(),
        contentRoots: Set<View> = emptySet(), mediaCandidates: List<View> = emptyList()): Boolean {
        val changed = this.source !== source || this.panes != panes || backdrop.layers != backgroundLayers ||
            contentOwner !== owner || this.photoPage != photoPage || paneMedia != media || backdrop.contentRoots != contentRoots ||
            this.mediaCandidates != mediaCandidates
        if (contentOwner !== owner) photoGapStarted = 0
        contentOwner = owner
        this.photoPage = photoPage
        if (!photoPage) { carouselDragging = false; carouselSettlesAt = 0 }
        if (changed) {
            generation++
            cancelScheduled()
            this.panes.filter { it !in panes }.forEach {
                it.reset(); bands.remove(it)?.recycle()
                publishedSequence.remove(it); publishedSources.remove(it); publishedEpoch.remove(it)
            }
            this.source = source
            this.panes = panes
            this.paneMedia = media
            this.mediaCandidates = mediaCandidates
            backdrop = LocalBackdrop(backgroundLayers, contentRoots)
            firstFrameReported = false
            nextFrameTime = 0
        }
        return changed
    }

    fun resume() {
        if (!active) {
            metricStart = SystemClock.uptimeMillis()
            metricSamples = 0; metricBottomUpdates = 0; metricCost = 0; metricMaxCost = 0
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
        active = false
        generation++
        pulseUntil = 0
        carouselDragging = false
        carouselSettlesAt = 0
        nextFrameTime = 0
        cancelScheduled()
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
        generation++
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

    private fun capture() {
        if (!active || !root.hasWindowFocus() || isCarouselMoving()) return
        val jobs = panes.mapNotNull { pane -> pane.bounds()?.let { bounds -> pane to bounds } }
        if (jobs.isEmpty()) return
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
        fun currentMedia(bounds: Rect): View? = mediaCandidates.lastOrNull { node ->
            node.isShown && node.alpha > 0f && node.width > 1 && node.height > 1 && Rect().let {
                node.getGlobalVisibleRect(it) && Rect.intersects(it, bounds)
            }
        }
        val sceneMedia = jobs.associate { (pane, bounds) -> pane to currentMedia(bounds) }
        val sources = sceneMedia.values.filterNotNull().distinct()
        producerCount = sources.size
        retireProducers(sources)
        val serial = ++sequence
        val epoch = generation
        val started = SystemClock.uptimeMillis()
        dirty = false
        fun valid(): Boolean = active && root.hasWindowFocus() && epoch == generation && !isCarouselMoving()
        fun publish(group: List<Pair<GlassPane, Rect>>, media: View?, pixels: Bitmap?, failed: Boolean) {
            if (!valid()) { request(); return }
            val result = runCatching {
                for ((pane, bounds) in group) {
                    if (serial < (publishedSequence[pane] ?: 0L) || pane.bounds() != bounds ||
                        currentMedia(bounds) !== media) continue
                    // A transient failure on the same producer keeps the last good
                    // pixels. A newly bound scene never receives an old callback.
                    if (failed && publishedSources[pane] === media && publishedEpoch[pane] == epoch) continue
                    val staging = band(pane, bounds)
                    backdrop.renderInto(staging, bounds, media, pixels, paint, pane.appearance.baseColor)
                    if (pane.offer(staging) && pane.name == "bottom") metricBottomUpdates++
                    publishedSequence[pane] = serial
                    publishedSources[pane] = media
                    publishedEpoch[pane] = epoch
                }
            }
            result.onFailure { report("local scene render failed: $it") }
            if (result.isSuccess && !failed) lastPublishedOwner = contentOwner
            completed++
            metricSamples++
            if (failed) metricUnavailable++
            val cost = SystemClock.uptimeMillis() - started
            metricCost += cost; metricMaxCost = maxOf(metricMaxCost, cost)
            val now = SystemClock.uptimeMillis()
            if (!firstFrameReported || now - metricStart >= 10_000) {
                firstFrameReported = true
                val elapsed = (now - metricStart).coerceAtLeast(1)
                lastMetrics = JSONObject().put("targetHz", 60).put("windowMs", elapsed)
                    .put("completedSamples", metricSamples).put("sampleHz", metricSamples * 1000.0 / elapsed)
                    .put("bottomChangedFrames", metricBottomUpdates).put("bottomUpdateHz", metricBottomUpdates * 1000.0 / elapsed)
                    .put("meanCopyAndComposeInputMs", metricCost.toDouble() / metricSamples.coerceAtLeast(1))
                    .put("maxCopyAndComposeInputMs", metricMaxCost).put("producerCount", producerCount)
                    .put("unavailableReads", metricUnavailable).put("inFlightReads", inFlight)
                    .put("sampleUnit", "independent producer publication; bottomUpdateHz counts changed bottom inputs")
                report("source success source=${source?.javaClass?.name}@${System.identityHashCode(source)} completed=$completed metrics=$lastMetrics")
                metricStart = now; metricSamples = 0; metricBottomUpdates = 0; metricCost = 0; metricMaxCost = 0; metricUnavailable = 0
            }
        }
        val plain = jobs.filter { sceneMedia[it.first] == null }
        if (plain.isNotEmpty()) publish(plain, null, null, false)
        for (media in sources) {
            if (reader.retryDelay(media) > 0) continue
            val slots = producerSlots.getOrPut(media) { List(2) { SceneMediaReader.Slot() } }
            val slot = slots.firstOrNull { !it.busy } ?: continue
            slot.busy = true
            slot.retain(listOf(media))
            val group = jobs.filter { sceneMedia[it.first] === media }
            reader.read(media, slot, ::valid) { result ->
                // Scratch remains owned until its pixels have been copied into the
                // panes. Never let a newer request write into it during publication.
                try {
                    publish(group, media, result.pixels, result.failed)
                } finally {
                    slot.busy = false
                    if (active && root.hasWindowFocus()) {
                        retireProducers(mediaCandidates)
                        scheduleSources()
                    }
                }
            }
        }
        scheduleSources()
    }

    private fun retireProducers(retained: List<View>) {
        val obsolete = producerSlots.entries.filter { (source, slots) -> source !in retained && slots.none { it.busy } }
        for ((source, slots) in obsolete) {
            slots.forEach { it.retain(emptyList()) }
            producerSlots.remove(source)
        }
    }

    private fun scheduleSources() {
        if (!active || !root.hasWindowFocus() || isCarouselMoving()) return
        val sources = panes.mapNotNull { pane -> pane.bounds()?.let { bounds ->
            mediaCandidates.lastOrNull { media -> media.isShown && media.alpha > 0f && Rect().let {
                media.getGlobalVisibleRect(it) && Rect.intersects(it, bounds)
            } }
        } }.distinct()
        if (sources.isNotEmpty()) {
            val delay = sources.minOf { reader.retryDelay(it) }
            if (delay == 0L) request() else {
                handler.removeCallbacks(next)
                handler.postDelayed(next, delay)
            }
        } else if (dirty || SystemClock.uptimeMillis() < pulseUntil) request()
    }

    companion object { private const val FRAME_NS = 1_000_000_000L / 60 }
}
