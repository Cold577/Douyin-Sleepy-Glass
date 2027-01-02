package io.github.cold577.sleepydouyin

import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.EaseOut
import androidx.compose.animation.core.spring
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.RoundRect
import androidx.compose.ui.graphics.ClipOp
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.layout.layout
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import com.kyant.shapes.Capsule
import io.github.neoruaa.glasmio.core.LocalGlassAppearance
import io.github.neoruaa.glasmio.glass.*
import io.github.neoruaa.glasmio.glass.render.*
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberCombinedBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.ui.NavigationTabMotion
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlin.math.abs
import kotlin.math.roundToInt
import kotlin.math.sign

/** Host-only slots for Glasmio 0.1.4's navigation motion. The library's standard bar
 * requires both an icon and a label, and its top bar adds a search destination. */
@Composable
internal fun HostAppleDock(items: List<ModuleDockItem>, selected: Int, onSelect: (Int) -> Unit,
    height: Float, backdrop: Backdrop, foreground: DockForeground, top: Boolean,
    modifier: Modifier = Modifier, onWindowSwipe: ((Int) -> Unit)? = null, contentScale: Float = 1f, glyphScale: Float = 1f) {
    if (items.isEmpty()) return
    val density = LocalDensity.current.density
    val rtl = LocalLayoutDirection.current == LayoutDirection.Rtl
    val keys = remember(items) { items.map { it.destinationKey } }
    BoxWithConstraints(modifier.fillMaxWidth().height(height.dp).selectableGroup()) {
        val width = constraints.maxWidth
        if (width <= 0) return@BoxWithConstraints
        val track = remember(width, density, rtl, items.size) { HostDockTrack(width.toFloat(), items.size, density, rtl) }
        key(track, top, height) {
            HostAppleDockBody(track, items, keys, selected, onSelect, height, backdrop, foreground, top, onWindowSwipe,
                contentScale, glyphScale)
        }
    }
}

