package io.github.cold577.sleepydouyin

import androidx.compose.ui.geometry.Size
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Shape
import androidx.compose.ui.unit.Dp
import com.kyant.capsule.ContinuousRoundedRectangle
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.BoxScope
import androidx.compose.foundation.layout.size
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.positionChange
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import io.github.neoruaa.glasmio.core.LocalGlassColors
import io.github.neoruaa.glasmio.glass.NavigationGlassMaterial
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.ui.GlasmioSegmentedControl
import kotlin.math.abs

private const val DRAWER_ICON = 10
private val WindowSwipeThreshold = 24.dp
@Composable
internal fun TopChannelSegments(
    items: List<ModuleDockItem>,
    selected: Int,
    onSelect: (Int) -> Unit,
    backdrop: Backdrop,
    heightDp: Dp,
    modifier: Modifier = Modifier,
    onWindowSwipe: ((Int) -> Unit)? = null,
) {
    val options = LocalGlassOptions.current
    val translucentOnly = LayoutOptions.value(options, "render_translucent_only") == "true"
    val entries = remember(items) { items.mapIndexed { index, item -> index to item.label } }
    val hasDrawerItem = remember(items) { items.any { it.icon == DRAWER_ICON } }
    val isLtr = LocalLayoutDirection.current == LayoutDirection.Ltr
    val glassColors = LocalGlassColors.current
    val iconColor = MaterialTheme.colorScheme.onSurface
    val cell: @Composable BoxScope.(Int, Boolean) -> Unit = { index, isSelected ->
        val item = items[index]
        if (item.icon == DRAWER_ICON) ModuleIcon(DRAWER_ICON, iconColor, Modifier.size(16.dp))
        else Text(item.label, color = glassColors.content, fontSize = 13.sp, maxLines = 1,
            fontWeight = if (isSelected) FontWeight.Medium else FontWeight.Normal)
    }
    val control = if (onWindowSwipe == null) modifier else modifier.pointerInput(onWindowSwipe, isLtr) {
        val threshold = WindowSwipeThreshold.toPx()
        awaitEachGesture {
            val down = awaitFirstDown(requireUnconsumed = false, pass = PointerEventPass.Initial)
            var travelled = 0f
            var swiped = false
            while (true) {
                val change = awaitPointerEvent(PointerEventPass.Initial).changes.firstOrNull { it.id == down.id }
                if (change == null || !change.pressed) break
                travelled += change.positionChange().x
                if (!swiped && abs(travelled) >= threshold) {
                    swiped = true
                    onWindowSwipe(if ((travelled < 0f) == isLtr) 1 else -1)
                }
                if (swiped) change.consume()
            }
        }
    }
    val isLight = !LocalModuleDark.current
    val edgeDraw: Modifier = Modifier.drawWithContent {
        if (isLight) {
            drawRect(Color.White.copy(alpha = .10f), topLeft = Offset(0f, 0f), size = Size(size.width, 1.dp.toPx()))
            drawRect(Color.Black.copy(alpha = .06f), topLeft = Offset(0f, size.height - 1.dp.toPx()), size = Size(size.width, 1.dp.toPx()))
        } else {
            drawRect(Color.White.copy(alpha = .10f), topLeft = Offset(0f, 0f), size = Size(size.width, 1.dp.toPx()))
        }
    }
    val translucentModifier = if (translucentOnly) {
        control.then(edgeDraw).fillMaxWidth().height(heightDp)
            .background(Color.Black.copy(alpha = .12f), ContinuousRoundedRectangle(heightDp / 2))
    } else control.then(edgeDraw)
    GlasmioSegmentedControl(
        items = entries,
        selected = selected.takeIf { it in items.indices },
        onSelected = onSelect,
        modifier = translucentModifier,
        backdrop = backdrop,
        height = heightDp,
        enabled = !translucentOnly,
        itemContent = if (hasDrawerItem) cell else null,
    )
}
