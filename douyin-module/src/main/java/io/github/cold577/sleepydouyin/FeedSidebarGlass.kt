package io.github.cold577.sleepydouyin

import android.app.Activity
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Matrix
import android.graphics.drawable.Animatable
import android.graphics.drawable.Drawable
import android.graphics.Rect
import android.graphics.RectF
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.RelativeLayout
import android.widget.TextView
import androidx.compose.ui.unit.IntRect
import kotlin.math.roundToInt

internal const val FEED_SIDEBAR_PANE = "feed-sidebar"

internal class FeedSidebarGlass(private val activity: Activity, private val ids: HostResourceIds, private val nativeCollectState: (View) -> Boolean?) {
    private data class Target(val control: View, val glyph: View, val icon: SidebarIcon)
    private data class ActionPlacement(val row: RectF, val centerX: Float, val centerY: Float,
        val labelTop: Float?, val capacity: Float)
    private data class HiddenControl(val view: View, val option: String, var visibility: Int)

    private val roles = mapOf(
        ids.authorAvatarRoot to SidebarIcon.Avatar,
        ids.like to SidebarIcon.Like,
        ids.commentAction to SidebarIcon.Comment,
        ids.collect to SidebarIcon.Collect,
        ids.share to SidebarIcon.Share,
    ).filterKeys { it != 0 }
    private val candidateIds = (roles.keys + ids.followButton + ids.authorLiveAvatar + ids.musicEntry +
        ids.musicEntryFrame + ids.musicCover).filter { it != 0 }.toSet()
    private fun role(control: View): SidebarIcon? = roles[control.id] ?: if (musicGlyph(control) != null) SidebarIcon.Music else null
    private fun musicGlyph(control: View): View? = control.findView(ids.musicCover) ?: control.findGlyph("MusicCoverView") ?: control.findGlyph("MusicCoverContainerLayout")
    private val actionIds = setOf(ids.like, ids.commentAction, ids.collect, ids.share).filter { it != 0 }.toSet()
    val diagnosticIds: Set<Int> get() = candidateIds
    var diagnosticSummary: String = "not scanned"
        private set
    private var controls: List<View> = emptyList()
    private var followButton: View? = null
    private var targets: List<Target> = emptyList()
    private var actionControls: List<View> = emptyList()
    private var presented = true
    private var resumed = true
    private var owner: View? = null
    private var tracedOwner = 0
    private var tracedTargets = 0
    private var tracedShown = false
    private var lastSettings: ModuleSettings.Appearance? = null
    private val hiddenGlyphs = LinkedHashMap<View, Float>()
    private val handler = Handler(Looper.getMainLooper())
    private var glyphHandoffUntil = 0L
    private val endGlyphHandoff = Runnable { finishGlyphHandoff() }
    private val hiddenControls = LinkedHashMap<View, HiddenControl>()
    private val followAlphas = LinkedHashMap<View, Float>()
    private val activeGlyphs = HashSet<View>(6)
    private data class NativeIconFrame(val drawable: Drawable, val stateIndex: Drawable?, val tint: Int?,
        val progress: Int, val accent: Int)
    private val nativeIconFrames = java.util.WeakHashMap<ImageView, NativeIconFrame>()
    private val iconProbe by lazy { Bitmap.createBitmap(12, 12, Bitmap.Config.ARGB_8888) }
    private val iconCanvas by lazy { Canvas(iconProbe) }
    private val animationMethods = HashMap<Class<*>, Pair<java.lang.reflect.Method?, java.lang.reflect.Method?>>()
    private val containerMatrix = Matrix()
    private val inverse = Matrix()
    private val targetMatrix = Matrix()
    private val targetBox = RectF()
    private val targetPoint = FloatArray(2)
    private val visible = Rect()
    private val region = Rect()
    var pane: GlassPane? = null
        private set

