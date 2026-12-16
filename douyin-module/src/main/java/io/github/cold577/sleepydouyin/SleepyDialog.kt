package io.github.cold577.sleepydouyin

import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.scale
import androidx.compose.ui.graphics.drawscope.translate
import androidx.compose.ui.graphics.drawscope.withTransform
import androidx.compose.ui.graphics.layer.drawLayer
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.unit.Density
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.LayerBackdrop
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonRole
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonSpec
import io.github.neoruaa.glasmio.ui.GlasmioAlertDialog
import kotlinx.coroutines.delay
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

/** Official Glasmio alert card; the parent stays mounted so the exit animation plays. */
@Composable
internal fun SleepyDialog(title: String, onDismiss: () -> Unit, confirmLabel: String, onConfirm: () -> Unit,
    dismissLabel: String? = null, confirmColor: Color = MaterialTheme.colorScheme.primary,
    text: String? = null, confirmEnabled: Boolean = true, content: (@Composable ColumnScope.() -> Unit)? = null) {
    val source = LocalSettingsOverlayBackdrop.current ?: LocalSettingsBackdrop.current
    var visible by remember { mutableStateOf(true) }
    var closing by remember { mutableStateOf(false) }
    val scope = rememberCoroutineScope()
    fun close(action: () -> Unit) {
        if (closing) return
        closing = true
        visible = false
        scope.launch { delay(240); action() }
    }
    val destructive = confirmColor == MaterialTheme.colorScheme.error
    val buttons = buildList {
        if (dismissLabel != null) add(GlasmioAlertButtonSpec(dismissLabel, { close(onDismiss) }, GlasmioAlertButtonRole.Cancel))
        add(GlasmioAlertButtonSpec(confirmLabel, { close(onConfirm) },
            if (destructive) GlasmioAlertButtonRole.Destructive else GlasmioAlertButtonRole.Default,
            enabled = confirmEnabled))
    }
    GlasmioAlertDialog(
        onDismissRequest = { close(onDismiss) },
        title = title,
        message = text,
        backdrop = source,
        visible = visible,
        buttons = buttons,
    ) {
        content?.invoke(this)
    }
}
