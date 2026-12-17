package io.github.cold577.sleepydouyin

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.core.view.WindowCompat

class MainActivity : ComponentActivity() {
    private val glassFrameRate by lazy { GlassFrameRate(window) }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        val appearance = getSharedPreferences("module_interface", MODE_PRIVATE)
        val initialDark = appearance.getBoolean("dark", false)
        updateSystemBarContrast(initialDark)
        setContent {
            var dark by remember { mutableStateOf(initialDark) }
            LaunchedEffect(dark) { updateSystemBarContrast(dark) }
            SleepyModuleApp(dark, onDarkChange = { value ->
                dark = value
                appearance.edit().putBoolean("dark", value).apply()
            })
        }
    }

    private fun updateSystemBarContrast(dark: Boolean) {
        WindowCompat.getInsetsController(window, window.decorView).apply {
            isAppearanceLightStatusBars = !dark
            isAppearanceLightNavigationBars = !dark
        }
    }
    override fun onResume() {
        super.onResume()
        ModuleSettings.exposeSettingsToHost(this)
        FrameworkSettingsPublisher.start(application)
        FrameworkSettingsPublisher.refresh()
        glassFrameRate.apply()
    }
    override fun onDestroy() {
        glassFrameRate.restore()
        super.onDestroy()
    }
    override fun onPause() {
        glassFrameRate.restore()
        super.onPause()
    }
    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus) glassFrameRate.reassert()
    }
}
