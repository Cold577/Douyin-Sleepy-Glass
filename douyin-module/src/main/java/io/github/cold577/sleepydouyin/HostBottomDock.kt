package io.github.cold577.sleepydouyin

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.RowScope
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.width
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.mutableStateMapOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.layout.layout
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.res.vectorResource
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.constrainHeight
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.glass.BottomNavigationContact
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.icons.GlasmioIconResolver
import io.github.neoruaa.glasmio.icons.LocalGlasmioIconResolver
import io.github.neoruaa.glasmio.icons.SfSymbol
import io.github.neoruaa.glasmio.ui.CompactBottomControlSize
import io.github.neoruaa.glasmio.ui.GlasmioNavigationBar
import io.github.neoruaa.glasmio.ui.GlasmioTabItem
import io.github.neoruaa.glasmio.ui.LocalLiquidTabIconSize
import io.github.neoruaa.glasmio.ui.LocalLiquidTabScale
import io.github.neoruaa.glasmio.ui.NavigationBarSurfaceHeight

internal const val DOCK_EDGE_MARGIN_DP = 20f
internal const val DOCK_BOTTOM_GAP_DP = 8f
internal const val DOCK_MAX_WIDTH_DP = 560f
internal const val HOST_BOTTOM_TAB_ICON_DP = 21f

internal fun hostBottomDockHeight(options: Map<String, String>): Float =
    LayoutOptions.number(options, "bottom_height", 45, 76).toFloat()

internal fun bottomDockClearance(options: Map<String, String>): Float =
    DOCK_BOTTOM_GAP_DP + LayoutOptions.number(options, "bottom_offset", -15, 45)

@Composable
internal fun HostBottomDock(spec: PaneDockSpec, appearance: ModuleSettings.Appearance, backdrop: Backdrop,
    lightweight: Boolean, modifier: Modifier = Modifier) {
    val style = appearance.option("bottom_style")
    val grouped = style == "grouped" && spec.detachedIndex in spec.items.indices && spec.items.size > 1
    val indices = remember(spec.items, grouped, spec.detachedIndex) {
        spec.items.indices.filter { !grouped || it != spec.detachedIndex }
    }
    val items = remember(spec.items, indices) { indices.map { spec.items[it] } }
    val iconScale = LayoutOptions.number(appearance.options, LayoutOptions.BOTTOM_ICON_SCALE, 60, 100) / 100f
    val accessories = remember(spec, grouped, appearance.dockArtwork) {
        buildList {
            spec.shortcut?.let { action ->
                add(HostDockAccessory(ModuleDockItem(action.label, action.icon, showLabel = false,
                        iconSize = 20f),
                    action.click, enabled = action.enabled))
            }
            if (grouped) add(HostDockAccessory(spec.items[spec.detachedIndex],
                { spec.onSelect(spec.detachedIndex) }, selected = spec.selected == spec.detachedIndex, navigation = true))
            spec.onPublish?.let { action ->
                val isProfile = spec.publishLabel == "个人主页"
                add(HostDockAccessory(ModuleDockItem(spec.publishLabel, if (isProfile) 6 else 7,
                    showLabel = false, iconSize = 21f), action, selected = spec.publishSelected,
                    navigation = isProfile, artwork = appearance.dockArtwork))
            }
        }
    }
    val height = hostBottomDockHeight(appearance.options)
    val useSharedTabs = style == "both" && !lightweight && appearance.option("material_finish") == "liquid" &&
        spec.foreground.run { labelsRaised && iconsRaised && badgesRaised }
    val onSelect: (Int) -> Unit = { index -> indices.getOrNull(index)?.let(spec.onSelect) }
    val selected = indices.indexOf(spec.selected)
    val row: @Composable RowScope.() -> Unit = {
        Box(Modifier.weight(1f), contentAlignment = Alignment.Center) {
            if (useSharedTabs) {
                HostGlasmioTabs(items, selected, onSelect, appearance.flag("dock_haptics"), height,
                    backdrop, iconScale)
            } else {
                HostAppleDock(items, selected, onSelect, height, backdrop, spec.foreground, top = false,
                    contentScale = iconScale,
                    modifier = if (items.size == 1) Modifier.width(height.dp) else Modifier.fillMaxWidth())
            }
        }
        if (accessories.isNotEmpty()) {
            Spacer(Modifier.width(DOCK_BOTTOM_GAP_DP.dp))
            HostDockActionGroup(accessories, height, backdrop, joinContact = !lightweight, elementScale = iconScale)
        }
    }
    val accent = LayoutOptions.navigationAccent(appearance.options, LocalModuleDark.current)
    NavigationGlassPalette(accent) {
        if (lightweight) Row(modifier, verticalAlignment = Alignment.CenterVertically, content = row)
        else BottomNavigationContact(backdrop, modifier, content = row)
    }
}