    /** Use inspected IDs only, inside the selected feed item. */
    fun candidates(nodes: List<View>, screenWidth: Int): List<View> {
        val native = nodes.filter { node ->
            (node.id in candidateIds || node.javaClass.simpleName in MUSIC_GLYPH_CLASSES) &&
                node.width in 1..(screenWidth / 3) && node.height > 0 &&
                node.getGlobalVisibleRect(visible) && visible.centerX() > screenWidth * .68f
        }
        fun isMusicOwner(owner: ViewGroup): Boolean =
            owner.getGlobalVisibleRect(visible) && visible.centerX() > screenWidth * .68f &&
                visible.centerY() > owner.rootView.height * .55f &&
                (actionIds + ids.authorAvatarRoot + ids.followButton).none { id -> owner.findView(id) != null }

        val mappedMusic = native.filterIsInstance<ViewGroup>().filter { owner ->
            (owner.id == ids.musicEntry || owner.id == ids.musicEntryFrame) &&
                isMusicOwner(owner) && musicGlyph(owner) != null
        }
        val music = native.asSequence().filter {
            it.id == ids.musicCover || it.javaClass.simpleName in MUSIC_GLYPH_CLASSES
        }.mapNotNull { glyph ->
            val cover = if (glyph.javaClass.simpleName == "MusicCoverContainerLayout") glyph as? ViewGroup
                else glyph.parent as? ViewGroup
            if (cover == null) return@mapNotNull null
            val candidates = generateSequence(cover) { it.parent as? ViewGroup }.take(3)
                .takeWhile { it.width in 1..(screenWidth / 3) }
                .filter(::isMusicOwner).toList()
            val mappedPanel = (cover.parent as? ViewGroup)?.takeIf { panel ->
                panel.id == ids.musicEntry && (panel.parent as? View)?.id == ids.musicEntryFrame &&
                    cover.javaClass.simpleName == "MusicCoverContainerLayout" &&
                    panel.height in 1..(screenWidth / 3) &&
                    (actionIds + ids.authorAvatarRoot + ids.followButton).none { panel.findView(it) != null }
            }
            mappedPanel ?: candidates.firstOrNull { it.id == ids.musicEntry }
                ?: candidates.firstOrNull { it.id == ids.musicEntryFrame }
                ?: candidates.firstOrNull { owner ->
                    cover.javaClass.simpleName == "MusicCoverContainerLayout" && owner !== cover &&
                        owner.childCount >= 3 && owner.javaClass.simpleName in setOf("RelativeLayout", "FrameLayout")
                } ?: cover.takeIf { it.javaClass.simpleName == "MusicCoverContainerLayout" && isMusicOwner(it) }
        }.distinct().toList()
        val musicOwners = (music + mappedMusic).distinct().filter { owner ->
            owner !in mappedMusic || music.none { it.isInside(owner) || owner.isInside(it) } || owner in music
        }
        val alternateMusicPanels = if (ids.musicAlternateDisc == 0) emptyList() else buildList {
            for (frame in nodes) {
                if (frame.id != ids.musicEntryFrame || frame !is ViewGroup) continue
                for (index in 0 until frame.childCount) {
                    val panel = frame.getChildAt(index)
                    if (panel.isShown && isAlternateMusicPanel(panel) && panel.getGlobalVisibleRect(visible) &&
                        visible.centerY() > panel.rootView.height * .55f) add(panel)
                }
            }
        }
        return native.filter { it.id in roles || it.id == ids.followButton || it.id == ids.authorLiveAvatar } +
            musicOwners + alternateMusicPanels
    }

    private fun isAlternateMusicPanel(control: View): Boolean {
        if (control.id != View.NO_ID || control !is RelativeLayout || ids.musicAlternateDisc == 0 ||
            (control.parent as? View)?.id != ids.musicEntryFrame) return false
        val disc = control.findView(ids.musicAlternateDisc) as? FrameLayout ?: return false
        return disc.parent === control && disc.findView(ids.musicAlternateCover) is ImageView
    }

    fun actionAt(screenX: Float, screenY: Float): View? = actionControls.firstOrNull { control ->
        control.isShown && control.getGlobalVisibleRect(visible) && visible.contains(screenX.toInt(), screenY.toInt())
    }

    fun controlAt(screenX: Float, screenY: Float): View? = controls.firstOrNull { control ->
        control.isShown && control.getGlobalVisibleRect(visible) && visible.contains(screenX.toInt(), screenY.toInt())
    }

    fun actionControlFor(view: View): View? = actionControls.firstOrNull { isActionDescendant(view, it) }

    fun hiddenActionTarget(action: String, scene: View?): View? {
        val icon = when (action) {
            "like" -> SidebarIcon.Like
            "comment" -> SidebarIcon.Comment
            "collect" -> SidebarIcon.Collect
            "share" -> SidebarIcon.Share
            else -> return null
        }
        val control = hiddenControls.keys.firstOrNull { view ->
            role(view) == icon && view.isAttachedToWindow &&
                (scene == null || view.isInside(scene) || scene.isInside(view))
        } ?: return null
        return nativeClickTarget(control)
    }

