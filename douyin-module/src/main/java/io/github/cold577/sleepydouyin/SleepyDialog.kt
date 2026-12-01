package io.github.cold577.sleepydouyin

import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.tween
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.withTransform
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.layer.drawLayer
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import androidx.compose.ui.window.DialogWindowProvider
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.*

import com.lingion.sleepy.ui.component.liquidglass.*
import kotlinx.coroutines.launch

/** The popup samples only the parent's recorded scene, aligned in screen coordinates across windows. */
internal class SettingsOverlayBackdrop(val layer: LayerBackdrop) : Backdrop {
    var sourceCoordinates: LayoutCoordinates? = null
    override val isCoordinatesDependent = true
    override fun DrawScope.drawBackdrop(density: Density, coordinates: LayoutCoordinates?, layerBlock: (GraphicsLayerScope.() -> Unit)?) {
        val source = sourceCoordinates?.takeIf { it.isAttached } ?: return
        val target = coordinates?.takeIf { it.isAttached } ?: return
        // The popup scales during entrance and press. Map the screen source back
        // through that scale so its background stays aligned instead of swimming.
        val origin = target.screenToLocal(source.localToScreen(Offset.Zero))
        val x = target.screenToLocal(source.localToScreen(Offset(1f, 0f))) - origin
        val y = target.screenToLocal(source.localToScreen(Offset(0f, 1f))) - origin
        withTransform({
            translate(origin.x, origin.y)
            scale(x.x, y.y, pivot = Offset.Zero)
        }) { drawLayer(layer.graphicsLayer) }
    }
}
internal val LocalSettingsOverlayBackdrop = staticCompositionLocalOf<Backdrop?> { null }

