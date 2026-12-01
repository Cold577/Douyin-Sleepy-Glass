package io.github.kerry1020.sleepyrenderprobe

import android.os.Build
import android.os.Bundle
import android.util.Log
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Button
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.runtime.withFrameNanos
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.render.drawPlainBackdrop
import io.github.neoruaa.glasmio.glass.render.isRuntimeShaderSupported
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle
import com.lingion.sleepy.ui.component.liquidglass.BackdropContentSignal
import com.lingion.sleepy.ui.component.liquidglass.liquidGlass
import com.lingion.sleepy.ui.component.liquidglass.notifyBackdropDraw
import com.lingion.sleepy.ui.component.liquidglass.withContentSignal
import kotlinx.coroutines.isActive

class MainActivity : ComponentActivity() {
    private var foreground by mutableStateOf(false)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { RenderProbe(foreground) }
    }

    override fun onStart() {
        super.onStart()
        foreground = true
    }

    override fun onStop() {
        foreground = false
        super.onStop()
    }
}

@Composable
private fun RenderProbe(foreground: Boolean) {
    var pattern by rememberSaveable { mutableIntStateOf(0) }
    var dark by rememberSaveable { mutableStateOf(false) }
    var glassEnabled by rememberSaveable { mutableStateOf(true) }
    var pill by rememberSaveable { mutableStateOf(false) }
    var moving by rememberSaveable { mutableStateOf(false) }
    // Read phase only from the source Canvas, so animation does not recompose the UI each frame.
    val phase = remember { mutableFloatStateOf(0f) }
    val sourceSignal = remember { BackdropContentSignal() }
    val backdrop = rememberLayerBackdrop()
    val sampledBackdrop = remember(backdrop, sourceSignal) { backdrop.withContentSignal(sourceSignal) }
    val context = LocalContext.current
    val colorScheme = remember(dark) { if (dark) darkColorScheme() else lightColorScheme() }
    val material = remember(dark, colorScheme, pill) {
        if (pill) LiquidGlassStyle.pill(colorScheme, dark) else LiquidGlassStyle.regular(colorScheme, dark)
    }
    val shaderSupported = remember { isRuntimeShaderSupported() }

    // STARTED Activity only; cancellation removes the frame callback when paused or backgrounded.
    LaunchedEffect(moving, foreground) {
        if (moving && foreground) {
            var previous = 0L
            while (isActive) {
                withFrameNanos { now ->
                    if (previous != 0L) {
                        val seconds = ((now - previous) / 1_000_000_000f).coerceIn(0f, 0.05f)
                        phase.floatValue = (phase.floatValue + seconds * 36f) % 6720f
                    }
                    previous = now
                }
            }
        }
    }

    LaunchedEffect(Unit) {
        Log.i(
            "GlassProbe",
            "sdk=${Build.VERSION.SDK_INT} runtimeShaderSupported=$shaderSupported patternCount=4"
        )
    }

    LaunchedEffect(pattern, dark, glassEnabled, pill, moving, foreground) {
        Log.i("GlassProbe", "pattern=" + pattern + " dark=" + dark + " glass=" + glassEnabled +
            " material=" + (if (pill) "pill" else "regular") + " moving=" + moving + " foreground=" + foreground)
    }

    MaterialTheme(colorScheme = colorScheme) {
        Box(Modifier.fillMaxSize()) {
            // Publish only the completed, pane-free background recording. The glass consumer
            // subscribes to the signal but never publishes to it, avoiding a redraw feedback loop.
            Canvas(Modifier.fillMaxSize().graphicsLayer().notifyBackdropDraw(sourceSignal).layerBackdrop(backdrop)) {
                drawProbePattern(pattern, dark, phase.floatValue)
            }

            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .statusBarsPadding()
                    .navigationBarsPadding()
                    .padding(horizontal = 20.dp, vertical = 16.dp),
                verticalArrangement = Arrangement.spacedBy(8.dp),
            ) {
                Text(
                    text = "Sleepy 玻璃验证",
                    style = MaterialTheme.typography.headlineSmall,
                    fontWeight = FontWeight.SemiBold,
                    color = if (dark) Color.White else Color(0xff151923),
                )
                Text(
                    text = "Compose 自绘背景 · 固定区域对照",
                    style = MaterialTheme.typography.bodyMedium,
                    color = if (dark) Color.White else Color(0xff151923),
                )

                Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    Button(onClick = { pattern = (pattern + 1) % 4 }) {
                        Text("背景 ${pattern + 1}/4")
                    }
                    Button(onClick = { dark = !dark }) {
                        Text(if (dark) "切换浅色" else "切换深色")
                    }
                }

                Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    Button(onClick = { glassEnabled = !glassEnabled }) {
                        Text(if (glassEnabled) "玻璃：开" else "玻璃：关")
                    }
                    Button(onClick = { pill = !pill }) {
                        Text(if (pill) "材质：Pill" else "材质：Regular")
                    }
                }

                Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    Button(onClick = { moving = !moving }) {
                        Text(if (moving) "暂停背景" else "播放背景")
                    }
                    Button(onClick = { moving = false; phase.floatValue = 0f }) {
                        Text("复位背景")
                    }
                }

                Spacer(Modifier.weight(1f))

                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(180.dp)
                        .drawPlainBackdrop(
                            sampledBackdrop,
                            { RoundedCornerShape(30.dp) },
                            effects = { if (glassEnabled) liquidGlass(context, material) },
                        )
                        .padding(24.dp),
                    contentAlignment = Alignment.Center,
                ) {
                    Column(horizontalAlignment = Alignment.CenterHorizontally) {
                        Text(
                            "固定采样区域",
                            style = MaterialTheme.typography.titleLarge,
                            fontWeight = FontWeight.SemiBold,
                            color = if (dark) Color.White else Color(0xff151923),
                        )
                        Text(
                            "观察细纹模糊、色块折射与边缘高光",
                            style = MaterialTheme.typography.bodyMedium,
                            color = if (dark) Color.White else Color(0xff252a35),
                        )
                    }
                }

                Text(
                    text = "先暂停背景，再切玻璃开关；位置和内容保持一致。\nAPI ${Build.VERSION.SDK_INT} · 着色器能力：$shaderSupported\n平台能力不代表本次渲染已成功，需结合画面与日志。",
                    style = MaterialTheme.typography.bodySmall,
                    color = if (dark) Color.White else Color(0xff151923),
                )
            }
        }
    }
}