    /** Label for the confirmation hint, derived from the verified native role. */
    fun actionName(control: View): String? = when (role(control)) {
        SidebarIcon.Like -> "点赞"
        SidebarIcon.Comment -> "评论"
        SidebarIcon.Collect -> "收藏"
        SidebarIcon.Share -> "分享"
        SidebarIcon.Avatar -> "头像"
        SidebarIcon.Music -> "音乐"
        null -> null
    }

    fun isActionDescendant(view: View, control: View): Boolean =
        view === control || generateSequence(view.parent as? View) { it.parent as? View }.any { it === control }

    fun update(item: View?, candidates: List<View>, settings: ModuleSettings.Appearance): Boolean {
        val changed = updateInternal(item, candidates, settings)
        if (diagnosticSummary != lastReportedSummary) {
            lastReportedSummary = diagnosticSummary
            android.util.Log.i("SleepySidebar", diagnosticSummary)
        }
        return changed
    }

    private var lastReportedSummary: String? = null

    private fun updateInternal(item: View?, candidates: List<View>, settings: ModuleSettings.Appearance): Boolean {
        lastSettings = settings
        val previous = pane
        val native = if (item == null) emptyList() else candidates.filter { it.isInside(item) }
            .distinctBy { role(it) ?: it.id }
        restoreDisabledControls(settings, item)
        applyHiddenControls(candidates.filter { item != null && it.isInside(item) }, settings)
        updateFollowTransparency(native, settings.flag("follow_translucent"))
        val visibleNative = native.filter { control ->
            hiddenTargets(control).none { it in hiddenControls } && control.visibility == View.VISIBLE
        }
        actionControls = visibleNative.filter { it.id in actionIds }

        if (item == null || !settings.flag("sidebar_glass")) {
            diagnosticSummary = "item=${item != null} glass=${settings.flag("sidebar_glass")} " +
                "candidateViews=${candidates.size} scoped=${native.size} pane=none hidden=${hiddenControlSummary()}"
            closePane()
            return previous != null
        }
        val glassControls = visibleNative.filter { role(it) != null }
        var missingGlyph = 0
        var blockedGlyph = 0
        val selected = glassControls.mapNotNull { control ->
            val icon = role(control) ?: return@mapNotNull null
            if (!settings.flag(icon.option)) return@mapNotNull null
            val glyph = when (icon) {
                SidebarIcon.Avatar -> control.findView(ids.authorAvatar)
                SidebarIcon.Music -> musicGlyph(control)
                else -> control.findGlyph(icon.nativeClass)
            } ?: run { missingGlyph++; return@mapNotNull null }
            if (icon.replacesGlyph && !glyph.canReplaceIn(control)) {
                blockedGlyph++
                return@mapNotNull null
            }
            Target(control, glyph, icon)
        }
        val container = selected.firstOrNull()?.let { first ->
            generateSequence(first.control.parent as? View) { it.parent as? View }
                .takeWhile { it.isInside(item) }
                .filterIsInstance<FrameLayout>()
                .firstOrNull { host -> host.height > 0 && selected.all { it.control !== host && it.control.isInside(host) } }
        }
        if (container == null || selected.isEmpty()) {
            diagnosticSummary = "item=true glass=true candidateViews=${candidates.size} scoped=${native.size} " +
                "visible=${visibleNative.size} roleViews=${glassControls.size} selected=${selected.size} " +
                "missingGlyph=$missingGlyph blockedGlyph=$blockedGlyph container=${container != null} pane=none " +
                "hidden=${hiddenControlSummary()}"
            closePane()
            return previous != null
        }
        if (owner !== item || previous?.container !== container) {
            closePane()
            owner = item
            // Ring targets (avatar and music cover) are not replaced glyphs. Draw the
            // sidebar glass above the native children so their annulus is not hidden
            // behind the avatar/cover bitmap. The pane is non-clickable, so host taps
            // still reach the native controls below it.
            pane = GlassPane(container, activity, FEED_SIDEBAR_PANE, insertIndex = container.childCount,
                separate = true, sampleOwner = item, initialLightweight = true)
        }
        controls = selected.map { it.control }
        diagnosticSummary = "item=true glass=true candidateViews=${candidates.size} scoped=${native.size} " +
            "visible=${visibleNative.size} roleViews=${glassControls.size} selected=${selected.size} " +
            "missingGlyph=$missingGlyph blockedGlyph=$blockedGlyph container=${container.javaClass.simpleName} " +
            "pane=${pane != null} followAlpha=${followAlphas.values.firstOrNull()?.let { it * .55f } ?: -1f} " +
            "hidden=${hiddenControlSummary()}"
        followButton = native.firstOrNull { it.id == ids.followButton }
        targets = selected
        pane?.setAppearance(settings)
        syncPlacement()
        return pane !== previous
    }

