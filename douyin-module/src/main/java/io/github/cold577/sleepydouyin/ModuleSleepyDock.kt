package io.github.cold577.sleepydouyin

// Adapted from Sleepy PR427 e6b69c2592824f9ebba016a15635449141d5b078.
// Latest PR3a759662 keeps this production Dock unchanged. GPL-3.0.
// Module bridge replaces application-specific icon drivers and theme only.

import android.os.Build
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.focusable
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.requiredWidth
import androidx.compose.foundation.layout.absoluteOffset
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.wrapContentWidth
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Icon
import androidx.compose.material3.ColorScheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.SideEffect
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.MotionDurationScale
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.RoundRect
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.ClipOp
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Outline
import androidx.compose.ui.graphics.Shape
import androidx.compose.ui.graphics.Shadow
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.asComposeRenderEffect
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.graphics.drawscope.drawIntoCanvas
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.nativeCanvas
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.graphics.lerp
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.input.key.Key
import androidx.compose.ui.input.key.KeyEventType
import androidx.compose.ui.input.key.key
import androidx.compose.ui.input.key.onKeyEvent
import androidx.compose.ui.input.key.type
import androidx.compose.ui.input.pointer.PointerEventType
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.util.VelocityTracker
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.SemanticsPropertyKey
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.semantics.onClick
import androidx.compose.ui.semantics.role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.layout.layout
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.TextUnit
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import io.github.neoruaa.glasmio.core.LocalGlassColors
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberCombinedBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.render.drawPlainBackdrop
import io.github.neoruaa.glasmio.glass.render.ProvideGlassMaterialContext
import io.github.neoruaa.glasmio.glass.render.rememberGlassMaterialContext
import io.github.neoruaa.glasmio.glass.render.sampleBackdropLuminance
import io.github.neoruaa.glasmio.glass.NativeControlLensStyle
import io.github.neoruaa.glasmio.glass.NavigationGlassMaterial
import io.github.neoruaa.glasmio.glass.nativeControlLens
import io.github.neoruaa.glasmio.glass.BottomControlContactMember
import io.github.neoruaa.glasmio.glass.GlassPressHighlight
import io.github.neoruaa.glasmio.glass.rememberBottomControlContactMember
import io.github.neoruaa.glasmio.glass.render.isRuntimeShaderSupported
import com.kyant.shapes.Capsule
import com.lingion.sleepy.ui.component.liquidglass.*
import kotlin.coroutines.coroutineContext
import kotlin.math.abs
import kotlin.math.max
import kotlin.math.roundToInt
import kotlin.math.sign

/**
 * The Dock material is blur-dominated, so the effect texture can run below display
 * resolution without visible loss. This cuts fragment work during the 120Hz lens
 * gesture, where a full-resolution RenderEffect competed with the moving platter.
 */
private const val DOCK_EFFECT_SAMPLING_SCALE = 0.72f

/** Actual painted capsule bounds; the lens carrier itself spans the complete Dock. */
internal val DockLensBoundsInRootPx = SemanticsPropertyKey<Rect>("DockLensBoundsInRootPx")
internal val DockMaterialDark = SemanticsPropertyKey<Boolean>("DockMaterialDark")
internal val DockBackdropLuma = SemanticsPropertyKey<Float>("DockBackdropLuma")
internal val DockOrdinaryTint = SemanticsPropertyKey<Color>("DockOrdinaryTint")
/** Experimental until retained-source notifications and native optical calibration are complete. */
internal val LocalDockBackdropAppearanceEnabled = androidx.compose.runtime.compositionLocalOf { false }
internal val LocalDockLumaObserver = androidx.compose.runtime.compositionLocalOf<((BackdropLumaSample) -> Unit)?> { null }

/** Measured values from Glasmio Demo's GlassBottomBar. */
internal object GlasmioDockGeometry {
    const val TOP_SURFACE_HEIGHT_DP = 40f
    const val SELECTED_HEIGHT_DP = 50f
    const val ICON_SIZE_DP = 28f
    const val VISIBLE_ICON_SIZE_DP = 22f
    const val ITEM_MIN_WIDTH_DP = 75f
    const val CONTENT_PADDING_DP = 4f
    const val ICON_CLEARANCE_DP = 4f
    const val TAB_LENS_EXPANSION_DP = 16f

    val protectedIconRadiusDp: Float
        get() = ICON_SIZE_DP / 2f + ICON_CLEARANCE_DP
}

/** Explicit fixture interventions; null preserves the product material and draw order. */
internal data class DockBaseMaterialProbe(
    val drawBorder: Boolean = true,
    val hairline: Double? = null,
    /** RGB-only intervention; the material factory retains its exact alpha. */
    val tintRgb: Color? = null,
    val refractionProfilePower: Double? = null,
    /** Body/bright-rim response and raw-edge removal are explicit interventions. */
    val toneResponse: DockToneResponse? = null,
    /** Disables the independent border and both raw-backdrop hairline strengths. */
    val disableRawEdges: Boolean = false,
    /** Independent blur/tone controls for explicit fixture jobs; null keeps the factory. */
    val haze: Double? = null,
    val hazeBlur: Double? = null,
    val contrast: Double? = null,
    val saturation: Double? = null,
    val brightness: Double? = null,
    /** Independent legacy white-rim profile; null keeps the actual base material. */
    val baseRimCubicShoulderBlend: Double? = null,
)
internal val LocalDockBaseMaterialProbe = androidx.compose.runtime.compositionLocalOf<DockBaseMaterialProbe?> { null }

/**
 * Mirrors Glasmio's expanded navigation geometry. The selected lens takes an
 * equal slot, grows to at least 75dp, and is capped so its width cannot cover
 * neighboring icon clearance. It is therefore responsive to the actual platter
 * width instead of a device-specific constant.
 */
internal fun tabViewDockLayout(fullWidth: Float, count: Int): FlClashDockPhysics.DockLayout {
    val padding = GlasmioDockGeometry.CONTENT_PADDING_DP
    val contentWidth = (fullWidth - padding * 2f).coerceAtLeast(1f)
    if (count <= 1) return FlClashDockPhysics.DockLayout(contentWidth, contentWidth, 0f)
    val maximumWidth = (
        2f * (contentWidth - (count - 1) * GlasmioDockGeometry.protectedIconRadiusDp) /
            (count + 1)
        ).coerceIn(1f, contentWidth)
    val lens = (contentWidth / count)
        .coerceAtLeast(GlasmioDockGeometry.ITEM_MIN_WIDTH_DP)
        .coerceAtMost(maximumWidth)
        .coerceAtLeast(1f)
    val pitch = ((contentWidth - lens) / (count - 1)).coerceAtLeast(0f)
    return FlClashDockPhysics.DockLayout(
        pitch = pitch,
        lens = lens,
        inset = ((lens - pitch) / 2f).coerceAtLeast(0f),
    )
}

private class DockInputState(var selected: Int)

/**
 * 悬浮导航栏。镜片起落与拖动形变按 iOS 26.5 原生控件的记录校准，
 * 选中色复用 Material 模式。光学着色器及低版本回退仍是近似绘制。
 */
