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

/** Extend enabled system bars over the host while keeping content inside safe insets. */
@Suppress("DEPRECATION")
internal class SystemNavigationLayout(private val window: Window) {
    private val originalNavigationColor = window.navigationBarColor
    private val originalNavigationDivider = window.navigationBarDividerColor
    private val originalNavigationContrast = window.isNavigationBarContrastEnforced
    private val originalStatusColor = window.statusBarColor
    private val originalStatusContrast = window.isStatusBarContrastEnforced
    private val originalUi = window.decorView.systemUiVisibility
    private val originalFlags = window.attributes.flags
    private val originalAppearance = window.insetsController?.systemBarsAppearance ?: 0
    private val originalBehavior = window.insetsController?.systemBarsBehavior
    private val margins = WeakHashMap<View, Int>()
    private var applied = false
    private var statusBarEnabled = false
    private var navigationBarEnabled = false
    private var navigationBarHidden = false
    private var commentStatusAppearance: Int? = null
    var bottomInset = 0
        private set

    fun setCommentStatus(visible: Boolean) {
        val previous = commentStatusAppearance
        if (!visible && previous == null) return
        val controller = window.insetsController ?: return
        val mask = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
        val current = controller.systemBarsAppearance and mask
        if (visible) {
            if (previous == null) commentStatusAppearance = current
            if (current != 0) controller.setSystemBarsAppearance(0, mask)
        } else {
            commentStatusAppearance = null
            if (current == 0 && previous != null && previous != 0) {
                controller.setSystemBarsAppearance(previous, mask)
            }
        }
    }

    fun apply(bottomBar: View?, navigationEnabled: Boolean, statusEnabled: Boolean,
        navigationDark: Boolean, statusDark: Boolean) {
        if (!navigationEnabled && !statusEnabled) {
            restore()
            return
        }
        val firstApply = !applied
        applied = true
        statusBarEnabled = statusEnabled
        navigationBarEnabled = navigationEnabled
        val decor = window.decorView
        bottomInset = 0
        if (firstApply) window.setDecorFitsSystemWindows(false)

        val layoutMask = View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN or
            View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION or View.SYSTEM_UI_FLAG_LAYOUT_STABLE
        var layoutFlags = View.SYSTEM_UI_FLAG_LAYOUT_STABLE
        if (statusEnabled) layoutFlags = layoutFlags or View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
        if (navigationEnabled) layoutFlags = layoutFlags or View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
        if (decor.systemUiVisibility and layoutMask != layoutFlags) {
            decor.systemUiVisibility = (decor.systemUiVisibility and layoutMask.inv()) or layoutFlags
        }

        val translucentFlags = WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS or
            WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION
        if (window.attributes.flags and translucentFlags != 0)
            window.clearFlags(WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS or
                WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION)
        if (window.attributes.flags and WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS == 0)
            window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS)

        window.navigationBarColor = if (navigationEnabled) Color.TRANSPARENT else originalNavigationColor
        window.navigationBarDividerColor = if (navigationEnabled) Color.TRANSPARENT else originalNavigationDivider
        window.isNavigationBarContrastEnforced = if (navigationEnabled) false else originalNavigationContrast
        window.statusBarColor = if (statusEnabled) Color.TRANSPARENT else originalStatusColor
        window.isStatusBarContrastEnforced = if (statusEnabled) false else originalStatusContrast

        val statusMask = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
        val navigationMask = WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS
        val statusAppearance = when {
            commentStatusAppearance != null -> 0
            !statusEnabled -> originalAppearance and statusMask
            statusDark -> 0
            else -> statusMask
        }
        val navigationAppearance = when {
            !navigationEnabled -> originalAppearance and navigationMask
            navigationDark -> 0
            else -> navigationMask
        }
        window.insetsController?.setSystemBarsAppearance(
            statusAppearance or navigationAppearance,
            statusMask or navigationMask,
        )
        if (navigationEnabled) {
            window.insetsController?.let { controller ->
                controller.systemBarsBehavior = WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
                controller.hide(WindowInsets.Type.navigationBars())
                navigationBarHidden = true
            }
        } else showNavigation()

        val currentBar = bottomBar.takeIf { navigationEnabled }
        val previousMargins = margins.entries.iterator()
        while (previousMargins.hasNext()) {
            val (view, margin) = previousMargins.next()
            if (view === currentBar) continue
            setBottomMargin(view, margin)
            previousMargins.remove()
        }
        currentBar?.let { bar ->
            val params = bar.layoutParams as? ViewGroup.MarginLayoutParams ?: return@let
            val original = margins.getOrPut(bar) { params.bottomMargin }
            setBottomMargin(bar, original + bottomInset)
        }
    }

    private fun setBottomMargin(view: View, margin: Int) {
        val params = view.layoutParams as? ViewGroup.MarginLayoutParams ?: return
        if (params.bottomMargin == margin) return
        params.bottomMargin = margin
        view.layoutParams = params
    }

    fun describe(): JSONObject {
        val appearance = window.insetsController?.systemBarsAppearance ?: 0
        val statusMask = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
        val navigationMask = WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS
        val layoutFlags = window.decorView.systemUiVisibility
        return JSONObject()
            .put("statusBarEnabled", statusBarEnabled)
            .put("statusBarColor", window.statusBarColor)
            .put("statusBarContrastEnforced", window.isStatusBarContrastEnforced)
            .put("lightStatusBarIcons", (appearance and statusMask) != 0)
            .put("layoutFullscreen", (layoutFlags and View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN) != 0)
            .put("navigationBarEnabled", navigationBarEnabled)
            .put("navigationBarColor", window.navigationBarColor)
            .put("navigationBarContrastEnforced", window.isNavigationBarContrastEnforced)
            .put("lightNavigationBarIcons", (appearance and navigationMask) != 0)
            .put("layoutHideNavigation", (layoutFlags and View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION) != 0)
            .put("navigationBarHidden", navigationBarHidden)
            .put("bottomInset", bottomInset)
            .put("systemGestureInset", window.decorView.rootWindowInsets
                ?.getInsets(WindowInsets.Type.systemGestures())?.bottom ?: 0)
            .put("decorBounds", ScreenGeometry.bounds(window.decorView)?.toShortString())
    }

    fun restore() {
        if (!applied) return
        applied = false
        statusBarEnabled = false
        navigationBarEnabled = false
        showNavigation()
        bottomInset = 0
        for ((view, margin) in margins) setBottomMargin(view, margin)
        margins.clear()
        window.navigationBarColor = originalNavigationColor
        window.navigationBarDividerColor = originalNavigationDivider
        window.isNavigationBarContrastEnforced = originalNavigationContrast
        window.statusBarColor = originalStatusColor
        window.isStatusBarContrastEnforced = originalStatusContrast
        val masks = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS or
            WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS
        window.insetsController?.setSystemBarsAppearance(originalAppearance and masks, masks)
        window.decorView.systemUiVisibility = originalUi
        val flags = WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS or
            WindowManager.LayoutParams.FLAG_TRANSLUCENT_NAVIGATION or
            WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS
        window.setFlags(originalFlags, flags)
        window.setDecorFitsSystemWindows(true)
    }

    private fun showNavigation() {
        if (!navigationBarHidden) return
        navigationBarHidden = false
        window.insetsController?.let { controller ->
            controller.show(WindowInsets.Type.navigationBars())
            originalBehavior?.let { controller.systemBarsBehavior = it }
        }
    }
}