    /** Keep the silhouette in the native icon's coordinates during feed gestures. */
    fun syncPlacement() {
        val current = pane ?: return
        val container = current.container
        if (!presented || !resumed || owner?.isAttachedToWindow != true || !container.isShown || !container.isAttachedToWindow) {
            hidePane()
            return
        }
        containerMatrix.reset()
        container.transformMatrixToGlobal(containerMatrix)
        if (!containerMatrix.invert(inverse)) { hidePane(); return }
        region.setEmpty()
        activeGlyphs.clear()
        val buttons = ArrayList<SidebarIconBounds>(targets.size)
        val density = container.resources.displayMetrics.density
        val followBounds = followButton?.takeIf { follow ->
            follow.isShown && follow.width > 0 && follow.height > 0 && follow.isInside(container) &&
                follow.getGlobalVisibleRect(visible)
        }?.let { follow ->
            targetMatrix.reset()
            follow.transformMatrixToGlobal(targetMatrix)
            targetMatrix.postConcat(inverse)
            // The follow owner is a wide touch target. Cut only the round glyph zone
            // at the avatar edge so the glass ring behind the rest of that target stays.
            val glyphSide = minOf(follow.width, follow.height) + 1f * density
            val left = (follow.width - glyphSide) / 2f
            val top = (follow.height - glyphSide) / 2f
            targetBox.set(left, top, left + glyphSide, top + glyphSide)
            targetMatrix.mapRect(targetBox)
            IntRect(targetBox.left.roundToInt(), targetBox.top.roundToInt(),
                targetBox.right.roundToInt(), targetBox.bottom.roundToInt())
        }
        val iconScale = LayoutOptions.number(lastSettings?.options.orEmpty(), LayoutOptions.SIDEBAR_ICON_SCALE, 70, 130)
        val actionPlacements = HashMap<View, ActionPlacement>(4)
        for ((control, glyph, icon) in targets) {
            if (!icon.isActionGlyph || !glyph.isShown || glyph.width <= 0 || glyph.height <= 0 ||
                !glyph.isInside(control) || !control.isInside(container) || !glyph.getGlobalVisibleRect(visible) ||
                !glyph.canReplaceIn(control)) continue
            actionPlacement(control, glyph, container, density)?.let { actionPlacements[glyph] = it }
        }
        val actionSide = SidebarActionGeometry.side(density, iconScale, actionPlacements.values.minOfOrNull { it.capacity })
        for ((control, glyph, icon) in targets) {
            if (!glyph.isShown || glyph.width <= 0 || glyph.height <= 0 || !glyph.isInside(control) ||
                !control.isInside(container) || !glyph.getGlobalVisibleRect(visible)) continue
            if (icon.replacesGlyph && !glyph.canReplaceIn(control)) continue
            targetMatrix.reset()
            glyph.transformMatrixToGlobal(targetMatrix)
            targetMatrix.postConcat(inverse)
            val avatarOpening = if (icon == SidebarIcon.Avatar) {
                targetBox.set(0f, 0f, glyph.width.toFloat(), glyph.height.toFloat())
                targetMatrix.mapRect(targetBox)
                IntRect(targetBox.left.roundToInt(), targetBox.top.roundToInt(),
                    targetBox.right.roundToInt(), targetBox.bottom.roundToInt())
            } else null
            val bounds = if (icon.isActionGlyph) {
                val placement = actionPlacements[glyph] ?: continue
                SidebarActionGeometry.boundsForRow(placement.row.left, placement.row.top,
                    placement.row.width(), placement.row.height(), placement.labelTop,
                    placement.centerX, placement.centerY, actionSide, density) ?: continue
            } else {
                val side = when (icon) {
                // The avatar ring sits outside the bitmap. Its center is cut back to
                // the exact native bounds, so the portrait remains independent.
                SidebarIcon.Avatar -> maxOf(glyph.width, glyph.height) + 12f * density
                SidebarIcon.Music -> minOf(glyph.width, glyph.height) + 1f * density
                    else -> minOf(glyph.width, glyph.height) + 1f * density
                }
                val insetX = (glyph.width - side) / 2f
                val insetY = (glyph.height - side) / 2f
                targetBox.set(insetX, insetY, insetX + side, insetY + side)
                targetMatrix.mapRect(targetBox)
                if (targetBox.width() < 12f * density || targetBox.height() < 12f * density) continue
                IntRect(targetBox.left.roundToInt(), targetBox.top.roundToInt(),
                    targetBox.right.roundToInt(), targetBox.bottom.roundToInt())
            }
            val native = if (icon == SidebarIcon.Like || icon == SidebarIcon.Collect) {
                nativeActionFrame(control, glyph, icon)
            } else ActionFrame()
            buttons.add(SidebarIconBounds(icon, bounds, native.accent,
                foregroundBounds = if (icon == SidebarIcon.Avatar) followBounds else null,
                avatarOpeningBounds = avatarOpening,
                showNative = native.showNative))
            region.union(bounds.left, bounds.top, bounds.right, bounds.bottom)
            if (buttons.last().replacesNative) activeGlyphs.add(glyph)
        }
        if (buttons.any { it.icon == SidebarIcon.Avatar } && followBounds != null) {
            // Keep the carrier large enough for the cutout, while the cutout itself
            // stays limited to the plus glyph.
            region.union(followBounds.left, followBounds.top, followBounds.right, followBounds.bottom)
        }
        if (buttons.isEmpty()) { hidePane(); return }
        current.placeSidebar(region, buttons)
        current.setPresentationVisible(true)
        val ready = current.view.isShown && current.view.width > 0 && current.view.height > 0
        tracePresentation(ready)
        diagnosticSummary = "${diagnosticSummary.substringBefore(" placed=")} placed=${buttons.size} ready=$ready " +
            "paneVisibility=${current.view.visibility} paneBounds=${current.bounds()?.toShortString() ?: "-"}"
        val holding = SystemClock.uptimeMillis() < glyphHandoffUntil
        val iterator = hiddenGlyphs.iterator()
        while (iterator.hasNext()) {
            val (glyph, alpha) = iterator.next()
            val icon = targets.firstOrNull { it.glyph === glyph }?.icon
            val drawn = ready && icon != null && current.hasDrawnSidebarIcon(icon)
            if (glyph !in activeGlyphs || icon == null || (!drawn && !holding)) {
                if (glyph.transitionAlpha == 0f) glyph.transitionAlpha = alpha
                iterator.remove()
            }
        }
        if (ready) for (glyph in activeGlyphs) {
            val icon = targets.firstOrNull { it.glyph === glyph }?.icon ?: continue
            if (!current.hasDrawnSidebarIcon(icon)) continue
            if (glyph.transitionAlpha > 0f) {
                hiddenGlyphs[glyph] = glyph.transitionAlpha
                glyph.transitionAlpha = 0f
            }
        }
    }

