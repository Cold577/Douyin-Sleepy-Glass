package io.github.cold577.sleepydouyin

import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import android.os.SystemClock
import org.json.JSONArray
import org.json.JSONObject

internal data class ChannelAction(val label: String, val selected: Boolean, val click: () -> Unit)
internal data class PaneDockSpec(
    val items: List<ModuleDockItem>, val selected: Int, val compact: Boolean,
    val foreground: DockForeground, val onSelect: (Int) -> Unit, val onPublish: (() -> Unit)? = null,
    val onDrawer: (() -> Unit)? = null, val settings: ModuleSettings.Appearance = ModuleSettings.Appearance(),
)

/** Retains native navigation targets and real unread counts. */
internal class HostDockBinding(val native: View, private val pane: GlassPane, private val compact: Boolean,
    private val decoration: View? = null, private val openDrawer: (() -> Unit)? = null,
    private val afterAction: () -> Unit) {
    private val alpha = native.alpha
    private val accessibility = native.importantForAccessibility
    private val decorationAlpha = decoration?.alpha
    private var lastRead = 0L
    private var targets = emptyList<View>()
    private var catalog = emptyList<Triple<View, String, TextView>>()
    private var reported = emptySet<String>()
    private var publisher: View? = null
    private var settings = ModuleSettings.Appearance()
    private var closed = false
    private var description = JSONObject().put("state", "awaiting-native-tabs")
    private var windowStart = 0
    private val select: (Int) -> Unit = { index ->
        targets.getOrNull(index)?.takeIf { it.isAttachedToWindow && it.isEnabled }?.performClick()
        afterAction()
    }
    private val publish: () -> Unit = {
        publisher?.takeIf { it.isAttachedToWindow && it.isEnabled }?.performClick()
        afterAction()
    }
    fun update(appearance: ModuleSettings.Appearance, force: Boolean = false) {
        settings = appearance; pane.setAppearance(appearance); refresh(force)
    }
    fun drawerItems(): List<ChannelAction> {
        val order = LayoutOptions.ordered(settings.options, "drawer_order")
        return catalog.filter { it.second !in settings.hiddenLabels && it.first.isEnabled }
            .sortedWith(compareBy<Triple<View, String, TextView>> {
                order.indexOf(it.second).takeIf { i -> i >= 0 } ?: Int.MAX_VALUE
            }).map { (target, label, _) -> ChannelAction(label, NativeTopTabState.selected(target) == true) {
                if (target.isAttachedToWindow && target.isEnabled) target.performClick()
                afterAction()
            } }
    }
    fun refresh(force: Boolean = false) {
        if (closed) return
        val now = SystemClock.uptimeMillis()
        if (!force && now - lastRead < 120) return
        lastRead = now
        val nodes = descendants(native)
        val entries = nodes.filter { if (compact) it.javaClass.simpleName == "HomeTopTabItemViewNew"
            else it.javaClass.name == "com.ss.android.ugc.aweme.homepage.tab.ui.bottom.BottomTab" }
            .mapNotNull { target ->
                val label = descendants(target).filterIsInstance<TextView>()
                    .firstOrNull { it.id == if (compact) 2131414234 else 2131406590 } ?: return@mapNotNull null
                val text = label.text.toString().trim()
                if (text.isEmpty()) null else Triple(target, text, label)
            }.sortedBy { (target, _, _) -> IntArray(2).also { target.getLocationOnScreen(it) }[0] }
        catalog = entries
        if (!compact) {
            val labels = entries.map { it.second }.toSet()
            if (labels.isNotEmpty() && labels != reported) { reported = labels; ModuleSettings.reportBottomLabels(native.context, labels) }
        }
        val selected = entries.filter { (target, _, label) -> if (compact) NativeTopTabState.selected(target) == true
            else target.isSelected || target.isActivated || label.isSelected || label.isActivated }
        description = JSONObject().put("items", JSONArray(entries.map { it.second })).put("selectedCount", selected.size)
        if (entries.isEmpty() || (!compact && entries.size !in 3..5) || selected.size != 1) {
            description.put("state", "native-fallback-ambiguous-selection")
            releasePresentation(); pane.setDock(null); targets = emptyList(); publisher = null
            return
        }
        val current = selected.single().first
        val hiddenBottom = LayoutOptions.ordered(settings.options, "hidden_bottom").toSet()
        val order = LayoutOptions.ordered(settings.options, "top_order")
        val visible = entries.filter { (target, label, _) ->
            if (compact) label !in settings.hiddenLabels else label !in hiddenBottom && target.visibility == View.VISIBLE
        }.let { list -> if (compact && order.isNotEmpty()) list.sortedBy {
            order.indexOf(it.second).takeIf { i -> i >= 0 } ?: Int.MAX_VALUE
        } else list }
        var window = visible
        if (compact) {
            val count = settings.number("top_count", 1, 4)
            if (settings.topMode == "collapsed") {
                val favorites = listOf("关注", "推荐").mapNotNull { name -> visible.firstOrNull { it.second == name } }
                window = (favorites + visible.filter { it.first === current } + visible).distinctBy { it.first }.take(count)
                if (visible.any { it.first === current } && window.none { it.first === current })
                    window = window.dropLast(1) + visible.first { it.first === current }
            } else {
                val index = visible.indexOfFirst { it.first === current }
                windowStart = if (index < 0) 0 else (index - count / 2).coerceIn(0, (visible.size - count).coerceAtLeast(0))
                window = visible.drop(windowStart).take(count)
            }
        }
        targets = window.map { it.first }
        publisher = if (compact || !settings.flag("publish_button")) null else nodes.firstOrNull {
            it.javaClass.name == "com.ss.android.ugc.aweme.tools.external.hometab.bottom.PublishButton" }
        val style = settings.option("bottom_style")
        val items = window.map { (target, label, _) ->
            val badge = descendants(target).firstOrNull { it.id == 2131408179 && it.visibility == View.VISIBLE && it.alpha > 0f }
            val count = (badge as? TextView)?.text?.toString()?.takeIf { it.matches(Regex("[0-9]{1,3}\\+?")) }
            val icon = if (compact || style == "text") -1 else when (label) {
                "首页" -> 0; "商城" -> 4; "朋友" -> 8; "消息" -> 5; "我" -> 6; else -> 0
            }
            // Keep the native unread state, but present messages as a red dot.
            // Match the original destination before applying a custom label.
            ModuleDockItem(LayoutOptions.renamed(settings.options, label), icon, badge != null,
                if (label == "消息") null else count,
                labelSize = if (compact) 13f else if (style == "both") 10f else 14f,
                showLabel = compact || style == "text" || style == "both",
                iconSize = if (style == "both") 22f else 26f)
        }
        pane.appearance.followForeground(window.map { it.third })
        native.alpha = 0f; decoration?.alpha = 0f
        native.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
        pane.setDock(PaneDockSpec(items, window.indexOfFirst { it.first === current }, compact,
            if (compact) DockForeground(labelsRaised = true) else DockForeground(settings.raisedLabels, settings.raisedIcons, settings.raisedBadges),
            select, if (publisher != null) publish else null, if (compact) openDrawer else null, settings))
        description.put("state", "dock").put("selected", selected.single().second)
            .put("window", JSONArray(window.map { it.second })).put("mode", if (compact) settings.topMode else style)
    }
    fun describe(): JSONObject = description
    private fun releasePresentation() {
        if (native.alpha == 0f) native.alpha = alpha
        if (decoration?.alpha == 0f && decorationAlpha != null) decoration.alpha = decorationAlpha
        native.importantForAccessibility = accessibility
    }
    fun close() { if (!closed) { closed = true; releasePresentation(); pane.setDock(null) } }
    private fun descendants(root: View): List<View> = buildList {
        fun visit(node: View) { add(node); if (node is ViewGroup) for (i in 0 until node.childCount) visit(node.getChildAt(i)) }
        visit(root)
    }
}