@Composable
private fun HostAppleDockBody(track: HostDockTrack, items: List<ModuleDockItem>, keys: List<String>, selected: Int,
    onSelect: (Int) -> Unit, height: Float, backdrop: Backdrop, foreground: DockForeground,
    top: Boolean, onWindowSwipe: ((Int) -> Unit)?, contentScale: Float, glyphScale: Float) {
    val scope = rememberCoroutineScope()
    val view = LocalView.current
    val appearance = LocalGlassAppearance.current
    val material = rememberGlassMaterialContext()
    val colors = material.colors
    val flat = LocalLightweightGlass.current
    val options = LocalGlassOptions.current
    val color = remember(options) { GlassColorChoice.from(options) }
    val clearGlass = LocalClearGlass.current
    val refract = appearance.usesRefraction && !flat && LayoutOptions.value(options, "material_finish") != "gaussian"
    val haptics by rememberUpdatedState(LayoutOptions.value(options, "dock_haptics") == "true")
    val selectedTint = LayoutOptions.hostNavigationAccent(options, material.isDark)
    val accent = remember(selectedTint, material.isDark) { readableHostAccent(selectedTint, material.isDark) }
    val currentKeys by rememberUpdatedState(keys)
    val currentSelected by rememberUpdatedState(selected)
    val select by rememberUpdatedState(onSelect)
    val swipe by rememberUpdatedState(onWindowSwipe)
    val bodyWidthDp = track.width / track.density
    val indicatorHeight = minOf(GlasmioDockGeometry.SELECTED_HEIGHT_DP, height - 2 * GlasmioDockGeometry.CONTENT_PADDING_DP)
    var coordinates by remember { mutableStateOf<LayoutCoordinates?>(null) }
    var preview by remember { mutableStateOf(false) }
    var activation by remember { mutableIntStateOf(0) }
    val puff = rememberHostDockPress()
    val panelDrag = remember { Animatable(0f) }

    fun selectedByUser(index: Int) {
        if (index == currentSelected) return
        if (haptics) LiquidGlassHaptics.selectionClick(view)
        activation++
        select(index)
    }

    // Both upstream bars own this same oscillator. Keep the one pinned internal API
    // here so cancelling a touch, dragging and reversing use the actual Glasmio code.
    val motion = remember {
        var down = Offset.Zero
        var grab = 0f
        var touchedKeys = currentKeys
        fun endPreview() {
            preview = false
            puff.release()
            scope.launch { panelDrag.animateTo(0f, spring(1f, 300f, .5f)) }
        }
        NavigationTabMotion(scope, top, track.density, track.center(selected), track.lensWidth,
            indicatorHeight * track.density, dragCoordinateSpace = { coordinates },
            onDragStarted = { position ->
                down = position
                touchedKeys = currentKeys
                grab = track.grabOffset(position.x)
                preview = true
                puff.press(maxOf(bodyWidthDp, height))
                moveTo(track.center(track.index(track.mirror(position.x))), track.lensWidth, tracking = top)
            },
            onDragStopped = { position, _ ->
                val delta = position - down
                val action = if (touchedKeys != currentKeys) DockRelease.Cancel else track.release(
                    position.x, position.y, delta.x, delta.y, height * track.density, swipe != null)
                moveTo(track.center((action as? DockRelease.Item)?.index ?: currentSelected), track.lensWidth)
                endPreview()
                when (action) {
                    is DockRelease.Item -> selectedByUser(action.index)
                    is DockRelease.Window -> swipe?.invoke(action.step)
                    DockRelease.Cancel -> Unit
                }
            },
            onDragCancelled = {
                moveTo(track.center(currentSelected), track.lensWidth)
                endPreview()
            },
            onDrag = { position, amount ->
                moveTo(track.dragCenter(position.x, grab), track.lensWidth, tracking = true)
                scope.launch { panelDrag.snapTo(amount.x) }
            })
    }
    LaunchedEffect(motion, selected, keys) {
        if (!motion.isDragging) motion.moveTo(track.center(selected), track.lensWidth)
    }
    LaunchedEffect(motion, activation) {
        if (activation == 0) return@LaunchedEffect
        delay(320L)
        if (!motion.isDragging) motion.moveTo(track.center(currentSelected), track.lensWidth)
    }

    val trackLayer = rememberLayerBackdrop()
    val glyphLayer = rememberLayerBackdrop()
    val contact = LocalBottomControlContact.current
    val lensBackdrop = rememberCombinedBackdrop(backdrop, contact?.materialBackdrop ?: trackLayer)
    val innerShadows = rememberNavigationInnerShadows(!flat, renderScale = .5f)
    fun panelScale() = glasmioPlatterPressScale(bodyWidthDp, height, puff.progress)
    fun panelOffset(): Float {
        val fraction = (panelDrag.value / track.width).coerceIn(-1f, 1f)
        return track.density * GlasmioDockGeometry.CONTENT_PADDING_DP * fraction.sign * EaseOut.transform(abs(fraction))
    }
    val highlight = remember { InteractiveHighlight(scope) { size, _ -> Offset(track.mirror(motion.centerPx), size.height / 2f) } }
    val member = rememberBottomControlContactMember(
        visualBounds = { size ->
            val scale = panelScale()
            val dx = panelOffset()
            Rect(size.width * (1f - scale) / 2f + dx, size.height * (1f - scale) / 2f,
                size.width * (1f + scale) / 2f + dx, size.height * (1f + scale) / 2f)
        }, materialPressProgress = { motion.pressProgress },
        highlight = { size -> GlassPressHighlight(highlight.pressProgress,
            Offset(track.mirror(motion.centerPx) / size.width.coerceAtLeast(1f), .5f)) })
    val padded = Modifier.fillMaxSize().padding(GlasmioDockGeometry.CONTENT_PADDING_DP.dp)
    val hasUnderlay = true
    val lensVisible = selected in items.indices || preview
    val cutout = remember { Path() }
    fun centerX() = track.mirror(motion.centerPx) + if (track.rtl) -motion.flexOffsetPx else motion.flexOffsetPx

    Box(Modifier.fillMaxSize().onGloballyPositioned { coordinates = it; member?.updateCoordinates(it) }
        .then(motion.gestureModifier(highlight))) {
        Box(Modifier.fillMaxSize().graphicsLayer {
            translationX = panelOffset()
            scaleX = panelScale()
            scaleY = scaleX
        }) {
            if (member?.sharesSurface != true) {
                val surface = if (flat) Modifier.background(
                    color.fixedTint(.50f) ?: translucentTint(material.isDark, if (clearGlass) .10f else .28f), Capsule())
                else Modifier.layerBackdrop(trackLayer).navigationGlassBackground(backdrop, { Capsule() },
                    if (clearGlass) Color.Transparent else colors.container,
                    appearance.usesBackdrop, innerShadows, isDark = material.isDark,
                    appearance = appearance, materialContext = material,
                    pressProgressState = motion.pressProgressState,
                    material = if (clearGlass) NavigationGlassMaterial.Clear else NavigationGlassMaterial.RegularLarge,
                    shadowMaterial = if (top) NavigationGlassMaterial.RegularSmall else NavigationGlassMaterial.RegularLarge)
                Box(Modifier.matchParentSize().then(surface).then(highlight.modifier))
            }
            Box(Modifier.fillMaxSize().then(if (hasUnderlay && refract && lensVisible) Modifier.drawWithContent {
                val expansion = GlasmioDockGeometry.TAB_LENS_EXPANSION_DP.dp.toPx() * motion.pressProgress
                val halfWidth = (motion.widthPx + expansion).roundToInt() / 2f
                val halfHeight = (indicatorHeight.dp.toPx() + expansion).roundToInt() / 2f
                val w = halfWidth * motion.scaleX
                val h = halfHeight * motion.scaleY
                val radius = minOf(halfWidth, halfHeight)
                val cx = centerX()
                cutout.rewind()
                cutout.addRoundRect(RoundRect(Rect(cx - w, center.y - h, cx + w, center.y + h),
                    CornerRadius(radius * motion.scaleX, radius * motion.scaleY)))
                clipPath(cutout, ClipOp.Difference) { this@drawWithContent.drawContent() }
            } else Modifier).padding(GlasmioDockGeometry.CONTENT_PADDING_DP.dp)) {
                DestinationsRow(items, track.layout, colors.content, selected, onActivate = { index ->
                    motion.press()
                    motion.moveTo(track.center(index), track.lensWidth)
                    selectedByUser(index)
                    motion.release()
                }, foreground = foreground, selectedTint = accent, demoGeometry = true, contentScale = contentScale, glyphScale = glyphScale)
            }
            if (refract && lensVisible && hasUnderlay) {
                Box(Modifier.matchParentSize().clearAndSetSemantics { }.layerBackdrop(glyphLayer).drawWithContent {
                    if (drawContext.graphicsLayer === glyphLayer.graphicsLayer) drawContent()
                }.padding(GlasmioDockGeometry.CONTENT_PADDING_DP.dp)) {
                    DestinationsRow(items, track.layout, accent, foreground = foreground, demoGeometry = true,
                        contentScale = contentScale,
                        glyphScale = glyphScale,
                        itemTransform = {
                            val scale = 1f + .16f * motion.pressProgress
                            DestinationTransform(scale, scale)
                        })
                }
            }
            if (lensVisible) {
                Box(Modifier.matchParentSize().clearAndSetSemantics { }.layout { measurable, bounds ->
                    // Measure only the optical extent. Position and flex stay on the layer.
                    val expansion = GlasmioDockGeometry.TAB_LENS_EXPANSION_DP.dp.toPx() * motion.pressProgress
                    val w = (motion.widthPx + expansion).roundToInt().coerceAtLeast(1)
                    val h = (indicatorHeight.dp.toPx() + expansion).roundToInt().coerceAtLeast(1)
                    val child = measurable.measure(Constraints.fixed(w, h))
                    layout(bounds.maxWidth, bounds.maxHeight) {
                        child.placeWithLayer(0, 0) {
                            translationX = centerX() - w / 2f
                            translationY = (bounds.maxHeight - h) / 2f
                            scaleX = motion.scaleX
                            scaleY = motion.scaleY
                        }
                    }
                }.then(if (refract) Modifier.drawPlainBackdrop(lensBackdrop, { Capsule() }, effects = {
                    nativeControlLens(NativeControlLensStyle.TabBarIndicator, liftProgress = motion.pressProgress,
                        isDark = material.isDark, liftedContent = glyphLayer.takeIf { hasUnderlay })
                }) else Modifier.background(colors.content.copy(alpha = .10f), Capsule())))
            }
            if (foreground.anyRaised) Box(padded.clearAndSetSemantics { }) {
                DestinationsRow(items, track.layout, colors.content, selected, foreground = foreground,
                    selectedTint = accent, raisedLayer = true, demoGeometry = true, contentScale = contentScale, glyphScale = glyphScale,
                    itemTransform = { index ->
                        if (motion.pressProgress == 0f || track.index(motion.centerPx) != index) DestinationTransform.Identity
                        else {
                            val scale = 1f + .16f * motion.pressProgress
                            DestinationTransform(scale, scale)
                        }
                    })
            }
        }
    }
}
