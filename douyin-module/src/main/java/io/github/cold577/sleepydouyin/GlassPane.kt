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
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.*
import androidx.compose.material3.MaterialTheme
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.Alignment
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ClipOp
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.ComposeView
import androidx.compose.ui.platform.ViewCompositionStrategy
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.createLifecycleAwareWindowRecomposer
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntRect
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.glass.NavigationGlassMaterial
import io.github.neoruaa.glasmio.core.GlassAppearance
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.glasmioColorScheme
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
private class DockTouchCarrier(context: Context) : FrameLayout(context) {
    val hitBounds = RectF()

    override fun dispatchTouchEvent(event: MotionEvent): Boolean {
        if (event.actionMasked == MotionEvent.ACTION_DOWN && !hitBounds.contains(event.x, event.y)) return false
        return super.dispatchTouchEvent(event)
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
    private val nativePress: GlassPressMotion? = null, private val sampleOwner: View? = null,
    initialLightweight: Boolean = false, private val fillCommentContainer: Boolean = name == "comment-sheet") {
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
    private val backgrounds = LinkedHashMap<View, Drawable>()
    private var visible = false
    private var closed = false
    private var resumed = true
    private var presentationVisible = true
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
        setContent { PaneMaterial(image, appearance.dark, separate, dock, settings, drawer, sidebarButtons, name, nativePress, lightweight.value, commentDark.value) }
    }
    private val touchCarrier = if (name == "bottom" || name == "top-channels") DockTouchCarrier(activity).apply {
        tag = "sleepy-independent-pane-$name-carrier"
        addView(view, FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT))
    } else null
    private val positionedView: View = touchCarrier ?: view

    init {
        try {
            owner.resume()
            // The native bar wraps its children. Render in the window's fixed-size host so
            // optical overflow cannot enlarge its measurement or be cut by its ancestors.
            check(container.height > 0) { "Wait for the native bar to be measured" }
            val index = if (renderHost === container) insertIndex else renderHost.childCount
            val size = if (fillCommentContainer) FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT,
            ) else FrameLayout.LayoutParams(container.width, container.height)
            renderHost.addView(positionedView, index, size)
            syncPlacement()
            // Home host owns the pane lifetime, independently of a player's first frame.
            accept(if (name == "comment-sheet") null else Bitmap.createBitmap(2, 2, Bitmap.Config.ARGB_8888).apply {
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
        val carrier = touchCarrier?.takeIf { it.isShown } ?: return false
        val screenOrigin = IntArray(2)
        carrier.getLocationOnScreen(screenOrigin)
        return carrier.hitBounds.contains(screenX - screenOrigin[0], screenY - screenOrigin[1])
    }

    fun bodyBounds(): Rect = RectF(region).let { rect ->
        fitBottomDock(rect)
        ScreenGeometry.matrix(container).mapRect(rect)
        Rect().also { rect.roundOut(it) }
    }

    private fun fitBottomDock(rect: RectF) {
        if (name != "bottom" || dock.value == null) return
        val density = container.resources.displayMetrics.density
        val inset = DOCK_EDGE_MARGIN_DP * density
        val maxWidth = DOCK_MAX_WIDTH_DP * density
        rect.inset(maxOf(inset, (rect.width() - maxWidth) / 2f), 0f)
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
        val next = buttons.map { button ->
            val rect = button.bounds
            button.copy(bounds = IntRect(rect.left - bounds.left, rect.top - bounds.top,
                rect.right - bounds.left, rect.bottom - bounds.top),
                foregroundBounds = button.foregroundBounds?.let { foreground ->
                    IntRect(foreground.left - bounds.left, foreground.top - bounds.top,
                        foreground.right - bounds.left, foreground.bottom - bounds.top)
                })
        }
        // The host scan runs several times per second. Do not invalidate Compose
        // when the native controls and their global geometry have not moved.
        if (sidebarButtons.value == next && region == bounds) return
        sidebarButtons.value = next
        place(bounds)
    }

    /** Anchor geometry and optical recording bounds are deliberately separate. */
    fun syncPlacement() {
        if (closed) return
        val hasContent = (name != "bottom" && name != "top-channels") || dock.value != null
        var shown = hasContent && presentationVisible && resumed && visible && container.isShown && container.getGlobalVisibleRect(visiblePixels)
        var ancestor: View? = container
        while (shown && ancestor != null) {
            if (ancestor.alpha <= 0f && !(name == "top-channels" && ancestor === container)) shown = false
            ancestor = ancestor.parent as? View
        }
        view.visibility = if (shown) View.VISIBLE else View.INVISIBLE
        touchCarrier?.visibility = view.visibility
        if (fillCommentContainer) return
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
        if (spec == null && name == "bottom") restoreNativeFills()
        view.importantForAccessibility = if (spec == null) View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
            else View.IMPORTANT_FOR_ACCESSIBILITY_YES
        if (!separate) {
            region = Rect(0, 0, container.width, container.height)
        }
        syncPlacement()
    }

    fun refreshNativeFills() {
        if (name == "bottom" && dock.value == null) return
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
        if (closed) return
        resumed = false
        syncPlacement()
        owner.pause()
    }
    fun resumePane() { if (!closed) { resumed = true; owner.resume(); syncPlacement() } }

    fun reset() {
        if (closed) return
        if (visible) visibleResets++
        view.visibility = View.INVISIBLE
        restoreNativeFills()
        visible = false
        image.value = null
        lastBitmap = null // Published bitmaps are released by Compose/GC, never recycled while GPU may use them.
    }

    private fun restoreNativeFills() {
        for ((node, drawable) in backgrounds) if (node.background == null) node.background = drawable
        backgrounds.clear()
    }

    fun close() {
        if (closed) return
        reset()
        closed = true
        view.disposeComposition()
        (positionedView.parent as? ViewGroup)?.removeView(positionedView)
        owner.destroy()
    }
}

@Composable
private fun PaneMaterial(image: State<ImageBitmap?>, dark: State<Boolean>, separate: Boolean,
    dock: State<PaneDockSpec?>, settings: State<ModuleSettings.Appearance>,
    drawer: State<List<ChannelAction>?>, sidebarButtons: State<List<SidebarIconBounds>>, name: String,
    nativePress: GlassPressMotion?, lightweight: Boolean, commentDark: Boolean) {
    val signal = remember { BackdropContentSignal() }
    // Custom recording draws source pixels into the backdrop ONLY; the empty leaf is transparent.
    val record: ContentDrawScope.() -> Unit = remember(image) {
        {
            image.value?.let { frame ->
                drawImage(frame, dstSize = IntSize(size.width.toInt().coerceAtLeast(1), size.height.toInt().coerceAtLeast(1)))
            }
        }
    }
    val backdrop = rememberLayerBackdrop(onDraw = record)
    val sampled = remember(backdrop) { backdrop.withContentSignal(signal) }
    val options = settings.value.options
    val isDark = when {
        name == "comment-sheet" -> commentDark
        settings.value.option("material_mode") == "dark" -> true
        settings.value.option("material_mode") == "light" -> false
        name == "bottom" -> dark.value
        else -> true
    }
    // Preserve Glasmio's semantic accent and content roles. Glass surfaces adapt
    // the ordinary foreground to their local backdrop while the selected accent
    // remains the native blue unless the user explicitly overrides it.
    val colors = remember(isDark) { glasmioColorScheme(isDark) }
    val material = remember(isDark, options, separate, name) {
        (when {
            name == FEED_SIDEBAR_PANE -> hostGlassStyle(colors, isDark).copy(dispersion = 1.4)
            separate -> hostTopGlassStyle(colors, isDark)
            else -> hostBottomGlassStyle(colors, isDark)
        }).configured(options)
    }
    val platterShape = remember { DockPlatterShape() }
    val flatTint = translucentTint(isDark, .28f)
    GlasmioTheme(
        isDark = isDark,
        colorScheme = colors,
        appearance = GlassAppearance(
            reduceTransparency = lightweight,
            liquidGlassEnabled = !lightweight,
            adaptiveColorScheme = name != "comment-sheet" && settings.value.option("material_mode") == "auto",
        ),
    ) {
        Box(Modifier.fillMaxSize()) {
        if (!lightweight && (name != "comment-sheet" || CommentFinish.from(options).samplesBackdrop)) {
            Box(Modifier.fillMaxSize().graphicsLayer().notifyBackdropDraw(signal).layerBackdrop(backdrop))
        }
        val spec = dock.value
        if (name == FEED_SIDEBAR_PANE) {
            val density = LocalDensity.current
            sidebarButtons.value.forEach { (icon, button, accent, foreground, plate) ->
                key(icon) {
                    val shape = remember(icon) { SidebarIconShape(icon) }
                    val foregroundPath = remember(foreground) {
                        foreground?.let { bounds -> Path().apply {
                            addOval(androidx.compose.ui.geometry.Rect(bounds.left.toFloat(), bounds.top.toFloat(),
                                bounds.right.toFloat(), bounds.bottom.toFloat()))
                        } }
                    }
                    val flat = if (accent == 0) translucentTint(isDark, .30f) else Color(accent).copy(alpha = .75f)
                    val iconMaterial = if (accent == 0) material else material.copy(tint = Color(accent).copy(alpha = .52f))
                    Box(Modifier.absoluteOffset { IntOffset(button.left, button.top) }
                        .size(with(density) { button.width.toDp() }, with(density) { button.height.toDp() })
                        .drawWithContent {
                            if (foregroundPath == null) drawContent()
                            else clipPath(foregroundPath, ClipOp.Difference) { this@drawWithContent.drawContent() }
                        }
                    ) {
                        if (plate != null) {
                            Box(Modifier.absoluteOffset { IntOffset(plate.left - button.left, plate.top - button.top) }
                                .size(with(density) { (plate.right - plate.left).toDp() },
                                    with(density) { (plate.bottom - plate.top).toDp() })) {
                                ModuleGlasmioSurface(backdrop = sampled,
                                    shape = { RoundedCornerShape(percent = 34) },
                                    material = NavigationGlassMaterial.RegularSmall)
                            }
                        }
                        // A thin ring reads from its refracted edge alone. A solid glyph needs
                        // the control-lens body and its shadow, otherwise the shape disappears
                        // into the feed behind it and the icon looks unrendered.
                        // Every glyph here is a compact surface, so all take RegularSmall: the
                        // pane is measured to the union of the buttons with no optical room, and
                        // Medium's 24dp/0.6 shadow cannot fit, which read as a dark band on the
                        // edge of each icon.
                        val glyphMaterial = when (icon) {
                            SidebarIcon.Avatar, SidebarIcon.Music ->
                                NavigationGlassMaterial.RegularSmall
                            else -> NavigationGlassMaterial.RegularSmall
                        }
                        ModuleGlasmioSurface(backdrop = sampled, shape = { shape },
                            material = glyphMaterial,
                            navigationSurfaceColor = if (accent == 0) null else Color(accent).copy(alpha = .52f))
                        // Refraction alone cannot carry a solid glyph: over a bright feed the
                        // displaced pixels match the page, over a dark one the material body is
                        // darker than the scene. The spec asks for a stroked translucent glyph,
                        // so the same contour supplies the frost body and the rim highlight.
                        if (icon != SidebarIcon.Avatar && icon != SidebarIcon.Music) {
                            val glyphTint = if (accent == 0) Color.White else Color(accent)
                            Canvas(Modifier.matchParentSize()) {
                                val contour = shape.contourPath(size, density.density)
                                drawPath(contour, glyphTint.copy(alpha = .14f))
                                drawPath(contour, glyphTint.copy(alpha = .58f),
                                    style = androidx.compose.ui.graphics.drawscope.Stroke(
                                        width = 1.1.dp.toPx()))
                            }
                        }
                    }
                }
            }
        } else if (name == "channel-drawer") {
            ChannelDrawerContent(drawer.value.orEmpty(), sampled, isDark, lightweight, options)
        } else if (spec != null) MaterialTheme(colorScheme = colors.copy(
            secondaryContainer = colors.onSurface.copy(alpha = .075f))) {
            CompositionLocalProvider(LocalModuleDark provides isDark, LocalSettingsControlBackdrop provides sampled,
                LocalGlassOptions provides options, LocalLightweightGlass provides lightweight) {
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
                            ModuleGlassButton(open,
                                Modifier.size(drawerSize.dp)
                                    .semantics { contentDescription = "全部频道" },
                                compact = true, bodySize = drawerSize,
                                glassStyle = hostTopGlassStyle(colors, isDark), pressGrowthDp = 3f) {
                                ModuleIcon(10, colors.onSurface, Modifier.size(16.dp))
                            }
                        }
                        val topSegmentModifier = if (single) Modifier.width(channelWidth.dp) else Modifier.weight(1f)
                        val topSegmentHeight = if (single) TopChannelGeometry.SINGLE_DRAWER_DP else GlasmioDockGeometry.TOP_SURFACE_HEIGHT_DP
                        if (spec.onWindowSwipe == null) NavigationGlassPalette {
                            TopChannelSegments(spec.items, spec.selected, spec.onSelect, sampled, topSegmentHeight, topSegmentModifier)
                        } else ModuleSleepyDock(spec.items, spec.selected, spec.onSelect, backdrop = sampled,
                            modifier = if (single) Modifier.width(channelWidth.dp) else Modifier.weight(1f),
                            heightDp = if (single) TopChannelGeometry.SINGLE_DRAWER_DP else GlasmioDockGeometry.TOP_SURFACE_HEIGHT_DP,
                            edgeMargin = 0f, shadowRoom = 0f, opticalSideRoom = 0f, hostShadowScale = 0f,
                            maxItemExtentDp = 120f,
                            platterStyle = hostTopGlassStyle(colors, isDark),
                            foreground = spec.foreground.copy(iconsRaised = true),
                            demoGeometry = true, onWindowSwipe = spec.onWindowSwipe)
                    }
                } else if (spec.compact) {
                    val inline = spec.withInlineChannelDrawer()
                    Box(Modifier.fillMaxSize().padding(horizontal = DOCK_OPTICAL_OVERFLOW_DP.dp).graphicsLayer {
                        val scale = settings.value.number("top_scale", 85, 110) / 100f
                        scaleX = scale; scaleY = scale
                    }, contentAlignment = Alignment.Center) {
                        if (spec.onWindowSwipe == null) NavigationGlassPalette {
                            TopChannelSegments(inline.items, inline.selected, inline.onSelect, sampled,
                                GlasmioDockGeometry.TOP_SURFACE_HEIGHT_DP, Modifier.fillMaxWidth())
                        } else ModuleSleepyDock(inline.items, inline.selected, inline.onSelect,
                            backdrop = sampled, modifier = Modifier.fillMaxSize(),
                            heightDp = GlasmioDockGeometry.TOP_SURFACE_HEIGHT_DP, edgeMargin = 0f,
                            shadowRoom = 0f, opticalSideRoom = 0f, hostShadowScale = 0f,
                            maxItemExtentDp = 120f,
                            platterStyle = hostTopGlassStyle(colors, isDark),
                            foreground = spec.foreground.copy(iconsRaised = true),
                            demoGeometry = true,
                            onWindowSwipe = spec.onWindowSwipe)
                    }
                } else Box(Modifier.fillMaxSize().padding(DOCK_OPTICAL_OVERFLOW_DP.dp), contentAlignment = Alignment.Center) {
                    HostBottomDock(spec, settings.value, sampled, lightweight, isDark, Modifier.fillMaxWidth())
                }
            }
        } else if (name == "comment-sheet") {
            val hasBackdrop by remember(image) { derivedStateOf { image.value != null } }
            CommentSheetSurface(sampled, settings.value.options, commentDark, hasBackdrop && !lightweight)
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
                    val press = nativePress?.lift?.value ?: 0f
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
                    val press = nativePress?.lift?.value ?: 0f
                    val diameterDp = size.minDimension / density
                    val scale = glasmioPlatterPressScale(diameterDp, diameterDp, press)
                    scaleX = scale
                    scaleY = scale
                })
        }
    }
    }
}
