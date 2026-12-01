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
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.foundation.selection.selectable
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.layout.ContentScale
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.*
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.Alignment
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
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
import androidx.compose.ui.platform.createLifecycleAwareWindowRecomposer
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntRect
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import io.github.neoruaa.glasmio.glass.render.drawPlainBackdrop
import io.github.neoruaa.glasmio.glass.render.effects.blur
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

/** Sleepy's native sheet contour: 36dp top corners and 20dp bottom corners. */
private val CommentSheetShape = RoundedCornerShape(topStart = 36.dp, topEnd = 36.dp,
    bottomEnd = 20.dp, bottomStart = 20.dp)

/** The extra room around the glass is for rendering, not for starting gestures. */
private class DockTouchCarrier(context: Context) : FrameLayout(context) {
    val hitBounds = RectF()

    override fun dispatchTouchEvent(event: MotionEvent): Boolean {
        if (event.actionMasked == MotionEvent.ACTION_DOWN && !hitBounds.contains(event.x, event.y)) return false
        return super.dispatchTouchEvent(event)
    }
}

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
    initialLightweight: Boolean = false) {
    private val owner = PaneOwner()
    private val image = mutableStateOf<ImageBitmap?>(null)
    private val lightweight = mutableStateOf(initialLightweight)
    private val dock = mutableStateOf<PaneDockSpec?>(null)
    private val settings = mutableStateOf(ModuleSettings.Appearance())
    val usesFrostedCommentBackdrop: Boolean
        get() = name == "comment-sheet" && settings.value.option("comment_finish") == "frosted"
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
    private val bodyHeight = mutableStateOf(container.height / container.resources.displayMetrics.density)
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
        setContent { PaneMaterial(image, appearance.dark, separate, dock, bodyHeight, settings, drawer, sidebarButtons, name, nativePress, lightweight.value, commentDark.value) }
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
            renderHost.addView(positionedView, index, FrameLayout.LayoutParams(container.width, container.height))
            syncPlacement()
            // Home host owns the pane lifetime, independently of a player's first frame.
            accept(Bitmap.createBitmap(2, 2, Bitmap.Config.ARGB_8888).apply { eraseColor(appearance.baseColor) })
        } catch (failure: Throwable) {
            view.disposeComposition()
            (positionedView.parent as? ViewGroup)?.removeView(positionedView)
            owner.destroy()
            throw failure
        }
    }

    fun bounds(): Rect? = ScreenGeometry.bounds(view)?.takeIf { bounds ->
        val maximumHeight = when (name) {
            "channel-drawer", FEED_SIDEBAR_PANE, "comment-sheet" -> container.rootView.height * 3 / 4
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
        rect.top = rect.bottom - settings.value.number("bottom_height", 45, 76) * density
        rect.offset(0f, -settings.value.number("bottom_offset", -15, 45) * density)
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
        bodyHeight.value = rect.height() / density
        val overflow = ((if (dock.value != null) 40f else if (nativePress != null) 10f else 0f) * density).roundToInt()
        // Bottom already has horizontal safe margins; the channel Dock needs room at both ends.
        rect.inset(if (separate) -overflow.toFloat() else 0f, -overflow.toFloat())
        val placement = placementPixels.also { rect.roundOut(it) }
        val inputInset = if (name == "top-channels") overflow.toFloat() else 8f * density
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
        val bodyFraction = bodyHeight.value * container.resources.displayMetrics.density / view.height.coerceAtLeast(1)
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
    dock: State<PaneDockSpec?>, bodyHeight: State<Float>, settings: State<ModuleSettings.Appearance>,
    drawer: State<List<ChannelAction>?>, sidebarButtons: State<List<SidebarIconBounds>>, name: String,
    nativePress: GlassPressMotion?, lightweight: Boolean, commentDark: Boolean) {
    val context = androidx.compose.ui.platform.LocalContext.current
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
    val isDark = when (settings.value.option("material_mode")) { "dark" -> true; "light" -> false; else -> dark.value }
    // Appearance mode fixes the glass material. Foreground contrast follows the actual local band in every mode.
    val textDark = dark.value
    val colors = remember(isDark, textDark) {
        if (isDark) darkColorScheme(surfaceContainerHighest = Color(0xFF151515),
            onSurfaceVariant = Color(0xFFECECEC), secondaryContainer = Color(0xFF525252),
            onSecondaryContainer = Color.White, primary = Color.White)
        else lightColorScheme(onSurfaceVariant = Color(0xFF343434), secondaryContainer = Color(0xFFD8D8D8),
            onSecondaryContainer = Color.Black, primary = Color.Black)
    }.let { scheme ->
        val ink = if (textDark) Color(0xFFF5F5F5) else Color(0xFF171717)
        scheme.copy(onSurface = ink, onSurfaceVariant = ink, primary = ink, onSecondaryContainer = ink)
    }
    val material = remember(isDark, options, separate, name) {
        (when {
            name == FEED_SIDEBAR_PANE -> hostGlassStyle(colors, isDark).copy(dispersion = 1.4)
            separate -> hostTopGlassStyle(colors, isDark)
            else -> hostBottomGlassStyle(colors, isDark)
        }).configured(options)
    }
    val platterShape = remember { DockPlatterShape() }
    val flatTint = translucentTint(isDark, .28f)
    Box(Modifier.fillMaxSize()) {
        if (!lightweight) Box(Modifier.fillMaxSize().graphicsLayer().notifyBackdropDraw(signal).layerBackdrop(backdrop))
        val spec = dock.value
        if (name == FEED_SIDEBAR_PANE) {
            val density = androidx.compose.ui.platform.LocalDensity.current
            sidebarButtons.value.forEach { (icon, button, accent, foreground) ->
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
                        .moduleGlass(lightweight || image.value == null, flat, sampled, { shape }, effects = {
                            val profile = shape.opticalProfile(size, this.density)
                            renderModuleGlass(context, iconMaterial, options, outline = profile.path, cachedOutlineProfile = profile)
                        }))
                }
            }
        } else if (drawer.value != null) MaterialTheme(colorScheme = colors.copy(
            secondaryContainer = colors.onSurface.copy(alpha = .075f))) {
            CompositionLocalProvider(LocalModuleDark provides isDark, LocalSettingsControlBackdrop provides sampled,
                LocalGlassOptions provides options, LocalLightweightGlass provides lightweight) {
                val panel = rememberLayerBackdrop()
                val panelSignal = remember { BackdropContentSignal() }
                val sampledPanel = remember(panel) { panel.withContentSignal(panelSignal) }
                Box(Modifier.fillMaxSize()) {
                // One enclosing glass panel; rows only own their top-bar selection
                // lens. Record the material sibling without labels or controls.
                Box(Modifier.matchParentSize().then(if (lightweight) Modifier else Modifier.graphicsLayer()
                    .notifyBackdropDraw(panelSignal).layerBackdrop(panel))
                    .moduleGlass(lightweight, flatTint, sampled, { RoundedCornerShape(24.dp) }, effects = {
                        renderModuleGlass(context, material, options)
                    }))
                Column(Modifier.fillMaxSize().padding(ChannelDrawer.PADDING_DP.dp)
                    .verticalScroll(rememberScrollState()).selectableGroup()) {
                    drawer.value.orEmpty().chunked(2).forEach { row ->
                        val items = row.map { ModuleDockItem(it.label, -1, labelSize = 13f) }
                        ModuleSleepyDock(items, row.indexOfFirst { it.selected }, { index -> row[index].click() },
                            modifier = Modifier.fillMaxWidth(), backdrop = sampledPanel,
                            heightDp = 40f, shadowRoom = 4f, edgeMargin = 0f,
                            opticalSideRoom = 8f, hostShadowScale = 0f, fitLensToItem = row.size > 1,
                            foreground = DockForeground(labelsRaised = true), allowVerticalScroll = true,
                            platterStyle = hostTopGlassStyle(colors, isDark), drawPlatter = false)
                    }
                    if (drawer.value.orEmpty().isEmpty()) Text("没有可显示的频道，请在模块设置中取消隐藏。", color = colors.onSurface)
                }
                }
            }
        } else if (spec != null) MaterialTheme(colorScheme = colors.copy(
            secondaryContainer = colors.onSurface.copy(alpha = .075f))) {
            CompositionLocalProvider(LocalModuleDark provides isDark, LocalSettingsControlBackdrop provides sampled,
                LocalGlassOptions provides options, LocalLightweightGlass provides lightweight) {
                if (spec.compact && settings.value.topMode != "collapsed") {
                    Row(Modifier.fillMaxSize().padding(horizontal = 40.dp).graphicsLayer {
                        val scale = settings.value.number("top_scale", 85, 110) / 100f
                        scaleX = scale; scaleY = scale
                    }, verticalAlignment = Alignment.CenterVertically) {
                        spec.onDrawer?.let { open ->
                            ModuleGlassButton(open, Modifier.size(48.dp).semantics { contentDescription = "全部频道" },
                                compact = true, bodySize = bodyHeight.value.coerceAtMost(40f),
                                glassStyle = hostTopGlassStyle(colors, isDark), bodyOffsetX = 4f, pressGrowthDp = 3f) {
                                ModuleIcon(10, colors.onSurface, Modifier.size(18.dp))
                            }
                        }
                        ModuleSleepyDock(spec.items, spec.selected, spec.onSelect, backdrop = sampled,
                            modifier = Modifier.weight(1f), heightDp = bodyHeight.value.coerceAtLeast(24f),
                            edgeMargin = 0f, shadowRoom = 28f, opticalSideRoom = 32f, hostShadowScale = 0f,
                            platterStyle = hostTopGlassStyle(colors, isDark),
                            foreground = spec.foreground.copy(iconsRaised = true))
                    }
                } else if (spec.compact) {
                    val openDrawer = spec.onDrawer
                    val offset = if (openDrawer != null) 1 else 0
                    val items = if (offset == 0) spec.items else listOf(
                        ModuleDockItem("频道", 10, showLabel = false, iconSize = 18f)
                    ) + spec.items
                    val selected = if (spec.selected >= 0) spec.selected + offset else -1
                    Box(Modifier.fillMaxSize().padding(horizontal = 20.dp).graphicsLayer {
                        val scale = settings.value.number("top_scale", 85, 110) / 100f
                        scaleX = scale; scaleY = scale
                    }, contentAlignment = Alignment.Center) {
                        // One connected Dock: the drawer key is the first cell, not a
                        // second floating control. The same drag/swipe gesture moves
                        // across the drawer and channel cells.
                        ModuleSleepyDock(items, selected, { index ->
                            if (offset == 1 && index == 0) openDrawer?.invoke()
                            else spec.onSelect(index - offset)
                        }, backdrop = sampled, modifier = Modifier.fillMaxSize(),
                            heightDp = bodyHeight.value.coerceAtLeast(24f), edgeMargin = 0f,
                            shadowRoom = 28f, opticalSideRoom = 32f, hostShadowScale = 0f,
                            platterStyle = hostTopGlassStyle(colors, isDark),
                            foreground = spec.foreground.copy(iconsRaised = true),
                            onWindowSwipe = spec.onWindowSwipe)
                    }
                } else BoxWithConstraints(Modifier.fillMaxSize()) {
                  val dockHeight = bodyHeight.value.coerceIn(45f, 76f)
                  val grouped = settings.value.option("bottom_style") == "grouped" &&
                      spec.detachedIndex in spec.items.indices && spec.items.size > 1
                  val mainIndices = spec.items.indices.filter { !grouped || it != spec.detachedIndex }
                  Row(Modifier.fillMaxSize().padding(horizontal = 8.dp),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(10.dp, Alignment.CenterHorizontally)) {
                    Box(Modifier.weight(1f, fill = false), contentAlignment = Alignment.Center) {
                        val items = mainIndices.map { spec.items[it] }
                        ModuleSleepyDock(items, mainIndices.indexOf(spec.selected), { index -> spec.onSelect(mainIndices[index]) }, backdrop = sampled,
                            heightDp = dockHeight, shadowRoom = 28f, opticalSideRoom = 32f, hostShadowScale = 0f,
                            maxItemExtentDp = 58f, fitLensToItem = true, platterStyle = hostBottomGlassStyle(colors, isDark),
                            edgeMargin = 0f, foreground = spec.foreground)
                    }
                    val accessories = buildList {
                        spec.shortcut?.let { shortcut -> add(HostDockAccessory(
                            ModuleDockItem(shortcut.label, shortcut.icon, showLabel = false, iconSize = 20f), shortcut.click,
                            enabled = shortcut.enabled)) }
                        if (grouped) add(HostDockAccessory(spec.items[spec.detachedIndex],
                            { spec.onSelect(spec.detachedIndex) }, selected = spec.selected == spec.detachedIndex, navigation = true))
                        spec.onPublish?.let { action -> add(HostDockAccessory(
                            ModuleDockItem(spec.publishLabel, if (spec.publishLabel == "个人主页") 6 else 7,
                                showLabel = false, iconSize = 21f), action, selected = spec.publishSelected,
                            navigation = spec.publishLabel == "个人主页", artwork = settings.value.dockArtwork)) }
                    }
                    // Connected glass, with a full circular cell for the custom image.
                    HostDockActionGroup(accessories, dockHeight, sampled)
                  }
                }
            }
        } else if (name == "comment-sheet") {
            val finish = settings.value.option("comment_finish")
            val opacity = settings.value.number("comment_opacity", 0, 100) / 100f
            val tint = translucentTint(commentDark, if (finish == "opaque") 1f else opacity)
            val card = Modifier.fillMaxSize().padding(start = 8.dp, end = 8.dp)
            val surface = when (finish) {
                "opaque" -> card.background(tint, CommentSheetShape)
                "translucent", "frosted" -> if (lightweight) card.background(tint, CommentSheetShape) else card.clip(CommentSheetShape)
                    .drawPlainBackdrop(sampled, { CommentSheetShape }, effects = {
                        if (finish == "frosted") blur(settings.value.number("comment_blur", 0, 30).dp.toPx())
                    }, onDrawSurface = { drawRect(tint) })
                else -> card.moduleGlass(lightweight, flatTint, sampled, { CommentSheetShape }, effects = {
                    renderModuleGlass(context, material, options)
                })
            }
            Box(surface)
        } else if (!separate) {
            Box(Modifier.fillMaxSize().padding(horizontal = 7.dp, vertical = 2.dp)
                .moduleGlass(lightweight, flatTint, sampled, { platterShape }, effects = {
                    val profile = platterShape.opticalProfile(size, layoutDirection, this)
                    renderModuleGlass(context, material, options, outline = profile?.path, cachedOutlineProfile = profile)
                }))
        } else {
            Box(Modifier.fillMaxSize().then(if (nativePress != null) Modifier.padding(10.dp) else Modifier)
                .moduleGlass(lightweight, flatTint, sampled, { RoundedCornerShape(50) }, effects = {
                    renderModuleGlass(context, material.copy(rim = material.rim + (nativePress?.lift?.value ?: 0f) * .06), options)
                }, layerBlock = {
                    val lift = nativePress?.lift?.value ?: 0f
                    scaleX = 1f + lift * 3.dp.toPx() / size.minDimension.coerceAtLeast(1f)
                    scaleY = scaleX
                }))
        }
    }
}
