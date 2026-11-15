package io.github.cold577.sleepydouyin

import android.app.Activity
import android.content.Context
import android.content.ContextWrapper
import android.content.res.AssetManager
import android.content.res.Resources
import android.graphics.Bitmap
import android.graphics.Rect
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.*
import androidx.compose.material3.MaterialTheme
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.Alignment
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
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
    private val backgrounds = LinkedHashMap<View, Drawable>()
    private var visible = false
    private var closed = false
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
        setContent { PaneMaterial(image, appearance.dark, separate, dock) }
    }

    init {
        try {
            owner.resume()
            // The native bar wraps its children. MATCH_PARENT height would make it grow to the
            // entire screen during its first measure; preserve the measured native bar height.
            check(container.height > 0) { "Wait for the native bar to be measured" }
            container.addView(view, insertIndex, FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, container.height))
            // Home host owns the pane lifetime, independently of a player's first frame.
            accept(Bitmap.createBitmap(2, 2, Bitmap.Config.ARGB_8888).apply { eraseColor(android.graphics.Color.BLACK) })
        } catch (failure: Throwable) {
            view.disposeComposition()
            (view.parent as? ViewGroup)?.removeView(view)
            owner.destroy()
            throw failure
        }
    }

    fun bounds(): Rect? = ScreenGeometry.bounds(view)?.takeIf { it.height() < container.rootView.height / 4 }

    fun place(region: Rect) {
        val params = view.layoutParams as FrameLayout.LayoutParams
        if (params.width != region.width() || params.height != region.height() ||
            params.leftMargin != region.left || params.topMargin != region.top) {
            params.width = region.width(); params.height = region.height()
            params.leftMargin = region.left; params.topMargin = region.top
            view.layoutParams = params
        }
    }

    fun setDock(spec: PaneDockSpec?) {
        if (closed) return
        dock.value = spec
        view.importantForAccessibility = if (spec == null) View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
            else View.IMPORTANT_FOR_ACCESSIBILITY_YES
        if (!separate) {
            // Stay inside the native bar: the related-search sibling covers
            // upward overflow. Do not alter the native video layout inset.
            val height = container.height
            place(Rect(0, container.height - height, container.width, container.height))
        }
        // The transparent native controls are retained for state, below the consumer.
        if (spec != null && container.indexOfChild(view) != container.childCount - 1) view.bringToFront()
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
            view.visibility = View.VISIBLE
        }
    }

    fun suspendPane() {
        if (closed) return
        owner.pause()
    }
    fun resumePane() { if (!closed) owner.resume() }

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
private fun PaneMaterial(image: State<ImageBitmap?>, dark: State<Boolean>, separate: Boolean, dock: State<PaneDockSpec?>) {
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
    val isDark = dark.value
    val colors = remember(isDark) {
        if (isDark) darkColorScheme(surfaceContainerHighest = Color(0xFF151515),
            onSurfaceVariant = Color(0xFFECECEC), secondaryContainer = Color(0xFF525252),
            onSecondaryContainer = Color.White, primary = Color.White)
        else lightColorScheme(onSurfaceVariant = Color(0xFF343434), secondaryContainer = Color(0xFFD8D8D8),
            onSecondaryContainer = Color.Black, primary = Color.Black)
    }
    val material = remember(isDark) {
        if (separate) LiquidGlassStyle.regular(colors, isDark) else LiquidGlassStyle.pill(colors, isDark)
    }
    val platterShape = remember { DockPlatterShape() }
    Box(Modifier.fillMaxSize()) {
        Box(Modifier.fillMaxSize().graphicsLayer().notifyBackdropDraw(signal).layerBackdrop(backdrop))
        val spec = dock.value
        if (spec != null) MaterialTheme(colorScheme = colors) {
            CompositionLocalProvider(LocalModuleDark provides isDark, LocalSettingsControlBackdrop provides sampled) {
                if (spec.compact) BoxWithConstraints(Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
                    ModuleSleepyDock(spec.items, spec.selected, spec.onSelect, backdrop = sampled,
                        heightDp = maxHeight.value.coerceAtLeast(24f), edgeMargin = 0f, shadowRoom = 0f,
                        foreground = spec.foreground)
                } else BoxWithConstraints(Modifier.fillMaxSize()) {
                  val dockHeight = (maxHeight.value - 4f).coerceIn(40f, 56f)
                  Row(Modifier.fillMaxSize().padding(horizontal = 12.dp),
                    verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    Box(Modifier.weight(1f), contentAlignment = Alignment.Center) {
                        ModuleSleepyDock(spec.items, spec.selected, spec.onSelect, backdrop = sampled,
                            heightDp = dockHeight, shadowRoom = 2f,
                            edgeMargin = 0f, foreground = spec.foreground)
                    }
                    spec.onPublish?.let { action ->
                        ModuleGlassButton(action, Modifier.size(48.dp).semantics { contentDescription = "发布" }, compact = true) {
                            ModuleIcon(7, colors.onSurface, Modifier.size(20.dp))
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
