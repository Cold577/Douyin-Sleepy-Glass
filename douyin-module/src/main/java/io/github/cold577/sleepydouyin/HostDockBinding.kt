package io.github.cold577.sleepydouyin

import android.graphics.Rect
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.TextView
import android.os.SystemClock
import org.json.JSONArray
import org.json.JSONObject

internal data class ChannelAction(val label: String, val selected: Boolean, val click: () -> Unit)
internal data class DockAction(val label: String, val icon: Int, val enabled: Boolean = true, val click: () -> Unit)
internal data class PaneDockSpec(
    val items: List<ModuleDockItem>, val selected: Int, val compact: Boolean,
    val foreground: DockForeground, val onSelect: (Int) -> Unit, val onPublish: (() -> Unit)? = null,
    val onDrawer: (() -> Unit)? = null, val settings: ModuleSettings.Appearance = ModuleSettings.Appearance(),
    val detachedIndex: Int = -1, val publishLabel: String = "发布", val publishSelected: Boolean = false,
    val shortcut: DockAction? = null, val onWindowSwipe: ((Int) -> Unit)? = null,
) {
    fun withInlineChannelDrawer(): PaneDockSpec {
        val open = onDrawer ?: return this
        return copy(
            items = listOf(ModuleDockItem("全部频道", 10, showLabel = false, demoIconSize = 15f)) + items,
            selected = if (selected >= 0) selected + 1 else -1,
            onSelect = { index -> if (index == 0) open() else onSelect(index - 1) },
        )
    }
}