    fun setPresentationVisible(visible: Boolean) {
        if (presented == visible) return
        presented = visible
        if (visible) {
            if (hiddenGlyphs.isNotEmpty()) beginGlyphHandoff()
            syncPlacement()
        } else hidePane(holdGlyphs = true)
    }

    fun suspendPane() {
        resumed = false
        hidePane()
        pane?.suspendPane()
    }

    fun resumePane() {
        resumed = true
        pane?.resumePane()
        syncPlacement()
    }

    private fun tracePresentation(shown: Boolean) {
        val ownerId = owner?.let(System::identityHashCode) ?: 0
        if (ownerId == tracedOwner && targets.size == tracedTargets && shown == tracedShown) return
        tracedOwner = ownerId
        tracedTargets = targets.size
        tracedShown = shown
        HostTrace.record(activity, TraceKind.SIDEBAR_STATE, "-", ownerId, targets.size, shown.traceValue())
    }

    fun close() {
        closePane()
        restoreHiddenControls()
        restoreFollowTransparency()
        actionControls = emptyList()
    }

    private fun closePane() {
        restoreGlyphsImmediately()
        pane?.close()
        pane = null
        owner = null
        controls = emptyList()
        followButton = null
        targets = emptyList()
        nativeIconFrames.clear()
        activeGlyphs.clear()
        tracePresentation(false)
    }

