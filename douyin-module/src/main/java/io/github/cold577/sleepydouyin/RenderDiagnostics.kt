package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import android.util.AtomicFile
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicLong

/** File I/O and optional image analysis never run on the render thread. Published pixels are immutable. */
internal class RenderDiagnostics(private val directory: File) {
    private data class ImageProbe(val inputs: JSONObject, val images: Map<String, Bitmap>)
    private data class Snapshot(val sequence: Long, val status: JSONObject)
    private val worker = Executors.newSingleThreadScheduledExecutor { task -> Thread(task, "SleepyDiagnostics").apply { isDaemon = true } }
    private val lock = Any()
    private var pendingStatus: Snapshot? = null
    private var pendingProbe: ImageProbe? = null
    private var scheduled = false
    private var closed = false

    fun write(status: JSONObject, inputs: JSONObject?, images: Map<String, Bitmap>) {
        synchronized(lock) {
            if (closed) return
            pendingStatus = Snapshot(snapshotSequence.incrementAndGet(), status)
            if (inputs != null) pendingProbe = ImageProbe(inputs, images)
            if (!scheduled) {
                scheduled = true
                worker.schedule(::flush, 250, TimeUnit.MILLISECONDS)
            }
        }
    }

    private fun flush() {
        val (status, probe) = synchronized(lock) {
            (pendingStatus to pendingProbe).also { pendingStatus = null; pendingProbe = null }
        }
        try {
            runCatching {
                if (status != null) synchronized(snapshotLock) {
                    if (status.sequence > writtenSequence) {
                        val file = AtomicFile(File(directory, "sleepy-independent-render.json"))
                        val stream = file.startWrite()
                        try {
                            stream.write(status.status.toString(2).toByteArray(Charsets.UTF_8))
                            file.finishWrite(stream)
                            writtenSequence = status.sequence
                        } catch (error: Exception) {
                            file.failWrite(stream)
                            throw error
                        }
                    }
                }
                if (probe != null) {
                    for ((name, bitmap) in probe.images) {
                        File(directory, "sleepy-input-$name.png").outputStream().use { bitmap.compress(Bitmap.CompressFormat.PNG, 100, it) }
                        val pixels = IntArray(bitmap.width * bitmap.height)
                        bitmap.getPixels(pixels, 0, bitmap.width, 0, 0, bitmap.width, bitmap.height)
                        val sums = LongArray(3)
                        val minima = IntArray(3) { 255 }
                        val maxima = IntArray(3)
                        for (pixel in pixels) for (i in 0..2) {
                            val value = (pixel ushr (16 - 8 * i)) and 255
                            sums[i] += value
                            minima[i] = minOf(minima[i], value)
                            maxima[i] = maxOf(maxima[i], value)
                        }
                        probe.inputs.put(name, JSONObject().put("meanRGB", JSONArray(sums.map { it.toDouble() / pixels.size }))
                            .put("minRGB", JSONArray(minima.toList())).put("maxRGB", JSONArray(maxima.toList())))
                    }
                    File(directory, "sleepy-inputs.json").writeText(probe.inputs.toString(2))
                }
            }
        } finally {
            synchronized(lock) {
                if (pendingStatus != null && !closed) worker.schedule(::flush, 250, TimeUnit.MILLISECONDS)
                else scheduled = false
            }
        }
    }

    fun close() {
        synchronized(lock) {
            if (closed) return
            closed = true
            if (scheduled) worker.execute(::flush)
            worker.shutdown()
        }
    }

    private companion object {
        val snapshotLock = Any()
        val snapshotSequence = AtomicLong()
        var writtenSequence = 0L
    }
}
