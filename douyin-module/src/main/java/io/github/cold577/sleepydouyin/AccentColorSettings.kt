package io.github.cold577.sleepydouyin

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.unit.dp

@Composable
internal fun AccentColorSettings(state: ModuleAppState) {
    val current = LayoutOptions.accentHex(state.option("accent_color")) ?: "FE2C55"
    var draft by remember(current) { mutableStateOf("#$current") }
    val parsed = LayoutOptions.accentHex(draft)
    val keyboard = LocalSoftwareKeyboardController.current
    fun applyColor() {
        if (parsed != null) { state.setOption("accent_color", parsed); keyboard?.hide() }
    }
    val presets = listOf("FE2C55" to "抖音红", "2684FF" to "湖蓝", "16A085" to "青绿",
        "9275E6" to "紫罗兰", "E6A23C" to "琥珀")
    Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 8.dp),
        verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceEvenly) {
            presets.forEach { (hex, name) ->
                Box(Modifier.size(48.dp).semantics {
                    contentDescription = "$name #$hex"; selected = current == hex
                }.clickable(role = Role.RadioButton) { state.setOption("accent_color", hex) },
                    contentAlignment = Alignment.Center) {
                    Box(Modifier.size(30.dp).background(Color(android.graphics.Color.parseColor("#$hex")), CircleShape)
                        .then(if (current == hex) Modifier.border(2.dp, MaterialTheme.colorScheme.onSurface, CircleShape) else Modifier))
                }
            }
        }
        ModuleGlassTextField(value = draft, onValueChange = { draft = it.take(7) },
            modifier = Modifier.fillMaxWidth(),
            label = "自定义颜色", supportingText = "输入 #RRGGBB，例如 #9275E6",
            isError = draft.isNotEmpty() && parsed == null,
            keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Ascii, imeAction = ImeAction.Done),
            keyboardActions = KeyboardActions(onDone = { applyColor() }))
        ModuleGlassButton({ applyColor() }, Modifier.fillMaxWidth(), enabled = parsed != null) {
            if (parsed != null) Box(Modifier.padding(end = 8.dp).size(18.dp)
                .background(Color(android.graphics.Color.parseColor("#$parsed")), CircleShape))
            Text("应用颜色")
        }
    }
}