    private fun hidePane(holdGlyphs: Boolean = false) {
        if (holdGlyphs && hiddenGlyphs.isNotEmpty()) beginGlyphHandoff() else restoreGlyphsImmediately()
        pane?.setPresentationVisible(false)
        tracePresentation(false)
    }

    private fun applyHiddenControls(nodes: List<View>, settings: ModuleSettings.Appearance) {
        for (control in nodes) {
            if (control.id == ids.followButton && settings.flag("hide_sidebar_follow")) {
                hiddenControls.putIfAbsent(control, HiddenControl(control, "hide_sidebar_follow", control.visibility))
                control.visibility = View.GONE
                continue
            }
            if (control.id == ids.authorLiveAvatar && settings.flag("hide_sidebar_avatar")) {
                hiddenControls.putIfAbsent(control, HiddenControl(control, "hide_sidebar_avatar", control.visibility))
                control.visibility = View.GONE
                continue
            }
            val option = if (isAlternateMusicPanel(control)) "hide_sidebar_music"
                else "hide_${(role(control) ?: continue).option}"
            if (settings.flag(option)) {
                for (target in hiddenTargets(control)) {
                    hiddenControls.putIfAbsent(target, HiddenControl(target, option, target.visibility))
                    if (target.visibility != View.GONE) target.visibility = View.GONE
                }
            }
        }
    }

    private fun hiddenTargets(control: View): List<View> = when (roles[control.id]) {
        SidebarIcon.Avatar -> listOfNotNull(
            control.findView(ids.authorAvatar),
            control.findView(ids.authorLiveAvatar),
        ).ifEmpty { listOf(control) }
        else -> listOf(control)
    }

    fun refreshHiddenControls() {
        for ((view, entry) in hiddenControls) {
            if (view.isAttachedToWindow && view.visibility == View.VISIBLE) {
                entry.visibility = View.VISIBLE
                view.visibility = View.GONE
            }
        }
    }

    private fun restoreDisabledControls(settings: ModuleSettings.Appearance, item: View?) {
        hiddenControls.values.toList().forEach { entry ->
            if (!settings.flag(entry.option) || !entry.view.isAttachedToWindow ||
                item == null || !entry.view.isInside(item)) restoreHiddenControl(entry)
        }
        if (!settings.flag("follow_translucent")) restoreFollowTransparency()
    }

    private fun restoreHiddenControls() {
        hiddenControls.values.toList().forEach(::restoreHiddenControl)
    }

    private fun restoreHiddenControl(entry: HiddenControl) {
        if (entry.view.visibility == View.GONE) entry.view.visibility = entry.visibility
        hiddenControls.remove(entry.view)
    }

    private fun hiddenControlSummary(): String = hiddenControls.values.take(8).joinToString(
        prefix = "[", postfix = "]",
    ) { entry ->
        val view = entry.view
        val resource = if (isAlternateMusicPanel(view)) "music_alternate_413"
            else runCatching { view.resources.getResourceEntryName(view.id) }.getOrNull() ?: view.id.toString()
        "$resource:${visibilityName(view)}:shown=${view.isShown}"
    }

    private fun visibilityName(view: View): String = when (view.visibility) {
        View.VISIBLE -> "VISIBLE"
        View.INVISIBLE -> "INVISIBLE"
        else -> "GONE"
    }

    private fun updateFollowTransparency(nodes: List<View>, enabled: Boolean) {
        val follow = nodes.filter { it.id == ids.followButton }
        followAlphas.keys.toList().forEach { view ->
            if (!enabled || !view.isAttachedToWindow || view !in follow) restoreFollowAlpha(view)
        }
        if (!enabled) return
        for (view in follow) {
            if (view !in followAlphas) followAlphas[view] = view.alpha
            view.alpha = followAlphas.getValue(view) * .55f
        }
    }

    private fun restoreFollowTransparency() {
        followAlphas.keys.toList().forEach(::restoreFollowAlpha)
    }

    private fun restoreFollowAlpha(view: View) {
        followAlphas.remove(view)?.let { view.alpha = it }
    }

    private fun restoreGlyphs() {
        hiddenGlyphs.forEach { (glyph, alpha) -> if (glyph.transitionAlpha == 0f) glyph.transitionAlpha = alpha }
        hiddenGlyphs.clear()
    }

    private fun restoreGlyphsImmediately() {
        handler.removeCallbacks(endGlyphHandoff)
        glyphHandoffUntil = 0L
        restoreGlyphs()
    }

