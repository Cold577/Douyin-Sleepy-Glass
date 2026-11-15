package io.github.cold577.sleepydouyin

import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import android.os.SystemClock

internal data class PaneDockSpec(
    val items: List<ModuleDockItem>, val selected: Int, val compact: Boolean,
    val foreground: DockForeground, val onSelect: (Int) -> Unit, val onPublish: (() -> Unit)? = null,
)

/** 41.0.0 native action bridge. Keep the original views alive for their selection,
 * navigation and badge updates; restore their presentation when the pane closes.
 * No destination, publishing operation or unread count is invented by this bridge. */
internal class HostDockBinding(val native: View, private val pane: GlassPane, private val compact: Boolean,
    private val decoration: View? = null, private val afterAction: () -> Unit) {
    private val alpha = native.alpha
    private val accessibility = native.importantForAccessibility
    private val decorationAlpha = decoration?.alpha
    private var lastRead = 0L
    private var targets = emptyList<View>()
    private var publisher: View? = null
    private var settings = ModuleSettings.Appearance()
    private var closed = false
    private val clipping = LinkedHashMap<ViewGroup, Boolean>()
    private val select: (Int) -> Unit = { index ->
        targets.getOrNull(index)?.takeIf { it.isAttachedToWindow && it.isEnabled }?.performClick()
        afterAction()
    }
    private val publish: () -> Unit = {
        publisher?.takeIf { it.isAttachedToWindow && it.isEnabled }?.performClick()
        afterAction()
    }

    fun update(appearance: ModuleSettings.Appearance, force: Boolean = false) {
        settings = appearance
        refresh(force)
    }

    fun refresh(force: Boolean = false) {
        if (closed) return
        val now = SystemClock.uptimeMillis()
        if (!force && now - lastRead < 120) return
        lastRead = now
        val nodes = ArrayList<View>()
        fun visit(node: View) {
            if (node.visibility != View.VISIBLE) return
            nodes.add(node)
            if (node is ViewGroup) for (i in 0 until node.childCount) visit(node.getChildAt(i))
        }
        visit(native)
        val entries = nodes.filter { if (compact) it.javaClass.simpleName == "HomeTopTabItemViewNew"
            else it.javaClass.name == "com.ss.android.ugc.aweme.homepage.tab.ui.bottom.BottomTab" }
            .mapNotNull { target ->
                val texts = descendants(target).filterIsInstance<TextView>()
                val label = texts.firstOrNull { it.id == if (compact) 2131414234 else 2131406590 }
                    ?: return@mapNotNull null
                val text = label.text.toString().trim()
                if (text.isEmpty()) return@mapNotNull null
                Triple(target, text, label)
            }.sortedBy { (target, _, _) ->
                IntArray(2).also { target.getLocationOnScreen(it) }[0]
            }
        if (entries.isEmpty() || (!compact && entries.size !in 3..5)) {
            releasePresentation()
            pane.setDock(null)
            return
        }
        val selected = entries.indexOfFirst { (target, _, label) ->
            target.isSelected || target.isActivated || label.isSelected || label.isActivated
        }.coerceAtLeast(0)
        val start = if (compact) (selected - 2).coerceIn(0, (entries.size - 5).coerceAtLeast(0)) else 0
        val window = if (compact) entries.drop(start).take(5) else entries
        targets = window.map { it.first }
        publisher = if (compact) null else nodes.firstOrNull {
            it.javaClass.name == "com.ss.android.ugc.aweme.tools.external.hometab.bottom.PublishButton" }
        val items = window.map { (target, label, _) ->
            val badge = descendants(target).firstOrNull { it.id == 2131408179 && it.visibility == View.VISIBLE && it.alpha > 0f }
            val count = (badge as? TextView)?.text?.toString()?.takeIf { it.matches(Regex("[0-9]{1,3}\\+?")) }
            ModuleDockItem(label, if (compact) -1 else when (label) {
                "首页" -> 0; "商城" -> 4; "消息" -> 5; "我" -> 6; "朋友" -> 8; else -> 2
            }, badge = badge != null, badgeText = count)
        }
        // The host's foreground appearance remains authoritative for black/white pages.
        pane.appearance.followForeground(window.map { it.third })
        native.alpha = 0f
        decoration?.alpha = 0f
        native.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
        if (!compact) {
            var ancestor = native.parent as? ViewGroup
            while (ancestor != null) {
                clipping.putIfAbsent(ancestor, ancestor.clipChildren)
                ancestor.clipChildren = false
                if (ancestor.javaClass.name.endsWith("MainBottomTabContainer")) break
                ancestor = ancestor.parent as? ViewGroup
            }
        }
        pane.setDock(PaneDockSpec(items, (selected - start).coerceIn(0, items.lastIndex), compact,
            if (compact) DockForeground(labelsRaised = true) else DockForeground(
                settings.raisedLabels, settings.raisedIcons, settings.raisedBadges), select,
            if (publisher != null) publish else null))
    }

    private fun releasePresentation() {
        if (native.alpha == 0f) native.alpha = alpha
        if (decoration?.alpha == 0f && decorationAlpha != null) decoration.alpha = decorationAlpha
        native.importantForAccessibility = accessibility
    }

    fun close() {
        if (closed) return
        closed = true
        releasePresentation()
        for ((node, clip) in clipping) node.clipChildren = clip
        clipping.clear()
        pane.setDock(null)
        targets = emptyList(); publisher = null
    }

    private fun descendants(root: View): List<View> {
        val nodes = ArrayList<View>()
        fun visit(node: View) {
            if (node.visibility != View.VISIBLE) return
            nodes.add(node)
            if (node is ViewGroup) for (i in 0 until node.childCount) visit(node.getChildAt(i))
        }
        visit(root)
        return nodes
    }
}
