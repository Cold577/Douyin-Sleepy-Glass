package io.github.cold577.sleepydouyin

import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.spring
import androidx.compose.foundation.background
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp

/** Shared single-choice content over a Sleepy material parent; input never samples itself. */
@Composable
internal fun SleepyChoiceRow(label: String, selected: Boolean, onClick: () -> Unit, modifier: Modifier = Modifier) {
    val interaction = remember { MutableInteractionSource() }
    val motion = rememberGlassPressMotion(interaction)
    val view = LocalView.current
    val options = LocalGlassOptions.current
    val ink = MaterialTheme.colorScheme.onSurface
    val amount by animateFloatAsState(if (selected) 1f else 0f, spring(.88f, 600f), label = "单选状态")
    Row(modifier.fillMaxWidth().heightIn(min = 48.dp)
        .selectable(selected, interactionSource = interaction, indication = null, role = Role.RadioButton) {
            if (!selected && LayoutOptions.value(options, "dock_haptics") == "true" && view.isHapticFeedbackEnabled)
                LiquidGlassHaptics.selectionClick(view)
            onClick()
        }.graphicsLayer {
            scaleX = 1f - motion.lift.value * .018f; scaleY = scaleX
        }.background(ink.copy(alpha = amount * .075f + motion.lift.value * .05f), RoundedCornerShape(14.dp))
        .padding(horizontal = 16.dp, vertical = 12.dp), verticalAlignment = Alignment.CenterVertically) {
        Text(label, Modifier.weight(1f), color = ink,
            style = MaterialTheme.typography.bodyLarge,
            fontWeight = if (selected) FontWeight.SemiBold else FontWeight.Normal,
            maxLines = 2, overflow = TextOverflow.Ellipsis)
        ModuleIcon(3, ink, Modifier.padding(start = 14.dp).size(20.dp).graphicsLayer {
            alpha = amount; scaleX = .7f + .3f * amount; scaleY = scaleX
        })
    }
}
