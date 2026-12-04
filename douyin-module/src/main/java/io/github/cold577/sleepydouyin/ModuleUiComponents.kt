package io.github.cold577.sleepydouyin

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.core.LocalGlassColors
import io.github.neoruaa.glasmio.glass.LocalGlassBackdrop
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.preference.GlasmioSwitchPreference
import io.github.neoruaa.glasmio.ui.GlasmioSectionTitle
import io.github.neoruaa.glasmio.ui.GlasmioGroupedList

internal val LocalSettingsBackdrop = staticCompositionLocalOf<Backdrop> { error("Settings backdrop is required") }
internal val LocalSettingsControlBackdrop = staticCompositionLocalOf<Backdrop> { error("Card material backdrop is required") }
internal val LocalModuleDark = staticCompositionLocalOf { false }

@Composable
internal fun SettingsCard(content: @Composable ColumnScope.() -> Unit) {
    val backdrop = LocalSettingsBackdrop.current
    CompositionLocalProvider(
        LocalSettingsControlBackdrop provides backdrop,
        LocalGlassBackdrop provides backdrop,
    ) {
        GlasmioGroupedList {
            Column(Modifier.fillMaxWidth(), content = content)
        }
    }
}

@Composable
internal fun SectionHeading(text: String) {
    GlasmioSectionTitle(text, Modifier.semantics { heading() })
}

@Composable
internal fun SettingSwitch(title: String, detail: String?, checked: Boolean, enabled: Boolean = true,
    onChange: (Boolean) -> Unit) {
    CompositionLocalProvider(LocalGlassBackdrop provides LocalSettingsControlBackdrop.current) {
        GlasmioSwitchPreference(
            title = { Text(title) },
            description = detail,
            checked = checked,
            onCheckedChange = onChange,
            isEnabled = enabled,
            showTopSeparator = false,
        )
    }
}

@Composable
internal fun SettingsDivider() {
    HorizontalDivider(Modifier.padding(horizontal = 16.dp), color = LocalGlassColors.current.separator)
}

@Composable
internal fun StatusBadge(text: String, confirmed: Boolean = false) {
    Surface(color = if (confirmed) MaterialTheme.colorScheme.secondaryContainer else MaterialTheme.colorScheme.surfaceContainerHigh,
        shape = RoundedCornerShape(50)) {
        Text(text, Modifier.padding(horizontal = 10.dp, vertical = 5.dp),
            style = MaterialTheme.typography.labelMedium,
            color = if (confirmed) MaterialTheme.colorScheme.onSecondaryContainer else MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

/** Official Lucide outline icons, imported with their license and pinned provenance. */
@Composable
internal fun ModuleIcon(kind: Int, color: Color, modifier: Modifier = Modifier, drawSize: Dp = 23.dp) {
    val resource = when (kind) {
        0 -> R.drawable.ic_lucide_house
        1 -> R.drawable.ic_lucide_sliders_horizontal
        2 -> R.drawable.ic_lucide_info
        3 -> R.drawable.ic_lucide_check
        4 -> R.drawable.ic_lucide_shopping_bag
        5 -> R.drawable.ic_lucide_message_circle
        6 -> R.drawable.ic_lucide_user_round
        7 -> R.drawable.ic_lucide_square_plus
        8 -> R.drawable.ic_lucide_users_round
        9 -> R.drawable.ic_lucide_camera
        10 -> R.drawable.ic_lucide_grid_2x2
        11 -> R.drawable.ic_lucide_chevron_right
        12 -> R.drawable.ic_lucide_heart
        13 -> R.drawable.ic_lucide_bookmark
        14 -> R.drawable.ic_lucide_forward
        else -> R.drawable.ic_lucide_house
    }
    Icon(painterResource(resource), contentDescription = null, tint = color, modifier = modifier.size(drawSize))
}
