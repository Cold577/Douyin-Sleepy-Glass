package io.github.cold577.sleepydouyin

import android.app.Activity
import android.app.Dialog
import android.content.ContextWrapper
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Rect
import android.graphics.RenderEffect
import android.graphics.RenderNode
import android.graphics.RuntimeShader
import android.graphics.Shader
import android.os.Handler
import android.os.Looper
import android.view.PixelCopy
import android.view.View
import android.view.WindowManager
import androidx.compose.ui.graphics.toArgb
import kotlin.math.roundToInt

internal data class ShareSheetMaterial(val finish: CommentFinish, val opacity: Float, val blurDp: Int) {
    fun tint(dark: Boolean, hasBackdrop: Boolean): Int = translucentTint(dark, when (finish) {
        CommentFinish.Opaque -> 1f
        CommentFinish.Translucent -> opacity
        CommentFinish.Frosted -> if (hasBackdrop) opacity else maxOf(opacity, .80f)
        CommentFinish.Liquid -> if (hasBackdrop) .24f else .76f
    }).toArgb()

    companion object {
        fun from(options: Map<String, String>): ShareSheetMaterial {
            val chosen = CommentFinish.from(options)
            val finish = if (chosen.samplesBackdrop && LayoutOptions.value(options, "render_translucent_only") == "true") {
                CommentFinish.Translucent
            } else chosen
            return ShareSheetMaterial(finish, LayoutOptions.number(options, "comment_opacity", 0, 100) / 100f,
                LayoutOptions.number(options, "comment_blur", 0, 30))
        }
    }
}

internal class ShareSheetBackdrop(private val material: ShareSheetMaterial, private val density: Float) {
    private val node = RenderNode("SleepyShareBackdrop")
    private val paint = Paint(Paint.FILTER_BITMAP_FLAG)
    private val destination = Rect()
    private var frame: Bitmap? = null
    private var ready = false

    fun update(bitmap: Bitmap?, width: Int, height: Int) {
        frame = bitmap
        ready = false
        if (bitmap == null || width <= 0 || height <= 0) {
            node.discardDisplayList()
            return
        }
        runCatching {
            destination.set(0, 0, width, height)
            node.setPosition(0, 0, width, height)
            val radius = (if (material.finish == CommentFinish.Liquid) 4 else material.blurDp) * density
            val blur = if (radius > 0f) RenderEffect.createBlurEffect(radius, radius, Shader.TileMode.CLAMP) else null
            val effect = if (material.finish == CommentFinish.Liquid) {
                val shader = RuntimeShader(REFRACTION).apply {
                    setFloatUniform("size", width.toFloat(), height.toFloat())
                    setFloatUniform("strength", 8 * density)
                }
                val lens = RenderEffect.createRuntimeShaderEffect(shader, "image")
                if (blur == null) lens else RenderEffect.createChainEffect(lens, blur)
            } else blur
            node.setRenderEffect(effect)
            val recorder = node.beginRecording(width, height)
            try { recorder.drawBitmap(bitmap, null, destination, paint) } finally { node.endRecording() }
            ready = true
        }.onFailure { node.discardDisplayList() }
    }

    fun resize(width: Int, height: Int) = update(frame, width, height)

    fun draw(canvas: Canvas, left: Int, top: Int): Boolean {
        if (!ready || !canvas.isHardwareAccelerated) return false
        val save = canvas.save()
        try {
            canvas.translate(left.toFloat(), top.toFloat())
            canvas.drawRenderNode(node)
        } finally { canvas.restoreToCount(save) }
        return true
    }

    companion object {
        private const val REFRACTION = """
            uniform shader image;
            uniform float2 size;
            uniform float strength;
            half4 main(float2 position) {
                float2 edge = min(position, size - position);
                float2 inward = sign(size * 0.5 - position);
                float2 weight = 1.0 - smoothstep(float2(0.0), float2(strength * 4.0), edge);
                float2 offset = inward * strength * weight * weight;
                return image.eval(clamp(position + offset, float2(0.5), size - 0.5));
            }
        """
    }
}

internal fun captureShareBackdrop(dialog: Dialog, surface: View, onFrame: (Bitmap) -> Unit) {
    val activity = dialog.ownerActivity ?: generateSequence(dialog.context) { context ->
        (context as? ContextWrapper)?.baseContext?.takeUnless { it === context }
    }.filterIsInstance<Activity>().firstOrNull() ?: return
    if (activity.packageName != dialog.context.packageName || activity.isFinishing || activity.isDestroyed) return
    val window = activity.window ?: return
    if (window === dialog.window || window.attributes.flags and WindowManager.LayoutParams.FLAG_SECURE != 0) return
    val root = window.peekDecorView() ?: return
    if (!root.isAttachedToWindow || !root.isShown || root.display?.displayId != surface.display?.displayId) return
    val surfaceLocation = IntArray(2).also(surface::getLocationOnScreen)
    val rootScreen = IntArray(2).also(root::getLocationOnScreen)
    val rootWindow = IntArray(2).also(root::getLocationInWindow)
    val left = surfaceLocation[0] - rootScreen[0] + rootWindow[0]
    val top = surfaceLocation[1] - rootScreen[1] + rootWindow[1]
    val source = Rect(left, top, left + surface.width, top + surface.height)
    val available = Rect(rootWindow[0], rootWindow[1], rootWindow[0] + root.width, rootWindow[1] + root.height)
    if (source.isEmpty || !available.contains(source)) return
    val scale = minOf(1f, 480f / maxOf(source.width(), source.height()))
    val bitmap = Bitmap.createBitmap((source.width() * scale).roundToInt().coerceAtLeast(1),
        (source.height() * scale).roundToInt().coerceAtLeast(1), Bitmap.Config.ARGB_8888)
    try {
        PixelCopy.request(window, source, bitmap, { result ->
            val aligned = surface.isAttachedToWindow && surface.width == source.width() && surface.height == source.height() &&
                IntArray(2).also(surface::getLocationOnScreen).contentEquals(surfaceLocation)
            if (result == PixelCopy.SUCCESS && dialog.isShowing && aligned &&
                bitmap.getPixel(bitmap.width / 2, bitmap.height / 2) != Color.TRANSPARENT) onFrame(bitmap)
            else bitmap.recycle()
        }, Handler(Looper.getMainLooper()))
    } catch (_: IllegalArgumentException) {
        bitmap.recycle()
    }
}
