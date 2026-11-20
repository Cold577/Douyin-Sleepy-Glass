package io.github.cold577.sleepydouyin

import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.spring
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.unit.dp
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassStyle
import com.lingion.sleepy.ui.component.liquidglass.liquidGlass

/** Editable text above Sleepy's regular glass. No outlined Material container is painted. */
@Composable
internal fun ModuleGlassTextField(value: String, onValueChange: (String) -> Unit, label: String,
    modifier: Modifier = Modifier, placeholder: String? = null, supportingText: String? = null,
    isError: Boolean = false, keyboardOptions: KeyboardOptions = KeyboardOptions.Default,
    keyboardActions: KeyboardActions = KeyboardActions.Default) {
    val context = LocalContext.current
    val backdrop = LocalSettingsControlBackdrop.current
    val lightweight = LocalLightweightGlass.current
    val colors = MaterialTheme.colorScheme
    val dark = LocalModuleDark.current
    val options = LocalGlassOptions.current
    var focused by remember { mutableStateOf(false) }
    val focus by animateFloatAsState(if (focused) 1f else 0f,
        spring(dampingRatio = .78f, stiffness = 427f), label = "输入焦点")
    val style = remember(colors, dark, options) { LiquidGlassStyle.regular(colors, dark).configured(options) }
    val shape = remember { RoundedCornerShape(20.dp) }
    Column(modifier, verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text(label, Modifier.padding(horizontal = 12.dp), style = MaterialTheme.typography.labelMedium,
            color = if (isError) colors.error else colors.onSurfaceVariant)
        BasicTextField(value, onValueChange, singleLine = true,
            textStyle = MaterialTheme.typography.bodyLarge.copy(color = colors.onSurface),
            keyboardOptions = keyboardOptions, keyboardActions = keyboardActions,
            cursorBrush = SolidColor(colors.primary),
            modifier = Modifier.fillMaxWidth().onFocusChanged { focused = it.isFocused }
                .semantics { contentDescription = label }
                .moduleGlass(lightweight, translucentTint(dark, .46f), backdrop, { shape }, effects = {
                    liquidGlass(context, style.copy(rim = style.rim + focus * .06))
                })
                .border((.5f + focus * .5f).dp,
                    (if (isError) colors.error else colors.primary).copy(alpha = if (isError) .8f else .10f + .38f * focus), shape),
            decorationBox = { field ->
                Box(Modifier.defaultMinSize(minHeight = 48.dp).padding(horizontal = 16.dp, vertical = 12.dp),
                    contentAlignment = Alignment.CenterStart) {
                    if (value.isEmpty() && placeholder != null) Text(placeholder,
                        style = MaterialTheme.typography.bodyLarge, color = colors.onSurfaceVariant)
                    field()
                }
            })
        if (supportingText != null) Text(supportingText, Modifier.padding(horizontal = 12.dp),
            style = MaterialTheme.typography.bodySmall, color = if (isError) colors.error else colors.onSurfaceVariant)
    }
}
