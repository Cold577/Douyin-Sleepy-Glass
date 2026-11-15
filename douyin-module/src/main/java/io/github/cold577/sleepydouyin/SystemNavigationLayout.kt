package io.github.cold577.sleepydouyin

import android.graphics.Color
import android.view.View
import android.view.ViewGroup
import android.view.Window
import android.view.WindowInsets
import android.view.WindowInsetsController
import android.view.WindowManager
import org.json.JSONObject
import java.util.WeakHashMap

/** Extend the actual activity content behind the system gesture area. Native tab
 * controls keep their original safe position; the system continues owning gestures.
 */
@Suppress("DEPRECATION")
internal class SystemNavigationLayout(private val window: Window) {
    private val originalColor = window.navigationBarColor
    private val originalDivider = window.navigationBarDividerColor
    private val originalContrast = window.isNavigationBarContrastEnforced
    private val originalUi = window.decorView.systemUiVisibility
    private val originalFlags = window.attributes.flags
    private val originalAppearance = window.insetsController?.systemBarsAppearance ?: 0
    private val margins = WeakHashMap<View, Int>()
    private var applied = false
    var bottomInset = 0
        private set

    fun apply(bottomBar: View?, dark: Boolean) {
        val firstApply = !applied
        applied = true
        val decor = window.decorView
        val insets = decor.rootWindowInsets
        bottomInset = insets?.getInsets(WindowInsets.Type.navigationBars())?.bottom ?: 0
        // Leave keyboard avoidance and the host's resize behavior intact.
        if (firstApply) window.setDecorFitsSystemWindows(false)
        val flags = View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION or View.SYSTEM_UI_FLAG_LAYOUT_STABLE
        if (decor.systemUiVisibility and flags != flags) decor.systemUiVisibility = decor.systemUiVisibility or flags
        if (window.attributes.flags and WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION != 0)
            window.clearFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION)
        if (window.attributes.flags and WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS == 0)
            window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS)
        if (window.navigationBarColor != Color.TRANSPARENT) window.navigationBarColor = Color.TRANSPARENT
        if (window.navigationBarDividerColor != Color.TRANSPARENT) window.navigationBarDividerColor = Color.TRANSPARENT
        if (window.isNavigationBarContrastEnforced) window.isNavigationBarContrastEnforced = false
        val mask = WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS
        val appearance = if (dark) 0 else mask
        window.insetsController?.let {
            if (it.systemBarsAppearance and mask != appearance) it.setSystemBarsAppearance(appearance, mask)
        }
        bottomBar?.let { bar ->
            val params = bar.layoutParams as? ViewGroup.MarginLayoutParams ?: return@let
            val original = margins.getOrPut(bar) { params.bottomMargin }
            val expected = original + bottomInset
            if (params.bottomMargin != expected) {
                params.bottomMargin = expected
                bar.layoutParams = params
            }
        }
    }

    fun describe(): JSONObject = JSONObject().put("bottomInset", bottomInset)
        .put("navigationBarColor", window.navigationBarColor)
        .put("contrastEnforced", window.isNavigationBarContrastEnforced)
        .put("decorBounds", ScreenGeometry.bounds(window.decorView)?.toShortString())

    fun restore() {
        if (!applied) return
        applied = false
        bottomInset = 0
        for ((view, margin) in margins) {
            val params = view.layoutParams as? ViewGroup.MarginLayoutParams ?: continue
            params.bottomMargin = margin; view.layoutParams = params
        }
        margins.clear()
        window.navigationBarColor = originalColor
        window.navigationBarDividerColor = originalDivider
        window.isNavigationBarContrastEnforced = originalContrast
        val mask = WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS
        window.insetsController?.setSystemBarsAppearance(originalAppearance and mask, mask)
        window.decorView.systemUiVisibility = originalUi
        val flags = WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION or WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS
        window.setFlags(originalFlags, flags)
        window.setDecorFitsSystemWindows(true)
    }
}
