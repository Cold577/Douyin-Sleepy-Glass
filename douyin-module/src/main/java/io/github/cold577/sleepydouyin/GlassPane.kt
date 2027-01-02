package io.github.cold577.sleepydouyin

import android.app.Activity
import android.content.Context
import android.content.ContextWrapper
import android.content.res.AssetManager
import android.content.res.Resources
import android.graphics.Bitmap
import android.graphics.Rect
import android.graphics.RectF
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.view.LayoutInflater
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.draw.drawWithCache
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.*
import androidx.compose.material3.MaterialTheme
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.animation.core.FastOutSlowInEasing
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.tween
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.Alignment
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.ClipOp
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.ComposeView
import androidx.compose.ui.platform.ViewCompositionStrategy
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.createLifecycleAwareWindowRecomposer
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.glass.NavigationGlassMaterial
import io.github.neoruaa.glasmio.glass.NavigationGlassOutlineShape
import io.github.neoruaa.glasmio.glass.LocalGlassMaterialOverride
import io.github.neoruaa.glasmio.core.GlassAppearance
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.defaultGlassColors
import io.github.neoruaa.glasmio.core.normalizeGlassDiffusion
import io.github.neoruaa.glasmio.core.glasmioColorScheme
import io.github.neoruaa.glasmio.glass.render.LocalGlassDarkFraction
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleOwner
import androidx.lifecycle.LifecycleRegistry
import androidx.lifecycle.setViewTreeLifecycleOwner
import androidx.savedstate.SavedStateRegistry
import androidx.savedstate.SavedStateRegistryController
import androidx.savedstate.SavedStateRegistryOwner
import androidx.savedstate.setViewTreeSavedStateRegistryOwner
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import com.lingion.sleepy.ui.component.liquidglass.*
import kotlin.math.roundToInt

/** The extra room around the glass is for rendering, not for starting gestures. */
private class DockTouchCarrier(context: Context, private val keepGesture: Boolean, private val acceptsDown: () -> Boolean) : FrameLayout(context) {
    val hitBounds = RectF()

    override fun dispatchTouchEvent(event: MotionEvent): Boolean {
        if (event.actionMasked == MotionEvent.ACTION_DOWN && (!acceptsDown() || !hitBounds.contains(event.x, event.y))) return false
        val handled = super.dispatchTouchEvent(event)
        if (keepGesture) when (event.actionMasked) {
            MotionEvent.ACTION_DOWN -> if (handled) parent?.requestDisallowInterceptTouchEvent(true)
            MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> parent?.requestDisallowInterceptTouchEvent(false)
        }
        return handled
    }
}

/** Extra Compose layer kept above and below the host-owned Dock body for optical overflow. */
private const val DOCK_OPTICAL_OVERFLOW_DP = 40f
/**
 * Room around a floating side control for Glasmio's exterior shadow. The navigation material
 * spreads its drop shadow well past the shape, so the pane reserves space and the press layer
 * must not clip: a clipped shadow reads as a hard dark band on the left and right of the circle.
 */
internal const val SIDE_OPTICAL_OVERFLOW_DP = 20f

/** The host activity belongs to another class loader. Supply our own AndroidX owners/resources. */
private class PaneOwner : LifecycleOwner, SavedStateRegistryOwner {
    private val registry = LifecycleRegistry(this)
    private val saved = SavedStateRegistryController.create(this)
    override val lifecycle: Lifecycle get() = registry
    override val savedStateRegistry: SavedStateRegistry get() = saved.savedStateRegistry
    init {
        saved.performAttach()
        saved.performRestore(null)
        registry.currentState = Lifecycle.State.CREATED
    }
    fun resume() { registry.currentState = Lifecycle.State.RESUMED }
    fun pause() { registry.currentState = Lifecycle.State.CREATED }
    fun destroy() { registry.currentState = Lifecycle.State.DESTROYED }
}

private class PaneContext(activity: Activity) : ContextWrapper(activity) {
    private val module = activity.createPackageContext(BuildConfig.APPLICATION_ID, Context.CONTEXT_IGNORE_SECURITY)
        .createConfigurationContext(activity.resources.configuration)
    private val moduleTheme = module.resources.newTheme().apply {
        applyStyle(android.R.style.Theme_Material_Light_NoActionBar, true)
    }
    override fun getResources(): Resources = module.resources
    override fun getAssets(): AssetManager = module.assets
    override fun getTheme(): Resources.Theme = moduleTheme
    override fun getClassLoader(): ClassLoader = PaneContext::class.java.classLoader!!
    override fun getSystemService(name: String): Any? = if (name == Context.LAYOUT_INFLATER_SERVICE) {
        LayoutInflater.from(baseContext).cloneInContext(this)
    } else super.getSystemService(name)
}

