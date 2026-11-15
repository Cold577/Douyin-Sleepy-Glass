package io.github.cold577.sleepydouyin

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.kyant.backdrop.Backdrop
import com.kyant.backdrop.drawPlainBackdrop
import com.kyant.backdrop.backdrops.layerBackdrop
import com.kyant.backdrop.backdrops.rememberLayerBackdrop
import com.kyant.backdrop.backdrops.rememberCombinedBackdrop
import com.lingion.sleepy.ui.component.liquidglass.BackdropContentSignal
import com.lingion.sleepy.ui.component.liquidglass.DockPlatterShape
import com.lingion.sleepy.ui.component.liquidglass.notifyBackdropDraw
import com.lingion.sleepy.ui.component.liquidglass.withContentSignal
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle
import com.lingion.sleepy.ui.component.liquidglass.liquidGlass

/** Sleepy's platter samples the scene; the selected lens samples scene plus
 * platter material. Labels and the lens never enter either recorded source. */
@Composable
internal fun GlassNavigation(backdrop: Backdrop, dark: Boolean, page: Int, onPage: (Int) -> Unit,
    modifier: Modifier = Modifier) {
    val context = LocalContext.current
    val colors = MaterialTheme.colorScheme
    val platter = remember(colors, dark) { LiquidGlassStyle.pill(colors, dark) }
    val selected = remember(colors, dark) { LiquidGlassStyle.lens(colors, dark) }
    val outerShape = remember { DockPlatterShape() }
    val innerShape = RoundedCornerShape(25.dp)
    val platterSignal = remember { BackdropContentSignal() }
    val platterBackdrop = rememberLayerBackdrop()
    val sampledPlatter = remember(platterBackdrop) { platterBackdrop.withContentSignal(platterSignal) }
    val lensBackdrop = rememberCombinedBackdrop(backdrop, sampledPlatter)
    Box(modifier) {
        // Only the glass body is recorded here. Labels and the selected lens are
        // siblings, matching Sleepy's parent-material input order without feedback.
        Box(Modifier.matchParentSize().graphicsLayer().notifyBackdropDraw(platterSignal)
            .layerBackdrop(platterBackdrop).drawPlainBackdrop(backdrop, { outerShape }, effects = {
                val profile = outerShape.opticalProfile(size, layoutDirection, this)
                liquidGlass(context, platter, outline = profile?.path, cachedOutlineProfile = profile)
            }))
        Row(Modifier.fillMaxWidth().selectableGroup().padding(7.dp), horizontalArrangement = Arrangement.spacedBy(4.dp)) {
            listOf("主页", "设置", "关于").forEachIndexed { index, label ->
                val active = index == page
                val foreground = if (active) colors.primary else colors.onSurfaceVariant
                val glass = if (active) Modifier.drawPlainBackdrop(lensBackdrop, { innerShape },
                    effects = { liquidGlass(context, selected) }) else Modifier
                Column(Modifier.weight(1f).then(glass).clip(innerShape)
                    .selectable(selected = active, role = Role.Tab, onClick = { onPage(index) })
                    .heightIn(min = 60.dp).padding(horizontal = 8.dp, vertical = 10.dp),
                    horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(3.dp)) {
                    ModuleIcon(index, foreground)
                    Text(label, style = MaterialTheme.typography.labelMedium, color = foreground,
                        fontWeight = if (active) FontWeight.SemiBold else FontWeight.Normal)
                }
            }
        }
    }
}
