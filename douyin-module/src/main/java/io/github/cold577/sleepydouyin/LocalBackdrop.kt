package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Rect
import android.view.View
import android.graphics.drawable.ColorDrawable
import android.widget.ImageView
import org.json.JSONArray
import org.json.JSONObject

/** Source-only layers at their real screen coordinates. Never draw a window, feed
 * item subtree, foreground controls or Compose glass into its own input.
 */
internal class LocalBackdrop(val layers: List<View>, val contentRoots: Set<View> = emptySet()) {
    private fun effectiveAlpha(view: View): Float {
        var alpha = 1f
        var current: View? = view
        while (current != null) {
            if (current.visibility != View.VISIBLE) return 0f
            alpha *= current.alpha
            current = current.parent as? View
        }
        return alpha
    }
    fun describe(): JSONArray = JSONArray().also { rows ->
        for (layer in layers) {
            val visible = Rect()
            val shown = layer.getGlobalVisibleRect(visible)
            val background = layer.background
            rows.put(JSONObject().put("class", layer.javaClass.name).put("id", layer.id)
                .put("shown", shown).put("alpha", layer.alpha).put("visibility", layer.visibility)
                .put("isShown", layer.isShown).put("effectiveAlpha", effectiveAlpha(layer))
                .put("visibleBounds", visible.toShortString())
                .put("background", background?.javaClass?.name)
                .put("backgroundBounds", background?.bounds?.toShortString())
                .put("backgroundAlpha", background?.alpha)
                .put("backgroundColor", (background as? ColorDrawable)?.color)
                .put("drawContent", layer in contentRoots)
                .put("image", (layer as? ImageView)?.drawable?.javaClass?.name))
        }
    }
    fun renderInto(result: Bitmap, bounds: Rect, media: View?, pixels: Bitmap?, paint: Paint, baseColor: Int) {
            val canvas = Canvas(result)
            canvas.drawColor(baseColor, android.graphics.PorterDuff.Mode.SRC)
            canvas.scale(result.width.toFloat() / bounds.width(), result.height.toFloat() / bounds.height())
            canvas.translate(-bounds.left.toFloat(), -bounds.top.toFloat())
            for (layer in layers) {
                // getGlobalVisibleRect describes clipping; it is not a visibility test.
                // Calling draw() directly also bypasses the parent's visibility/alpha handling.
                val alpha = effectiveAlpha(layer)
                if (!layer.isShown || alpha <= 0f) continue
                val visible = Rect()
                if (!layer.getGlobalVisibleRect(visible) || !Rect.intersects(visible, bounds)) continue
                val saved = canvas.save()
                canvas.clipRect(visible)
                if (alpha < 1f) canvas.saveLayerAlpha(visible.left.toFloat(), visible.top.toFloat(),
                    visible.right.toFloat(), visible.bottom.toFloat(), (alpha * 255).toInt())
                canvas.concat(ScreenGeometry.matrix(layer))
                if (layer === media) {
                    if (pixels != null) canvas.drawBitmap(pixels, null,
                        Rect(0, 0, layer.width, layer.height), paint)
                } else if (layer is android.view.SurfaceView || layer is android.view.TextureView) {
                    // Other producers belong to a different pane or a covered layer.
                } else if (layer is ImageView || layer in contentRoots) layer.draw(canvas) else layer.background?.draw(canvas)
                canvas.restoreToCount(saved)
            }
    }

    companion object {
        /** Observed 41.0.0 source leaves only. The i=d container owns the two
         * native letterbox images; never capture its siblings or foreground subtree. */
        fun isImageLayer(view: View): Boolean = view is ImageView && (
            view.id == 2131378108 ||
                (view.id == 2131402316 && view.javaClass.name == "com.ss.android.ugc.aweme.base.ui.RemoteImageView") ||
                (view.id in intArrayOf(2131386885, 2131386879) &&
                    view.javaClass.name == "com.bytedance.android.live.core.widget.HSImageView") ||
                (view.id == View.NO_ID && (view.parent as? View)?.id == 2131378092 &&
                    view.javaClass.name == "android.widget.ImageView")
            )
    }
}