/** One Compose material behind native controls; never includes those controls in its source. */
internal class GlassPane(val container: FrameLayout, activity: Activity, val name: String, insertIndex: Int = 0,
    private val separate: Boolean = false, val appearance: PaneAppearance = PaneAppearance(),
    private val nativePress: HostDockPress? = null, private val sampleOwner: View? = null,
    initialLightweight: Boolean = false, private val fillCommentContainer: Boolean = name == "comment-sheet",
    private val preserveNativeFills: Boolean = false, private val navigationDark: State<Boolean>? = null) {
    private val owner = PaneOwner()
    private val image = mutableStateOf<ImageBitmap?>(null)
    private val lightweight = mutableStateOf(initialLightweight)
    private val dock = mutableStateOf<PaneDockSpec?>(null)
    private val settings = mutableStateOf(ModuleSettings.Appearance())
    val samplesCommentBackdrop: Boolean
        get() = name == "comment-sheet" && CommentFinish.from(settings.value.options).samplesBackdrop
    val usesFrostedCommentBackdrop: Boolean
        get() = name == "comment-sheet" && CommentFinish.from(settings.value.options) == CommentFinish.Frosted
    private val commentDark = mutableStateOf(false)
    private val drawer = mutableStateOf<List<ChannelAction>?>(null)
    private val sidebarButtons = mutableStateOf<List<SidebarIconBounds>>(emptyList())
    private val drawnSidebarIcons = HashMap<SidebarIcon, SidebarIconBounds>(4)
    val requiresBackdrop: Boolean
        get() = name != FEED_SIDEBAR_PANE || sidebarButtons.value.any { !it.icon.isActionGlyph }
    private val backgrounds = LinkedHashMap<View, Drawable>()
    private var visible = false
    private var closed = false
    private var resumed = true
    private var presentationVisible = true
    private var dockDrawn = false
    // Side glyphs share the host's coordinates. Only interactive
    // Docks need a window-level carrier for their expanding lens and shadow.
    private val renderHost = if (name == "top-menu" || name == "top-search" || name == "channel-drawer" || name == "comment-sheet" || name.startsWith("profile-top-") ||
        name == FEED_SIDEBAR_PANE || name.startsWith("article-glass")) container
        else activity.window.decorView as FrameLayout
    private var region = Rect(0, 0, container.width, container.height)
    private val placementRect = RectF()
    private val placementPixels = Rect()
    private val visiblePixels = Rect()
    private val hostOrigin = IntArray(2)
    private var bodyHeight = container.height / container.resources.displayMetrics.density
    var lastBitmap: Bitmap? = null
        private set
    var contentRevision = 0
        private set
    var visibleResets = 0
        private set
    val view = ComposeView(PaneContext(activity)).apply {
        tag = "sleepy-independent-pane-$name"
        GlassFrameRate.requestView(this)
        setViewTreeLifecycleOwner(owner)
        setViewTreeSavedStateRegistryOwner(owner)
        // Do not let WindowRecomposerPolicy search the foreign activity's content root.
        setParentCompositionContext(createLifecycleAwareWindowRecomposer(lifecycle = owner.lifecycle))
        setViewCompositionStrategy(ViewCompositionStrategy.DisposeOnDetachedFromWindow)
        isClickable = false
        isFocusable = false
        clipChildren = false
        clipToPadding = false
        importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
        visibility = View.INVISIBLE
        setContent { PaneMaterial(image, navigationDark ?: appearance.dark, navigationDark != null,
            separate, dock, settings, drawer, sidebarButtons, name, nativePress,
            lightweight.value, commentDark.value, ::sidebarIconDrawn, ::dockContentDrawn) }
    }
    private val touchCarrier = if (name == "bottom" || name == "top-channels") DockTouchCarrier(activity, name == "bottom",
        acceptsDown = { name != "bottom" || isDockPlaced() }).apply {
        tag = "sleepy-independent-pane-$name-carrier"
        addView(view, FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT))
    } else null
    private val positionedView: View = touchCarrier ?: view

    init {
        try {
            owner.resume()
            if (name == "bottom") view.addOnAttachStateChangeListener(object : View.OnAttachStateChangeListener {
                override fun onViewAttachedToWindow(view: View) = Unit
                override fun onViewDetachedFromWindow(view: View) { dockDrawn = false }
            })
            // The native bar wraps its children. Render in the window's fixed-size host so
            // optical overflow cannot enlarge its measurement or be cut by its ancestors.
            check(container.height > 0) { "Wait for the native bar to be measured" }
            val index = if (renderHost === container) insertIndex else renderHost.childCount
            val size = if (fillCommentContainer) FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT,
            ) else FrameLayout.LayoutParams(container.width, container.height)
            renderHost.addView(positionedView, index, size)
            syncPlacement()
            accept(if (name == "comment-sheet" || name == "bottom" || name == FEED_SIDEBAR_PANE) null else Bitmap.createBitmap(2, 2, Bitmap.Config.ARGB_8888).apply {
                eraseColor(appearance.baseColor)
            })
        } catch (failure: Throwable) {
            view.disposeComposition()
            (positionedView.parent as? ViewGroup)?.removeView(positionedView)
            owner.destroy()
            throw failure
        }
    }

    fun bounds(): Rect? = ScreenGeometry.bounds(view)?.takeIf { bounds ->
        val maximumHeight = when (name) {
            "comment-sheet" -> return@takeIf true
            "channel-drawer", FEED_SIDEBAR_PANE -> container.rootView.height * 3 / 4
            else -> container.rootView.height / 3
        }
        bounds.height() <= maximumHeight
    }

    fun ownsSampleSource(source: View): Boolean = sampleOwner?.let { owner ->
        generateSequence(source) { it.parent as? View }.any { it === owner }
    } ?: true

    fun acceptsBackdropLayer(source: View): Boolean {
        val owner = sampleOwner ?: return true
        val pager = owner.parent as? View ?: return true
        if (pager.javaClass.name != "com.ss.android.ugc.aweme.common.widget.RTViewPager") return true
        val feedItem = generateSequence(source) { it.parent as? View }.firstOrNull { it.parent === pager }
        return feedItem == null || feedItem === owner
    }

    fun containsDockTouch(screenX: Float, screenY: Float): Boolean {
        if (name == "bottom" && !isDockPlaced()) return false
        val carrier = touchCarrier?.takeIf { it.isShown && view.isShown } ?: return false
        val screenOrigin = IntArray(2)
        carrier.getLocationOnScreen(screenOrigin)
        return carrier.hitBounds.contains(screenX - screenOrigin[0], screenY - screenOrigin[1])
    }

    fun isDockPlaced(): Boolean = dockDrawn && view.isShown && view.isLaidOut && view.width > 0 && view.height > 0

    private fun dockContentDrawn() {
        if (closed || dockDrawn || !view.isShown || dock.value == null) return
        dockDrawn = true
        renderHost.postInvalidateOnAnimation()
    }

    fun dockReadiness(): Int = when {
        closed -> 0
        !resumed -> 1
        !presentationVisible -> 2
        dock.value == null -> 3
        !view.isShown -> 4
        !view.isLaidOut || view.width <= 0 || view.height <= 0 -> 5
        !dockDrawn -> 6
        else -> 7
    }

    fun bodyBounds(): Rect = RectF(region).let { rect ->
        fitBottomDock(rect)
        ScreenGeometry.matrix(container).mapRect(rect)
        Rect().also { rect.roundOut(it) }
    }

    private fun fitBottomDock(rect: RectF) {
        if (name != "bottom" || dock.value == null) return
        val density = container.resources.displayMetrics.density
        val width = bottomDockWidth(rect.width() / density, settings.value.options) * density
        rect.inset(((rect.width() - width) * .5f).coerceAtLeast(0f), 0f)
        rect.bottom -= bottomDockClearance(settings.value.options) * density
        rect.top = rect.bottom - hostBottomDockHeight(settings.value.options) * density
    }
    fun setPresentationVisible(value: Boolean) {
        if (presentationVisible == value) return
        presentationVisible = value; syncPlacement()
    }

    fun setAppearance(value: ModuleSettings.Appearance) {
        if (settings.value == value) return
        settings.value = value; syncPlacement()
    }

    fun setCommentDark(value: Boolean) { commentDark.value = value }
    fun setDrawer(items: List<ChannelAction>) {
        drawer.value = items
        view.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_YES
    }

    fun place(region: Rect) {
        if (this.region == region) return
        this.region = Rect(region)
        syncPlacement()
    }

    fun placeSidebar(bounds: Rect, buttons: List<SidebarIconBounds>) {
        val origin = IntOffset(bounds.left, bounds.top)
        val next = buttons.map { it.relativeTo(origin) }
        // The host scan runs several times per second. Do not invalidate Compose
        // when the native controls and their global geometry have not moved.
        if (sidebarButtons.value != next || region != bounds) {
            drawnSidebarIcons.entries.removeAll { it.value !in next }
            sidebarButtons.value = next
            region = Rect(bounds)
        }
        syncPlacement()
    }

    private fun sidebarIconDrawn(button: SidebarIconBounds) {
        if (closed || sidebarButtons.value.none { it == button }) return
        if (drawnSidebarIcons.put(button.icon, button) != button) {
            container.postInvalidateOnAnimation()
        }
    }

    fun hasDrawnSidebarIcon(icon: SidebarIcon): Boolean = drawnSidebarIcons[icon]?.let { drawn ->
        drawn.replacesNative && sidebarButtons.value.any { it == drawn }
    } == true

    /** Anchor geometry and optical recording bounds are deliberately separate. */
    fun syncPlacement() {
        if (closed) return
        val hasContent = when (name) {
            "bottom" -> dock.value != null
            FEED_SIDEBAR_PANE -> sidebarButtons.value.isNotEmpty()
            "top-channels" -> visible && dock.value != null
            else -> visible
        }
        var shown = hasContent && presentationVisible && resumed && container.isShown && container.getGlobalVisibleRect(visiblePixels)
        var ancestor: View? = container
        while (shown && ancestor != null) {
            if (ancestor.alpha <= 0f && !(name == "top-channels" && ancestor === container)) shown = false
            ancestor = ancestor.parent as? View
        }
        if (!shown && name == "bottom" && view.visibility == View.VISIBLE) restoreNativeFills()
        view.visibility = if (shown) View.VISIBLE else View.INVISIBLE
        touchCarrier?.visibility = view.visibility
        if (fillCommentContainer || !shown && name == "bottom") return
        if (!separate && dock.value != null) region.set(0, 0, container.width, container.height)
        val rect = placementRect.apply { set(region) }
        fitBottomDock(rect)
        if (renderHost !== container) {
            ScreenGeometry.matrix(container).mapRect(rect)
            renderHost.getLocationOnScreen(hostOrigin)
            rect.offset(-hostOrigin[0].toFloat(), -hostOrigin[1].toFloat())
        }
        val density = container.resources.displayMetrics.density
        // A thicker Dock grows upward from the same native safe bottom edge.
        // Its optical carrier never participates in the player's measurement.
        bodyHeight = rect.height() / density
        val overflow = ((if (dock.value != null) DOCK_OPTICAL_OVERFLOW_DP
            else if (nativePress != null) SIDE_OPTICAL_OVERFLOW_DP else 0f) * density).roundToInt()
        rect.inset(-overflow.toFloat(), -overflow.toFloat())
        val placement = placementPixels.also { rect.roundOut(it) }
        val inputInset = overflow.toFloat()
        touchCarrier?.hitBounds?.set(inputInset, rect.top + overflow - placement.top,
            placement.width() - inputInset, rect.bottom - overflow - placement.top)
        val params = positionedView.layoutParams as FrameLayout.LayoutParams
        if (params.width != placement.width() || params.height != placement.height() ||
            params.leftMargin != placement.left || params.topMargin != placement.top) {
            params.width = placement.width(); params.height = placement.height()
            params.leftMargin = placement.left; params.topMargin = placement.top
            positionedView.layoutParams = params
        }
    }

    fun setDock(spec: PaneDockSpec?) {
        if (closed || dock.value == spec) return
        dock.value = spec
        if (spec == null && name == "bottom") {
            dockDrawn = false
            restoreNativeFills()
        }
        view.importantForAccessibility = if (spec == null) View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
            else View.IMPORTANT_FOR_ACCESSIBILITY_YES
        if (!separate) {
            region = Rect(0, 0, container.width, container.height)
        }
        syncPlacement()
    }

    fun refreshNativeFills() {
        if (preserveNativeFills) return
        if (name == "bottom" && !isDockPlaced()) return
        // Article controls replace their exact mask leaves. The surrounding page keeps its own background.
        if (name.startsWith("article-glass") || name.startsWith("profile-top-") || name.startsWith("top-") ||
            name == FEED_SIDEBAR_PANE || name == "comment-sheet") return
        fun clear(node: View) {
            if (node.tag?.toString()?.startsWith("sleepy-independent-pane-") == true) return
            val bg = node.background
            if (node is ViewGroup && bg != null) {
                if (bg is ColorDrawable && bg.alpha != 0) {
                    backgrounds[node] = bg
                    node.background = null
                }
            }
            if (node is ViewGroup) for (i in 0 until node.childCount) clear(node.getChildAt(i))
        }
        if (!closed) clear(container)
    }

    /** Staging belongs to the sampler. Only immutable changed copies are published to the GPU. */
    fun offer(bitmap: Bitmap, sampleContrast: Boolean = true): Boolean {
        if (closed) return false
        if (sampleContrast) sampleAppearance(bitmap)
        if (!lightweight.value && lastBitmap?.sameAs(bitmap) == true) return false
        val copy = bitmap.copy(Bitmap.Config.ARGB_8888, false) ?: return false
        lightweight.value = false
        accept(copy)
        return true
    }

    /** Static input still owns contrast; a native label refresh must not take it back. */
    fun sampleRetainedAppearance() { if (!closed) lastBitmap?.let { sampleAppearance(it) } }

    private fun sampleAppearance(bitmap: Bitmap) {
        if (name == "comment-sheet") return
        val bodyFraction = bodyHeight * container.resources.displayMetrics.density / view.height.coerceAtLeast(1)
        appearance.sample(bitmap, priority = name == "top-channels", bodyHeightFraction = bodyFraction)
    }

    fun showLightweight() {
        if (closed) return
        lightweight.value = true
        clearBackdrop()
    }

    /** Keep the material visible and native fills cleared while no frame is safe to show. */
    fun clearBackdrop() {
        if (!closed && (!visible || lastBitmap != null)) accept(null)
    }

    private fun accept(bitmap: Bitmap?) {
        if (closed) { bitmap?.recycle(); return }
        lastBitmap = bitmap
        contentRevision++
        image.value = bitmap?.asImageBitmap()
        if (!visible) {
            refreshNativeFills()
            visible = true
            syncPlacement()
        }
    }

    fun suspendPane() {
        if (closed || !resumed) return
        resumed = false
        syncPlacement()
        owner.pause()
    }
    fun resumePane() {
        if (closed || resumed) return
        owner.resume()
        resumed = true
        syncPlacement()
    }

    fun reset() {
        if (closed) return
        if (name == FEED_SIDEBAR_PANE && !requiresBackdrop) {
            clearBackdrop()
            return
        }
        if (visible) visibleResets++
        dockDrawn = false
        view.visibility = View.INVISIBLE
        touchCarrier?.visibility = View.INVISIBLE
        restoreNativeFills()
        visible = false
        image.value = null
        drawnSidebarIcons.clear()
        lastBitmap = null // Published bitmaps are released by Compose/GC, never recycled while GPU may use them.
    }

    private fun restoreNativeFills() {
        for ((node, drawable) in backgrounds) if (node.background == null) node.background = drawable
        backgrounds.clear()
    }

    fun close() {
        if (closed) return
        try {
            reset()
        } finally {
            closed = true
            try {
                view.disposeComposition()
            } finally {
                try { (positionedView.parent as? ViewGroup)?.removeView(positionedView) } finally { owner.destroy() }
            }
        }
    }
}