@Composable
internal fun ModuleSleepyDock(
    items: List<ModuleDockItem>,
    selectedIndex: Int,
    onSelect: (Int) -> Unit,
    modifier: Modifier = Modifier,
    backdrop: Backdrop? = null,
    heightDp: Float = FlClashDockPhysics.BAR_HEIGHT,
    edgeMargin: Float = FlClashDockPhysics.EDGE_MARGIN,
    shadowRoom: Float = 12f,
    opticalSideRoom: Float = 0f,
    hostShadowScale: Float = 1f,
    foreground: DockForeground = DockForeground(),
    allowVerticalScroll: Boolean = false,
    platterStyle: LiquidGlassStyle? = null,
    maxItemExtentDp: Float = FlClashDockPhysics.MAX_ITEM_EXTENT,
    fitLensToItem: Boolean = false,
    drawPlatter: Boolean = true,
    joinBottomContact: Boolean = false,
    demoGeometry: Boolean = false,
    onWindowSwipe: ((Int) -> Unit)? = null,
) {
    if (items.isEmpty()) return

    val view = LocalView.current
    val context = LocalContext.current
    val options = LocalGlassOptions.current
    val currentHaptics by rememberUpdatedState(LayoutOptions.value(options, "dock_haptics") == "true")
    val density = LocalDensity.current
    val layoutDirection = LocalLayoutDirection.current
    val colorScheme = MaterialTheme.colorScheme
    val materialContext = rememberGlassMaterialContext()
    val glassColors = materialContext.colors
    val materialLuminance = materialContext.luminanceState
    val baseMaterialProbe = LocalDockBaseMaterialProbe.current
    val selectionColors = colorScheme.selectionColors()
    val platterShape = remember(demoGeometry) {
        if (demoGeometry) Capsule() else DockPlatterShape()
    }
    // 主题实时订阅: LocalDarkTheme 用 compositionLocalOf 提供(见 Theme.kt),
    // 组合期直读即注册依赖; derivedStateOf 把 dark 收敛成单一快照状态,
    // 供着色器 uniform / 底盘色 / 阴影强度等价消费,
    // 会话内切深浅色时立即刷新, 不再定格在初始化值直到重启。
    val isAppDark = LocalModuleDark.current
    val dark by remember(isAppDark, colorScheme) {
        derivedStateOf { isAppDark || colorScheme.surface.luminance() < 0.5f }
    }
    // Native 26.5 retains different appearances for the same gray on the rise
    // and return paths. These midpoint thresholds and five source taps are an
    // explicit engineering candidate; they are not measured UIKit constants.
    val lightweight = LocalLightweightGlass.current
    val backdropAppearanceEnabled = !lightweight && LocalDockBackdropAppearanceEnabled.current
    val appearance = remember(backdrop, dark, colorScheme, backdropAppearanceEnabled) {
        BackdropAppearanceHysteresis(dark, 223.5f / 255f, 153.5f / 255f)
    }
    var sampledLuma by remember(backdrop, dark, colorScheme, backdropAppearanceEnabled) { mutableStateOf<Float?>(null) }
    var materialDark by remember(backdrop, dark, colorScheme, backdropAppearanceEnabled) { mutableStateOf(dark) }
    val coatingMaterial = remember(platterStyle, colorScheme, materialDark, options, baseMaterialProbe) {
        val material = (platterStyle ?: LiquidGlassStyle.pill(colorScheme, materialDark)).configured(options)
        baseMaterialProbe?.let { probe ->
            material.copy(
                hairline = if (probe.disableRawEdges) 0.0 else probe.hairline ?: material.hairline,
                hairlineSide = if (probe.disableRawEdges) 0.0 else material.hairlineSide,
                tint = probe.tintRgb?.copy(alpha = material.tint.alpha) ?: material.tint,
                refractionProfilePower = probe.refractionProfilePower ?: material.refractionProfilePower,
                dockToneResponse = probe.toneResponse,
                dockBaseRimCubicShoulderBlend = probe.baseRimCubicShoulderBlend ?: material.dockBaseRimCubicShoulderBlend,
                haze = probe.haze ?: material.haze,
                hazeBlur = probe.hazeBlur ?: material.hazeBlur,
                contrast = probe.contrast ?: material.contrast,
                saturation = probe.saturation ?: material.saturation,
                brightness = probe.brightness ?: material.brightness,
            )
        } ?: material
    }
    val ordinaryTint = if (demoGeometry) glassColors.content
        else if (sampledLuma == null) selectionColors.unselectedContent
        else if (materialDark) Color.White else Color.Black
    val requestedSelectionTint = glassColors.accent
    val selectedContentTint = when {
        // The native selected lens is always a darkened refractive layer. Its
        // glyphs must therefore derive contrast from that lens, not from the raw
        // video band behind the surrounding Dock.
        demoGeometry -> readableHostAccent(requestedSelectionTint, darkBackground = true)
        platterStyle != null -> readableHostAccent(
            requestedSelectionTint,
            darkBackground = ordinaryTint.luminance() > .5f,
        )
        else -> requestedSelectionTint
    }
    val lumaObserver by rememberUpdatedState(LocalDockLumaObserver.current)
    // Retain only the actual sibling backing. The raised lens must include
    // its haze, continuous corners, border and fading selection, not a second
    // approximation of the platter. Glyphs and the lens are separate siblings.
    val platterBackdrop = rememberLayerBackdrop()
    val platterSignal = remember { BackdropContentSignal() }
    val sampledPlatter = remember(platterBackdrop) { platterBackdrop.withContentSignal(platterSignal) }
    val lensBackdrop = if (backdrop != null) rememberCombinedBackdrop(backdrop, sampledPlatter) else sampledPlatter
    // GlasmioNavigationBar keeps the selected glyphs in a separate source plane.
    // The lens samples that transparent source, so its blur and refraction include
    // the live tab content without repainting it as a second opaque layer.
    val lensContentBackdrop = rememberLayerBackdrop()
    val lensContentSignal = remember { BackdropContentSignal() }
    val sampledLensContent = remember(lensContentBackdrop) {
        lensContentBackdrop.withContentSignal(lensContentSignal)
    }
    val nativeLens = !lightweight &&
        LayoutOptions.value(options, "material_finish") != "gaussian" &&
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && isRuntimeShaderSupported()
    val lensRendersContent = nativeLens &&
        LayoutOptions.value(options, "material_finish") != "gaussian"

    val count = items.size
    val lastIndex = max(0, count - 1)
    val clampedSelected = selectedIndex.coerceIn(0, lastIndex)

    // ── 动力学弹簧状态机 ──
    val motion = remember { GlassDockMotion(clampedSelected.toFloat()) }
    val inputTimeNanos by rememberUpdatedState(LocalDockInputTimeNanos.current)
    val lensSpring = motion.position
    val liftSpring = motion.lift
    val lensLiftSpring = motion.lensLift
    val swellSpring = motion.swell
    val stretchSpring = motion.pull
    val jellySpring = motion.jelly
    val glowSpring = motion.glow
    val glowSpreadSpring = motion.glowSpread

    val glowAt = motion.glowAt
    var barWidthPx by remember { mutableFloatStateOf(0f) }
    var barHeightPx by remember { mutableFloatStateOf(0f) }
    // Same flex factor as Glasmio GlassBottomBar: narrow platters keep the tighter pair.
    val platterDp = barWidthPx / density.density
    val pressFlex = if (platterDp < 120f) 0f else ((platterDp - 44f) / 116f).coerceIn(0f, 1f)
    SideEffect {
        motion.pressSpring = FlClashSprings.pressSpringFor(pressFlex)
        motion.releaseSpring = FlClashSprings.releaseSpringFor(pressFlex, momentum = true)
    }
    val shadowRoomPx = with(density) { shadowRoom.dp.toPx() }
    val bottomContactMember = if (joinBottomContact) {
        rememberBottomControlContactMember(
            visualBounds = { size ->
                val scale = glasmioPlatterPressScale(barWidthPx / density.density, heightDp, lensLiftSpring.value)
                Rect(
                    left = size.width * (1f - scale) / 2f,
                    top = size.height * (1f - scale) / 2f,
                    right = size.width * (1f + scale) / 2f,
                    bottom = size.height * (1f + scale) / 2f,
                )
            },
            highlight = { size ->
                GlassPressHighlight(
                    progress = glowSpring.value,
                    position = Offset(
                        (glowAt.x / size.width.coerceAtLeast(1f)).coerceIn(0f, 1f),
                        ((glowAt.y - shadowRoomPx) / size.height.coerceAtLeast(1f)).coerceIn(0f, 1f),
                    ),
                )
            },
            materialPressProgress = { lensLiftSpring.value },
            sourceSize = { Size(barWidthPx, barHeightPx) },
        )
    } else null
    var pressedIndex by remember { mutableStateOf<Int?>(null) }
    val selectionVisible = selectedIndex in items.indices || pressedIndex != null
    val semanticSelected = if (selectedIndex in items.indices) selectedIndex else -1
    var pressX by remember { mutableFloatStateOf(0f) }
    var pressY by remember { mutableFloatStateOf(0f) }
    var dragging by remember { mutableStateOf(false) }
    var pointerId by remember { mutableStateOf<Long?>(null) }
    var pointerEpoch by remember { mutableLongStateOf(0L) }
    var selectionRequest by remember { mutableIntStateOf(0) }

    // External controlled selection drives the same timed motion queue.
    // 外部 selectedIndex 改变时, 驱动镜头滑向目标
    LaunchedEffect(clampedSelected, pressedIndex, selectionRequest) {
        if (pressedIndex == null && motion.requestedPosition.roundToInt() != clampedSelected) {
            motion.select(clampedSelected.toFloat(), inputTimeNanos())
        }
    }

    LaunchedEffect(motion) {
        val durationScale = coroutineContext[MotionDurationScale]
        runTimestampedActiveFrameLoop(
            needsFrame = { motion.needsFrame(durationScale?.scaleFactor ?: 1f) },
        ) { frame ->
            motion.advanceFrame(frame, durationScale?.scaleFactor ?: 1f)
        }
    }

    // ── 尺寸与排版计算 ──
    val barHeightDp = heightDp.dp
    val barPaddingDp = FlClashDockPhysics.BAR_PADDING.dp
    val maxExtentDp = maxItemExtentDp.coerceAtLeast(48f).dp
    val edgeMarginDp = edgeMargin.dp
    val totalWidthModifier = Modifier
        .padding(horizontal = edgeMarginDp)
        .widthIn(max = if (fitLensToItem && count == 1) barHeightDp else maxExtentDp * count + barPaddingDp * 4)
        .fillMaxWidth()

    var inputCoordinates by remember { mutableStateOf<LayoutCoordinates?>(null) }
    var lensCoordinates by remember { mutableStateOf<LayoutCoordinates?>(null) }
    val isLtr = layoutDirection == LayoutDirection.Ltr

    val layout = remember(barWidthPx, density.density, count, heightDp, fitLensToItem, demoGeometry) {
        val spanDp = barWidthPx / density.density
        if (demoGeometry) {
            tabViewDockLayout(spanDp, count)
        } else if ((heightDp < 50f || fitLensToItem) && count > 1) {
            val padding = FlClashDockPhysics.BAR_PADDING
            val pitch = (((barWidthPx / density.density) - padding * 4f) / count).coerceAtLeast(1f)
            FlClashDockPhysics.DockLayout(pitch, pitch + padding * 2f, padding)
        } else tabViewDockLayout(max(1f, spanDp), count)
    }

    // An inactive detached destination uses -1. Clamping it to zero would
    // swallow every tap on a one-item group as an already-selected tab.
    val inputState = remember { DockInputState(semanticSelected) }
    SideEffect { inputState.selected = semanticSelected }
    SideEffect {
        motion.distancePerPosition = if (isLtr) layout.pitch else -layout.pitch
        motion.releasePositionTolerance =
            if (abs(layout.pitch) > .001f) 8f / abs(layout.pitch) else 0f
    }
    val currentSelected by rememberUpdatedState(clampedSelected)
    val currentOnSelect by rememberUpdatedState(onSelect)
    val currentOnWindowSwipe by rememberUpdatedState(onWindowSwipe)
    val currentLayout by rememberUpdatedState(layout)
    val currentDensity by rememberUpdatedState(density.density)
    val currentIsLtr by rememberUpdatedState(isLtr)
    val currentLastIndex by rememberUpdatedState(lastIndex)

    // Rows place logical indices according to layout direction. Canvas geometry
    // uses physical left-to-right coordinates, so mirror it exactly once here.
    fun paintedLensRect(lift: Float): Rect {
        val position = if (currentIsLtr) lensSpring.value else currentLastIndex - lensSpring.value
        val liftProgress = if (demoGeometry) {
            lift.takeIf { it.isFinite() } ?: 0f
        } else {
            lift.coerceIn(0f, 1f)
        }
        if (!demoGeometry) return FlClashDockPhysics.lensRect(
            position = position,
            stretch = jellySpring.value,
            stretchY = motion.stretchY,
            pitch = currentLayout.pitch,
            width = currentLayout.lens,
            height = heightDp - FlClashDockPhysics.BAR_PADDING * 2f,
            lift = lift,
        )
        // Every caller offsets this rectangle by BAR_PADDING, so its vertical
        // centre must be taken inside the padded content box. Centring it on the
        // full bar height instead shifts the capsule down by one padding and
        // makes it rest flush against the platter's bottom edge.
        val contentHeight = heightDp - FlClashDockPhysics.BAR_PADDING * 2f
        // Glasmio pairs a 50dp indicator with the 58dp surface. A shorter bar keeps the
        // same padding, so the indicator can never stand taller than the glass it sits in.
        val restHeight = minOf(GlasmioDockGeometry.SELECTED_HEIGHT_DP, contentHeight)
        // Glasmio `nativeControlLensGeometry(TabBarIndicator)` adds 16dp on each
        // axis while pressed, centered over the resting layout bounds. The outer
        // platter puff is separate and scales this already-expanded lens.
        val expansion = GlasmioDockGeometry.TAB_LENS_EXPANSION_DP * liftProgress
        val lensWidth = currentLayout.lens + expansion
        val lensHeight = restHeight + expansion
        val left = (position + .5f) * currentLayout.pitch - lensWidth / 2f
        return Rect(
            left = left,
            top = (contentHeight - lensHeight) / 2f,
            right = left + lensWidth,
            bottom = (contentHeight + lensHeight) / 2f,
        )
    }

    fun clearPointerState() {
        pointerId = null
        pressedIndex = null
        dragging = false
    }

    /**
     * Glasmio `navigationPlatterPressScale`: the whole platter grows about its centre by
     * expansion * press / length, with 16dp of lift for short surfaces tapering to 4dp.
     */
    fun cancelInteraction(receivedNanos: Long = inputTimeNanos(), sampleUptimeMillis: Long? = null) {
        clearPointerState()
        motion.cancel(currentSelected.toFloat(), receivedNanos, sampleUptimeMillis)
    }

    fun commitDestination(index: Int) {
        if (index != inputState.selected) {
            inputState.selected = index
            selectionRequest++
            currentOnSelect(index)
        }
    }

    fun activateDestination(index: Int) {
        // A semantic/key action supersedes an unfinished pointer preview, while
        // committing through the same controlled-selection guard as touch UP.
        clearPointerState()
        motion.select(index.toFloat(), inputTimeNanos())
        commitDestination(index)
    }

    fun positionAt(xPx: Float): Float {
        val xDp = xPx / currentDensity
        val barWidthDp = barWidthPx / currentDensity
        val dxDp = if (currentIsLtr) xDp else (barWidthDp - xDp)
        val pos = (dxDp - FlClashDockPhysics.BAR_PADDING - currentLayout.inset) / currentLayout.pitch - 0.5f
        return nativeDockDragPosition(pos, currentLastIndex + 1, currentLayout.pitch)
    }

    fun indexAt(position: Float): Int = position.roundToInt().coerceIn(0, currentLastIndex)

    fun physicalFingerXDp(position: Offset): Float? {
        if (count != 4) return null
        val coordinates = inputCoordinates ?: return null
        if (!coordinates.isAttached) return null
        // This owner is outside the moving parent layer. Window coordinates
        // retain physical +X in RTL and include static caller transforms.
        return (coordinates.localToWindow(position).x / currentDensity).takeIf { it.isFinite() }
    }

    val velocityTracker = remember { VelocityTracker() }

    // 触控径向光晕模型
    val touchGlow by remember(glowAt) {
        derivedStateOf {
            val glowVal = glowSpring.value
            if (glowVal <= 0.001f) {
                LiquidGlassGlow.None
            } else {
                val spreadVal = glowSpreadSpring.value
                LiquidGlassGlow(
                    center = glowAt,
                    reach = (FlClashDockPhysics.GLOW_REACH * (1f + FlClashDockPhysics.GLOW_GROWTH * spreadVal)).toDouble(),
                    strength = (FlClashDockPhysics.GLOW_PEAK * glowVal * glowVal).toDouble(),
                    wash = FlClashDockPhysics.GLOW_WASH.toDouble(),
                )
            }
        }
    }

    // 阴影强度 (Dark: 3x, Light: 1x)
    val shadowStrength = (if (dark) 3.0f else 1.0f) * hostShadowScale

    // Match the Material navigation selection before it lifts into a lens.
    val restingPlatterColor = selectionColors.selectedContainer

    val lensBaseWidthDp = layout.lens.dp
    val lensBaseHeightDp = (heightDp - FlClashDockPhysics.BAR_PADDING * 2f).dp
    val lensPath = remember { Path() }
    val shadowPaint = remember {
        android.graphics.Paint().apply {
            isAntiAlias = true
            style = android.graphics.Paint.Style.FILL
        }
    }
    val gaussian = LayoutOptions.value(options, "material_finish") == "gaussian"
    fun computeInsideTransform(index: Int): DestinationTransform {
        if (demoGeometry) {
            // Glasmio `lensSourceTabContentScale`: only the content inside the selected
            // lens grows, lerp(1f, 1.16f, pressProgress). Visible tabs stay at 1f.
            if (index != clampedSelected) return DestinationTransform()
            val press = lensLiftSpring.value.takeIf { it.isFinite() } ?: 0f
            val scale = 1f + .16f * press
            return DestinationTransform(scale, scale)
        }
        val lift = liftSpring.value
        if (gaussian) return DestinationTransform()
        val centerMag = 1f + FlClashDockPhysics.LENS_MAGNIFY * lift
        // 老设备无硬件着色器时: 中心标准 1.16x 纯光学放大，边缘过渡区辅以自然的非线性微曲面拉伸 (edgeStretch)，
        // 保持图标清晰不走形，同时与 FLClash 凸透镜物理质感对齐
        val currentPos = lensSpring.value
        val delta = index.toFloat() - currentPos
        val absDelta = abs(delta)
        val halfLensTabs = if (currentLayout.pitch > 0.001f) (currentLayout.lens / currentLayout.pitch) * 0.5f else 0.55f
        val edgeFactor = if (absDelta <= halfLensTabs) {
            ((absDelta - 0.25f * halfLensTabs) / (0.75f * halfLensTabs)).coerceIn(0f, 1f)
        } else 0f
        val edgeStretch = edgeFactor * edgeFactor * 0.05f * lift

        return DestinationTransform(
            scaleX = centerMag + edgeStretch,
            scaleY = centerMag,
        )
    }

    val shadowRoomDp = shadowRoom.dp
    // RenderEffect allocates exactly its layer bounds even when clip=false.
    // Keep the input/tray width fixed and expand both optical atlases around it.
    val opticalSidePx = opticalSideRoom * density.density
    val opticalWidth = (barWidthPx / density.density + opticalSideRoom * 2f).coerceAtLeast(1f).dp

    ProvideGlassMaterialContext(materialContext) {
    Box(
        modifier = modifier
            // A caller's fillMaxWidth/fixed width must not force the capsule past
            // its native intrinsic extent. Glasmio geometry instead consumes the
            // exact width assigned by its trailing-item layout.
            .then(if (demoGeometry) Modifier else Modifier.wrapContentWidth())
            .then(totalWidthModifier)
            .height(barHeightDp + shadowRoomDp * 2)
            .then(if (demoGeometry && backdrop != null && materialLuminance != null) {
                Modifier.sampleBackdropLuminance(
                    backdrop = backdrop,
                    luminanceState = materialLuminance,
                    sampleBounds = {
                        Rect(
                            left = 0f,
                            top = shadowRoomPx,
                            right = barWidthPx,
                            bottom = (barHeightPx - shadowRoomPx).coerceAtLeast(shadowRoomPx),
                        )
                    },
                )
            } else Modifier)
            .onGloballyPositioned { coords ->
                barWidthPx = coords.size.width.toFloat()
                barHeightPx = coords.size.height.toFloat()
                inputCoordinates = coords
            }
            .glassGestureOwnership(!allowVerticalScroll)
            .pointerInput(count, isLtr, density.density, allowVerticalScroll) {
                try {
                awaitPointerEventScope {
                    while (true) {
                        val event = awaitPointerEvent()
                        val change = event.changes.firstOrNull() ?: continue
                        // Same monotonic clock as withFrameNanos; event sample
                        // uptime can predate actual delivery and is kept separately.
                        val receivedNanos = inputTimeNanos()

                        when (event.type) {
                            PointerEventType.Press -> {
                                pointerId = change.id.value
                                velocityTracker.resetTracking()
                                velocityTracker.addPosition(change.uptimeMillis, change.position)
                                val pos = positionAt(change.position.x)
                                val idx = indexAt(pos)

                                pressedIndex = idx
                                pressX = change.position.x
                                pressY = change.position.y
                                dragging = false
                                pointerEpoch = motion.press(idx.toFloat(), receivedNanos, change.uptimeMillis,
                                    change.position, physicalFingerXDp(change.position))
                                if (!allowVerticalScroll) change.consume()
                            }
                            PointerEventType.Move -> {
                                if (pointerId == change.id.value) {
                                    velocityTracker.addPosition(change.uptimeMillis, change.position)

                                    val dx = change.position.x - pressX
                                    val dy = change.position.y - pressY
                                    val slop = if (allowVerticalScroll) viewConfiguration.touchSlop else 4f
                                    if (allowVerticalScroll && (change.isConsumed ||
                                        (!dragging && abs(dy) > slop && abs(dy) > abs(dx)))) {
                                        cancelInteraction(receivedNanos, change.uptimeMillis)
                                        continue
                                    }
                                    if (!dragging && abs(dx) > slop) {
                                        dragging = true
                                    }

                                    if (dragging) {
                                        val xDp = change.position.x / currentDensity
                                        val barWidthDp = barWidthPx / currentDensity
                                        val dxDp = if (currentIsLtr) xDp else (barWidthDp - xDp)
                                        val rawPos = (dxDp - FlClashDockPhysics.BAR_PADDING - currentLayout.inset) / currentLayout.pitch - 0.5f

                                        // 当滑块拖到最左端或最右端超过边界时，计算拉出边界的物理像素距离
                                        val overshootPx = when {
                                            rawPos < 0f -> rawPos * currentLayout.pitch * currentDensity
                                            rawPos > currentLastIndex -> (rawPos - currentLastIndex) * currentLayout.pitch * currentDensity
                                            else -> 0f
                                        }
                                        val pullLimit = barHeightPx * FlClashDockPhysics.PULL_LIMIT
                                        val physicalOvershootPx = overshootPx * if (currentIsLtr) 1f else -1f
                                        val targetStretch = FlClashDockPhysics.rubberBand(physicalOvershootPx, pullLimit)
                                        val pos = positionAt(change.position.x)
                                        // The Dock follows the measured native center trajectory;
                                        // other controls retain their own tracking springs.
                                        motion.drag(pointerEpoch, pos, targetStretch, receivedNanos, change.uptimeMillis,
                                            change.position, physicalFingerXDp(change.position))

                                        val idx = indexAt(pos)
                                        if (idx != pressedIndex) {
                                            if (currentHaptics) LiquidGlassHaptics.selectionClick(view)
                                            pressedIndex = idx
                                        }
                                    } else {
                                        motion.trackGlow(pointerEpoch, change.position, receivedNanos, change.uptimeMillis,
                                            physicalFingerXDp(change.position))
                                    }
                                    if (!allowVerticalScroll || dragging) change.consume()
                                }
                            }
                            PointerEventType.Release -> {
                                if (pointerId == change.id.value) {
                                    // Compose represents pointer cancellation as an already
                                    // consumed release. It must never commit a destination.
                                    if (change.isConsumed) {
                                        cancelInteraction(receivedNanos, change.uptimeMillis)
                                        continue
                                    }
                                    pointerId = null
                                    val velocityXDp = velocityTracker.calculateVelocity().x / currentDensity

                                    val distance = change.position.x - pressX
                                    val swipe = currentOnWindowSwipe
                                    if (dragging && swipe != null && abs(distance) >= 24f * currentDensity) {
                                        pressedIndex = null
                                        dragging = false
                                        motion.release(pointerEpoch, currentSelected.toFloat(), receivedNanos, change.uptimeMillis)
                                        val direction = if ((distance < 0f) == currentIsLtr) 1 else -1
                                        swipe(direction)
                                        change.consume()
                                        continue
                                    }

                                    var targetIndex = pressedIndex ?: inputState.selected
                                    if (dragging) {
                                        val direction = if (currentIsLtr) 1f else -1f
                                        val lead = (velocityXDp / currentLayout.pitch) * direction * FlClashDockPhysics.FLING_PROJECTION_SEC.toFloat()
                                        val projected = (motion.requestedPosition + lead).roundToInt().coerceIn(targetIndex - 1, targetIndex + 1).coerceIn(0, currentLastIndex)
                                        if (projected != targetIndex) {
                                            if (currentHaptics) LiquidGlassHaptics.selectionClick(view)
                                            targetIndex = projected
                                        }
                                    }

                                    pressedIndex = null
                                    dragging = false
                                    motion.release(pointerEpoch, targetIndex.toFloat(), receivedNanos, change.uptimeMillis)

                                    commitDestination(targetIndex)
                                    change.consume()
                                }
                            }
                        }
                    }
                }
                } finally {
                    cancelInteraction()
                }
            },
        contentAlignment = Alignment.Center,
    ) {
        // Whole moving carrier, including shadow room; these bounds are not
        // the visible plume/contour. Every painted sibling shares this layer.
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .height(barHeightDp + shadowRoomDp * 2)
                .graphicsLayer {
                    if (demoGeometry) {
                        // The platter itself puffs on press; the lens inside inherits it.
                        val puff = glasmioPlatterPressScale(barWidthPx / density.density, heightDp, liftSpring.value)
                        scaleX = puff
                        scaleY = puff
                        translationX = 0f
                        translationY = 0f
                    } else {
                        val pressGrowth = FlClashDockPhysics.pressGrowthOf(size.width / density.density)
                        val swellScale = 1f + swellSpring.value * pressGrowth
                        val stretchVal = stretchSpring.value
                        scaleX = swellScale * (1f + abs(stretchVal) / max(1f, size.width) * FlClashDockPhysics.PULL_STRETCH)
                        scaleY = swellScale
                        if (count == 4) {
                            val coordinates = inputCoordinates
                            val physicalX = motion.parentTranslation.value * density.density
                            val localDelta = if (coordinates != null && coordinates.isAttached && physicalX.isFinite()) {
                                val origin = coordinates.localToWindow(Offset.Zero)
                                coordinates.windowToLocal(origin + Offset(physicalX, 0f)) - coordinates.windowToLocal(origin)
                            } else Offset.Zero
                            // Translation is a window-space vector. Undo caller
                            // transforms once; the press scale above is unchanged.
                            translationX = localDelta.x
                            translationY = localDelta.y
                        } else {
                            translationX = stretchVal
                            translationY = 0f
                        }
                    }
                }
                .testTag("dock-parent"),
            contentAlignment = Alignment.Center,
        ) {
            // ── 层1: Dock 胶囊底座 (62dp) ──
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(barHeightDp)
                    .testTag("dock-material")
                    .onGloballyPositioned { bottomContactMember?.updateCoordinates(it) }
                    .semantics {
                        this[DockMaterialDark] = materialDark
                        this[DockOrdinaryTint] = ordinaryTint
                        sampledLuma?.let { this[DockBackdropLuma] = it }
                    }
                    .then(if (backdropAppearanceEnabled && backdrop != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                        Modifier.sampleBackdropLuma(
                            backdrop = backdrop,
                            transparentBackground = colorScheme.background.copy(alpha = 1f),
                            sampleBoundsPx = { size -> Rect(Offset.Zero, size) },
                            onSample = { sample ->
                                sampledLuma = sample.meanLuma
                                materialDark = appearance.accept(sample.meanLuma)
                                lumaObserver?.invoke(sample)
                            },
                        )
                    } else Modifier)
                    .then(if (lightweight) Modifier else Modifier.notifyBackdropDraw(platterSignal).layerBackdrop(platterBackdrop))
                    .then(if (demoGeometry) Modifier else Modifier
                        .shadow(
                            elevation = (if (drawPlatter) 12 * shadowStrength else 0f).dp,
                            shape = platterShape,
                            clip = false,
                            ambientColor = colorScheme.scrim.copy(alpha = (if (dark) 0.25f else 0.16f) * shadowStrength),
                            spotColor = colorScheme.scrim.copy(alpha = (if (dark) 0.35f else 0.22f) * shadowStrength),
                        )
                        .background(
                            // Optical glass already applies its tint once. The flat
                            // fill is only a fallback when no backdrop is supplied.
                            color = if (!drawPlatter) Color.Transparent
                                else if (lightweight) translucentTint(dark, if (platterStyle == null) .52f else .28f)
                                else if (backdrop != null) Color.Transparent
                                else platterStyle?.tint ?: colorScheme.surfaceContainer.copy(alpha = if (dark) 0.72f else 0.88f),
                            shape = platterShape,
                        )
                        .then(if (drawPlatter && baseMaterialProbe?.drawBorder != false && baseMaterialProbe?.disableRawEdges != true) Modifier.border(
                            width = (if (platterStyle != null) .5f else 1f).dp,
                            color = if (dark) Color.White.copy(alpha = 0.12f) else Color(0x1F000000),
                            shape = platterShape,
                        ) else Modifier)
                    )
                    .then(
                        if (!demoGeometry && !lightweight && drawPlatter && backdrop != null &&
                            Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                            Modifier.drawPlainBackdrop(
                                backdrop = backdrop,
                                shape = { platterShape },
                                samplingScale = { _, _ -> DOCK_EFFECT_SAMPLING_SCALE },
                                effects = {
                                    val opticalProfile = (platterShape as DockPlatterShape)
                                        .opticalProfile(size, layoutDirection, this)
                                    renderModuleGlass(
                                        context = context,
                                        style = coatingMaterial,
                                        options = options,
                                        dark = materialDark,
                                        glow = touchGlow,
                                        outline = opticalProfile?.path,
                                        cachedOutlineProfile = opticalProfile,
                                    )
                                },
                                onDrawSurface = { drawModuleGlassCoating(coatingMaterial) { platterShape } },
                            )
                        } else {
                            Modifier
                        }
                    ),
            ) {
                if (demoGeometry && drawPlatter) {
                    if (!lightweight && backdrop != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                        ModuleGlasmioSurface(
                            modifier = Modifier.matchParentSize(),
                            backdrop = backdrop,
                            shape = { platterShape },
                            material = NavigationGlassMaterial.RegularLarge,
                            enabled = false,
                        )
                    } else {
                        Box(
                            Modifier
                                .matchParentSize()
                                .background(
                                    color = if (backdrop == null) {
                                        colorScheme.surfaceContainer.copy(alpha = if (dark) 0.72f else 0.88f)
                                    } else {
                                        translucentTint(dark, .28f)
                                    },
                                    shape = platterShape,
                                )
                                .border(
                                    width = .5.dp,
                                    color = Color.White.copy(alpha = .22f),
                                    shape = platterShape,
                                ),
                        )
                    }
                }
                // The joined bottom-contact surface paints the visible platter for this
                // branch, so the recorded platter plane would otherwise stay empty and
                // the selected lens would sample the raw feed behind the Dock. Douyin's
                // feed is far darker than the glass, so that reads as a black capsule.
                // The contact surface compresses the page toward the container role; on
                // this device the measured platter response is out = 0.66 * in + 30, and
                // a flat #5A5A5A at 34% reproduces that curve across dark and bright
                // feeds. Record it into the backdrop only; it never reaches the screen.
                if (demoGeometry && !drawPlatter && !lightweight && backdrop != null &&
                    Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    Box(
                        modifier = Modifier
                            .matchParentSize()
                            .drawWithContent {
                                if (drawContext.graphicsLayer === platterBackdrop.graphicsLayer) {
                                    drawContent()
                                }
                            },
                    ) {
                        Box(
                            Modifier
                                .matchParentSize()
                                .background(
                                    color = if (materialDark) Color(0xFF5A5A5A).copy(alpha = .34f)
                                        else translucentTint(false, .28f),
                                    shape = platterShape,
                                ),
                        )
                    }
                }
                Box(Modifier.fillMaxSize().padding(barPaddingDp)) {
                    // 沉底底盘: 当 lift < 1 时沉在底部的静止色块
                Box(
                    modifier = Modifier
                        .fillMaxSize()
                        .drawBehind {
                            val lift = lensLiftSpring.value
                            if (selectionVisible && lift < 1f) {
                                val lensRect = paintedLensRect(lift)
                                val leftPx = (layout.inset + lensRect.left) * density.density
                                val topPx = lensRect.top * density.density
                                val widthPx = lensRect.width * density.density
                                val heightPx = lensRect.height * density.density
                                val radiusPx = heightPx / 2f
                                drawRoundRect(
                                    color = restingPlatterColor.copy(alpha = restingPlatterColor.alpha * (1f - lift.coerceIn(0f, 1f))),
                                    topLeft = Offset(leftPx, topPx),
                                    size = Size(widthPx, heightPx),
                                    cornerRadius = CornerRadius(radiusPx, radiusPx),
                                )
                            }
                        },
                )
                }
            }

            // ── 层2: 外部文字与图标 (Outside Destinations - onSurfaceVariant) ──
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(barHeightDp + shadowRoomDp * 2)
                    .drawWithContent {
                        if (!selectionVisible) { drawContent(); return@drawWithContent }
                        val lift = lensLiftSpring.value
                        val lensRect = paintedLensRect(lift)
                        val dockContentTopPx = (shadowRoomDp + FlClashDockPhysics.BAR_PADDING.dp).toPx()
                        val dockContentLeftPx = FlClashDockPhysics.BAR_PADDING.dp.toPx()
                        val leftPx = dockContentLeftPx + (layout.inset + lensRect.left) * density.density
                        val topPx = dockContentTopPx + lensRect.top * density.density
                        val widthPx = lensRect.width * density.density
                        val heightPx = lensRect.height * density.density
                        val radiusPx = heightPx / 2f

                        lensPath.rewind()
                        lensPath.addRoundRect(
                            RoundRect(
                                rect = Rect(leftPx, topPx, leftPx + widthPx, topPx + heightPx),
                                cornerRadius = CornerRadius(radiusPx, radiusPx),
                            ),
                        )
                        clipPath(lensPath, clipOp = ClipOp.Difference) {
                            this@drawWithContent.drawContent()
                        }
                    },
                contentAlignment = Alignment.Center,
            ) {
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(barHeightDp)
                        .padding(barPaddingDp),
                ) {
                    DestinationsRow(
                        items = items,
                        layout = layout,
                        tint = ordinaryTint,
                        selectedIndex = semanticSelected,
                        onActivate = ::activateDestination,
                        foreground = foreground,
                        selectedTint = selectedContentTint,
                        demoGeometry = demoGeometry,
                    )
                }
            }

            // ── 层3: 浮空凸透镜 (70dp 独立上层图层，运行 1:1 liquid_glass.agsl lens 折射着色器) ──
            Box(
                modifier = Modifier
                    .requiredWidth(opticalWidth)
                    .height(barHeightDp + shadowRoomDp * 2)
                    .onGloballyPositioned { lensCoordinates = it }
                    .testTag("dock-lens")
                    .semantics {
                        // This carrier must stay bar-sized for uncut optical
                        // sampling. Export the painted rect instead of claiming
                        // its semantics-node bounds describe the capsule.
                        val coordinates = lensCoordinates
                        // Observe the parent's transform springs here as well;
                        // localToRoot includes their current graphics layer.
                        val parentTransformIsFinite = swellSpring.value.isFinite() && stretchSpring.value.isFinite() &&
                            lensLiftSpring.value.isFinite() && motion.parentTranslation.value.isFinite()
                        if (coordinates != null && coordinates.isAttached && parentTransformIsFinite) {
                            val rect = paintedLensRect(lensLiftSpring.value)
                            val left = opticalSidePx + (FlClashDockPhysics.BAR_PADDING + layout.inset + rect.left) * density.density
                            val top = (shadowRoomDp.value + FlClashDockPhysics.BAR_PADDING + rect.top) * density.density
                            val first = coordinates.localToRoot(Offset(left, top))
                            val last = coordinates.localToRoot(Offset(left + rect.width * density.density,
                                top + rect.height * density.density))
                            this[DockLensBoundsInRootPx] = Rect(minOf(first.x, last.x), minOf(first.y, last.y),
                                maxOf(first.x, last.x), maxOf(first.y, last.y))
                        }
                    }
                    .then(if (nativeLens) {
                        // The optical lens paints through this part of the chain, so the
                        // selection gate has to wrap it here. The alpha layer further down is
                        // inner to these draw modifiers and left an unselected row's lens,
                        // sampling an empty platter plane, painted as a solid black capsule.
                        Modifier.graphicsLayer { alpha = if (selectionVisible) 1f else 0f }
                        .layout { measurable, _ ->
                            val rect = paintedLensRect(lensLiftSpring.value)
                            val width = (rect.width * density.density).roundToInt().coerceAtLeast(1)
                            val height = (rect.height * density.density).roundToInt().coerceAtLeast(1)
                            val placeable = measurable.measure(Constraints.fixed(width, height))
                            layout(width, height) { placeable.place(0, 0) }
                        }.absoluteOffset {
                            val rect = paintedLensRect(lensLiftSpring.value)
                            val lensWidthPx = rect.width * density.density
                            val lensHeightPx = rect.height * density.density
                            val desiredLeft = (FlClashDockPhysics.BAR_PADDING + layout.inset + rect.left) * density.density
                            val desiredTop = (shadowRoom + FlClashDockPhysics.BAR_PADDING + rect.top) * density.density
                            // The lens-sized layout node is centered by its parent. Convert the
                            // desired parent-space origin into that centered node's offset.
                            val centeredLeft = (barWidthPx - lensWidthPx) / 2f
                            val centeredTop = ((barHeightDp + shadowRoomDp * 2).toPx() - lensHeightPx) / 2f
                            IntOffset(
                                (desiredLeft - centeredLeft).roundToInt(),
                                (desiredTop - centeredTop).roundToInt(),
                            )
                        }.drawPlainBackdrop(
                            backdrop = lensBackdrop,
                            shape = { Capsule() },
                            effects = {
                                nativeControlLens(
                                    style = NativeControlLensStyle.TabBarIndicator,
                                    liftProgress = lensLiftSpring.value,
                                    isDark = materialDark,
                                    liftedContent = if (lensRendersContent) sampledLensContent else null,
                                )
                            },
                        )
                    } else Modifier)
                    .drawBehind {
                        val lift = lensLiftSpring.value
                        if (!nativeLens && lift > 0.001f) {
                            val lensRect = paintedLensRect(lift)
                            val dockContentTopPx = (shadowRoomDp + FlClashDockPhysics.BAR_PADDING.dp).toPx()
                            val dockContentLeftPx = opticalSidePx + FlClashDockPhysics.BAR_PADDING.dp.toPx()
                            val leftPx = dockContentLeftPx + (layout.inset + lensRect.left) * density.density
                            val topPx = dockContentTopPx + lensRect.top * density.density
                            val widthPx = lensRect.width * density.density
                            val heightPx = lensRect.height * density.density
                            val radiusPx = heightPx / 2f

                            val shadowAlpha = (if (dark) 0.35f else 0.18f) * lift.coerceIn(0f, 1f)
                            if (shadowAlpha > 0.001f) {
                                shadowPaint.color = android.graphics.Color.argb((shadowAlpha * 255).toInt(), 0, 0, 0)
                                shadowPaint.maskFilter = android.graphics.BlurMaskFilter(
                                    8f * density.density,
                                    android.graphics.BlurMaskFilter.Blur.NORMAL,
                                )
                                val shadowOffsetY = 8f * density.density * lift
                                drawIntoCanvas { canvas ->
                                    val rectF = android.graphics.RectF(
                                        leftPx,
                                        topPx + shadowOffsetY,
                                        leftPx + widthPx,
                                        topPx + heightPx + shadowOffsetY,
                                    )
                                    canvas.nativeCanvas.drawRoundRect(rectF, radiusPx, radiusPx, shadowPaint)
                                }
                            }
                        }
                    }
                    .graphicsLayer {
                        // Keep an actual parent clip outside the RenderEffect layer.
                        alpha = if (selectionVisible) 1f else 0f
                        // A canvas clip in that layer's display list clips its INPUT;
                        // the shader can still emit an opaque rectangle afterward.
                        val rect = paintedLensRect(lensLiftSpring.value)
                        val left = opticalSidePx + (FlClashDockPhysics.BAR_PADDING + layout.inset + rect.left) * density.density
                        val top = (shadowRoom + FlClashDockPhysics.BAR_PADDING + rect.top) * density.density
                        if (!nativeLens) {
                            shape = DockLensClip(left, top, rect.width * density.density, rect.height * density.density)
                            clip = true
                        }
                    }
                    .graphicsLayer { renderEffect = null }
                    .drawBehind {
                        val lift = lensLiftSpring.value
                        if (!nativeLens) {
                            val coords = lensCoordinates
                            if (coords != null) {
                                with(lensBackdrop) {
                                    drawBackdrop(density, coords, null)
                                }
                            }
                            if (!gaussian) {
                                val lensRect = paintedLensRect(lift)
                                val dockContentTopPx = (shadowRoomDp + FlClashDockPhysics.BAR_PADDING.dp).toPx()
                                val dockContentLeftPx = opticalSidePx + FlClashDockPhysics.BAR_PADDING.dp.toPx()
                                val leftPx = dockContentLeftPx + (layout.inset + lensRect.left) * density.density
                                val topPx = dockContentTopPx + lensRect.top * density.density
                                val widthPx = lensRect.width * density.density
                                val heightPx = lensRect.height * density.density
                                val radiusPx = heightPx / 2f

                                val fillAlpha = if (dark) 0.12f else 0.22f
                                drawRoundRect(
                                    brush = Brush.verticalGradient(
                                        colors = listOf(
                                            Color.White.copy(alpha = fillAlpha),
                                            Color.White.copy(alpha = fillAlpha * 0.35f),
                                        ),
                                        startY = topPx,
                                        endY = topPx + heightPx,
                                    ),
                                    topLeft = Offset(leftPx, topPx),
                                    size = Size(widthPx, heightPx),
                                    cornerRadius = CornerRadius(radiusPx, radiusPx),
                                )

                                val rim = (if (dark) 0.30f else 0.60f) *
                                    (0.55f + 0.45f * lift.coerceIn(0f, 1f))
                                drawRoundRect(
                                    brush = Brush.linearGradient(
                                        colors = listOf(
                                            Color.White.copy(alpha = rim),
                                            Color.White.copy(alpha = rim * 0.15f),
                                            Color.White.copy(alpha = rim * 0.50f),
                                        ),
                                        start = Offset(leftPx, topPx),
                                        end = Offset(leftPx + widthPx, topPx + heightPx),
                                    ),
                                    topLeft = Offset(leftPx, topPx),
                                    size = Size(widthPx, heightPx),
                                    cornerRadius = CornerRadius(radiusPx, radiusPx),
                                    style = androidx.compose.ui.graphics.drawscope.Stroke(width = 1.1.dp.toPx()),
                                )
                                val hairlineAlpha = if (dark) 0.15f else 0.08f
                                drawRoundRect(
                                    color = Color.Black.copy(alpha = hairlineAlpha),
                                    topLeft = Offset(leftPx, topPx),
                                    size = Size(widthPx, heightPx),
                                    cornerRadius = CornerRadius(radiusPx, radiusPx),
                                    style = androidx.compose.ui.graphics.drawscope.Stroke(width = 0.67.dp.toPx()),
                                )
                            }
                        }
                    },
            )

            // Hidden selected-content portal used by the Glasmio lens. It records
            // the transparent glyph row at the same geometry as the visible row,
            // while skipping its ordinary draw pass.
            if (lensRendersContent) {
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(barHeightDp + shadowRoomDp * 2)
                        .clearAndSetSemantics {}
                        .notifyBackdropDraw(lensContentSignal)
                        .layerBackdrop(lensContentBackdrop)
                        .drawWithContent {
                            if (drawContext.graphicsLayer === lensContentBackdrop.graphicsLayer) drawContent()
                        },
                    contentAlignment = Alignment.Center,
                ) {
                    Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(barHeightDp)
                            .padding(barPaddingDp),
                    ) {
                        DestinationsRow(
                            items = items,
                            layout = layout,
                            tint = selectedContentTint,
                            foreground = foreground,
                            itemTransform = { computeInsideTransform(it) },
                            demoGeometry = demoGeometry,
                        )
                    }
                }
            }

            // ── 层4: 镜内文字与图标 (Material 选中文字色，保留镜片的光学放大拉伸) ──
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(barHeightDp + shadowRoomDp * 2)
                    .graphicsLayer {
                        alpha = if (selectionVisible && !lensRendersContent) 1f else 0f
                        val rect = paintedLensRect(lensLiftSpring.value)
                        val left = (FlClashDockPhysics.BAR_PADDING + layout.inset + rect.left) * density.density
                        val top = (shadowRoom + FlClashDockPhysics.BAR_PADDING + rect.top) * density.density
                        shape = DockLensClip(left, top, rect.width * density.density, rect.height * density.density)
                        clip = true
                    },
                contentAlignment = Alignment.Center,
            ) {
                Box(
                    modifier = Modifier
                        .requiredWidth(opticalWidth)
                        .height(barHeightDp + shadowRoomDp * 2)
                        .graphicsLayer { renderEffect = null },
                    contentAlignment = Alignment.Center,
                ) {
                    Box(
                        modifier = Modifier
                            .width((barWidthPx / density.density).coerceAtLeast(1f).dp)
                            .height(barHeightDp)
                            .padding(barPaddingDp)
                            // This row is a second optical painting of the same
                            // tabs. Only the outside row owns user-facing semantics.
                            .clearAndSetSemantics {},
                    ) {
                        DestinationsRow(
                            items = items,
                            layout = layout,
                            tint = selectedContentTint,
                            foreground = foreground,
                                itemTransform = { computeInsideTransform(it) },
                            demoGeometry = demoGeometry,
                        )
                    }
                }
            }
            // Raised glyphs are painted above the lens, without optical deformation.
            if (foreground.anyRaised) Box(Modifier.fillMaxWidth().height(barHeightDp).padding(barPaddingDp)
                .clearAndSetSemantics {}) {
                DestinationsRow(items, layout, ordinaryTint,
                    selectedIndex = semanticSelected, foreground = foreground, raisedLayer = true,
                    selectedTint = selectedContentTint, demoGeometry = demoGeometry)
            }
        }
    }
    }
}

