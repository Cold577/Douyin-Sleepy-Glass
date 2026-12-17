package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Rect
import android.graphics.RenderEffect
import android.graphics.RenderNode
import android.graphics.RuntimeShader
import android.graphics.Shader
import androidx.compose.ui.graphics.toArgb

internal data class ShareSheetMaterial(val finish: CommentFinish, val opacity: Float, val blurDp: Int) {
    fun tint(dark: Boolean, hasBackdrop: Boolean, color: GlassColorChoice? = null): Int {
        val baseOpacity = when (finish) {
            CommentFinish.Opaque -> 1f
            CommentFinish.Translucent -> opacity
            CommentFinish.Frosted -> if (hasBackdrop) opacity else maxOf(opacity, .80f)
            CommentFinish.Liquid -> if (hasBackdrop) .24f else .76f
        }
        val coat = if (hasBackdrop && finish.samplesBackdrop) color?.backdropTint?.alpha ?: 0f else 0f
        val alpha = baseOpacity + (1f - baseOpacity) * coat
        return (color?.fixedTint(alpha) ?: translucentTint(dark, alpha)).toArgb()
    }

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
    private var effectWidth = 0
    private var effectHeight = 0
    private var configuredEffect = 0
    val effectCode get() = if (ready) configuredEffect else 0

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
            if (width != effectWidth || height != effectHeight) configureEffect(width, height)
            val recorder = node.beginRecording(width, height)
            try { recorder.drawBitmap(bitmap, null, destination, paint) } finally { node.endRecording() }
            ready = true
        }.onFailure { node.discardDisplayList() }
    }

    fun resize(width: Int, height: Int) = update(frame, width, height)

    private fun configureEffect(width: Int, height: Int) {
        val radius = (if (material.finish == CommentFinish.Liquid) 6 else material.blurDp) * density
        val blur = if (radius > 0f) RenderEffect.createBlurEffect(radius, radius, Shader.TileMode.CLAMP) else null
        val lens = if (material.finish == CommentFinish.Liquid) runCatching {
            val shader = RuntimeShader(REFRACTION).apply {
                setFloatUniform("sheetSize", width.toFloat(), height.toFloat())
                setFloatUniform("strength", 8 * density)
            }
            RenderEffect.createRuntimeShaderEffect(shader, "sourceImage")
        }.getOrNull() else null
        node.setRenderEffect(if (lens != null && blur != null) RenderEffect.createChainEffect(lens, blur) else lens ?: blur)
        configuredEffect = if (lens != null) 2 else if (blur != null) 1 else 0
        effectWidth = width
        effectHeight = height
    }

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
            uniform shader sourceImage;
            uniform float2 sheetSize;
            uniform float strength;
            half4 main(float2 position) {
                float2 edge = min(position, sheetSize - position);
                float2 inward = sign(sheetSize * 0.5 - position);
                float2 weight = float2(1.0) - smoothstep(float2(0.0), float2(strength * 4.0), edge);
                float2 offset = inward * strength * weight * weight;
                return sourceImage.eval(clamp(position + offset, float2(0.5), sheetSize - float2(0.5)));
            }
        """
    }
}