@Composable
private fun androidx.compose.foundation.layout.BoxScope.SidebarVectorGlyph(icon: SidebarIcon, accent: Int, onDrawn: () -> Unit) {
    val shape = remember(icon) { SidebarIconShape(icon) }
    Box(Modifier.matchParentSize().drawWithCache {
        val inset = .4.dp.toPx()
        val path = Path()
        path.addPath(
            shape.contourPath(
                androidx.compose.ui.geometry.Size((size.width - inset * 2).coerceAtLeast(0f),
                    (size.height - inset * 2).coerceAtLeast(0f)), density
            ),
            androidx.compose.ui.geometry.Offset(inset, inset),
        )
        val tint = if (accent == 0) Color(0xFF30363D) else Color(accent)
        val fill = Brush.verticalGradient(listOf(tint.copy(alpha = .49f), tint.copy(alpha = .43f)), endY = size.height)
        val rim = Brush.verticalGradient(listOf(Color.White.copy(alpha = .62f), Color.White.copy(alpha = .33f)), endY = size.height)
        val width = .55.dp.toPx()
        onDrawBehind {
            drawPath(path, fill)
            drawPath(path, rim, style = Stroke(width))
            onDrawn()
        }
    })
}

@Composable
private fun PaneMaterial(image: State<ImageBitmap?>, dark: State<Boolean>, sharedNavigationTone: Boolean, separate: Boolean,
    dock: State<PaneDockSpec?>, settings: State<ModuleSettings.Appearance>,
    drawer: State<List<ChannelAction>?>, sidebarButtons: State<List<SidebarIconBounds>>, name: String,
    nativePress: HostDockPress?, lightweight: Boolean, commentDark: Boolean, sidebarIconDrawn: (SidebarIconBounds) -> Unit,
    dockDrawn: () -> Unit) {
    val signal = remember { BackdropContentSignal() }
    val options = settings.value.options
    val color = remember(options) { GlassColorChoice.from(options) }
    val tint = rememberUpdatedState(color.backdropTint)
    val record: ContentDrawScope.() -> Unit = remember(image) {
        {
            image.value?.let { frame ->
                drawImage(frame, dstSize = IntSize(size.width.toInt().coerceAtLeast(1), size.height.toInt().coerceAtLeast(1)))
            }
            tint.value?.let { drawRect(it) }
        }
    }
    val backdrop = rememberLayerBackdrop(onDraw = record)
    val sampled = remember(backdrop) { backdrop.withContentSignal(signal) }
    val targetDark = color.isDark {
        when {
            name == "comment-sheet" -> commentDark
            sharedNavigationTone || name == "bottom" || name == "channel-drawer" -> dark.value
            else -> true
        }
    }
    // Automatic tone cross-fades between the two recipes instead of snapping.
    val tone by animateFloatAsState(
        targetValue = if (targetDark) 1f else 0f,
        animationSpec = if (color.adaptive && name != "comment-sheet") {
            tween(durationMillis = 620, easing = FastOutSlowInEasing)
        } else {
            spring(dampingRatio = 1f, stiffness = 157.91367f, visibilityThreshold = .001f)
        },
        label = "PaneGlassTone",
    )
    val darkFraction = if (color.adaptive && name != "comment-sheet") tone else if (targetDark) 1f else 0f
    val isDark = darkFraction >= .5f
    val lightScheme = remember { glasmioColorScheme(false) }
    val darkScheme = remember { glasmioColorScheme(true) }
    val colors = remember(darkFraction) { lerpGlassColorScheme(lightScheme, darkScheme, darkFraction) }
    val glassColors = remember(darkFraction) {
        lerpGlassColors(
            defaultGlassColors(false, lightScheme.primary),
            defaultGlassColors(true, darkScheme.primary),
            darkFraction,
        )
    }
    val material = remember(darkFraction, options, separate, name) {
        (when {
            name == FEED_SIDEBAR_PANE -> hostGlassStyle(colors, isDark).copy(dispersion = 1.4)
            separate -> hostTopGlassStyle(colors, isDark)
            else -> hostBottomGlassStyle(colors, isDark)
        }).configured(options)
    }
    val platterShape = remember { DockPlatterShape() }
    val flatTint = color.fixedTint(.50f) ?: translucentTint(isDark, if (color.clearGlass) .10f else .28f)
    GlasmioTheme(
        isDark = isDark,
        colorScheme = colors,
        colors = glassColors,
        appearance = GlassAppearance(
            reduceTransparency = lightweight,
            liquidGlassEnabled = !lightweight,
            adaptiveColorScheme = color.adaptive && !sharedNavigationTone && name != "comment-sheet",
            glassDiffusion = if (color.clearGlass) 0f else normalizeGlassDiffusion(
                settings.value.number("material_diffusion", 0, 100) / 100f,
            ),
        ),
    ) {
        CompositionLocalProvider(LocalGlassOptions provides options, LocalModuleDark provides isDark,
            LocalLightweightGlass provides lightweight,
            LocalClearGlass provides color.clearGlass,
            LocalGlassMaterialOverride provides if (color.clearGlass && name != "comment-sheet") {
                NavigationGlassMaterial.Clear
            } else null,
            LocalGlassDarkFraction provides if (color.adaptive && name != "comment-sheet") darkFraction else null) {
        Box(Modifier.fillMaxSize()) {
        val samplesBackdrop = when (name) {
            FEED_SIDEBAR_PANE -> sidebarButtons.value.any { !it.icon.isActionGlyph }
            "comment-sheet" -> CommentFinish.from(options).samplesBackdrop
            else -> true
        }
        if (!lightweight && samplesBackdrop) {
            Box(Modifier.fillMaxSize().graphicsLayer().notifyBackdropDraw(signal).layerBackdrop(backdrop))
        }
        val spec = dock.value
        if (name == FEED_SIDEBAR_PANE) {
                val density = LocalDensity.current
                val lightweightTint = Color.White.copy(alpha = if (isDark) .24f else .30f)
                sidebarButtons.value.forEach { sidebarButton ->
                    val (icon, button, accent, foreground, avatarOpening, showNative) = sidebarButton
                    key(icon) {
                        val cutoutPath = remember(foreground, avatarOpening, button.topLeft) {
                            val cutouts = listOfNotNull(foreground, avatarOpening)
                            if (cutouts.isEmpty()) null else Path().apply {
                                fillType = androidx.compose.ui.graphics.PathFillType.NonZero
                                for (bounds in cutouts) {
                                    val local = bounds.translate(-button.topLeft)
                                    addOval(androidx.compose.ui.geometry.Rect(local.left.toFloat(), local.top.toFloat(),
                                        local.right.toFloat(), local.bottom.toFloat()))
                                }
                            }
                        }
                        Box(Modifier.absoluteOffset { IntOffset(button.left, button.top) }
                            .size(with(density) { button.width.toDp() }, with(density) { button.height.toDp() })
                            .drawWithContent {
                                if (cutoutPath == null) drawContent() else
                                    clipPath(cutoutPath, ClipOp.Difference) { this@drawWithContent.drawContent() }
                            }
                        ) {
                            if (icon.isActionGlyph && !showNative) {
                                SidebarVectorGlyph(icon, accent) { sidebarIconDrawn(sidebarButton) }
                            } else if (!icon.isActionGlyph) {
                                val shape = remember(icon) { NavigationGlassOutlineShape(SidebarIconShape(icon)) }
                                ModuleGlasmioSurface(Modifier.matchParentSize(), sampled, { shape },
                                    NavigationGlassMaterial.RegularSmall, lightweightTint = lightweightTint,
                                    lightweightRimAlpha = .52f)
                            }
                        }
                    }
                }
        } else if (name == "channel-drawer") {
            ChannelDrawerContent(drawer.value.orEmpty(), sampled, isDark, lightweight, options)
        } else if (spec != null) MaterialTheme(colorScheme = colors.copy(
            secondaryContainer = colors.onSurface.copy(alpha = .075f))) {
            CompositionLocalProvider(LocalSettingsControlBackdrop provides sampled) {
                if (spec.compact && (spec.items.size == 1 || spec.onDrawer != null && settings.value.topMode != "collapsed")) {
                    val single = spec.items.size == 1
                    val drawerSize = if (single) TopChannelGeometry.SINGLE_DRAWER_DP else GlasmioDockGeometry.TOP_SURFACE_HEIGHT_DP
                    val channelWidth = TopChannelGeometry.singleChannelWidth(settings.value.number("top_width", -20, 20))
                    Row(Modifier.fillMaxSize().padding(horizontal = DOCK_OPTICAL_OVERFLOW_DP.dp).graphicsLayer {
                        val scale = settings.value.number("top_scale", 85, 110) / 100f
                        scaleX = scale; scaleY = scale
                    }, horizontalArrangement = Arrangement.spacedBy(TopChannelGeometry.CONTROL_GAP_DP.dp, Alignment.CenterHorizontally),
                        verticalAlignment = Alignment.CenterVertically) {
                        spec.onDrawer?.let { open ->
                            HostDrawerButton(open, drawerSize, sampled, colors.onSurface)
                        }
                        HostAppleDock(spec.items, spec.selected, spec.onSelect, backdrop = sampled,
                            modifier = if (single) Modifier.width(channelWidth.dp) else Modifier.weight(1f),
                            height = if (single) TopChannelGeometry.SINGLE_DRAWER_DP else GlasmioDockGeometry.TOP_SURFACE_HEIGHT_DP,
                            foreground = spec.foreground.copy(iconsRaised = true),
                            top = true, onWindowSwipe = spec.onWindowSwipe)
                    }
                } else if (spec.compact) {
                    val inline = spec.withInlineChannelDrawer()
                    Box(Modifier.fillMaxSize().padding(horizontal = DOCK_OPTICAL_OVERFLOW_DP.dp).graphicsLayer {
                        val scale = settings.value.number("top_scale", 85, 110) / 100f
                        scaleX = scale; scaleY = scale
                    }, contentAlignment = Alignment.Center) {
                        HostAppleDock(inline.items, inline.selected, inline.onSelect,
                            backdrop = sampled, modifier = Modifier.fillMaxWidth(),
                            height = GlasmioDockGeometry.TOP_SURFACE_HEIGHT_DP,
                            foreground = spec.foreground.copy(iconsRaised = true),
                            top = true,
                            onWindowSwipe = spec.onWindowSwipe)
                    }
                } else Box(Modifier.fillMaxSize().padding(DOCK_OPTICAL_OVERFLOW_DP.dp).drawWithContent {
                    drawContent()
                    if (size.width > 0f && size.height > 0f) dockDrawn()
                }, contentAlignment = Alignment.Center) {
                    HostBottomDock(spec, settings.value, sampled, lightweight, Modifier.fillMaxWidth())
                }
            }
        } else if (name == "comment-sheet") {
            val hasBackdrop by remember(image) { derivedStateOf { image.value != null } }
            CommentSheetSurface(sampled, settings.value.options, isDark, hasBackdrop && !lightweight)
        } else if (!separate) {
            ModuleGlasmioSurface(Modifier.fillMaxSize().padding(horizontal = 7.dp, vertical = 2.dp),
                sampled, { platterShape }, NavigationGlassMaterial.RegularLarge)
        } else {
            val pressModifier = if (nativePress != null) Modifier.padding(SIDE_OPTICAL_OVERFLOW_DP.dp) else Modifier
            if (lightweight) {
                // A live room stops backdrop capture, so this pane has no sampled content to
                // refract. Left alone, the surface samples an empty backdrop and the glyph
                // disappears instead of reading as translucent glass, which is what the menu
                // and search buttons did on a live card.
                val outline = RoundedCornerShape(50)
                Box(Modifier.fillMaxSize().then(pressModifier).graphicsLayer {
                    clip = false
                    val press = nativePress?.progress ?: 0f
                    val diameterDp = size.minDimension / density
                    val scale = glasmioPlatterPressScale(diameterDp, diameterDp, press)
                    scaleX = scale; scaleY = scale
                }.background(flatTint, outline).border(.5.dp, Color.White.copy(alpha = .22f), outline))
            } else ModuleGlasmioSurface(
                Modifier.fillMaxSize().then(pressModifier),
                // These are compact 40dp controls, so they take RegularSmall. Glasmio documents
                // Medium as the menu/alert material: a 24dp shadow at 0.6 alpha, whose support
                // box is 56dp. The pane only reserves SIDE_OPTICAL_OVERFLOW_DP, so that shadow
                // was cut off at the pane edge and read as a hard dark band beside the circle.
                // Small's 4dp/0.04 profile needs 16dp and fits the room we have.
                sampled, { RoundedCornerShape(50) }, NavigationGlassMaterial.RegularSmall,
                layerBlock = {
                    // Keep the layer unclipped so the exterior shadow can fall off outside the
                    // circle instead of stopping on the shape box.
                    clip = false
                    // The padded layer box is the painted circle, so the press growth uses the
                    // same Glasmio navigation platter rule as the bottom Dock: a fixed optical
                    // lift in dp normalised by the control's own long side.
                    val press = nativePress?.progress ?: 0f
                    val diameterDp = size.minDimension / density
                    val scale = glasmioPlatterPressScale(diameterDp, diameterDp, press)
                    scaleX = scale
                    scaleY = scale
                })
        }
    }
    }
    }
}