/**
 * 针对每个导航项的几何变换 (1:1 FLClash _lensMagnify = 0.16 中心放大)。
 */
internal data class DestinationTransform(
    val scaleX: Float = 1f,
    val scaleY: Float = 1f,
) {
    companion object {
        val Identity = DestinationTransform()
    }
}

@Composable
internal fun DestinationsRow(
    items: List<ModuleDockItem>,
    layout: FlClashDockPhysics.DockLayout,
    tint: Color,
    selectedIndex: Int = -1,
    onActivate: ((Int) -> Unit)? = null,
    itemTransform: (index: Int) -> DestinationTransform = { DestinationTransform.Identity },
    foreground: DockForeground = DockForeground(),
    raisedLayer: Boolean = false,
    selectedTint: Color? = null,
    demoGeometry: Boolean = false,
    contentScale: Float = 1f,
    glyphScale: Float = 1f,
) {
    Row(
        modifier = Modifier
            .fillMaxSize()
            // A transient zero-width measure can produce a negative inset; padding
            // rejects it and crashed the host during the first layout pass.
            .padding(horizontal = layout.inset.coerceAtLeast(0f).dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        items.forEachIndexed { index, item ->
            var heldKey by remember { mutableStateOf<Key?>(null) }
            val accessibleTab = if (onActivate == null) Modifier else Modifier
                .semantics(mergeDescendants = true) {
                    role = Role.Tab
                    selected = index == selectedIndex
                    contentDescription = item.label + (item.badgeText?.let { ", $it" }
                        ?: if (item.badge) ", 有未读消息" else "")
                    onClick { onActivate(index); true }
                }
                .onFocusChanged { if (!it.isFocused) heldKey = null }
                .onKeyEvent { event ->
                    val activationKey = event.key == Key.Enter || event.key == Key.NumPadEnter ||
                        event.key == Key.Spacebar || event.key == Key.DirectionCenter
                    if (!activationKey) false else {
                        when (event.type) {
                            KeyEventType.KeyDown -> heldKey = event.key
                            KeyEventType.KeyUp -> {
                                val activate = heldKey == event.key
                                heldKey = null
                                if (activate) onActivate(index)
                            }
                        }
                        true
                    }
                }
                .focusable()
            val stacksLabel = item.icon >= 0 && item.showLabel
            Box(
                modifier = Modifier
                    .weight(1f)
                    .fillMaxHeight()
                    .then(accessibleTab),
                contentAlignment = Alignment.Center,
            ) {
                Column(
                    modifier = Modifier
                        .fillMaxHeight()
                        .graphicsLayer {
                            val transform = itemTransform(index)
                            scaleX = transform.scaleX * contentScale
                            scaleY = transform.scaleY * contentScale
                        }
                        .then(if (demoGeometry && stacksLabel) Modifier.fitNavigationContentHeight() else Modifier),
                    horizontalAlignment = Alignment.CenterHorizontally,
                    verticalArrangement = Arrangement.Center,
                ) {
                    val itemTint = if (index == selectedIndex) selectedTint ?: tint else tint
                    // The demo offsets below only tune the gap between a stacked icon and
                    // its label. Icon-only and text-only cells (the top channel row keeps the
                    // drawer key and the channel names in separate cells) must sit on the
                    // shared optical centre instead, otherwise glyph and text drift apart.
                    val iconSlotSize = if (demoGeometry) {
                        GlasmioDockGeometry.ICON_SIZE_DP
                    } else {
                        item.iconSize
                    }
                    val visibleIconSize = if (demoGeometry) {
                        item.demoIconSize ?: GlasmioDockGeometry.VISIBLE_ICON_SIZE_DP
                    } else {
                        item.iconSize
                    }
                    if (item.icon >= 0) Box(
                        modifier = if (demoGeometry && stacksLabel) {
                            Modifier.padding(top = 3.dp).size(iconSlotSize.dp)
                        } else {
                            Modifier.size(iconSlotSize.dp)
                        },
                        contentAlignment = Alignment.Center,
                    ) {
                        if (foreground.iconsRaised == raisedLayer) {
                            if (raisedLayer && itemTint.luminance() > .5f) ModuleIcon(item.icon, Color.Black.copy(alpha = .32f),
                                Modifier.offset(y = 1.dp), drawSize = (visibleIconSize * glyphScale).dp)
                            ModuleIcon(item.icon, itemTint, drawSize = (visibleIconSize * glyphScale).dp)
                        }
                        if ((item.badge || item.badgeText != null) && foreground.badgesRaised == raisedLayer) {
                            if (item.badgeText != null) Text(item.badgeText,
                                Modifier
                                    .align(Alignment.TopEnd)
                                    .offset(
                                        x = if (demoGeometry) 2.dp else 9.dp,
                                        y = if (demoGeometry) 1.dp else (-6).dp,
                                    )
                                    .background(
                                        Color(0xFFE93451),
                                        if (demoGeometry) RoundedCornerShape(50) else CircleShape,
                                    )
                                    .padding(
                                        horizontal = if (demoGeometry) 4.dp else 3.dp,
                                    ),
                                color = Color.White,
                                style = if (demoGeometry) androidx.compose.ui.text.TextStyle(
                                    // Default font padding makes a three-character count
                                    // nearly square, so the 50% corner renders as a disc that
                                    // buries the glyph. Dropping it keeps the count a slim pill.
                                    fontSize = 8.sp, fontWeight = FontWeight.Medium,
                                    color = Color.White,
                                    platformStyle = androidx.compose.ui.text.PlatformTextStyle(
                                        includeFontPadding = false,
                                    ),
                                ) else androidx.compose.ui.text.TextStyle(
                                    fontSize = 9.sp, color = Color.White,
                                ),
                                maxLines = 1,
                            )
                            else Box(Modifier.align(Alignment.TopEnd).size(7.dp).background(Color(0xFFE93451), CircleShape))
                        }
                    }
                    if (item.icon >= 0 && item.showLabel && !demoGeometry) {
                        Spacer(Modifier.height(item.labelGap.dp))
                    }
                    if (item.showLabel) Box(contentAlignment = Alignment.Center) {
                    Text(
                        text = item.label,
                        color = if (foreground.labelsRaised == raisedLayer) itemTint else Color.Transparent,
                        fontSize = item.labelSize?.sp ?: if (item.icon < 0) 13.sp else FlClashDockPhysics.LABEL_SIZE.sp,
                        lineHeight = if (demoGeometry && stacksLabel) 12.sp else TextUnit.Unspecified,
                        fontWeight = if (index == selectedIndex) FontWeight.SemiBold else FontWeight.Medium,
                        style = androidx.compose.ui.text.TextStyle(shadow = if (raisedLayer && itemTint.luminance() > .5f)
                            Shadow(Color.Black.copy(alpha = .35f), Offset(0f, 1f), 2f) else null),
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis,
                        modifier = (if (demoGeometry && stacksLabel) Modifier.padding(top = 1.dp, bottom = 4.dp) else Modifier)
                            .graphicsLayer { scaleX = glyphScale; scaleY = glyphScale },
                    )
                    if (item.icon < 0 && (item.badge || item.badgeText != null) && foreground.badgesRaised == raisedLayer) {
                        if (item.badgeText != null) Text(item.badgeText,
                            Modifier.align(Alignment.TopEnd).offset(x = 12.dp, y = (-9).dp)
                                .background(Color(0xFFE93451), CircleShape).padding(horizontal = 3.dp),
                            color = Color.White, fontSize = 9.sp, maxLines = 1)
                        else Box(Modifier.align(Alignment.TopEnd).offset(x = 5.dp, y = (-3).dp)
                            .size(7.dp).background(Color(0xFFE93451), CircleShape))
                    }
                    }
                }
            }
        }
    }
}

/** Output mask has its own RenderNode, outside both optical shader inputs. */
private data class DockLensClip(val left: Float, val top: Float, val width: Float, val height: Float) : Shape {
    override fun createOutline(size: Size, layoutDirection: LayoutDirection,
        density: androidx.compose.ui.unit.Density): Outline = Outline.Rounded(
        RoundRect(Rect(left, top, left + width, top + height), CornerRadius(height / 2f)))
}

internal data class ModuleDockItem(val label: String, val icon: Int, val badge: Boolean = false,
    val badgeText: String? = null, val labelSize: Float? = null, val showLabel: Boolean = true, val iconSize: Float = 24f,
    val labelGap: Float = FlClashDockPhysics.LABEL_GAP,
    /** Explicit glyph size for the Glasmio demo geometry; null keeps the shared demo size. */
    val demoIconSize: Float? = null,
    val destinationKey: String = label)

internal data class DockForeground(val labelsRaised: Boolean = false, val iconsRaised: Boolean = false,
    val badgesRaised: Boolean = false) {
    val anyRaised get() = labelsRaised || iconsRaised || badgesRaised
}

/** Preserve the chosen hue while avoiding dark accents on dark glass and vice versa.
 * The pane's CPU band classifier supplies the light/dark endpoint; no GPU readback. */
internal fun readableHostAccent(color: Color, darkBackground: Boolean): Color {
    val backdropLuma = if (darkBackground) .035f else .92f
    val target = if (darkBackground) Color.White else Color.Black
    fun contrast(ink: Color): Float {
        val luma = ink.luminance()
        return (maxOf(luma, backdropLuma) + .05f) / (minOf(luma, backdropLuma) + .05f)
    }
    if (contrast(color) >= 4.5f) return color
    for (step in 1..10) {
        val candidate = lerp(color, target, step / 10f)
        if (contrast(candidate) >= 4.5f) return candidate
    }
    return target
}

/** Material selection roles shared by segmented tabs and both floating Dock materials. */
internal data class SelectionColors(
    val selectedContainer: Color,
    val selectedContent: Color,
    val unselectedContent: Color,
    val accent: Color,
)

/** Optical carriers consume the same tokens without tinting or deriving a second palette. */
internal fun ColorScheme.selectionColors() = SelectionColors(
    selectedContainer = secondaryContainer,
    selectedContent = onSecondaryContainer,
    unselectedContent = onSurfaceVariant,
    accent = primary,
)

/** Keep a stacked tab inside the measured height; scales uniformly when it is taller. */
private fun Modifier.fitNavigationContentHeight(): Modifier = layout { measurable, constraints ->
    val content = measurable.measure(constraints.copy(minHeight = 0, maxHeight = Constraints.Infinity))
    val height = content.height.coerceIn(constraints.minHeight, constraints.maxHeight)
    val top = (height - content.height) / 2
    layout(content.width, height) {
        if (content.height <= height) content.placeRelative(0, top)
        else content.placeRelativeWithLayer(0, top) {
            scaleX = height.toFloat() / content.height
            scaleY = scaleX
        }
    }
}