    private fun beginGlyphHandoff() {
        if (hiddenGlyphs.isEmpty()) return
        handler.removeCallbacks(endGlyphHandoff)
        glyphHandoffUntil = SystemClock.uptimeMillis() + GLYPH_HANDOFF_MS
        handler.postDelayed(endGlyphHandoff, GLYPH_HANDOFF_MS)
    }

    private fun finishGlyphHandoff() {
        handler.removeCallbacks(endGlyphHandoff)
        glyphHandoffUntil = 0L
        val current = pane
        val ready = current != null && presented && current.view.isShown &&
            current.view.width > 0 && current.view.height > 0
        val iterator = hiddenGlyphs.iterator()
        while (iterator.hasNext()) {
            val (glyph, alpha) = iterator.next()
            val icon = targets.firstOrNull { it.glyph === glyph }?.icon
            val drawn = ready && icon != null && current?.hasDrawnSidebarIcon(icon) == true
            if (!drawn && glyph.transitionAlpha == 0f) {
                glyph.transitionAlpha = alpha
                iterator.remove()
            }
        }
    }

    private data class ActionFrame(val accent: Int = 0, val showNative: Boolean = false)

    private fun actionPlacement(control: View, glyph: View, container: View, density: Float): ActionPlacement? {
        targetMatrix.reset()
        glyph.transformMatrixToGlobal(targetMatrix)
        targetMatrix.postConcat(inverse)
        targetPoint[0] = glyph.width / 2f
        targetPoint[1] = glyph.height / 2f
        targetMatrix.mapPoints(targetPoint)
        val centerX = targetPoint[0]
        val centerY = targetPoint[1]
        var row = control
        var labelTop: Float? = null
        for (candidate in generateSequence(control) { it.parent as? View }.take(3)) {
            if (candidate === container || candidate.width > container.rootView.width / 3 ||
                candidate.height > 120f * density || targets.any { it.control !== control && it.control.isInside(candidate) }) break
            if (candidate === control.parent && control.top == 0 && candidate.width == control.width &&
                candidate.height > control.height) row = candidate
            val top = countTop(candidate, glyph, centerX) ?: continue
            row = candidate
            labelTop = top
            break
        }
        targetMatrix.reset()
        row.transformMatrixToGlobal(targetMatrix)
        targetMatrix.postConcat(inverse)
        val rowBounds = RectF(0f, 0f, row.width.toFloat(), row.height.toFloat())
        targetMatrix.mapRect(rowBounds)
        val capacity = SidebarActionGeometry.capacity(rowBounds.width(), rowBounds.height(), rowBounds.top,
            labelTop, density) ?: return null
        return ActionPlacement(rowBounds, centerX, centerY, labelTop, capacity)
    }

    private fun countTop(control: View, glyph: View, centerX: Float): Float? {
        var nearest: Float? = null
        targetMatrix.reset()
        control.transformMatrixToGlobal(targetMatrix)
        targetMatrix.postConcat(inverse)
        targetBox.set(0f, 0f, control.width.toFloat(), control.height.toFloat())
        targetMatrix.mapRect(targetBox)
        val minimumTop = targetBox.top + targetBox.height() * .3f
        fun visit(view: View) {
            if (view === glyph || !view.isShown || view.width <= 0 || view.height <= 0) return
            if (view is TextView && view.text.isNotBlank()) {
                targetMatrix.reset()
                view.transformMatrixToGlobal(targetMatrix)
                targetMatrix.postConcat(inverse)
                targetBox.set(0f, 0f, view.width.toFloat(), view.height.toFloat())
                targetMatrix.mapRect(targetBox)
                val tolerance = 12f * control.resources.displayMetrics.density
                if (targetBox.top > minimumTop && centerX >= targetBox.left - tolerance && centerX <= targetBox.right + tolerance) {
                    nearest = nearest?.let { minOf(it, targetBox.top) } ?: targetBox.top
                }
            }
            if (view is ViewGroup) for (index in 0 until view.childCount) visit(view.getChildAt(index))
        }
        visit(control)
        return nearest
    }

