package io.github.cold577.sleepydouyin

import androidx.compose.runtime.Composable
import androidx.compose.runtime.State
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.graphics.TransformOrigin
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.icons.SfSymbol
import io.github.neoruaa.glasmio.scaffold.GlasmioNavigationBarWithTrailingItem
import io.github.neoruaa.glasmio.ui.GlasmioTabItem

internal enum class ModulePage(val id: Int, val title: String, val symbol: SfSymbol) {
    Home(0, "主页", SfSymbol.House),
    Materials(3, "材质", SfSymbol.Layers),
    Settings(1, "设置", SfSymbol.Gearshape),
    About(2, "关于", SfSymbol.InfoCircle);

    companion object {
        fun restore(id: Int): ModulePage = entries.firstOrNull { it.id == id } ?: Home
    }
}

@Composable
internal fun GlassNavigation(
    backdrop: Backdrop,
    page: ModulePage,
    onPage: (ModulePage) -> Unit,
    onSearch: () -> Unit,
    searchProgress: State<Float>,
    onSearchBoundsChanged: (Rect) -> Unit,
    modifier: Modifier = Modifier,
    forceDarkMaterial: Boolean? = null,
) {
    val items = remember(page) {
        ModulePage.entries.map {
            val symbol = if (it == ModulePage.Home && it == page) SfSymbol.HouseFilled else it.symbol
            GlasmioTabItem<ModulePage?>(it, it.title, symbol)
        }
    }
    val search = remember { GlasmioTabItem<ModulePage?>(null, "搜索设置", SfSymbol.Search) }
    val expandedProgress = rememberUpdatedState(0f)
    val isLtr = LocalLayoutDirection.current == LayoutDirection.Ltr
    GlasmioNavigationBarWithTrailingItem(
        items = items,
        trailingItem = search,
        selectedKey = page,
        onSelected = { if (it == null) onSearch() else onPage(it) },
        onExpand = {},
        compactProgress = expandedProgress,
        backdrop = backdrop,
        forceDarkMaterial = forceDarkMaterial,
        onItemBoundsChanged = { key, bounds -> if (key == null) onSearchBoundsChanged(bounds) },
        modifier = modifier.graphicsLayer {
            val progress = searchProgress.value.coerceIn(0f, 1f)
            alpha = 1f - progress
            scaleX = 1f - .08f * progress
            scaleY = scaleX
            transformOrigin = TransformOrigin(if (isLtr) 1f else 0f, 1f)
        },
    )
}
