package io.github.cold577.sleepydouyin

import androidx.compose.foundation.layout.BoxScope
import androidx.compose.foundation.layout.size
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import io.github.neoruaa.glasmio.core.LocalGlassColors
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.ui.GlasmioSegmentedControl

private const val DRAWER_ICON = 10

@Composable
internal fun TopChannelSegments(
    items: List<ModuleDockItem>,
    selected: Int,
    onSelect: (Int) -> Unit,
    backdrop: Backdrop,
    heightDp: Float,
    modifier: Modifier = Modifier,
) {
    val entries = remember(items) { items.mapIndexed { index, item -> index to item.label } }
    val hasDrawerItem = remember(items) { items.any { it.icon == DRAWER_ICON } }
    val glassColors = LocalGlassColors.current
    val iconColor = MaterialTheme.colorScheme.onSurface
    val cell: @Composable BoxScope.(Int, Boolean) -> Unit = { index, isSelected ->
        val item = items[index]
        if (item.icon == DRAWER_ICON) ModuleIcon(DRAWER_ICON, iconColor, Modifier.size(16.dp))
        else Text(item.label, color = glassColors.content, fontSize = 13.sp, maxLines = 1,
            fontWeight = if (isSelected) FontWeight.Medium else FontWeight.Normal)
    }
    GlasmioSegmentedControl(
        items = entries,
        selected = selected.takeIf { it in items.indices },
        onSelected = onSelect,
        modifier = modifier,
        backdrop = backdrop,
        height = heightDp.dp,
        itemContent = if (hasDrawerItem) cell else null,
    )
}