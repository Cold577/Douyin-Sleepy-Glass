package io.github.cold577.sleepydouyin

import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.ui.Modifier
import io.github.neoruaa.glasmio.glass.render.Backdrop

/** Settings use the current Sleepy production Dock, including its input and motion. */
@Composable
internal fun GlassNavigation(backdrop: Backdrop, dark: Boolean, page: Int, onPage: (Int) -> Unit,
    modifier: Modifier = Modifier) {
    val items = remember { listOf(ModuleDockItem("主页", 0), ModuleDockItem("设置", 1), ModuleDockItem("关于", 2)) }
    CompositionLocalProvider(LocalModuleDark provides dark) {
        ModuleSleepyDock(items, page, onPage, modifier, backdrop,
            foreground = DockForeground(labelsRaised = true, iconsRaised = true),
            fitLensToItem = true)
    }
}
