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
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.ui.draw.clip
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
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.ComposeView
import androidx.compose.ui.platform.ViewCompositionStrategy
import androidx.compose.ui.platform.createLifecycleAwareWindowRecomposer
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleOwner
import androidx.lifecycle.LifecycleRegistry
import androidx.lifecycle.setViewTreeLifecycleOwner
import androidx.savedstate.SavedStateRegistry
import androidx.savedstate.SavedStateRegistryController
import androidx.savedstate.SavedStateRegistryOwner
import androidx.savedstate.setViewTreeSavedStateRegistryOwner
import com.kyant.backdrop.backdrops.layerBackdrop
import com.kyant.backdrop.backdrops.rememberLayerBackdrop
import com.kyant.backdrop.drawPlainBackdrop
import com.lingion.sleepy.ui.component.liquidglass.*
import kotlin.math.roundToInt

/** One optical surface for the drawer; rows only add a quiet selection/press state. */
@Composable
private fun ChannelDrawerItem(item: ChannelAction, modifier: Modifier = Modifier) {
    val interaction = remember { MutableInteractionSource() }
    val pressed by interaction.collectIsPressedAsState()
    val foreground = MaterialTheme.colorScheme.onSurface
    val fill = foreground.copy(alpha = when {
        pressed -> .14f
        item.selected -> .08f
        else -> 0f
    })
    Box(modifier.height(ChannelDrawer.ITEM_HEIGHT_DP.dp)
        .selectable(selected = item.selected, interactionSource = interaction, indication = null,
            role = Role.Tab, onClick = item.click), contentAlignment = Alignment.Center) {
        Box(Modifier.fillMaxSize().padding(vertical = 6.dp)
            .background(fill, CircleShape)
            .border(.5.dp, foreground.copy(alpha = if (item.selected) .38f else .20f), CircleShape)
            .padding(horizontal = 6.dp),
            contentAlignment = Alignment.Center) {
            Text(item.label, color = foreground, fontSize = 13.sp,
                fontWeight = if (item.selected) FontWeight.SemiBold else FontWeight.Medium,
                maxLines = 1, overflow = TextOverflow.Ellipsis)
        }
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
    private val module = activity.createPackageContext("io.github.cold577.sleepydouyin", Context.CONTEXT_IGNORE_SECURITY)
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
    private val separate: Boolean = false) {
    val appearance = PaneAppearance()
    private val owner = PaneOwner()
    private val image = mutableStateOf<ImageBitmap?>(null)
    private val dock = mutableStateOf<PaneDockSpec?>(null)
    private val settings = mutableStateOf(ModuleSettings.Appearance())
    private val drawer = mutableStateOf<List<ChannelAction>?>(null)
    private val backgrounds = LinkedHashMap<View, Drawable>()
    private var visible = false
    private var closed = false
    private var resumed = true
    private var presentationVisible = true
    // Side-button glass stays behind the host's original icon. Only interactive
    // Docks need a window-level carrier for their expanding lens and shadow.
    private val renderHost = if (name == "top-menu" || name == "top-search" || name == "channel-drawer") container
        else activity.window.decorView as FrameLayout
    private var region = Rect(0, 0, container.width, container.height)
    private val bodyHeight = mutableStateOf(container.height / container.resources.displayMetrics.density)
    var lastBitmap: Bitmap? = null
        private set
    var contentRevision = 0
        private set
    var visibleResets = 0
        private set
    val view = ComposeView(PaneContext(activity)).apply {
        tag = "sleepy-independent-pane-$name"
        setViewTreeLifecycleOwner(owner)
        setViewTreeSavedStateRegistryOwner(owner)
        // Do not let WindowRecomposerPolicy search the foreign activity's content root.
        setParentCompositionContext(createLifecycleAwareWindowRecomposer(lifecycle = owner.lifecycle))
        setViewCompositionStrategy(ViewCompositionStrategy.DisposeOnDetachedFromWindow)
        isClickable = false
        isFocusable = false
        importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
        visibility = View.INVISIBLE
        setContent { PaneMaterial(image, appearance.dark, separate, dock, bodyHeight, settings, drawer) }
    }

    init {
        try {
            owner.resume()
            // The native bar wraps its children. Render in the window's fixed-size host so
            // optical overflow cannot enlarge its measurement or be cut by its ancestors.
            check(container.height > 0) { "Wait for the native bar to be measured" }
            val index = if (renderHost === container) insertIndex else renderHost.childCount
            renderHost.addView(view, index, FrameLayout.LayoutParams(container.width, container.height))
            syncPlacement()
            // Home host owns the pane lifetime, independently of a player's first frame.
            accept(Bitmap.createBitmap(2, 2, Bitmap.Config.ARGB_8888).apply { eraseColor(android.graphics.Color.BLACK) })
        } catch (failure: Throwable) {
            view.disposeComposition()
            (view.parent as? ViewGroup)?.removeView(view)
            owner.destroy()
            throw failure
        }
    }

    fun bounds(): Rect? = ScreenGeometry.bounds(view)?.takeIf {
        it.height() < if (name == "channel-drawer") container.rootView.height * 3 / 4 else container.rootView.height / 3 }

    fun bodyBounds(): Rect = RectF(region).let { rect ->
        ScreenGeometry.matrix(container).mapRect(rect)
        Rect().also { rect.roundOut(it) }
    }
    fun setPresentationVisible(value: Boolean) { presentationVisible = value; syncPlacement() }

    fun setAppearance(value: ModuleSettings.Appearance) { settings.value = value; syncPlacement() }
    fun setDrawer(items: List<ChannelAction>) {
        drawer.value = items
        view.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_YES
    }

    fun place(region: Rect) {
        this.region = Rect(region)
        syncPlacement()
    }

    /** Anchor geometry and optical recording bounds are deliberately separate. */
    fun syncPlacement() {
        if (closed) return
        val shown = presentationVisible && resumed && visible && container.isShown && container.getGlobalVisibleRect(Rect()) &&
            generateSequence<View>(container) { it.parent as? View }.all { it.alpha > 0f }
        view.visibility = if (shown) View.VISIBLE else View.INVISIBLE
        val rect = RectF(region)
        if (renderHost !== container) {
            ScreenGeometry.matrix(container).mapRect(rect)
            val origin = IntArray(2).also { renderHost.getLocationOnScreen(it) }
            rect.offset(-origin[0].toFloat(), -origin[1].toFloat())
        }
        val density = container.resources.displayMetrics.density
        // A thicker Dock grows upward from the same native safe bottom edge.
        // Its optical carrier never participates in the player's measurement.
        if (name == "bottom" && dock.value != null) {
            rect.top = rect.bottom - settings.value.number("bottom_height", 45, 76) * density
            rect.offset(0f, -settings.value.number("bottom_offset", -15, 45) * density)
        }
        bodyHeight.value = rect.height() / density
        val overflow = if (dock.value != null) (32f * density).roundToInt() else 0
        // Bottom already has horizontal safe margins; the channel Dock needs room at both ends.
        rect.inset(if (separate) -overflow.toFloat() else 0f, -overflow.toFloat())
        val placement = Rect().also { rect.roundOut(it) }
        val params = view.layoutParams as FrameLayout.LayoutParams
        if (params.width != placement.width() || params.height != placement.height() ||
            params.leftMargin != placement.left || params.topMargin != placement.top) {
            params.width = placement.width(); params.height = placement.height()
            params.leftMargin = placement.left; params.topMargin = placement.top
            view.layoutParams = params
        }
    }

    fun setDock(spec: PaneDockSpec?) {
        if (closed) return
        dock.value = spec
        view.importantForAccessibility = if (spec == null) View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
            else View.IMPORTANT_FOR_ACCESSIBILITY_YES
        if (!separate) {
            region = Rect(0, 0, container.width, container.height)
        }
        syncPlacement()
    }

    fun refreshNativeFills() {
        fun clear(node: View) {
            if (node.tag?.toString()?.startsWith("sleepy-independent-pane-") == true) return
            val bg = node.background
            if (node is ViewGroup && bg is ColorDrawable && bg.alpha != 0) {
                backgrounds[node] = bg
                node.background = null
            }
            if (node is ViewGroup) for (i in 0 until node.childCount) clear(node.getChildAt(i))
        }
        if (!closed) clear(container)
    }

    /** Staging belongs to the sampler. Only immutable changed copies are published to the GPU. */
    fun offer(bitmap: Bitmap): Boolean {
        if (closed) return false
        appearance.sample(bitmap)
        if (lastBitmap?.sameAs(bitmap) == true) return false
        accept(bitmap.copy(Bitmap.Config.ARGB_8888, false))
        return true
    }

    private fun accept(bitmap: Bitmap) {
        if (closed) { bitmap.recycle(); return }
        lastBitmap = bitmap
        contentRevision++
        image.value = bitmap.asImageBitmap()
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
        for ((node, drawable) in backgrounds) if (node.background == null) node.background = drawable
        backgrounds.clear()
        visible = false
        image.value = null
        lastBitmap = null // Published bitmaps are released by Compose/GC, never recycled while GPU may use them.
    }

    fun close() {
        if (closed) return
        reset()
        closed = true
        view.disposeComposition()
        (view.parent as? ViewGroup)?.removeView(view)
        owner.destroy()
    }
}

@Composable
private fun PaneMaterial(image: State<ImageBitmap?>, dark: State<Boolean>, separate: Boolean,
    dock: State<PaneDockSpec?>, bodyHeight: State<Float>, settings: State<ModuleSettings.Appearance>,
    drawer: State<List<ChannelAction>?>) {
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
    val colors = remember(isDark) {
        if (isDark) darkColorScheme(surfaceContainerHighest = Color(0xFF151515),
            onSurfaceVariant = Color(0xFFECECEC), secondaryContainer = Color(0xFF525252),
            onSecondaryContainer = Color.White, primary = Color.White)
        else lightColorScheme(onSurfaceVariant = Color(0xFF343434), secondaryContainer = Color(0xFFD8D8D8),
            onSecondaryContainer = Color.Black, primary = Color.Black)
    }
    val material = remember(isDark, options, separate) {
        (if (separate) hostTopGlassStyle(colors, isDark) else LiquidGlassStyle.pill(colors, isDark)).configured(options)
    }
    val platterShape = remember { DockPlatterShape() }
    Box(Modifier.fillMaxSize()) {
        Box(Modifier.fillMaxSize().graphicsLayer().notifyBackdropDraw(signal).layerBackdrop(backdrop))
        val spec = dock.value
        if (drawer.value != null) MaterialTheme(colorScheme = colors) {
            CompositionLocalProvider(LocalModuleDark provides isDark, LocalSettingsControlBackdrop provides sampled,
                LocalGlassOptions provides options) {
                Column(Modifier.fillMaxSize().drawPlainBackdrop(sampled, { RoundedCornerShape(24.dp) }, effects = {
                    liquidGlass(context, material)
                }).padding(ChannelDrawer.PADDING_DP.dp).verticalScroll(rememberScrollState())) {
                    drawer.value.orEmpty().chunked(2).forEach { row ->
                        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(4.dp)) {
                            row.forEach { item ->
                                ChannelDrawerItem(item, Modifier.weight(1f))
                            }
                            repeat(2 - row.size) { Spacer(Modifier.weight(1f)) }
                        }
                    }
                    if (drawer.value.orEmpty().isEmpty()) Text("没有可显示的频道，请在模块设置中取消隐藏。", color = colors.onSurface)
                }
            }
        } else if (spec != null) MaterialTheme(colorScheme = if (spec.compact)
            colors.copy(secondaryContainer = colors.onSurface.copy(alpha = .10f)) else colors) {
            CompositionLocalProvider(LocalModuleDark provides isDark, LocalSettingsControlBackdrop provides sampled,
                LocalGlassOptions provides options) {
                if (spec.compact) Box(Modifier.fillMaxSize().padding(horizontal = 32.dp), contentAlignment = Alignment.Center) {
                    val hasDrawer = spec.onDrawer != null
                    val items = if (hasDrawer) listOf(ModuleDockItem("全部频道", 10, showLabel = false, iconSize = 16f)) + spec.items else spec.items
                    ModuleSleepyDock(items, if (spec.selected < 0) -1 else spec.selected + if (hasDrawer) 1 else 0,
                        { index -> if (hasDrawer && index == 0) spec.onDrawer?.invoke() else spec.onSelect(index - if (hasDrawer) 1 else 0) }, backdrop = sampled,
                            modifier = Modifier.graphicsLayer {
                                val scale = settings.value.number("top_scale", 85, 110) / 100f
                                scaleX = scale; scaleY = scale
                            },
                            heightDp = bodyHeight.value.coerceAtLeast(24f), edgeMargin = 0f,
                            shadowRoom = 28f, opticalSideRoom = 32f, hostShadowScale = 0f,
                            platterStyle = hostTopGlassStyle(colors, isDark),
                            foreground = spec.foreground.copy(iconsRaised = true))
                } else BoxWithConstraints(Modifier.fillMaxSize()) {
                  val dockHeight = bodyHeight.value.coerceIn(45f, 76f)
                  val grouped = settings.value.option("bottom_style") == "grouped" &&
                      spec.detachedIndex in spec.items.indices && spec.items.size > 1
                  val mainIndices = spec.items.indices.filter { !grouped || it != spec.detachedIndex }
                  Row(Modifier.fillMaxSize().padding(horizontal = 12.dp),
                    verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    Box(Modifier.weight(1f), contentAlignment = Alignment.Center) {
                        val items = mainIndices.map { spec.items[it] }
                        ModuleSleepyDock(items, mainIndices.indexOf(spec.selected), { index -> spec.onSelect(mainIndices[index]) }, backdrop = sampled,
                            heightDp = dockHeight, shadowRoom = 28f, opticalSideRoom = 32f, hostShadowScale = 0f,
                            edgeMargin = 0f, foreground = spec.foreground)
                    }
                    if (grouped) {
                        // Group real native tabs; no synthetic favorite destination.
                        Box(Modifier.width(dockHeight.dp), contentAlignment = Alignment.Center) {
                            ModuleSleepyDock(listOf(spec.items[spec.detachedIndex]), if (spec.selected == spec.detachedIndex) 0 else -1,
                                { spec.onSelect(spec.detachedIndex) }, backdrop = sampled, heightDp = dockHeight,
                                shadowRoom = 28f, opticalSideRoom = 32f, hostShadowScale = 0f, edgeMargin = 0f, foreground = spec.foreground)
                        }
                    }
                    spec.shortcut?.let { shortcut ->
                        ModuleGlassButton(shortcut.click, Modifier.size(dockHeight.dp).semantics { contentDescription = shortcut.label },
                            compact = true, bodySize = dockHeight) {
                            ModuleIcon(shortcut.icon, colors.onSurface, Modifier.size(22.dp))
                        }
                    }
                    spec.onPublish?.let { action ->
                        ModuleGlassButton(action, Modifier.size(dockHeight.dp).semantics { contentDescription = spec.publishLabel }, compact = true,
                            bodySize = dockHeight, selected = spec.publishSelected) {
                            val artwork = settings.value.dockArtwork
                            if (artwork != null) Image(artwork.asImageBitmap(), null,
                                Modifier.size((dockHeight - 20f).dp).clip(CircleShape), contentScale = ContentScale.Crop)
                            else ModuleIcon(if (spec.publishLabel == "个人主页") 6 else 7, colors.onSurface, Modifier.size(24.dp))
                        }
                    }
                  }
                }
            }
        } else if (!separate) {
            Box(Modifier.fillMaxSize().padding(horizontal = 7.dp, vertical = 2.dp)
                .drawPlainBackdrop(sampled, { platterShape }, effects = {
                    val profile = platterShape.opticalProfile(size, layoutDirection, this)
                    liquidGlass(context, material, outline = profile?.path, cachedOutlineProfile = profile)
                }))
        } else {
            Box(Modifier.fillMaxSize()
                .drawPlainBackdrop(sampled, { RoundedCornerShape(50) }, effects = { liquidGlass(context, material) }))
        }
    }
}
