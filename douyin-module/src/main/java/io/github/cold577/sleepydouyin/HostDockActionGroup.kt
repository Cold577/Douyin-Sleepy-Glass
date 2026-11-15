package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.kyant.backdrop.Backdrop
import com.kyant.backdrop.drawPlainBackdrop
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle
import com.lingion.sleepy.ui.component.liquidglass.liquidGlass

internal data class HostDockAccessory(val item: ModuleDockItem, val click: () -> Unit,
    val selected: Boolean = false, val navigation: Boolean = false, val artwork: Bitmap? = null)

/** One Sleepy optical surface, with separate tap targets for actions and destinations. */
@Composable
internal fun HostDockActionGroup(actions: List<HostDockAccessory>, height: Float, backdrop: Backdrop) {
    if (actions.isEmpty()) return
    val context = LocalContext.current
    val colors = MaterialTheme.colorScheme
    val dark = LocalModuleDark.current
    val options = LocalGlassOptions.current
    val material = remember(colors, dark, options) { LiquidGlassStyle.pill(colors, dark).configured(options) }
    val cellWidth = height.coerceIn(48f, 60f)
    Box(Modifier.width((cellWidth * actions.size).dp).height(height.coerceAtLeast(48f).dp),
        contentAlignment = Alignment.Center) {
        Box(Modifier.fillMaxWidth().height(height.dp).drawPlainBackdrop(backdrop, { CircleShape },
            effects = { liquidGlass(context, material) }))
        Row(Modifier.fillMaxSize(), verticalAlignment = Alignment.CenterVertically) {
            actions.forEachIndexed { index, action ->
                key(action.item.label, index) {
                    val interaction = remember { MutableInteractionSource() }
                    val pressed by interaction.collectIsPressedAsState()
                    val tint = if (action.selected) colors.primary else colors.onSurface
                    Box(Modifier.weight(1f).fillMaxHeight()
                        .semantics(mergeDescendants = true) {
                            contentDescription = action.item.label + if (action.item.badge) ", 有未读消息" else ""
                            if (action.navigation) selected = action.selected
                        }
                        .clickable(interactionSource = interaction, indication = null,
                            role = if (action.navigation) Role.Tab else Role.Button, onClick = action.click),
                        contentAlignment = Alignment.Center) {
                        Box(Modifier.fillMaxWidth().height((height - 8f).dp).padding(horizontal = 4.dp)
                            .background(colors.onSurface.copy(alpha = when {
                                pressed -> .18f
                                action.selected -> .11f
                                else -> 0f
                            }), CircleShape), contentAlignment = Alignment.Center) {
                            if (action.artwork != null) Image(action.artwork.asImageBitmap(), null,
                                Modifier.size((height - 16f).coerceAtMost(40f).dp).clip(CircleShape),
                                contentScale = ContentScale.Crop)
                            else Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                if (action.item.icon >= 0) ModuleIcon(action.item.icon, tint,
                                    Modifier.size(action.item.iconSize.coerceAtMost(26f).dp))
                                if (action.item.showLabel) Text(action.item.label, color = tint,
                                    fontSize = (action.item.labelSize ?: 13f).sp, maxLines = 1,
                                    overflow = TextOverflow.Ellipsis)
                            }
                            if (action.item.badge) Box(Modifier.align(Alignment.TopEnd).padding(6.dp)
                                .size(6.dp).background(Color(0xFFE93451), CircleShape))
                        }
                        if (index > 0) Box(Modifier.align(Alignment.CenterStart).width(.5.dp)
                            .height(20.dp).background(colors.onSurface.copy(alpha = .16f)))
                    }
                }
            }
        }
    }
}
