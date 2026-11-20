package io.github.cold577.sleepydouyin

import android.app.Activity
import android.graphics.Color
import android.graphics.Matrix
import android.graphics.Rect
import android.graphics.RectF
import android.graphics.drawable.ColorDrawable
import android.os.Handler
import android.os.Looper
import android.view.View
import android.view.ViewGroup
import android.view.ViewTreeObserver
import android.widget.FrameLayout
import android.widget.ImageView
import java.util.IdentityHashMap

/** APK 41.0.0 LongArticleTopBarBackgroundPresenter / LongArticleTopBarGlassView contract.
 * Replace only its two mask leaves; all native actions and article layout keep their owners. */
internal class ArticleGlassAdapter(private val activity: Activity, private val report: (String) -> Unit) : HostGlassAdapter {
    companion object { const val ACTIVITY = "com.ss.android.ugc.aweme.searcharticle.detail.ArticleDetailActivity" }
    private val root = activity.window.decorView
    private val hostIds = HostResources.ids(root.resources)
    private val handler = Handler(Looper.getMainLooper())
    private val panes = IdentityHashMap<View, GlassPane>()
    private val alphas = IdentityHashMap<View, Float>()
    private val sampler = VideoSampler(root, report, null)
    private var settings = HostAppearanceReader.last
    private var active = false
    private var closed = false
    private var observer: ViewTreeObserver? = null
    private val settingsObserver: () -> Unit = {
        HostAppearanceReader.load(activity) { next ->
            if (active && !closed && next != null) { settings = next; handler.post(scan) }
        }
    }
    private val scan = Runnable { if (active && settings != null) discover() }
    private val layout = ViewTreeObserver.OnGlobalLayoutListener {
        if (!handler.hasCallbacks(scan)) handler.postDelayed(scan, 160)
    }
    private val draw = ViewTreeObserver.OnPreDrawListener {
        panes.values.forEach { it.syncPlacement() }; sampler.onHostDraw(); true
    }
    override fun resume() {
        if (closed || active) return
        active = true
        HostAppearanceReader.observe(settingsObserver)
        observer = root.viewTreeObserver.also { it.addOnGlobalLayoutListener(layout); it.addOnPreDrawListener(draw) }
        panes.values.forEach { it.resumePane() }; sampler.resume()
        HostAppearanceReader.load(activity) { next ->
            if (active && !closed) { if (next != null) settings = next; handler.post(scan) }
        }
        handler.post(scan)
    }
    override fun pause() {
        if (!active) return
        active = false; handler.removeCallbacks(scan); sampler.pause()
        HostAppearanceReader.unobserve(settingsObserver)
        panes.values.forEach { it.suspendPane() }
        observer?.takeIf { it.isAlive }?.let { it.removeOnGlobalLayoutListener(layout); it.removeOnPreDrawListener(draw) }
        observer = null
    }
    private fun discover() {
        val appearance = settings ?: return
        sampler.setRenderingOptions(appearance)
        val nodes = ArrayList<View>()
        fun visit(node: View) {
            if (node.visibility != View.VISIBLE || node.tag?.toString()?.startsWith("sleepy-independent-pane-") == true) return
            if (!node.getGlobalVisibleRect(Rect())) return
            nodes.add(node)
            if (node is ViewGroup) for (index in 0 until node.childCount) visit(node.getChildAt(index))
        }
        visit(root)
        val masks = if (appearance.topGlass) nodes.filter {
            it.javaClass.name == "com.ss.android.ugc.aweme.feed.search_article.detail.topbar.LongArticleTopBarGlassView" &&
                it.id in setOf(hostIds.articleLeftMask, hostIds.articleRightMask) && it.width > 0 && it.height > 0
        } else emptyList()
        for (removed in panes.keys.filter { it !in masks }) {
            panes.remove(removed)?.close(); alphas.remove(removed)?.let { removed.alpha = it }
        }
        val bar = nodes.firstOrNull { it.id == hostIds.articleTopBar }
        val pageColor = ((bar?.background as? ColorDrawable)?.color)?.takeIf { Color.alpha(it) > 220 }
        for (mask in masks) {
            val container = generateSequence(mask.parent as? View) { it.parent as? View }.filterIsInstance<FrameLayout>().firstOrNull() ?: continue
            val pane = panes.getOrPut(mask) {
                val branch = generateSequence(mask) { it.parent as? View }.first { it.parent === container }
                val optical = PaneAppearance().apply { if (pageColor != null) dark.value = Color.luminance(pageColor) < .28f }
                GlassPane(container, activity, "article-glass-${mask.id}", container.indexOfChild(branch),
                    separate = true, appearance = optical).also {
                    alphas[mask] = mask.alpha; mask.alpha = 0f
                }
            }
            if (pageColor != null) pane.appearance.dark.value = Color.luminance(pageColor) < .28f
            pane.setAppearance(appearance)
            val inverse = Matrix()
            if (ScreenGeometry.matrix(container).invert(inverse)) {
                val local = RectF(0f, 0f, mask.width.toFloat(), mask.height.toFloat())
                ScreenGeometry.matrix(mask).mapRect(local); inverse.mapRect(local)
                pane.place(Rect().also { local.roundOut(it) })
            }
        }
        fun inside(node: View, ancestor: View?): Boolean = ancestor != null && generateSequence(node as View?) { it.parent as? View }.any { it === ancestor }
        val bounds = panes.values.mapNotNull { it.bounds() }
        val layers = nodes.filter { node ->
            !inside(node, bar) && (node.background != null || node is ImageView) && node.width > root.width * .6f &&
                Rect().let { node.getGlobalVisibleRect(it) && bounds.any { pane -> Rect.intersects(it, pane) } }
        }
        sampler.configure(null, panes.values.toList(), layers, owner = root)
        sampler.request()
    }
    override fun close() {
        if (closed) return
        pause(); closed = true
        sampler.configure(null, emptyList())
        panes.values.forEach { it.close() }; panes.clear()
        alphas.forEach { (node, alpha) -> node.alpha = alpha }; alphas.clear()
    }
}
