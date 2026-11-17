package io.github.cold577.sleepydouyin

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.ImageDecoder
import android.net.Uri
import android.util.AtomicFile
import java.io.ByteArrayOutputStream
import java.io.File
import java.nio.ByteBuffer
import java.util.UUID

/** The selected image stays private; only the scoped host may read its bounded thumbnail. */
internal object DockArtwork {
    private const val MAX_INPUT = 12 * 1024 * 1024
    const val MAX_PNG = 96 * 1024
    private fun file(context: Context) = AtomicFile(File(context.filesDir, "dock-button.png"))
    fun bytes(context: Context): ByteArray? = runCatching {
        file(context).openRead().use { stream -> stream.readNBytes(MAX_PNG + 1).takeIf { it.size <= MAX_PNG } }
    }.getOrNull()
    fun decode(bytes: ByteArray?): Bitmap? = bytes?.takeIf { it.size <= MAX_PNG }?.let { data ->
        runCatching {
            val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
            BitmapFactory.decodeByteArray(data, 0, data.size, bounds)
            require(bounds.outWidth in 1..128 && bounds.outHeight in 1..128)
            BitmapFactory.decodeByteArray(data, 0, data.size)
        }.getOrNull()
    }
    fun save(context: Context, uri: Uri) {
        val input = context.contentResolver.openInputStream(uri)?.use { it.readNBytes(MAX_INPUT + 1) }
            ?: error("无法读取图片")
        require(input.size <= MAX_INPUT) { "请选择小于 12 MB 的图片" }
        val bitmap = ImageDecoder.decodeBitmap(ImageDecoder.createSource(ByteBuffer.wrap(input))) { decoder, info, _ ->
            require(info.size.width > 0 && info.size.height > 0)
            val ratio = 128f / maxOf(info.size.width, info.size.height)
            decoder.setTargetSize((info.size.width * ratio).toInt().coerceAtLeast(1),
                (info.size.height * ratio).toInt().coerceAtLeast(1))
            decoder.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
        }
        val data = try { ByteArrayOutputStream().use { out ->
            check(bitmap.compress(Bitmap.CompressFormat.PNG, 100, out))
            out.toByteArray().also { require(it.size <= MAX_PNG) { "图片转换后过大" } }
        } } finally { bitmap.recycle() }
        SettingsHistory.checkpoint(context)
        val target = file(context)
        val output = target.startWrite()
        try { output.write(data); target.finishWrite(output) }
        catch (failure: Throwable) { target.failWrite(output); throw failure }
        context.getSharedPreferences("appearance", Context.MODE_PRIVATE).edit()
            .putString("dock_icon_revision", UUID.randomUUID().toString()).apply()
    }
    fun restoreBytes(context: Context, bytes: ByteArray?) {
        if (bytes == null) { removeCustomImage(context); return }
        val target = file(context)
        val output = target.startWrite()
        try { output.write(bytes); target.finishWrite(output) }
        catch (error: Throwable) { target.failWrite(output); throw error }
    }
    fun removeCustomImage(context: Context) { file(context).delete() }
    fun reset(context: Context) {
        SettingsHistory.checkpoint(context)
        removeCustomImage(context)
        ModuleSettings.preferences(context).edit().putString("dock_icon_revision", UUID.randomUUID().toString()).apply()
    }
}
