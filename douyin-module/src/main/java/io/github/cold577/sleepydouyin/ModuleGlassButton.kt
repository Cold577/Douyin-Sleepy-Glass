package io.github.cold577.sleepydouyin

import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.unit.dp
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle
import com.lingion.sleepy.ui.component.liquidglass.liquidGlass

/** Module bridge for Sleepy's GlassButtons regular material and GlassPressMotion.
 * Source: Kerry1020/sleepy e6b69c2592824f9ebba016a15635449141d5b078,
 * app/.../liquidglass/GlassButtons.kt and GlassControlModifier.kt (GPL-3.0).
 * Keep a 48dp touch target separate from the smaller optical body. */
@Composable
internal fun ModuleGlassButton(onClick: () -> Unit, modifier: Modifier = Modifier,
    enabled: Boolean = true, compact: Boolean = false, bodySize: Float? = null, selected: Boolean = false,
    glassStyle: LiquidGlassStyle? = null,
    bodyOffsetX: Float = 0f,
    pressGrowthDp: Float = 16f,
    interactionSource: MutableInteractionSource? = null,
    contentColor: Color? = null,
    fillBody: Boolean = false,
    content: @Composable RowScope.() -> Unit) {
    // Text actions use the accepted alert capsule. Only actual optical/icon
    // controls allocate a refracting backdrop and its shader resources.
    if (glassStyle == null && bodySize == null) {
        ModuleActionButton(onClick, modifier, enabled, contentColor ?: MaterialTheme.colorScheme.primary,
            interactionSource, pressGrowthDp = 3f, content = content)
        return
    }
    val context = LocalContext.current
    val backdrop = LocalSettingsControlBackdrop.current
    val lightweight = LocalLightweightGlass.current
    val dark = LocalModuleDark.current
    val colors = MaterialTheme.colorScheme
    val options = LocalGlassOptions.current
    val material = remember(colors, dark, options, selected, glassStyle) {
        (glassStyle ?: LiquidGlassStyle.regular(colors, dark).copy(
            tint = (if (dark) Color.White else colors.surface).copy(alpha = if (dark) .09f else .20f),
            contrast = 0.0, saturation = 1.08, blur = 1.25, haze = .22, hazeBlur = 8.0,
        )).configured(options).let {
            if (selected) it.copy(tint = colors.primary.copy(alpha = .12f)) else it
        }
    }
    val interaction = interactionSource ?: remember { MutableInteractionSource() }
    val motion = rememberGlassPressMotion(interaction, enabled)
    Box(modifier.defaultMinSize(minWidth = 48.dp, minHeight = 48.dp)
        .semantics { this.selected = selected }
        .clickable(interactionSource = interaction, indication = null, enabled = enabled,
            role = Role.Button, onClick = onClick), contentAlignment = Alignment.Center) {
        Row(Modifier.then(if (bodySize != null) Modifier.size(bodySize.dp)
            else if (fillBody) Modifier.fillMaxWidth() else Modifier)
            .defaultMinSize(minHeight = 34.dp).offset(x = bodyOffsetX.dp)
            .moduleGlass(lightweight, translucentTint(dark, .28f), backdrop, { CircleShape }, effects = {
            liquidGlass(context, material.copy(rim = material.rim + motion.lift.value * .06))
        }, layerBlock = {
            // Share the transform with the optical sampler so the background
            // stays at screen scale while the button swells around its center.
            val growth = pressGrowthDp.dp.toPx() / size.maxDimension.coerceAtLeast(1f)
            scaleX = 1f + motion.lift.value * growth
            scaleY = scaleX
            alpha = if (enabled) 1f else .45f
        })
            .padding(horizontal = if (compact) 10.dp else 16.dp, vertical = if (compact) 10.dp else 8.dp),
            horizontalArrangement = Arrangement.Center, verticalAlignment = Alignment.CenterVertically) {
            CompositionLocalProvider(LocalContentColor provides (contentColor ?: colors.onSurface)) {
                ProvideTextStyle(MaterialTheme.typography.labelLarge) { content() }
            }
        }
    }
}

/** Shared alert-style action. The dialog body continues to own its Sleepy glass. */
@Composable
internal fun ModuleActionButton(onClick: () -> Unit, modifier: Modifier = Modifier,
    enabled: Boolean = true, color: Color = MaterialTheme.colorScheme.primary,
    interactionSource: MutableInteractionSource? = null, pressGrowthDp: Float = 0f,
    content: @Composable RowScope.() -> Unit) {
    val interaction = interactionSource ?: remember { MutableInteractionSource() }
    val motion = rememberGlassPressMotion(interaction, enabled)
    Button(onClick, modifier.heightIn(min = 48.dp).graphicsLayer {
        val growth = pressGrowthDp.dp.toPx() / size.maxDimension.coerceAtLeast(1f)
        scaleX = 1f + motion.lift.value * growth; scaleY = scaleX
    }, enabled = enabled, shape = CircleShape,
        colors = ButtonDefaults.buttonColors(containerColor = color.copy(alpha = .12f), contentColor = color),
        elevation = null, contentPadding = PaddingValues(horizontal = 12.dp, vertical = 8.dp),
        interactionSource = interaction, content = content)
}
