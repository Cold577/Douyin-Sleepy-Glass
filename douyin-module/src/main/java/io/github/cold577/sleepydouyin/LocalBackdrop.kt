package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Rect
import android.graphics.RectF
import android.graphics.Matrix
import android.view.View
import android.graphics.drawable.BitmapDrawable
import android.graphics.drawable.ColorDrawable
import android.widget.ImageView
import java.util.IdentityHashMap
import org.json.JSONArray
import org.json.JSONObject

/** Source-only layers at their real screen coordinates. Never draw a window, feed
 * item subtree, foreground controls or Compose glass into its own input.
 */
internal class LocalBackdrop(val layers: List<View>, val contentRoots: Set<View> = emptySet()) {
    data class PreparedLayer(val view: View, val visible: Rect, val matrix: Matrix,
        val alpha: Float, val width: Int, val height: Int, val drawContent: Boolean, val content: List<Any>?)

    /** Immutable geometry for one publication, reused by every glass pane. */
    data class Frame(val layers: List<PreparedLayer>) {
        val reusable: Boolean get() = layers.all { it.content != null }

        /** Choose from the same ordered layers that renderInto paints. A retained
         * player behind a fully opaque photo/page background contributes no pixels.
         * Only exact, axis-aligned ColorDrawable fills can prove full coverage. */
        fun mediaFor(bounds: Rect, candidates: List<View>): View? {
            val overlap = Rect()
            for (index in layers.indices.reversed()) {
                val layer = layers[index]
                if (layer.view !in candidates) continue
                overlap.set(layer.visible)
                if (!overlap.intersect(bounds)) continue
                val covered = (index + 1 until layers.size).any { covers(layers[it], overlap) }
                if (!covered) return layer.view
            }
            return null
        }

        private fun covers(layer: PreparedLayer, bounds: Rect): Boolean {
            if (layer.alpha < 1f || !layer.visible.contains(bounds) || !layer.matrix.rectStaysRect()) return false
            // A custom draw() implementation need not paint its declared background.
            if (layer.drawContent && layer.view.javaClass != ImageView::class.java) return false
            val background = layer.view.background as? ColorDrawable ?: return false
            if (background.javaClass != ColorDrawable::class.java || background.alpha != 255 ||
                Color.alpha(background.color) != 255 || background.colorFilter != null) return false
            val fill = RectF(background.bounds)
            layer.matrix.mapRect(fill)
            return fill.contains(RectF(bounds))
        }

        fun renderInto(result: Bitmap, bounds: Rect, media: View?, pixels: Bitmap?, paint: Paint,
            baseColor: Int, fillMediaToBounds: Boolean = false) {
            val canvas = Canvas(result)
            canvas.drawColor(baseColor, android.graphics.PorterDuff.Mode.SRC)
            canvas.scale(result.width.toFloat() / bounds.width(), result.height.toFloat() / bounds.height())
            canvas.translate(-bounds.left.toFloat(), -bounds.top.toFloat())
            if (fillMediaToBounds && pixels != null) {
                val source = Rect(0, 0, pixels.width, pixels.height)
                val targetAspect = bounds.width().toFloat() / bounds.height().coerceAtLeast(1)
                val sourceAspect = pixels.width.toFloat() / pixels.height.coerceAtLeast(1)
                if (sourceAspect > targetAspect) {
                    val width = (pixels.height * targetAspect).toInt().coerceIn(1, pixels.width)
                    source.left = (pixels.width - width) / 2
                    source.right = source.left + width
                } else {
                    val height = (pixels.width / targetAspect).toInt().coerceIn(1, pixels.height)
                    source.top = (pixels.height - height) / 2
                    source.bottom = source.top + height
                }
                canvas.drawBitmap(pixels, source, RectF(bounds), paint)
                return
            }
            for (layer in layers) {
                if (!Rect.intersects(layer.visible, bounds)) continue
                val saved = canvas.save()
                canvas.clipRect(layer.visible)
                if (layer.alpha < 1f) canvas.saveLayerAlpha(layer.visible.left.toFloat(), layer.visible.top.toFloat(),
                    layer.visible.right.toFloat(), layer.visible.bottom.toFloat(), (layer.alpha * 255).toInt())
                canvas.concat(layer.matrix)
                if (layer.view === media) {
                    if (pixels != null) canvas.drawBitmap(pixels, null, Rect(0, 0, layer.width, layer.height), paint)
                } else if (layer.view is android.view.SurfaceView || layer.view is android.view.TextureView) {
                    // Other producers are never substituted into this pane.
                } else if (layer.drawContent) layer.view.draw(canvas)
                else layer.view.background?.draw(canvas)
                canvas.restoreToCount(saved)
            }
        }
    }