@Composable
private fun HostGlasmioTabs(items: List<ModuleDockItem>, selected: Int, onSelect: (Int) -> Unit,
    haptics: Boolean, height: Float, backdrop: Backdrop, iconScale: Float) {
    if (items.isEmpty()) return
    val tabs = remember(items) {
        items.mapIndexed { index, item ->
            // Keep the host's destination icons through Glasmio's public symbol resolver.
            val symbol = when (item.icon) {
                4 -> SfSymbol.Layers
                5 -> SfSymbol.Ellipsis
                6 -> SfSymbol.PersonFilled
                8 -> SfSymbol.Heart
                else -> SfSymbol.House
            }
            val description = if (item.badge) "${item.label}，有未读消息" else item.label
            GlasmioTabItem(index, item.label, symbol, contentDescription = description)
        }
    }
    val shopping = ImageVector.vectorResource(R.drawable.ic_lucide_shopping_bag)
    val friends = ImageVector.vectorResource(R.drawable.ic_lucide_users_round)
    val messages = ImageVector.vectorResource(R.drawable.ic_lucide_message_circle)
    val profile = ImageVector.vectorResource(R.drawable.ic_lucide_user_round)
    val resolver = remember(shopping, friends, messages, profile) {
        GlasmioIconResolver { name ->
            when (name) {
                SfSymbol.Layers.systemName -> shopping
                SfSymbol.Ellipsis.systemName -> messages
                SfSymbol.Heart.systemName -> friends
                SfSymbol.PersonFilled.systemName -> profile
                else -> null
            }
        }
    }
    val view = LocalView.current
    val restProgress = rememberUpdatedState(0f)
    val badgeIndices = remember(items) { items.indices.filter { items[it].badge } }
    val badges = remember(badgeIndices) { mutableStateMapOf<Int, Rect>() }
    val badgeOrigin = remember { arrayOfNulls<LayoutCoordinates>(1) }
    CompositionLocalProvider(LocalGlasmioIconResolver provides resolver,
        LocalLiquidTabIconSize provides HOST_BOTTOM_TAB_ICON_DP.dp,
        LocalLiquidTabScale provides { iconScale }) {
        Box(Modifier.fillMaxWidth()) {
            GlasmioNavigationBar(items = tabs, selectedKey = selected,
                onSelected = { index ->
                    if (haptics && index != selected) LiquidGlassHaptics.selectionClick(view)
                    onSelect(index)
                }, onExpand = {}, compactProgress = restProgress, compactSize = CompactBottomControlSize,
                backdrop = backdrop, modifier = Modifier.fillMaxWidth().hostNavigationHeight(height),
                onItemIconBoundsChanged = if (badgeIndices.isEmpty()) null else { index, bounds ->
                    if (index in badgeIndices && badges[index] != bounds) badges[index] = bounds
                })
            if (badgeIndices.isNotEmpty()) Canvas(Modifier.matchParentSize().onGloballyPositioned { badgeOrigin[0] = it }) {
                val coordinates = badgeOrigin[0]?.takeIf { it.isAttached } ?: return@Canvas
                for (index in badgeIndices) {
                    val ink = badges[index] ?: continue
                    if (ink.isEmpty) continue
                    val dot = coordinates.windowToLocal(Offset(ink.right - 3.dp.toPx(), ink.top + 4.dp.toPx()))
                    if (dot.x.isFinite() && dot.y.isFinite()) drawCircle(Color(0xFFE93451), 3.dp.toPx(), dot)
                }
            }
        }
    }
}

private fun Modifier.hostNavigationHeight(height: Float): Modifier = layout { measurable, constraints ->
    val naturalHeight = NavigationBarSurfaceHeight.roundToPx()
    val targetHeight = constraints.constrainHeight(height.dp.roundToPx())
    val placeable = measurable.measure(Constraints.fixed(constraints.maxWidth, naturalHeight))
    layout(placeable.width, targetHeight) {
        val offset = (targetHeight - naturalHeight) / 2
        if (targetHeight == naturalHeight) placeable.place(0, offset)
        else placeable.placeWithLayer(0, offset) {
            scaleY = targetHeight.toFloat() / naturalHeight
            clip = false
        }
    }
}