private fun DrawScope.drawProbePattern(pattern: Int, dark: Boolean, phaseDp: Float) {
    val palette = if (dark) {
        listOf(Color(0xff151923), Color(0xfffa476f), Color(0xff20d8bd), Color(0xff536dff), Color(0xffffd34f))
    } else {
        listOf(Color(0xfff3f4f8), Color(0xffeb315d), Color(0xff00a98f), Color(0xff2948e8), Color(0xffffc400))
    }
    drawRect(if (dark) Color(0xff151923) else Color(0xfff3f4f8))
    val shift = phaseDp.dp.toPx()

    when (pattern) {
        0 -> {
            val stripe = 28.dp.toPx()
            var x = shift % (stripe * 4f) - stripe * 4f
            var index = 0
            while (x < size.width) {
                drawRect(palette[1 + index % 4], Offset(x, 0f), Size(stripe, size.height))
                x += stripe
                index++
            }
            val grid = 14.dp.toPx()
            x = shift % grid - grid
            while (x < size.width) {
                drawLine(Color.White.copy(alpha = 0.7f), Offset(x, 0f), Offset(x, size.height), 1.dp.toPx())
                x += grid
            }
        }
        1 -> {
            val tile = 12.dp.toPx()
            var y = 0f
            var row = 0
            while (y < size.height) {
                var x = shift % (tile * 4f) - tile * 4f
                var column = 0
                while (x < size.width) {
                    val color = if ((row + column) % 2 == 0) palette[1 + (row + column) % 4] else palette[0]
                    drawRect(color, Offset(x, y), Size(tile, tile))
                    x += tile
                    column++
                }
                y += tile
                row++
            }
        }
        2 -> {
            val band = size.width / 4f
            val start = shift % size.width - size.width
            for (index in 0..7) {
                drawRect(palette[1 + index % 4], Offset(start + index * band, 0f), Size(band, size.height))
            }
            drawCircle(Color.White, radius = 72.dp.toPx(), center = Offset(size.width * 0.5f, size.height * 0.52f), style = androidx.compose.ui.graphics.drawscope.Stroke(3.dp.toPx()))
            drawCircle(Color.Black.copy(alpha = 0.8f), radius = 24.dp.toPx(), center = Offset(size.width * 0.5f, size.height * 0.52f))
        }
        else -> {
            val band = 32.dp.toPx()
            var y = shift % (band * 4f) - band * 4f
            var index = 0
            while (y < size.height) {
                drawRect(palette[1 + index % 4], Offset(0f, y), Size(size.width, band))
                y += band
                index++
            }
            val step = 22.dp.toPx()
            var x = shift % step - step
            while (x < size.width) {
                drawLine(Color.White, Offset(x, 0f), Offset(x + size.height * 0.35f, size.height), 2.dp.toPx())
                x += step
            }
        }
    }
}
