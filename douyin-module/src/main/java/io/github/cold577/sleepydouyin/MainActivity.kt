package io.github.cold577.sleepydouyin

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge

class MainActivity : ComponentActivity() {
    private val glassFrameRate by lazy { GlassFrameRate(window) }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent { SleepyModuleApp() }
    }
    override fun onResume() {
        super.onResume()
        window.decorView.post {
            if (!isDestroyed) {
                glassFrameRate.apply()
                if (android.os.Build.VERSION.SDK_INT >= 35) window.decorView.setRequestedFrameRate(90f)
            }
        }
    }
    override fun onDestroy() {
        glassFrameRate.restore()
        super.onDestroy()
    }
}
