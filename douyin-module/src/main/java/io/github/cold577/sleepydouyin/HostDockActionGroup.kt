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
import io.github.neoruaa.glasmio.ui.GlasmioIconButton

internal data class HostDockAccessory(val item: ModuleDockItem, val click: () -> Unit,
    val selected: Boolean = false, val navigation: Boolean = false, val artwork: Bitmap? = null,
    val enabled: Boolean = true)

/** One Sleepy optical surface, with separate tap targets for actions and destinations. */
@Composable
internal fun HostDockActionGroup(actions: List<HostDockAccessory>, height: Float, backdrop: Backdrop,
    joinContact: Boolean = false, elementScale: Float = 1f) {
    if (actions.isEmpty()) return
    val colors = MaterialTheme.colorScheme
    val options = LocalGlassOptions.current
    val density = LocalDensity.current
    val bodyHeight = height
    val cellWidth = bodyHeight
    val presses = actions.mapIndexed { index, action -> key(action.item.destinationKey, index) {
        val interaction = remember { MutableInteractionSource() }
        interaction to rememberHostDockPress(interaction, action.enabled, cellWidth)
    } }
    val widthDp = cellWidth * actions.size
    fun groupScale() = glasmioPlatterPressScale(widthDp, bodyHeight, presses.singleOrNull()?.second?.progress ?: 0f)
    val contactMember = if (joinContact) {
        rememberBottomControlContactMember(
            visualBounds = { size ->
                val scale = groupScale()
                Rect(
                    left = size.width * (1f - scale) / 2f,
                    top = size.height * (1f - scale) / 2f,
                    right = size.width * (1f + scale) / 2f,
                    bottom = size.height * (1f + scale) / 2f,
                )
            },
            materialPressProgress = { presses.maxOf { it.second.progress }.coerceIn(0f, 1f) },
            highlight = {
                val active = presses.indices.maxBy { presses[it].second.progress }
                GlassPressHighlight(presses[active].second.progress.coerceIn(0f, 1f),
                    Offset((active + .5f) / presses.size, .5f))
            },
            sourceSize = { Size(widthDp * density.density, bodyHeight * density.density) },
        )
    } else null
    Box(Modifier.width((cellWidth * actions.size).dp).height(bodyHeight.dp)
        .onGloballyPositioned { contactMember?.updateCoordinates(it) },
        contentAlignment = Alignment.Center) {
        Box(Modifier.fillMaxSize().graphicsLayer {
            val scale = groupScale()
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
                                .graphicsLayer {
                                    val scale = if (actions.size == 1) 1f else glasmioPlatterPressScale(
                                        cellWidth, bodyHeight, presses[index].second.progress)
                                    scaleX = scale
                                    scaleY = scale
                                }
                                .background(colors.onSurface.copy(alpha = if (action.selected) .07f else 0f), CircleShape),
                                contentAlignment = Alignment.Center) {
                                if (action.artwork != null) Image(action.artwork.asImageBitmap(), null,
                                    Modifier.graphicsLayer { scaleX = elementScale; scaleY = elementScale }
                                        .size((bodyHeight - 16f).coerceAtMost(40f).dp).clip(CircleShape),
                                    contentScale = ContentScale.Crop)
                                else Column(Modifier.graphicsLayer { scaleX = elementScale; scaleY = elementScale },
                                    horizontalAlignment = Alignment.CenterHorizontally) {
                                    if (action.item.icon >= 0) ModuleIcon(action.item.icon, tint,
                                        Modifier.size(action.item.iconSize.dp))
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

@Composable
internal fun HostDrawerButton(open: () -> Unit, size: Float, backdrop: Backdrop, tint: Color) {
    val target = Modifier.size(size.dp).semantics { contentDescription = "全部频道" }
    if (LocalLightweightGlass.current) {
        val colorMode = GlassColorMode.from(LayoutOptions.value(LocalGlassOptions.current, "material_mode"))
        val interaction = remember { MutableInteractionSource() }
        val press = rememberHostDockPress(interaction, enabled = true, longSideDp = size)
        Box(target.clickable(interactionSource = interaction, indication = null, role = Role.Button, onClick = open)
            .graphicsLayer {
                scaleX = glasmioPlatterPressScale(size, size, press.progress)
                scaleY = scaleX
            }.background(colorMode.fixedTint(.50f) ?: translucentTint(LocalModuleDark.current, .28f), CircleShape),
            contentAlignment = Alignment.Center) { ModuleIcon(10, tint, Modifier.size(16.dp)) }
    } else GlasmioIconButton(onClick = open, modifier = target, backdrop = backdrop,
        nativeNavigationFlex = true, size = size.dp) { ModuleIcon(10, tint, Modifier.size(16.dp)) }
}