    private fun nativeActionFrame(control: View, glyph: View, icon: SidebarIcon): ActionFrame {
        val image = glyph as? ImageView ?: return ActionFrame(showNative = glyph.isSelected || control.isSelected)
        val drawable = image.drawable
        val (isAnimating, getProgress) = animationMethods.getOrPut(image.javaClass) {
            val methods = image.javaClass.methods
            methods.firstOrNull { it.name == "isAnimating" && it.parameterCount == 0 } to
                methods.firstOrNull { it.name == "getProgress" && it.parameterCount == 0 }
        }
        val animated = (drawable as? Animatable)?.isRunning == true ||
            isAnimating?.let { runCatching { it.invoke(image) == true }.getOrDefault(false) } == true
        val nativeSelected = if (icon == SidebarIcon.Collect) nativeCollectState(image) else null
        val selected = nativeSelected ?: (image.isSelected || control.isSelected || image.isActivated || control.isActivated)
        if (animated) return ActionFrame(nativeIconFrames[image]?.accent ?: 0, showNative = true)
        val progress = getProgress?.let { runCatching { (it.invoke(image) as? Number)?.toFloat() }.getOrNull() }
        if (drawable == null) return ActionFrame(showNative = selected)
        val tint = image.imageTintList?.getColorForState(image.drawableState, Color.TRANSPARENT)
        val stateIndex = drawable.current
        val before = nativeIconFrames[image]
        val compareProgress = progress?.let { (it * 40).toInt() } ?: -1
        val cached = before?.takeIf { it.drawable === drawable && it.stateIndex === stateIndex &&
            it.tint == tint && it.progress == compareProgress }
        val accent = cached?.accent ?: findNativeAccent(image, drawable).also {
            nativeIconFrames[image] = NativeIconFrame(drawable, stateIndex, tint, compareProgress, it)
        }
        val selectionAccent = if (nativeSelected == false) 0 else accent
        return ActionFrame(selectionAccent, showNative = selected && selectionAccent == 0)
    }

    private fun findNativeAccent(image: ImageView, drawable: Drawable): Int {
        if (image.drawable !== drawable || image.width <= 0 || image.height <= 0) return 0
        val bounds = drawable.copyBounds()
        if (bounds.isEmpty) return 0
        return runCatching {
            iconProbe.eraseColor(Color.TRANSPARENT)
            val save = iconCanvas.save()
            try {
                iconCanvas.scale(12f / bounds.width(), 12f / bounds.height())
                iconCanvas.translate(-bounds.left.toFloat(), -bounds.top.toFloat())
                drawable.draw(iconCanvas)
            } finally {
                iconCanvas.restoreToCount(save)
            }
            var weight = 0
            var red = 0
            var green = 0
            var blue = 0
            for (y in 0 until 12) for (x in 0 until 12) {
                val pixel = iconProbe.getPixel(x, y)
                val r = Color.red(pixel)
                val g = Color.green(pixel)
                val b = Color.blue(pixel)
                if (Color.alpha(pixel) < 120 || r < 150 || r - minOf(g, b) < 68 || b > g + 80) continue
                weight++
                red += r; green += g; blue += b
            }
            if (weight < 12) 0 else Color.rgb(red / weight, green / weight, blue / weight)
        }.getOrDefault(0)
    }

    private fun View.findGlyph(className: String, depth: Int = 0): View? {
        if (javaClass.simpleName == className ||
            generateSequence<Class<*>>(javaClass.superclass) { it.superclass }.take(4).any { it.simpleName == className }) return this
        if (this is ViewGroup && depth < 5) for (index in 0 until childCount) {
            getChildAt(index).findGlyph(className, depth + 1)?.let { return it }
        }
        return null
    }

    private fun View.findView(id: Int): View? {
        if (id == 0) return null
        if (this.id == id) return this
        if (this is ViewGroup) for (index in 0 until childCount) {
            this.getChildAt(index).findView(id)?.let { return it }
        }
        return null
    }

    private fun View.canReplaceIn(control: View): Boolean {
        var view = this
        while (true) {
            if (view.alpha <= .05f || (view.transitionAlpha < .05f && view !in hiddenGlyphs)) return false
            if (view === control) return true
            view = view.parent as? View ?: return false
        }
    }

    private fun View.isInside(ancestor: View) = generateSequence(this) { it.parent as? View }.any { it === ancestor }

    private fun nativeClickTarget(node: View): View? {
        if (node.isEnabled && node.isClickable) return node
        if (node is ViewGroup) for (index in 0 until node.childCount) {
            nativeClickTarget(node.getChildAt(index))?.let { return it }
        }
        return null
    }

    private companion object {
        const val GLYPH_HANDOFF_MS = 240L
        val MUSIC_GLYPH_CLASSES = setOf("MusicCoverView", "MusicCoverContainerLayout")
    }
}
