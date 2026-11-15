package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.util.concurrent.Executors

/** File I/O and optional image analysis never run on the render thread. Published pixels are immutable. */
internal class RenderDiagnostics(private val directory: File) {
    private val worker = Executors.newSingleThreadExecutor { task -> Thread(task, "SleepyDiagnostics").apply { isDaemon = true } }
    fun write(status: JSONObject, inputs: JSONObject?, images: Map<String, Bitmap>) {
        worker.execute {
            runCatching {
                File(directory, "sleepy-independent-render.json").writeText(status.toString(2))
                if (inputs != null) {
                    for ((name, bitmap) in images) {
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
                        inputs.put(name, JSONObject().put("meanRGB", JSONArray(sums.map { it.toDouble() / pixels.size }))
                            .put("minRGB", JSONArray(minima.toList())).put("maxRGB", JSONArray(maxima.toList())))
                    }
                    File(directory, "sleepy-inputs.json").writeText(inputs.toString(2))
                }
            }
        }
    }
    fun close() { worker.shutdown() }
}
