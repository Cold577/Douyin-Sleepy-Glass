package io.github.cold577.sleepydouyin

import android.app.Activity
import android.graphics.Rect
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.window.OnBackInvokedCallback
import android.window.OnBackInvokedDispatcher
import kotlin.math.roundToInt

/** Same-window drawer: no focus-stealing PopupWindow and no stretched top-bar bitmap. */
internal class ChannelDrawer(private val activity: Activity, private val changed: () -> Unit) {
    companion object {
        const val WIDTH_DP = 144
        const val ITEM_HEIGHT_DP = 48
        const val PADDING_DP = 8
    }
    private var overlay: FrameLayout? = null
    var pane: GlassPane? = null
        private set
    private val back = OnBackInvokedCallback { close() }
    private var backRegistered = false

    fun toggle(anchor: Rect, items: List<ChannelAction>, settings: ModuleSettings.Appearance) {
        if (overlay != null) { close(); return }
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
            pane = GlassPane(panel, activity, "channel-drawer", separate = true).also { glass ->
                glass.setAppearance(settings)
                glass.setDrawer(items.map { item -> item.copy(click = { close(); item.click() }) })
            }
            surface.setOnTouchListener { _, event ->
                if (event.actionMasked == MotionEvent.ACTION_DOWN &&
                    (event.x < x || event.x > x + width || event.y < y || event.y > y + height)) close()
                true
            }
            activity.onBackInvokedDispatcher.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_OVERLAY, back)
            backRegistered = true
            changed()
        } catch (failure: Throwable) {
            pane?.close(); pane = null
            (surface.parent as? ViewGroup)?.removeView(surface); overlay = null
            throw failure
        }
    }

    fun close() {
        if (overlay == null) return
        if (backRegistered) activity.onBackInvokedDispatcher.unregisterOnBackInvokedCallback(back)
        backRegistered = false
        pane?.close(); pane = null
        (overlay?.parent as? ViewGroup)?.removeView(overlay)
        overlay = null
        changed()
    }
}
