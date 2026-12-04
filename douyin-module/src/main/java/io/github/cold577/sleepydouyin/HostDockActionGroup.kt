package io.github.cold577.sleepydouyin

import android.graphics.Bitmap
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.glass.NavigationGlassMaterial
import io.github.neoruaa.glasmio.glass.GlassPressHighlight
import io.github.neoruaa.glasmio.glass.rememberBottomControlContactMember

internal data class HostDockAccessory(val item: ModuleDockItem, val click: () -> Unit,
    val selected: Boolean = false, val navigation: Boolean = false, val artwork: Bitmap? = null,
    val enabled: Boolean = true)

/** One Sleepy optical surface, with separate tap targets for actions and destinations. */
@Composable
internal fun HostDockActionGroup(actions: List<HostDockAccessory>, height: Float, backdrop: Backdrop,
    joinContact: Boolean = false) {
    if (actions.isEmpty()) return
    val colors = MaterialTheme.colorScheme
    val options = LocalGlassOptions.current
    val density = LocalDensity.current
    val bodyHeight = height.coerceAtLeast(48f)
    val cellWidth = bodyHeight
    val presses = actions.mapIndexed { index, action -> key(action.item.label, index) {
        val interaction = remember { MutableInteractionSource() }
        interaction to rememberGlassPressMotion(interaction, action.enabled)
    } }
    val widthDp = cellWidth * actions.size
    val groupPress: () -> Float = remember(presses) {
        ({ presses.maxOfOrNull { it.second.lift.value } ?: 0f })
    }
    val contactMember = if (joinContact) {
        rememberBottomControlContactMember(
            visualBounds = { size ->
                val scale = glasmioPlatterPressScale(widthDp, bodyHeight, groupPress())
                Rect(
                    left = size.width * (1f - scale) / 2f,
                    top = size.height * (1f - scale) / 2f,
                    right = size.width * (1f + scale) / 2f,
                    bottom = size.height * (1f + scale) / 2f,
                )
            },
            materialPressProgress = groupPress,
            highlight = { GlassPressHighlight(
                progress = groupPress(),
                position = Offset(.5f, .5f),
            ) },
            sourceSize = { Size(widthDp * density.density, bodyHeight * density.density) },
        )
    } else null
    Box(Modifier.width((cellWidth * actions.size).dp).height(bodyHeight.dp)
        .onGloballyPositioned { contactMember?.updateCoordinates(it) },
        contentAlignment = Alignment.Center) {
        Box(Modifier.fillMaxSize().graphicsLayer {
            val scale = glasmioPlatterPressScale(widthDp, bodyHeight, groupPress())
            scaleX = scale
            scaleY = scale
        }) {
            if (!joinContact) ModuleGlasmioSurface(Modifier.fillMaxSize(), backdrop, { CircleShape },
                NavigationGlassMaterial.RegularMedium)
            Row(Modifier.fillMaxSize(), verticalAlignment = Alignment.CenterVertically) {
                actions.forEachIndexed { index, action ->
                    key(action.item.label, index) {
                        val interaction = presses[index].first
                        val tint = (if (action.selected && LayoutOptions.value(options, "selected_accent") == "true")
                            LayoutOptions.accent(options) else colors.onSurface).let {
                            it.copy(alpha = if (action.enabled) 1f else .55f)
                        }
                        Box(Modifier.weight(1f).fillMaxHeight()
                            .semantics(mergeDescendants = true) {
                                contentDescription = action.item.label + if (action.item.badge) ", 有未读消息" else ""
                                if (action.navigation) selected = action.selected
                            }
                            .clip(CircleShape)
                            .clickable(interactionSource = interaction, indication = null, enabled = action.enabled,
                                role = if (action.navigation) Role.Tab else Role.Button, onClick = action.click),
                            contentAlignment = Alignment.Center) {
                            Box(Modifier.fillMaxWidth().height((bodyHeight - 8f).dp).padding(horizontal = 4.dp)
                                .background(colors.onSurface.copy(alpha = if (action.selected) .07f else 0f), CircleShape),
                                contentAlignment = Alignment.Center) {
                                if (action.artwork != null) Image(action.artwork.asImageBitmap(), null,
                                    Modifier.size((bodyHeight - 16f).coerceAtMost(40f).dp).clip(CircleShape),
                                    contentScale = ContentScale.Crop)
                                else Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                    if (action.item.icon >= 0) ModuleIcon(action.item.icon, tint,
                                        Modifier.size(action.item.iconSize.coerceAtMost(21f).dp))
                                    if (action.item.showLabel) Text(action.item.label, color = tint,
                                        fontSize = (action.item.labelSize ?: 13f).sp, maxLines = 1,
                                        overflow = TextOverflow.Ellipsis)
                                }
                                if (action.item.badge) Box(Modifier.align(Alignment.TopEnd).padding(6.dp)
                                    .size(6.dp).background(Color(0xFFE93451), CircleShape))
                            }
                            if (index > 0) Box(Modifier.align(Alignment.CenterStart).width(.5.dp)
                                .height(16.dp).background(colors.onSurface.copy(alpha = .10f)))
                        }
                    }
                }
            }
        }
    }
}
