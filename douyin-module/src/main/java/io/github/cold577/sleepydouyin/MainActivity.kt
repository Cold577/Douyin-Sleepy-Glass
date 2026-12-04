package io.github.cold577.sleepydouyin

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.core.view.WindowCompat

class MainActivity : ComponentActivity() {
    private val glassFrameRate by lazy { GlassFrameRate(window) }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            SleepyModuleApp { dark ->
                WindowCompat.getInsetsController(window, window.decorView).apply {
                    isAppearanceLightStatusBars = !dark
                    isAppearanceLightNavigationBars = !dark
                }
            }
        }
    }
    override fun onResume() {
        super.onResume()
        ModuleSettings.exposeSettingsToHost(this)
        FrameworkSettingsPublisher.start(application)
        FrameworkSettingsPublisher.refresh()
        window.decorView.post {
            if (!isDestroyed && hasWindowFocus()) {
                glassFrameRate.apply()
            }
        }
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
        if (hasFocus) glassFrameRate.apply() else glassFrameRate.restore()
    }
}