/** Retains native navigation targets and real unread counts. */
internal class HostDockBinding(val native: View, val pane: GlassPane?, private val compact: Boolean,
    private val decoration: View? = null, private val openDrawer: (() -> Unit)? = null,
    private val afterAction: () -> Unit) {
    private val hostIds = HostResources.ids(native.resources)
    private var hiddenNativeAlpha: Float? = null
    private var hiddenAccessibility: Int? = null
    private val touchBlocker = View.OnTouchListener { _, _ -> true }
    private val blockedTouchViews = java.util.Collections.newSetFromMap(java.util.WeakHashMap<View, Boolean>())
    private fun blockNativeTouches(view: View) {
        if (blockedTouchViews.add(view)) {
            view.setOnTouchListener(touchBlocker)
        }
        if (view is ViewGroup) {
            for (i in 0 until view.childCount) blockNativeTouches(view.getChildAt(i))
        }
    }
    private var hiddenDecorationAlpha: Float? = null
    private var lastRead = 0L
    private var lastHealthyAt = 0L
    private var targets = emptyList<View>()
    private var catalog = emptyList<Triple<View, String, TextView>>()
    private var reported = emptySet<String>()
    private var publisher: View? = null
    private var quickAction: DockAction? = null
    private var quickPresentation: DockAction? = null
    private var lastClick = "none"
    private data class BadgeState(var seenAt: Long, var zeros: Int, var text: String?)
    private val unread = java.util.WeakHashMap<View, BadgeState>()
    private var settings = ModuleSettings.Appearance()
    private var closed = false
    var presenting = false
        private set
    var selectedChannel: String? = null
        private set
    private var selectedLabel: String? = null
    private var description = JSONObject().put("state", "awaiting-native-tabs")
    private var windowStart = -1
    private var windowMax = 0
    private var windowSelection: String? = null
    private val scrollWindow: (Int) -> Unit = { direction ->
        val next = (windowStart + direction).coerceIn(0, windowMax)
        if (next != windowStart) {
            windowStart = next
            refresh(force = true)
        }
    }
    private val select: (Int) -> Unit = { index ->
        val target = targets.getOrNull(index)
        val actionTarget = if (compact) target?.takeIf { !closed && it.isAttachedToWindow && it.isEnabled }
            else ownedActionTarget(target)
        val accepted = actionTarget?.performClick() == true
        lastClick = "tabIndex=$index attached=${target?.isAttachedToWindow == true} accepted=$accepted"
        if (compact || accepted && catalog.none { it.first === target && it.second == selectedLabel }) afterAction()
    }
    private val publish: () -> Unit = {
        if (ownedActionTarget(publisher)?.performClick() == true) afterAction()
    }

    private fun ownedActionTarget(target: View?): View? = target?.takeIf {
        !closed && presenting && pane?.isDockPlaced() == true && native.isAttachedToWindow &&
            it.isShown && it.isAttachedToWindow && it.isEnabled && it.getGlobalVisibleRect(Rect()) &&
            generateSequence(it) { parent -> parent.parent as? View }.takeWhile { parent -> parent !== native }
                .all { parent -> parent.alpha > 0f } &&
            generateSequence(it) { parent -> parent.parent as? View }.any { parent -> parent === native }
    }
    fun update(appearance: ModuleSettings.Appearance, force: Boolean = false) {
        settings = appearance; pane?.setAppearance(appearance); refresh(force)
    }
    fun setShortcut(action: DockAction?) {
        quickAction = action
        val previous = quickPresentation
        if (action == null) quickPresentation = null
        else if (quickPresentation?.let { it.label == action.label && it.icon == action.icon && it.enabled == action.enabled } != true) {
            // Keep the presentation callback stable while the native target changes.
            quickPresentation = DockAction(action.label, action.icon, action.enabled) {
                if (!closed && presenting && pane?.isDockPlaced() == true) quickAction?.click?.invoke()
            }
        }
        if (previous !== quickPresentation) refresh(force = true)
    }
    fun selectedDestination(): String? = selectedLabel.takeUnless { compact }
    fun isHomeDestination(): Boolean = selectedDestination() == "首页"
    fun drawerItems(): List<ChannelAction> {
        val order = LayoutOptions.ordered(settings.options, "drawer_order")
        return catalog.filter { it.second !in settings.hiddenLabels && it.first.isEnabled }
            .sortedWith(compareBy<Triple<View, String, TextView>> {
                order.indexOf(it.second).takeIf { i -> i >= 0 } ?: Int.MAX_VALUE
            }).map { (target, label, _) -> ChannelAction(LayoutOptions.renamed(settings.options, label), label == selectedChannel) {
                if (target.isAttachedToWindow && target.isEnabled) target.performClick()
                afterAction()
            } }
    }
    fun refresh(force: Boolean = false) {
        if (closed) return
        val now = SystemClock.uptimeMillis()
        if (!force && now - lastRead < 120 && (compact || !bottomSelectionChanged())) return
        lastRead = now
        val nodes = descendants(native)
        val knownLabels = if (compact) DouyinModule.NAV_LABELS else NAVIGATION_LABELS
        val entries = if (!compact) readBottomTabs(native, hostIds.bottomLabel, nodes) else nodes.filter {
            it.javaClass.simpleName == "HomeTopTabItemViewNew" &&
            generateSequence(it.parent as? View) { parent -> parent.parent as? View }
                .takeWhile { parent -> parent !== native }.all { parent -> parent.visibility == View.VISIBLE && parent.alpha > 0f }
        }
            .mapNotNull { target ->
                val labels = descendants(target).filterIsInstance<TextView>()
                val label = labels
                    .firstOrNull { it.id == (if (compact) hostIds.topLabel else hostIds.bottomLabel) &&
                        it.text.toString().trim() in knownLabels }
                    ?: labels.firstOrNull { it.text.toString().trim() in knownLabels }
                    ?: return@mapNotNull null
                val text = label.text.toString().trim()
                if (text.isEmpty()) null else Triple(target, text, label)
            }.sortedBy { (target, _, _) -> IntArray(2).also { target.getLocationOnScreen(it) }[0] }
        fun visibleTab(entry: Triple<View, String, TextView>): Boolean =
            entry.first.isShown && entry.first.alpha > 0f
        val selections = sequence {
            if (compact) {
                yield(entries.filter { NativeTopTabState.selected(it.first) == true })
                if (hostIds.homeFeedPager != 0) yield(entries.filter { NativeTopTabState.selected(it.first, styled = true) == true })
            }
            yield(entries.filter { (target, _, label) -> target.isSelected || label.isSelected })
            yield(entries.filter { (target, _, label) -> target.isActivated || label.isActivated })
        }
        val selected = selections.map { candidates ->
            candidates.filter(::visibleTab).ifEmpty { candidates }
        }.firstOrNull { candidates ->
            val first = candidates.firstOrNull() ?: return@firstOrNull false
            candidates.all { if (compact) it.second == first.second else it.first === first.first }
        }.orEmpty()
        val selectedEntry = selected.firstOrNull()
        val nextCatalog = if (compact) entries.groupBy { it.second }.values.map { copies ->
            copies.firstOrNull { it === selectedEntry } ?: copies.firstOrNull(::visibleTab) ?: copies.first()
        } else entries
        if (!compact) {
            val labels = entries.map { it.second }.toSet()
            if (labels.isNotEmpty() && labels != reported) { reported = labels; ModuleSettings.reportBottomLabels(native.context, labels) }
        }
        val activeLabel = selectedEntry?.second
        description = JSONObject().put("items", JSONArray(entries.map { it.second }))
            .put("tabViews", nodes.count { it.javaClass.simpleName == "BottomTab" })
            .put("labelMatches", entries.size).put("selectedCount", selected.size)
        if (pane == null) {
            catalog = nextCatalog
            if (nextCatalog.isNotEmpty()) lastHealthyAt = now
            selectedChannel = activeLabel?.takeIf { it in DouyinModule.NAV_LABELS }
                ?: selectedChannel?.takeIf { label -> catalog.any { it.second == label } }
            if (compact && (settings.topMode == "hidden" ||
                    catalog.isNotEmpty() && catalog.all { it.second in settings.hiddenLabels })) {
                presenting = true
                syncNativePresentation()
                description.put("state", "channels-hidden")
            } else {
                releasePresentation()
                description.put("state", "native-channels")
            }
            description.put("selected", selectedChannel ?: JSONObject.NULL)
            return
        }
        if (compact && nextCatalog.none { it.first.isEnabled && visibleTab(it) }) {
            val hiddenBySettings = settings.topMode == "hidden" ||
                nextCatalog.isNotEmpty() && nextCatalog.all { it.second in settings.hiddenLabels }
            if (hiddenBySettings) {
                catalog = nextCatalog
                lastHealthyAt = now
                targets = emptyList()
                presenting = true
                syncNativePresentation()
                pane.setDock(null)
                description.put("state", "channels-hidden")
                return
            }
            if (presenting && now - lastHealthyAt <= TRANSITION_GRACE_MS) {
                // Douyin fades the channel items during page switches; keep the
                // native bar hidden until the catalog is really gone.
                syncNativePresentation()
                description.put("state", "dock-retained-transition")
                return
            }
            releasePresentation()
            pane.setDock(null)
            catalog = nextCatalog
            targets = emptyList()
            selectedChannel = activeLabel?.takeIf { it in DouyinModule.NAV_LABELS }
                ?: selectedChannel?.takeIf { label -> catalog.any { it.second == label } }
            description.put("state", "native-fallback-incomplete-catalog")
            return
        }
        val canShowUnselected = canShowUnselectedCompactDock(
            compact = compact,
            hasHomeFeedPager = hostIds.homeFeedPager != 0,
            channelCount = nextCatalog.size,
            drawerEnabled = settings.flag("top_drawer"),
        )
        if (entries.isEmpty() || (!compact && !isDistinctBottomCatalog(entries.map { it.second })) ||
            (compact && selectedEntry == null && !canShowUnselected)) {
            if (compact && presenting && native.isAttachedToWindow &&
                now - lastHealthyAt <= TRANSITION_GRACE_MS && targets.any { it.isAttachedToWindow }) {
                description.put("state", "dock-retained")
                syncNativePresentation()
                return
            }
            description.put("state", if (compact) "native-fallback-ambiguous-selection" else "native-fallback-incomplete-catalog")
            releasePresentation(); pane.setDock(null)
            catalog = emptyList(); targets = emptyList(); publisher = null
            selectedLabel = null; selectedChannel = null
            return
        }
        catalog = nextCatalog
        val current = selectedEntry?.first ?: catalog.firstOrNull { it.second == selectedChannel }?.first
        if (!compact) selectedLabel = activeLabel?.takeIf { it in NAVIGATION_LABELS }
        if (activeLabel != null) {
            selectedChannel = activeLabel.takeIf { compact && it in DouyinModule.NAV_LABELS }
        }
        val hiddenBottom = LayoutOptions.ordered(settings.options, "hidden_bottom").toSet()
        val profile = entries.firstOrNull { it.second == "我" && it.first.visibility == View.VISIBLE && it.first.isEnabled }?.first
        val profileButton = !compact && settings.flag("publish_button") && settings.flag("publish_as_profile") && profile != null
        val order = LayoutOptions.ordered(settings.options, "top_order")
        val visible = catalog.filter { (target, label, _) ->
            if (compact) label !in settings.hiddenLabels else label !in hiddenBottom &&
                !(profileButton && label == "我") && target.visibility == View.VISIBLE
        }.let { list -> if (compact && order.isNotEmpty()) list.sortedBy {
            order.indexOf(it.second).takeIf { i -> i >= 0 } ?: Int.MAX_VALUE
        } else list }
        var window = visible
        if (compact) {
            val count = settings.number("top_count", 1, 4)
            if (settings.topMode == "collapsed") {
                val index = visible.indexOfFirst { it.first === current }
                windowMax = (visible.size - count).coerceAtLeast(0)
                if (windowStart < 0) windowStart = (index - count / 2).coerceIn(0, windowMax)
                windowStart = windowStart.coerceIn(0, windowMax)
                if (activeLabel != null && activeLabel != windowSelection && index >= 0) {
                    if (index < windowStart) windowStart = index
                    if (index >= windowStart + count) windowStart = index - count + 1
                }
                if (activeLabel != null) windowSelection = activeLabel
                window = visible.drop(windowStart).take(count)
            } else {
                val index = visible.indexOfFirst { it.first === current }
                windowStart = (if (index < 0) windowStart else index - count / 2)
                    .coerceIn(0, (visible.size - count).coerceAtLeast(0))
                window = visible.drop(windowStart).take(count)
            }
        }
        if (compact && window.isEmpty()) {
            if (visible.isEmpty()) {
                presenting = true
                syncNativePresentation()
            } else releasePresentation()
            pane.setDock(null)
            targets = emptyList()
            return
        }
        targets = window.map { it.first }
        publisher = if (compact || !settings.flag("publish_button")) null else if (profileButton) profile else nodes.firstOrNull {
            it.javaClass.name == "com.ss.android.ugc.aweme.tools.external.hometab.bottom.PublishButton" }
        if (!compact && targets.isEmpty() && publisher == null && quickPresentation == null) {
            releasePresentation(); pane.setDock(null)
            description.put("state", "native-fallback-no-visible-actions")
            return
        }
        val style = settings.option("bottom_style")
        val iconSize = if (!compact && style == "both") GlasmioDockGeometry.ICON_SIZE_DP else 20f
        val badgeCandidates = if (compact) emptyList() else nodes.filter { it.id == hostIds.unreadBadge || isBadgeNode(it) }
        val items = window.map { (target, label, _) ->
            val badge = if (compact) null else readBadge(target, badgeCandidates, now)
            val icon = if (compact || style == "text") -1 else when (label) {
                "首页" -> 0; "商城", "团购" -> 4; "朋友" -> 8; "消息" -> 5; "我" -> 6; else -> 0
            }
            // Keep the native unread state, but present every count as a plain red dot.
            // Match the original destination before applying a custom label.
            ModuleDockItem(LayoutOptions.renamed(settings.options, label), icon, badge != null,
                null,
                labelSize = if (compact) 12.5f else if (style == "both") 10f else 14f,
                showLabel = compact || style == "text" || style == "both",
                iconSize = iconSize,
                labelGap = if (compact) 2f else 1f,
                demoIconSize = if (compact) null else iconSize,
                destinationKey = label)
        }
        pane.appearance.followForeground(window.map { it.third })
        lastHealthyAt = now
        presenting = true
        pane.setDock(PaneDockSpec(items, window.indexOfFirst { it.first === current }, compact,
            if (compact) DockForeground(labelsRaised = true) else DockForeground(settings.raisedLabels, settings.raisedIcons, settings.raisedBadges),
            select, if (publisher != null) publish else null, if (compact && settings.flag("top_drawer")) openDrawer else null, settings,
            detachedIndex = if (compact) -1 else window.indexOfFirst { it.second == "我" },
            publishLabel = if (profileButton) "个人主页" else "发布",
            publishSelected = profileButton && current === profile,
            shortcut = if (!compact && settings.flag("shortcut_enabled")) quickPresentation else null,
            onWindowSwipe = if (compact && settings.topMode == "collapsed") scrollWindow else null))
        syncNativePresentation()
        description.put("state", if (selectedEntry == null) "dock-awaiting-selection" else "dock")
            .put("selected", activeLabel ?: JSONObject.NULL)
            .put("window", JSONArray(window.map { it.second })).put("mode", if (compact) settings.topMode else style)
            .put("shortcut", quickPresentation?.label).put("shortcutEnabled", quickPresentation?.enabled ?: false)
    }
    fun describe(): JSONObject = JSONObject(description.toString())
        .put("panePresented", pane?.view?.visibility == View.VISIBLE)
        .put("nativeAlpha", native.alpha.finiteDiagnosticValue() ?: JSONObject.NULL)
        .put("lastClick", lastClick)
    private fun bottomSelectionChanged(): Boolean {
        fun uniqueSelection(activated: Boolean): String? {
            var candidate: String? = null
            for ((target, label, text) in catalog) {
                val marked = if (activated) target.isActivated || text.isActivated else target.isSelected || text.isSelected
                if (!marked || target.alpha <= 0f || !target.isShown) continue
                if (candidate != null) return null
                candidate = label
            }
            return candidate
        }
        val candidate = uniqueSelection(false) ?: uniqueSelection(true)
        return candidate != null && candidate != selectedLabel
    }

    private fun isBadgeNode(node: View): Boolean {
        val name = node.javaClass.simpleName
        return node is TextView && node.text?.toString()?.trim()?.matches(BADGE_COUNT) == true ||
            name.contains("Badge", ignoreCase = true) || name.contains("RedDot", ignoreCase = true) ||
            name.contains("RedPoint", ignoreCase = true)
    }

    private fun readBadge(target: View, candidates: List<View>, now: Long): BadgeState? {
        val visibleToNative: (View) -> Boolean = { node ->
            generateSequence<View>(node) { it.parent as? View }
                .takeWhile { it !== native }.all { it.visibility == View.VISIBLE && it.alpha > 0f }
        }
        // The mapped resource can move between Douyin builds. Fall back to a small visible
        // dot/counter inside the tab so the red dot survives resource drift. Some layouts
        // keep DuxBadgeView beside the tab instead of under it, so also map a visible badge
        // by its on-screen overlap with the friend/navigation target.
        val children = descendants(target)
        val badge = children.firstOrNull { node ->
            node.id == hostIds.unreadBadge && visibleToNative(node)
        } ?: children.firstOrNull { node ->
            node !== target && isBadgeNode(node) && visibleToNative(node) && Rect().let { node.getGlobalVisibleRect(it) }
        } ?: candidates.firstOrNull { node ->
            node.id == hostIds.unreadBadge && visibleToNative(node) &&
                overlapsNavigationTarget(node, target)
        } ?: candidates.firstOrNull { node ->
            node.id == hostIds.unreadBadge && visibleToNative(node) &&
                containsNavigationTarget(node, target)
        } ?: candidates.firstOrNull { node ->
            node !== target && isBadgeNode(node) && visibleToNative(node) &&
                Rect().let { node.getGlobalVisibleRect(it); it.width() > 0 && it.height() > 0 } &&
                overlapsNavigationTarget(node, target)
        }
        if (badge == null) return null
        val text = (badge as? TextView)?.text?.toString()?.trim()
        val positive = text?.matches(BADGE_COUNT) == true
        val active = text.isNullOrEmpty() || positive
        val previous = unread[target]
        if (active) return (previous ?: BadgeState(now, 0, null).also { unread[target] = it }).apply {
            seenAt = now; zeros = 0; this.text = text?.takeIf { positive }
        }
        if (previous != null) {
            previous.zeros++
            if (previous.zeros < 3 || now - previous.seenAt < 1500) return previous
            unread.remove(target)
        }
        return null
    }

    private fun containsNavigationTarget(node: View, target: View): Boolean {
        var current: View? = target
        while (current != null && current !== native) {
            if (current === node) return true
            current = current.parent as? View
        }
        return false
    }

    private fun overlapsNavigationTarget(node: View, target: View): Boolean {
        val targetOrigin = IntArray(2)
        val nodeOrigin = IntArray(2)
        target.getLocationOnScreen(targetOrigin)
        node.getLocationOnScreen(nodeOrigin)
        val nodeWidth = node.width.takeIf { it > 0 } ?: return false
        val nodeHeight = node.height.takeIf { it > 0 } ?: return false
        val nodeCenterX = nodeOrigin[0] + nodeWidth / 2f
        val nodeCenterY = nodeOrigin[1] + nodeHeight / 2f
        val horizontalRoom = target.width * .55f
        val verticalRoom = target.height * .75f
        return nodeCenterX >= targetOrigin[0] - horizontalRoom &&
            nodeCenterX <= targetOrigin[0] + target.width + horizontalRoom &&
            nodeCenterY >= targetOrigin[1] - verticalRoom &&
            nodeCenterY <= targetOrigin[1] + target.height + verticalRoom
    }

    fun syncNativePresentation() {
        if (!presenting || !native.isAttachedToWindow || (!compact && pane?.isDockPlaced() != true)) {
            restoreNativePresentation()
            return
        }
        if (native.alpha > 0f) {
            hiddenNativeAlpha = native.alpha
            native.alpha = 0f
        }
        if (decoration != null && decoration.alpha > 0f) {
            hiddenDecorationAlpha = decoration.alpha
            decoration.alpha = 0f
        }
        if (native.importantForAccessibility != View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS) {
            hiddenAccessibility = native.importantForAccessibility
            native.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
        }
        blockNativeTouches(native)
    }

    private fun restoreNativePresentation() {
        if (native.alpha == 0f) hiddenNativeAlpha?.let { native.alpha = it }
        if (decoration?.alpha == 0f) hiddenDecorationAlpha?.let { decoration.alpha = it }
        if (native.importantForAccessibility == View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS) {
            hiddenAccessibility?.let { native.importantForAccessibility = it }
        }
        hiddenNativeAlpha = null
        hiddenDecorationAlpha = null
        hiddenAccessibility = null
        blockedTouchViews.forEach { it.setOnTouchListener(null) }
        blockedTouchViews.clear()
    }

    private fun releasePresentation() {
        presenting = false
        restoreNativePresentation()
    }
    fun close() {
        if (!closed) {
            closed = true
            releasePresentation()
            pane?.setDock(null)
        }
    }
    data class BottomLayout(val container: FrameLayout, val controls: ViewGroup)

    companion object {
        private val NAVIGATION_LABELS = setOf("首页", "商城", "朋友", "消息", "我", "团购")
        private val BADGE_COUNT = Regex("[1-9][0-9]{0,2}\\+?")
        // A page switch can leave every channel item invisible for a few frames.
        private const val TRANSITION_GRACE_MS = 600L

        private fun descendants(root: View): List<View> = buildList {
            fun visit(node: View) {
                add(node)
                if (node is ViewGroup) for (index in 0 until node.childCount) visit(node.getChildAt(index))
            }
            visit(root)
        }

        fun readBottomTabs(native: View, labelId: Int, nodes: List<View> = descendants(native)): List<Triple<View, String, TextView>> {
            val bounds = Rect()
            val origin = IntArray(2)
            val tabs = nodes.filter { tab ->
                tab.javaClass.simpleName == "BottomTab" && tab.isShown && tab.getGlobalVisibleRect(bounds) &&
                    generateSequence(tab) { it.parent as? View }.takeWhile { it !== native }.all { it.alpha > 0f }
            }
            return tabs.map { target ->
                val labels = descendants(target).filterIsInstance<TextView>().filter { it.text.toString().trim() in NAVIGATION_LABELS }
                val label = labels.firstOrNull { it.id == labelId } ?: labels.firstOrNull() ?: return emptyList()
                Triple(target, label.text.toString().trim(), label)
            }.sortedBy { (target, _, _) -> target.getLocationOnScreen(origin); origin[0] }
        }

        fun findBottomLayout(bar: FrameLayout, minimumWidth: Int, maximumHeight: Int): BottomLayout? {
            if (minimumWidth <= 0 || bar.width < minimumWidth || bar.height !in 1..maximumHeight) return null
            fun hostNodes(node: View): Sequence<View> = sequence {
                if (!node.isShown || node.tag?.toString()?.startsWith("sleepy-independent-pane-") == true) return@sequence
                yield(node)
                if (node is ViewGroup) for (index in 0 until node.childCount) yieldAll(hostNodes(node.getChildAt(index)))
            }
            val tabViews = hostNodes(bar).filter { it.javaClass.simpleName == "BottomTab" }.take(6).toList()
            if (tabViews.size !in 3..5 || tabViews.any { !it.isClickable }) return null
            val labels = tabViews.map { tab ->
                hostNodes(tab).filterIsInstance<TextView>().firstOrNull { it.text.toString().trim() in NAVIGATION_LABELS }
                    ?.text?.toString()?.trim() ?: return null
            }
            if (!matchesBottomLabels(labels)) return null
            val controls = generateSequence(tabViews.first().parent as? ViewGroup) { it.parent as? ViewGroup }
                .takeWhile { it !== bar }.firstOrNull { parent ->
                    parent.width >= minimumWidth && parent.height in 1..bar.height && tabViews.all { tab ->
                        generateSequence(tab.parent as? View) { it.parent as? View }.any { it === parent }
                    }
                } ?: return null
            val container = generateSequence(controls.parent as? ViewGroup) { it.parent as? ViewGroup }
                .filterIsInstance<FrameLayout>().firstOrNull { it.width >= minimumWidth && it.height in 1..bar.height }
                ?: return null
            return BottomLayout(container, controls)
        }

        internal fun matchesBottomLabels(labels: List<String>): Boolean = isDistinctBottomCatalog(labels) &&
            "首页" in labels && "我" in labels

        internal fun isDistinctBottomCatalog(labels: List<String>): Boolean = labels.size in 3..5 &&
            labels.toSet().size == labels.size && labels.all { it in NAVIGATION_LABELS }
    }
}

internal fun canShowUnselectedCompactDock(
    compact: Boolean,
    hasHomeFeedPager: Boolean,
    channelCount: Int,
    drawerEnabled: Boolean,
): Boolean = compact && hasHomeFeedPager &&
    (channelCount >= 2 || channelCount == 1 && drawerEnabled)
