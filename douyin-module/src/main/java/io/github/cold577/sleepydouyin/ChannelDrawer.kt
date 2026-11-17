package io.github.cold577.sleepydouyin

import android.app.Activity
import android.graphics.Rect
import android.view.MotionEvent
import android.view.Choreographer
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.window.OnBackInvokedCallback
import android.window.OnBackInvokedDispatcher
import kotlin.math.roundToInt
import com.lingion.sleepy.ui.component.liquidglass.SpringState
import com.lingion.sleepy.ui.component.liquidglass.SpringDescription

/** Same-window drawer: no focus-stealing PopupWindow and no stretched top-bar bitmap. */
internal class ChannelDrawer(private val activity: Activity, private val changed: () -> Unit) {
    companion object {
        const val WIDTH_DP = 176
        const val ITEM_HEIGHT_DP = 48
        const val PADDING_DP = 8
    }
    private var overlay: FrameLayout? = null
    private var panel: FrameLayout? = null
    private val reveal = SpringState(0f)
    private var closing = false
    private var lastFrame = 0L
    private var durationScale = 1f
    private val choreographer = Choreographer.getInstance()
    private val frame = object : Choreographer.FrameCallback {
        override fun doFrame(time: Long) {
            val scale = durationScale
            if (scale <= 0f) reveal.jumpTo(if (closing) 0f else 1f)
            else reveal.tickDelta(if (lastFrame == 0L) 1.0 / 60 else ((time - lastFrame) / 1_000_000_000.0).coerceIn(0.0, .032) / scale)
            lastFrame = time
            panel?.apply {
                alpha = reveal.value.coerceIn(0f, 1f)
                scaleX = .94f + .06f * reveal.value; scaleY = scaleX
                translationY = -8f * resources.displayMetrics.density * (1f - reveal.value)
            }
            if (reveal.isRunning) choreographer.postFrameCallback(this)
            else if (closing) close(immediate = true)
        }
    }
    private fun animate(open: Boolean) {
        durationScale = android.provider.Settings.Global.getFloat(activity.contentResolver,
            android.provider.Settings.Global.ANIMATOR_DURATION_SCALE, 1f)
        closing = !open
        lastFrame = 0
        reveal.springTo(if (open) 1f else 0f, SpringDescription.withDampingRatio(
            mass = 1.0, stiffness = if (open) 427.0 else 570.0, ratio = if (open) .625 else .78))
        choreographer.removeFrameCallback(frame); choreographer.postFrameCallback(frame)
    }
    var pane: GlassPane? = null
        private set
    private val back = OnBackInvokedCallback { close() }
    private var backRegistered = false

    fun toggle(anchor: Rect, items: List<ChannelAction>, settings: ModuleSettings.Appearance,
        appearance: PaneAppearance = PaneAppearance()) {
        if (overlay != null) { if (closing) animate(open = true) else close(); return }
        val decor = activity.window.decorView as FrameLayout
        val density = decor.resources.displayMetrics.density
        val edge = (12 * density).roundToInt()
        val width = minOf(decor.width - edge * 2, (WIDTH_DP * density).roundToInt())
        val height = minOf((((items.size + 1) / 2).coerceAtLeast(1) * ITEM_HEIGHT_DP + PADDING_DP * 2) * density,
            decor.height * .6f).roundToInt()
        val origin = IntArray(2).also { decor.getLocationOnScreen(it) }
        val x = (anchor.left - origin[0]).coerceIn(edge, (decor.width - width - edge).coerceAtLeast(edge))
        val y = (anchor.bottom - origin[1] + (6 * density).roundToInt())
            .coerceIn(edge, (decor.height - height - edge).coerceAtLeast(edge))
        val surface = FrameLayout(activity).apply { tag = "sleepy-independent-pane-drawer-overlay" }
        val panel = FrameLayout(activity).apply { tag = "sleepy-independent-pane-drawer-panel" }
        try {
            decor.addView(surface, FrameLayout.LayoutParams(-1, -1))
            surface.addView(panel, FrameLayout.LayoutParams(width, height).apply { leftMargin = x; topMargin = y })
            panel.measure(View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(height, View.MeasureSpec.EXACTLY))
            panel.layout(x, y, x + width, y + height)
            overlay = surface
            this.panel = panel
            panel.pivotX = (anchor.centerX() - origin[0] - x).toFloat().coerceIn(0f, width.toFloat())
            panel.pivotY = 0f
            panel.alpha = 0f
            pane = GlassPane(panel, activity, "channel-drawer", separate = true, appearance = appearance).also { glass ->
                glass.setAppearance(settings)
                glass.setDrawer(items.map { item -> item.copy(click = { item.click(); close() }) })
            }
            surface.setOnTouchListener { _, event ->
                if (event.actionMasked == MotionEvent.ACTION_DOWN &&
                    (event.x < x || event.x > x + width || event.y < y || event.y > y + height)) close()
                true
            }
            activity.onBackInvokedDispatcher.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_OVERLAY, back)
            backRegistered = true
            reveal.jumpTo(0f); animate(open = true)
            changed()
        } catch (failure: Throwable) {
            choreographer.removeFrameCallback(frame)
            if (backRegistered) activity.onBackInvokedDispatcher.unregisterOnBackInvokedCallback(back)
            backRegistered = false; this.panel = null
            pane?.close(); pane = null
            (surface.parent as? ViewGroup)?.removeView(surface); overlay = null
            throw failure
        }
    }

    fun close(immediate: Boolean = false) {
        if (overlay == null) return
        if (!immediate) { if (!closing) animate(open = false); return }
        choreographer.removeFrameCallback(frame)
        if (backRegistered) activity.onBackInvokedDispatcher.unregisterOnBackInvokedCallback(back)
        backRegistered = false
        pane?.close(); pane = null
        (overlay?.parent as? ViewGroup)?.removeView(overlay)
        overlay = null
        panel = null; closing = false
        changed()
    }
}