    fun prepare(bands: List<Rect>? = null): Frame {
        val alphas = IdentityHashMap<View, Float>()
        val transforms = IdentityHashMap<View, ScreenGeometry.Frame>()
        fun alpha(view: View): Float = alphas[view] ?: (
            if (view.visibility != View.VISIBLE) 0f else view.alpha * ((view.parent as? View)?.let { alpha(it) } ?: 1f)
        ).also { alphas[view] = it }
        fun drawableToken(drawable: android.graphics.drawable.Drawable?): List<Any>? = when (drawable) {
            null -> emptyList()
            is ColorDrawable -> if (drawable.javaClass != ColorDrawable::class.java || drawable.colorFilter != null) null
                else listOf(drawable.color, drawable.alpha, Rect(drawable.bounds))
            is BitmapDrawable -> if (drawable.javaClass != BitmapDrawable::class.java || drawable.isStateful || drawable.colorFilter != null) null else
                listOf(drawable.bitmap, drawable.bitmap.generationId, drawable.alpha, Rect(drawable.bounds),
                    drawable.gravity, drawable.tileModeX ?: "", drawable.tileModeY ?: "")
            else -> null // Animated/custom drawables and content roots must still be painted each frame.
        }
        return Frame(layers.mapNotNull { layer ->
            val opacity = alpha(layer)
            val visible = Rect()
            if (opacity <= 0f || !layer.getGlobalVisibleRect(visible)) return@mapNotNull null
            if (bands != null && bands.none { Rect.intersects(it, visible) }) return@mapNotNull null
            val root = layer.rootView
            val geometry = transforms.getOrPut(root) { ScreenGeometry.Frame(root) }
            val background = drawableToken(layer.background)
            val token = when {
                layer in contentRoots || layer.foreground != null -> null
                layer is android.view.SurfaceView || layer is android.view.TextureView -> emptyList()
                layer is ImageView -> if (layer.javaClass != ImageView::class.java) null else drawableToken(layer.drawable)?.let { image -> background?.let {
                    it + image + listOf(Matrix(layer.imageMatrix), layer.paddingLeft, layer.paddingTop,
                        layer.paddingRight, layer.paddingBottom, layer.cropToPadding, layer.scaleType,
                        layer.imageAlpha, layer.colorFilter ?: "", layer.scrollX, layer.scrollY)
                } }
                else -> background
            }
            PreparedLayer(layer, visible, geometry.matrix(layer), opacity, layer.width, layer.height,
                layer is ImageView || layer in contentRoots, token)
        })
    }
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
    fun renderInto(result: Bitmap, bounds: Rect, media: View?, pixels: Bitmap?, paint: Paint,
        baseColor: Int, fillMediaToBounds: Boolean = false) {
        prepare().renderInto(result, bounds, media, pixels, paint, baseColor, fillMediaToBounds)
    }

    companion object {
        /** Observed 41.0.0 source leaves only. The i=d container owns the two
         * native letterbox images; never capture its siblings or foreground subtree. */
        fun isImageLayer(view: View): Boolean {
            if (view !is ImageView) return false
            val hostIds = HostResources.ids(view.resources)
            return (
            view.id == hostIds.letterboxImage ||
                (view.id == hostIds.feedImage && view.javaClass.name == "com.ss.android.ugc.aweme.base.ui.RemoteImageView") ||
                (view.id in intArrayOf(hostIds.liveImage2, hostIds.liveImage1) &&
                    view.javaClass.name == "com.bytedance.android.live.core.widget.HSImageView") ||
                (view.id == View.NO_ID && (view.parent as? View)?.id == hostIds.letterboxContainer &&
                    view.javaClass.name == "android.widget.ImageView")
            )
        }
    }
}
