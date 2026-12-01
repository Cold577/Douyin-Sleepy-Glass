package io.github.cold577.sleepydouyin

import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.clickable
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.remember
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberCombinedBackdrop
import com.lingion.sleepy.ui.component.liquidglass.BackdropContentSignal
import com.lingion.sleepy.ui.component.liquidglass.notifyBackdropDraw
import com.lingion.sleepy.ui.component.liquidglass.withContentSignal
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassRim

internal val LocalSettingsBackdrop = staticCompositionLocalOf<Backdrop> { error("Settings backdrop is required") }
internal val LocalSettingsControlBackdrop = staticCompositionLocalOf<Backdrop> { error("Card material backdrop is required") }
internal val LocalModuleDark = staticCompositionLocalOf { false }

@Composable
internal fun SettingsCard(content: @Composable ColumnScope.() -> Unit) {
    val backdrop = LocalSettingsBackdrop.current
    val dark = LocalModuleDark.current
    val boundary = MaterialTheme.colorScheme.outlineVariant.copy(alpha = if (dark) .30f else .55f)
    val cardTint = if (dark) Color(0xFF1C1224).copy(alpha = .58f) else Color(0xFFFFFFFF).copy(alpha = .62f)
    Box(Modifier.fillMaxWidth()) {
        // Flat translucent surface by request: no backdrop sampling, no shader,
        // no extra layer. Keeps the settings list crisp instead of grey and muddy.
        Box(Modifier.matchParentSize().background(cardTint, RoundedCornerShape(24.dp)))
        Box(Modifier.matchParentSize().border(.75.dp, boundary, RoundedCornerShape(24.dp)))
        CompositionLocalProvider(LocalSettingsControlBackdrop provides backdrop) {
            Column(Modifier.fillMaxWidth().padding(vertical = 6.dp), content = content)
        }
    }
}

@Composable
internal fun SectionHeading(text: String) {
    Text(text, Modifier.padding(start = 4.dp, top = 10.dp),
        style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
}

@Composable
internal fun SettingSwitch(title: String, detail: String?, checked: Boolean, enabled: Boolean = true,
    onChange: (Boolean) -> Unit) {
    val interactions = remember { MutableInteractionSource() }
    Row(Modifier.fillMaxWidth().padding(horizontal = 20.dp, vertical = 15.dp),
        verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
        Column(Modifier.weight(1f).clickable(interactionSource = interactions, indication = null,
            enabled = enabled, onClick = { onChange(!checked) }),
            verticalArrangement = Arrangement.spacedBy(5.dp)) {
            Text(title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Medium,
                color = MaterialTheme.colorScheme.onSurface.copy(alpha = if (enabled) 1f else .45f))
            if (detail != null) Text(detail, style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = if (enabled) 1f else .5f))
        }
        SleepyToggle(checked = checked, onCheckedChange = onChange, enabled = enabled, interactionSource = interactions,
            modifier = Modifier.semantics { contentDescription = title },
            colors = SwitchDefaults.colors(checkedTrackColor = MaterialTheme.colorScheme.primary,
                checkedThumbColor = MaterialTheme.colorScheme.onPrimary))
    }
}

@Composable
internal fun SettingsDivider() {
    HorizontalDivider(Modifier.padding(horizontal = 20.dp),
        color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = .6f))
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
internal fun ModuleIcon(kind: Int, color: Color, modifier: Modifier = Modifier) {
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
    Icon(painterResource(resource), contentDescription = null, tint = color, modifier = modifier.size(23.dp))
}