/** PR427 GlassOverlayContent metrics and tinted action capsules over Sleepy's Alert material. */
@Composable
internal fun SleepyDialog(title: String, onDismiss: () -> Unit, confirmLabel: String, onConfirm: () -> Unit,
    dismissLabel: String? = null, confirmColor: androidx.compose.ui.graphics.Color = MaterialTheme.colorScheme.primary,
    text: String? = null, content: (@Composable ColumnScope.() -> Unit)? = null) {
    val context = LocalContext.current
    val source = LocalSettingsOverlayBackdrop.current ?: LocalSettingsBackdrop.current
    val lightweight = LocalLightweightGlass.current
    val dark = LocalModuleDark.current
    val colors = MaterialTheme.colorScheme
    val options = LocalGlassOptions.current
    val style = remember(colors, dark, options) { LiquidGlassStyle.alert(colors, dark).configured(options) }
    val scope = rememberCoroutineScope()
    val progress = remember { Animatable(0f) }
    var closing by remember { mutableStateOf(false) }
    val confirmInteraction = remember { MutableInteractionSource() }
    val dismissInteraction = remember { MutableInteractionSource() }
    val confirmPressed by confirmInteraction.collectIsPressedAsState()
    val dismissPressed by dismissInteraction.collectIsPressedAsState()
    val pressScale by animateFloatAsState(if (confirmPressed || dismissPressed) 1.0125f else 1f,
        spring(dampingRatio = .565f, stiffness = 256f, visibilityThreshold = .00001f), label = "弹窗按压")
    fun close(action: () -> Unit) {
        if (closing) return
        closing = true
        scope.launch { progress.animateTo(0f, tween(130)); action() }
    }
    LaunchedEffect(Unit) { progress.animateTo(1f, spring(dampingRatio = .625f, stiffness = 427f)) }
    Dialog(onDismissRequest = { close(onDismiss) }, properties = DialogProperties(usePlatformDefaultWidth = false)) {
        val window = (LocalView.current.parent as? DialogWindowProvider)?.window
        val frameRate = remember(window) { window?.let { GlassFrameRate(it) } }
        DisposableEffect(window, frameRate) {
            val decor = window?.decorView
            val observer = decor?.viewTreeObserver
            val focusListener = android.view.ViewTreeObserver.OnWindowFocusChangeListener { focused ->
                if (focused) frameRate?.apply() else frameRate?.restore()
            }
            observer?.addOnWindowFocusChangeListener(focusListener)
            if (decor?.hasWindowFocus() == true) frameRate?.apply()
            onDispose {
                observer?.takeIf { it.isAlive }?.removeOnWindowFocusChangeListener(focusListener)
                frameRate?.restore()
            }
        }
        DisposableEffect(window, dark) {
            val previous = window?.attributes?.dimAmount
            window?.setDimAmount(if (dark) .48f else .20f)
            onDispose { if (previous != null) window.setDimAmount(previous) }
        }
        val pane = rememberLayerBackdrop()
        val signal = remember { BackdropContentSignal() }
        val sampledPane = remember(pane) { pane.withContentSignal(signal) }
        // Content owns only its bounded panel: outside tap, Back and IME remain platform-owned.
        Box(Modifier.imePadding().padding(horizontal = 16.dp, vertical = 20.dp)
            .widthIn(max = 320.dp).fillMaxWidth()
            .graphicsLayer {
                alpha = progress.value.coerceIn(0f, 1f)
                scaleX = (.90f + progress.value * .10f) * pressScale; scaleY = scaleX
                translationY = 10.dp.toPx() * (1f - progress.value)
            }) {
            // Record the material sibling alone; controls must never sample their own output.
            Box(Modifier.matchParentSize().then(if (lightweight) Modifier else Modifier.notifyBackdropDraw(signal).layerBackdrop(pane))
                .moduleGlass(lightweight, translucentTint(dark, .78f), source, { RoundedCornerShape(34.dp) }, effects = {
                    renderModuleGlass(context, style, options, rim = LiquidGlassRim.alert(dark))
                }))
            Column(Modifier.fillMaxWidth().heightIn(max = 560.dp)) {
                Column(Modifier.weight(1f, fill = false).fillMaxWidth()
                    .verticalScroll(rememberScrollState())
                    .padding(start = 30.dp, end = 30.dp, top = 22.dp, bottom = 4.dp),
                    verticalArrangement = Arrangement.spacedBy(7.dp)) {
                    val bodyScope = this
                    Text(title, style = MaterialTheme.typography.titleMedium.copy(
                        fontSize = 17.sp, lineHeight = 21.sp, fontWeight = FontWeight.SemiBold), color = colors.onSurface)
                    CompositionLocalProvider(LocalContentColor provides colors.onSurfaceVariant,
                        LocalSettingsControlBackdrop provides sampledPane) {
                        if (text != null) Text(text, style = MaterialTheme.typography.bodyMedium.copy(fontSize = 16.sp, lineHeight = 19.sp))
                        content?.invoke(bodyScope)
                    }
                }
                CompositionLocalProvider(LocalSettingsControlBackdrop provides sampledPane) {
                    Row(Modifier.fillMaxWidth().padding(16.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        if (dismissLabel != null) SleepyAlertAction(dismissLabel, { close(onDismiss) },
                            Modifier.weight(1f), !closing, colors.primary, dismissInteraction)
                        SleepyAlertAction(confirmLabel, { close(onConfirm) }, Modifier.weight(1f),
                            !closing, confirmColor, confirmInteraction)
                    }
                }
            }
        }
    }
}

/** Restore the reference's tinted native alert capsules; the parent owns the glass optics. */
@Composable
private fun SleepyAlertAction(label: String, click: () -> Unit, modifier: Modifier, enabled: Boolean,
    color: Color, interaction: MutableInteractionSource) {
    ModuleActionButton(click, modifier, enabled, color, interaction) {
        Text(label, style = MaterialTheme.typography.labelLarge.copy(
            fontSize = 17.sp, lineHeight = 21.sp, fontWeight = FontWeight.Medium))
    }
}
