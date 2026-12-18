package io.github.cold577.sleepydouyin

import android.graphics.Color
import android.graphics.Rect
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.RelativeLayout
import java.lang.ref.WeakReference
import java.util.WeakHashMap

internal fun inboxDockOcclusion(visibleBottom: Int, dockTop: Int, gap: Int, maxClearance: Int): Int {
    return (visibleBottom - dockTop + gap).coerceIn(0, maxClearance.coerceAtLeast(0))
}

internal fun listCoversDockBackdrop(listTop: Int, listBottom: Int, dockTop: Int, dockBottom: Int, tolerance: Int): Boolean =
    dockBottom > dockTop && listBottom > listTop && tolerance >= 0 &&
        listTop <= dockTop + tolerance && listBottom >= dockBottom - tolerance

/** Extend the home feed behind the Dock while retaining native rules for restoration. */
internal class FeedEdgeLayout(private val audit: (String) -> Unit = {},
    private val onViewportWrite: (pager: View, mapped: Boolean, restoring: Boolean, anchor: Int) -> Unit = { _, _, _, _ -> }) {
    private val fills = WeakHashMap<View, Drawable>()
    private val pageSpacers = WeakHashMap<View, Drawable>()
    private val alphas = WeakHashMap<View, Float>()
    private data class LegacyPagerRules(val params: RelativeLayout.LayoutParams, val above: Int, val alignBottom: Int)
    private val rules = WeakHashMap<View, LegacyPagerRules>()
    private val margins = WeakHashMap<View, Int>()
    private val appliedMargins = WeakHashMap<View, Int>()
    private val reservedMargins = WeakHashMap<View, Int>()
    private var homeViewport: HomeViewport? = null
    private var pageInset: PageInset? = null
    private data class InboxClearance(val view: View, var nativePadding: Int, var appliedPadding: Int)
    private var inboxClearance: InboxClearance? = null
    private data class GrouponViewport(
        val owner: View,
        val params: FrameLayout.LayoutParams,
        val height: Int,
        val margin: Int,
        val parent: FrameLayout,
        val padding: Int,
        val clip: Boolean,
        var targetHeight: Int,
    )
    private var grouponViewport: GrouponViewport? = null
    var pageInsetStatus = "inactive"
        private set
    private data class PageInset(val list: View, val owner: View?, val padding: Padding, val clip: Boolean,
        val reserve: Int, val release: () -> Unit)
    private class HomeViewport(
        pager: View,
        spacer: View,
        val params: ViewGroup.LayoutParams,
        val readRule: (Int) -> Int,
        val writeRule: (Int, Int) -> Unit,
    ) {
        val pager = WeakReference(pager)
        val spacer = WeakReference(spacer)
        val spacerAlpha = spacer.alpha
        val above = readRule(RelativeLayout.ABOVE)
        val alignBottom = readRule(RelativeLayout.ALIGN_PARENT_BOTTOM)
        val bottomMargin = (params as? ViewGroup.MarginLayoutParams)?.bottomMargin ?: 0
        var clearedMargin = false
    }
    private val headerTranslations = WeakHashMap<View, Float>()
    private val playerControlTranslations = WeakHashMap<View, Float>()
    private data class Padding(val left: Int, val top: Int, val right: Int, val bottom: Int)
    private val paddings = WeakHashMap<View, Padding>()
    private val clipping = WeakHashMap<ViewGroup, Boolean>()

    private fun isFeedSeek(candidate: View, bottom: FrameLayout): Boolean =
        candidate.javaClass.simpleName == "ProSeekBarView" &&
            candidate.id == HostResources.ids(candidate.resources).feedSeek &&
            candidate.width >= bottom.width / 2 && candidate.isShown &&
            Rect().let { candidate.getGlobalVisibleRect(it) }

    /** Reserve space for the seek control as well as its gaps in the feed foreground. */
    fun seekForegroundInset(nodes: List<View>, bottom: FrameLayout): Int {
        if (bottom.height <= 0) return 0
        val seek = nodes.firstOrNull { isFeedSeek(it, bottom) } ?: return 0
        val gap = (16 * bottom.resources.displayMetrics.density).toInt()
        return seek.height + 2 * gap
    }

    /** Keep the native seek control clear of the replacement Dock even during player
     * touch/animation frames, when the broader feed viewport mutation is frozen. */
    fun applySeekBar(nodes: List<View>, bottom: FrameLayout, dockTop: Int) {
        if (bottom.height <= 0) return
        // Douyin 41.0.0 exposes ProSeekBarView (id weu) as a feed overlay; the
        // diagnostic confirms it can be outside the bottom-tab host's child tree even
        // though its screen bounds overlap the Dock. Match by its exact class/resource
        // identity and actual screen geometry, not by ancestry to MainBottomTabContainer.
        val seekGap = (16 * bottom.resources.displayMetrics.density).toInt()
        for (seek in nodes.filter { isFeedSeek(it, bottom) }) {
            val original = playerControlTranslations.getOrPut(seek) { seek.translationY }
            // Compute from the unshifted geometry and always assign an absolute target.
            // Incrementing from the already translated/clipped visible rect each scan
            // caused oscillation when the host re-laid out or clipped the seek view.
            val location = IntArray(2)
            seek.getLocationOnScreen(location)
            val unshiftedBottom = location[1] + seek.height - (seek.translationY - original).toInt()
            val targetBottom = dockTop - seekGap
            val requiredOffset = minOf(0, targetBottom - unshiftedBottom)
            val expected = original + requiredOffset
            if (kotlin.math.abs(seek.translationY - expected) >= 0.5f) {
                audit("seek weu baseBottom=$unshiftedBottom targetBottom=$targetBottom translation ${seek.translationY} -> $expected")
                seek.translationY = expected
            }
        }
    }

    fun applyBottomChrome(nodes: List<View>, bottom: FrameLayout, container: FrameLayout) {
        val hostIds = HostResources.ids(bottom.resources)
        var ancestor: View? = container
        while (ancestor != null) {
            ancestor.background?.takeIf { hostIds.homeFeedPager != 0 || it is ColorDrawable }?.let {
                fills[ancestor] = it
                ancestor.background = null
            }
            if (ancestor === bottom) break
            ancestor = ancestor.parent as? View
        }
        // Separate host-owned bottom mask/divider live outside the backdrop image.
        for (mask in nodes.filter { it.id == hostIds.bottomMask || it.id == hostIds.bottomDivider ||
            it.id == hostIds.bottomTabLine413 && it.parent === bottom.parent && it.width == bottom.width &&
                it.javaClass.name == "com.ss.android.ugc.aweme.feed.ui.visibility.VisibilityControlledView" }) hide(mask)
    }

    fun restoreBottomChrome() {
        for ((view, fill) in fills) if (view.background == null) view.background = fill
        for ((view, alpha) in alphas) if (view.alpha == 0f) view.alpha = alpha
        fills.clear(); alphas.clear()
    }

    fun apply(nodes: List<View>, bottom: FrameLayout, navigationInset: Int = 0,
        controlDrop: Boolean = false, seekInset: Int = 0, dockRise: Int = 0, activeFeedPager: View? = null,
        homeContent: Boolean = true, activePageList: View? = null, activePageHost: View? = null, pageKind: String? = null) {
        val hostIds = HostResources.ids(bottom.resources)
        val height = bottom.height
        if (height <= 0) return
        if (hostIds.homeFeedPager != 0) {
            extendGrouponViewport(activePageHost.takeIf { pageKind == "团购" }, hostIds, bottom)
            val inbox = if (pageKind == "消息" && hostIds.inboxHost413 != 0) {
                nodes.firstOrNull { it.id == hostIds.inboxHost413 && it.isShown }
            } else null
            val inboxList = inbox?.let { host ->
                nodes.firstOrNull { it.javaClass.name == INBOX_LIST && it.isShown && within(it, host) }
            }
            applyPageInset(inboxList ?: activePageList, inbox ?: activePageHost, bottom, navigationInset, dockRise, pageKind)
        }
        // C2's refresh host reserves opaque bands outside the RecyclerView. Move
        // those insets into the scrolling list so cards can pass behind both bars.
        for (list in nodes.filter { it.javaClass.name == "com.ss.android.ugc.aweme.o.c2feed.core.ui.C2FeedRecyclerView" }) {
            val refresh = generateSequence(list.parent as? View) { it.parent as? View }
                .firstOrNull { it.javaClass.name in setOf(
                    "com.ss.android.ugc.aweme.views.DoubleBallSwipeRefreshLayout",
                    "com.bytedance.ies.ugc.aweme.hangout.feed.widget.CustomSwipeRefreshLayout") }
                ?: continue
            val padding = paddings.getOrPut(refresh) { Padding(refresh.paddingLeft, refresh.paddingTop, refresh.paddingRight, refresh.paddingBottom) }
            val original = paddings.getOrPut(list) { Padding(list.paddingLeft, list.paddingTop, list.paddingRight, list.paddingBottom) }
            setPadding(refresh, padding.left, 0, padding.right, 0)
            setPadding(list, original.left, original.top + padding.top, original.right,
                original.bottom + padding.bottom + navigationInset + dockRise)
            if (refresh.javaClass.name == "com.bytedance.ies.ugc.aweme.hangout.feed.widget.CustomSwipeRefreshLayout") {
                // The experience search header is a sibling of the list. Keep its
                // original visual/touch position while the list gains edge coverage.
                for (header in nodes.filter { it.id == hostIds.experienceHeader && within(it, refresh) }) {
                    val translation = headerTranslations.getOrPut(header) { header.translationY }
                    val expected = translation + padding.top
                    if (header.translationY != expected) header.translationY = expected
                }
            }
            (list as? ViewGroup)?.let {
                clipping.putIfAbsent(it, it.clipToPadding)
                if (it.clipToPadding) it.clipToPadding = false
            }
        }
        // The mall reserves space with a margin on a page host. Move the inset to
        // the scrolling content so its final row remains reachable above the bar.
        for (host in nodes.takeIf { hostIds.homeFeedPager == 0 }.orEmpty()) {
            val mall = host.id == hostIds.mallPage && (host.parent as? View)?.id == hostIds.mallHost
            if (!mall) continue
            val params = host.layoutParams as? ViewGroup.MarginLayoutParams ?: continue
            val inset = reservedMargins.getOrPut(host) { params.bottomMargin }
            if (inset !in 1..height * 2) continue
            val lists = nodes.filter { within(it, host) && it.javaClass.name == MALL_LIST }
            if (lists.isEmpty()) continue
            if (params.bottomMargin != 0) { params.bottomMargin = 0; host.layoutParams = params }
            for (list in lists) {
                val padding = paddings.getOrPut(list) { Padding(list.paddingLeft, list.paddingTop, list.paddingRight, list.paddingBottom) }
                setPadding(list, padding.left, padding.top, padding.right, padding.bottom + inset + navigationInset + dockRise)
                allowContentInPadding(list)
            }
        }
        // The profile fills the screen. Reserve the floating Dock at the end
        // of its list so the footer can scroll above it, while retaining edge coverage.
        for (list in nodes.filter { hostIds.homeFeedPager == 0 && it.javaClass.name == PROFILE_LIST }) {
            val padding = paddings.getOrPut(list) { Padding(list.paddingLeft, list.paddingTop, list.paddingRight, list.paddingBottom) }
            val gap = (12 * list.resources.displayMetrics.density).toInt()
            setPadding(list, padding.left, padding.top, padding.right, padding.bottom + height + navigationInset + dockRise + gap)
            allowContentInPadding(list)
        }
        // Groupon uses another page host with the same reserved bottom inset.
        for (page in nodes.filter { hostIds.homeFeedPager == 0 && it.id == hostIds.grouponPage &&
            it.javaClass.name == "com.bytedance.locallife.groupon.container.ui.NearbyFragmentTouchEventLayout" }) {
            val host = page.parent as? FrameLayout ?: continue
            if ((host.parent as? View)?.id != hostIds.grouponHost) continue
            val original = paddings.getOrPut(host) { Padding(host.paddingLeft, host.paddingTop, host.paddingRight, host.paddingBottom) }
            if (original.bottom !in 1..height * 2) continue
            setPadding(host, original.left, original.top, original.right, 0)
            for (list in nodes.filter { within(it, page) &&
                it.javaClass.name == "com.bytedance.locallife.groupon.guesslike.contain.GuessLikeRecyclerView" }) {
                val padding = paddings.getOrPut(list) { Padding(list.paddingLeft, list.paddingTop, list.paddingRight, list.paddingBottom) }
                setPadding(list, padding.left, padding.top, padding.right, padding.bottom + original.bottom + navigationInset)
                (list as? ViewGroup)?.let {
                    clipping.putIfAbsent(it, it.clipToPadding)
                    if (it.clipToPadding) it.clipToPadding = false
                }
            }
            for (coupon in nodes.filter { it.id == hostIds.grouponCoupon && within(it, page) }) insetForeground(coupon, original.bottom + navigationInset)
        }
        val homePager = activeFeedPager?.takeIf { homeContent && it in nodes }
        for (pager in listOfNotNull(homePager)) {
            val parent = pager.parent as? ViewGroup ?: continue
            if (parent.id != hostIds.feedPagerParent) continue
            val space = parent.findViewById<View>(hostIds.bottomSpace)?.takeIf { it.parent === parent } ?: continue
            if (hostIds.homeFeedPager != 0) {
                if (homeBottomSpace(pager, hostIds) !== space || !anchorHomePager(pager, space)) continue
            } else {
                val params = pager.layoutParams as? RelativeLayout.LayoutParams ?: continue
                val above = params.getRule(RelativeLayout.ABOVE)
                val alignBottom = params.getRule(RelativeLayout.ALIGN_PARENT_BOTTOM)
                val applied = rules[pager]?.takeIf { it.params === params && it.above == space.id }
                if (above != space.id && (above != 0 || alignBottom != RelativeLayout.TRUE || applied == null)) continue
                if (above != 0 || alignBottom == 0) {
                    if (applied == null) rules[pager] = LegacyPagerRules(params, above, alignBottom)
                    onViewportWrite(pager, false, false, space.id)
                    params.removeRule(RelativeLayout.ABOVE)
                    params.addRule(RelativeLayout.ALIGN_PARENT_BOTTOM)
                    pager.layoutParams = params
                }
            }
            for (foreground in nodes.filter { it.id == hostIds.feedForeground && within(it, pager) }) {
                insetForeground(foreground, if (controlDrop) navigationInset else height + navigationInset + dockRise + seekInset)
            }
            for (caption in nodes.filter { it.id == hostIds.liveCaption && within(it, pager) }) {
                val liveItem = generateSequence(caption.parent as? View) { it.parent as? View }
                    .firstOrNull { it.javaClass.name == "com.ss.android.ugc.aweme.feed.ui.LivePreviewFrameLayout" }
                    ?: continue
                val slot = caption.parent as? FrameLayout ?: continue
                if (within(slot, liveItem)) insetForeground(slot, if (controlDrop) navigationInset else height + navigationInset + dockRise)
            }
            // Native tiny corner masks were anchored above the old opaque bottom space.
            for (i in 0 until parent.childCount) {
                val child = parent.getChildAt(i)
                val childParams = child.layoutParams as? RelativeLayout.LayoutParams ?: continue
                if (child.id == View.NO_ID && child.width in 1..32 && child.height in 1..32 &&
                    childParams.getRule(RelativeLayout.ABOVE) == hostIds.bottomSpace) hide(child)
            }
        }
    }

    fun applyPageSpacer(nodes: List<View>, bottom: View?, page: View?, pageKind: String?, navigationInset: Int) {
        val bar = bottom?.let(ScreenGeometry::bounds)
        val ids = bottom?.let { HostResources.ids(it.resources) }
        if (bar == null || ids == null || ids.homeFeedPager == 0 || ids.bottomSpace == 0) {
            restorePageSpacers()
            return
        }
        val tolerance = (3 * bottom.resources.displayMetrics.density).toInt()
        val active = nodes.filter { view ->
            if (view.id != ids.bottomSpace || !view.isShown ||
                (view.javaClass != View::class.java &&
                    view.javaClass.name != "com.ss.android.ugc.aweme.feed.ui.bottom.BottomSpace")) return@filter false
            val owner = view.parent as? View ?: return@filter false
            val localPageSpacer = pageKind in setOf("团购", "朋友") && page != null &&
                (within(view, page) || within(page, owner))
            if (owner !== bottom.parent && !localPageSpacer) return@filter false
            val rect = ScreenGeometry.bounds(view) ?: return@filter false
            rect.width() >= bar.width() * .90f &&
                rect.height() in 1..(bar.height() * 2 + navigationInset) &&
                rect.bottom >= bar.top - tolerance && rect.top <= bar.bottom + navigationInset + tolerance
        }
        val iterator = pageSpacers.entries.iterator()
        while (iterator.hasNext()) {
            val (view, background) = iterator.next()
            if (view !in active) {
                if (view.background == null) view.background = background
                iterator.remove()
            }
        }
        for (view in active) {
            val background = view.background as? ColorDrawable ?: continue
            if (background.alpha < 250 || Color.luminance(background.color) > .035f) continue
            pageSpacers[view] = background
            view.background = null
        }
    }

    private fun restorePageSpacers() {
        for ((view, background) in pageSpacers) if (view.background == null) view.background = background
        pageSpacers.clear()
    }

    private fun extendGrouponViewport(host: View?, ids: HostResourceIds, bottom: View) {
        val owner = (host as? ViewGroup)?.takeIf { it.id == ids.grouponFragment413 && ids.grouponViewport413 != 0 }
            ?.findViewById<View>(ids.grouponViewport413)?.takeIf {
                it.javaClass.simpleName == "NearbyFragmentTouchEventLayout" && it.isShown
            }
        val parent = owner?.parent as? FrameLayout
        val params = owner?.layoutParams as? FrameLayout.LayoutParams
        if (grouponViewport?.owner !== owner || grouponViewport?.params !== params) restoreGrouponViewport()
        if (owner == null || parent == null || params == null || bottom.height <= 0 ||
            parent.height < host.height - 2) return
        val desired = parent.height - owner.top
        val gap = desired - owner.height
        val padding = parent.paddingBottom
        if (grouponViewport == null) {
            if (owner.height <= 0 || kotlin.math.abs(gap - bottom.height) > 4 ||
                padding > 0 && kotlin.math.abs(padding - gap) > 2) return
            grouponViewport = GrouponViewport(owner, params, params.height, params.bottomMargin,
                parent, padding, parent.clipToPadding, desired)
        }
        val state = grouponViewport ?: return
        state.targetHeight = desired
        if (padding > 0 && kotlin.math.abs(padding - bottom.height) <= 4) {
            parent.setPadding(parent.paddingLeft, parent.paddingTop, parent.paddingRight, 0)
        }
        if (parent.clipToPadding) parent.clipToPadding = false
        if (params.height != desired || params.bottomMargin != 0) {
            params.height = desired
            params.bottomMargin = 0
            owner.layoutParams = params
        }
    }

    private fun restoreGrouponViewport() {
        val state = grouponViewport ?: return
        grouponViewport = null
        val parent = state.parent
        if (parent.paddingBottom == 0 && state.padding != 0) {
            parent.setPadding(parent.paddingLeft, parent.paddingTop, parent.paddingRight, state.padding)
        }
        if (!parent.clipToPadding) parent.clipToPadding = state.clip
        val params = state.params
        if (state.owner.layoutParams !== params) return
        if (params.height == state.targetHeight) params.height = state.height
        if (params.bottomMargin == 0) params.bottomMargin = state.margin
        state.owner.layoutParams = params
    }

    fun applyInboxViewport(list: View?, host: View?, bottom: FrameLayout, navigationInset: Int, dockTop: Int) {
        restoreGrouponViewport()
        if (list?.javaClass?.name != INBOX_LIST) {
            restorePageInset()
            restoreInboxDockClearance()
            return
        }
        val barTop = ScreenGeometry.bounds(bottom)?.top ?: return
        applyPageInset(list, host, bottom, navigationInset, (barTop - dockTop).coerceAtLeast(0), "消息")
        if (pageInset == null) applyInboxDockClearance(list, dockTop)
    }

    fun restoreInboxViewport() {
        if (pageInset?.list?.javaClass?.name == INBOX_LIST) restorePageInset()
        restoreInboxDockClearance()
    }

    private fun applyPageInset(list: View?, host: View?, bottom: FrameLayout, navigationInset: Int,
        dockRise: Int, pageKind: String? = null) {
        val scrolling = list as? ViewGroup
        if (pageInset?.let { it.list !== scrolling || it.owner !== host } == true) restorePageInset()
        if (scrolling == null || host == null || !within(scrolling, host) || within(bottom, scrolling)) {
            pageInsetStatus = "no-active-page-list"
            return
        }
        val found = pageInset ?: findPageInset(scrolling, host, bottom, navigationInset, pageKind)
            ?: if (pageKind == "朋友") reservePageInset(scrolling, host, bottom, navigationInset) else null
        if (found == null) return
        if (pageKind == "消息") restoreInboxDockClearance()
        pageInset = found
        val p = found.padding
        setPadding(scrolling, p.left, p.top, p.right, maxOf(p.bottom, found.reserve + dockRise))
        if (scrolling.clipToPadding) scrolling.clipToPadding = false
    }

    /** Friends can share its host with the native bottom bar. When the
     * precise gap rules cannot prove a route, reserve the bar height in the list's
     * scroll padding rather than letting the last row sit under the floating Dock. */
    private fun reservePageInset(list: ViewGroup, host: View, bottom: View, navigationInset: Int): PageInset? {
        val barBounds = ScreenGeometry.bounds(bottom) ?: return null
        val rootBounds = ScreenGeometry.bounds(bottom.rootView) ?: return null
        val padding = Padding(list.paddingLeft, list.paddingTop, list.paddingRight, list.paddingBottom)
        val edge = minOf(barBounds.bottom + navigationInset, rootBounds.bottom)
        val reserve = (edge - barBounds.top).coerceAtLeast(barBounds.height())
        pageInsetStatus = "page-reserve-fallback"
        return PageInset(list, host, padding, list.clipToPadding, reserve, release = {})
    }

    private fun findPageInset(list: ViewGroup, host: View, bottom: View, navigationInset: Int,
        pageKind: String?): PageInset? {
        val preserveInboxClipping = pageKind == "消息"
        val barBounds = ScreenGeometry.bounds(bottom) ?: return null
        val listBounds = ScreenGeometry.bounds(list) ?: return null
        val fallbackPadding = inboxClearance?.takeIf { preserveInboxClipping && it.view === list && list.paddingBottom == it.appliedPadding }
        val padding = Padding(list.paddingLeft, list.paddingTop, list.paddingRight, fallbackPadding?.nativePadding ?: list.paddingBottom)
        val clip = list.clipToPadding
        val edge = minOf(barBounds.bottom + navigationInset, ScreenGeometry.bounds(bottom.rootView)?.bottom ?: return null)
        val reserve = (edge - barBounds.top).coerceAtLeast(barBounds.height())
        if (grouponViewport?.owner?.let { within(list, it) } == true && list.javaClass.name == GROUPON_LIST) {
            pageInsetStatus = "groupon-viewport"
            return PageInset(list, host, padding, clip, reserve) {}
        }
        val visibleList = if (preserveInboxClipping || pageKind == "商城") ScreenGeometry.visibleBounds(list) ?: return null
            else Rect().takeIf(list::getGlobalVisibleRect) ?: return null
        val gap = (edge - visibleList.bottom).coerceAtLeast(0)
        val apply = mutableListOf<() -> Unit>()
        val release = mutableListOf<() -> Unit>()
        val routes = mutableSetOf<String>()
        val path = generateSequence<View>(list) { if (it === host) null else it.parent as? View }.toList()
        for (branch in path.takeUnless { preserveInboxClipping }.orEmpty()) {
            if (within(bottom, branch)) continue
            val clipBounds = branch.clipBounds ?: continue
            val cut = branch.height - clipBounds.bottom
            if (clipBounds.left != 0 || clipBounds.right != branch.width || clipBounds.top != 0 ||
                kotlin.math.abs(cut - reserve) > 2 || cut <= 2 || branch.width < list.width * .95f ||
                (ScreenGeometry.bounds(branch)?.bottom ?: 0) < edge - 2) continue
            routes.add("clip-bounds")
            apply += { branch.clipBounds = null }
            release += { if (branch.clipBounds == null) branch.clipBounds = clipBounds }
        }
        if (gap <= 2) {
            apply.forEach { it() }
            pageInsetStatus = if (routes.isEmpty()) "list-at-edge" else routes.joinToString("+")
            return PageInset(list, host, padding, clip, reserve) { release.asReversed().forEach { it() } }
        }
        pageInsetStatus = "gap=${gap}px reserve=${reserve}px"
        if (gap > reserve + 2) return null
        var remaining = gap
        for (branch in path) {
            if (within(bottom, branch)) break
            val parent = branch.parent as? ViewGroup ?: break
            val bounds = ScreenGeometry.bounds(branch) ?: break
            val parentBounds = ScreenGeometry.bounds(parent) ?: break
            if (parentBounds.width() < listBounds.width() * .95f || parentBounds.bottom > edge + 2) break
            val parentPadding = parent.paddingBottom
            val params = branch.layoutParams as? ViewGroup.MarginLayoutParams
            val margin = params?.bottomMargin ?: 0
            val loss = parentBounds.bottom - bounds.bottom
            if (loss <= 2) continue
            if (loss > remaining + 2 || bounds.bottom > barBounds.top + navigationInset + 2) break
            val inset = parentPadding + margin
            if (inset > 0 && kotlin.math.abs(loss - inset) <= 2) {
                if (parentPadding > 0) {
                    if (branch === host || within(bottom, parent)) break
                    routes.add("parent-padding")
                    apply += { parent.setPadding(parent.paddingLeft, parent.paddingTop, parent.paddingRight, 0) }
                    release += {
                        if (parent.paddingBottom == 0)
                            parent.setPadding(parent.paddingLeft, parent.paddingTop, parent.paddingRight, parentPadding)
                    }
                }
                if (params != null && margin > 0) {
                    routes.add("page-margin")
                    apply += { params.bottomMargin = 0; branch.layoutParams = params }
                    release += {
                        if (branch.layoutParams === params && params.bottomMargin == 0) {
                            params.bottomMargin = margin
                            branch.layoutParams = params
                        }
                    }
                }
            } else {
                if (preserveInboxClipping) break
                val frameParams = params as? FrameLayout.LayoutParams ?: break
                val gravity = frameParams.gravity and android.view.Gravity.VERTICAL_GRAVITY_MASK
                val originalHeight = frameParams.height
                if (parent !is FrameLayout || frameParams.gravity >= 0 &&
                    gravity != 0 && gravity != android.view.Gravity.TOP ||
                    (originalHeight != branch.height || originalHeight <= 0 || inset != 0) ||
                    kotlin.math.abs(loss - reserve) > navigationInset + 2) break
                routes.add("fixed-frame-height")
                apply += {
                    frameParams.height = ViewGroup.LayoutParams.MATCH_PARENT
                    branch.layoutParams = frameParams
                }
                release += {
                    if (branch.layoutParams === frameParams && frameParams.height == ViewGroup.LayoutParams.MATCH_PARENT) {
                        frameParams.height = originalHeight
                        branch.layoutParams = frameParams
                    }
                }
            }
            remaining -= loss
            if (remaining <= 2) break
        }
        if (remaining > navigationInset + 2 || preserveInboxClipping && routes.isEmpty()) return null
        apply.forEach { it() }
        if (routes.isNotEmpty()) pageInsetStatus = routes.joinToString("+")
        return PageInset(list, host, padding, clip, reserve) { release.asReversed().forEach { it() } }
    }

    private fun restorePageInset() {
        pageInsetStatus = "inactive"
        val current = pageInset ?: return
        pageInset = null
        current.release()
        val p = current.padding
        setPadding(current.list, p.left, p.top, p.right, p.bottom)
        (current.list as? ViewGroup)?.clipToPadding = current.clip
    }

    fun homeBottomSpace(pager: View?, ids: HostResourceIds): View? {
        if (ids.homeFeedPager == 0 || pager?.id != ids.homeFeedPager) return null
        val parent = pager.parent as? ViewGroup ?: return null
        if (parent.id != ids.feedPagerParent) return null
        return parent.findViewById<View>(ids.bottomSpace)?.takeIf {
            it.parent === parent && it.javaClass.name == "com.ss.android.ugc.aweme.feed.ui.bottom.BottomSpace"
        }
    }

    private fun anchorHomePager(pager: View, spacer: View): Boolean = runCatching {
        val params = pager.layoutParams ?: return false
        var viewport = homeViewport
        if (viewport?.pager?.get() !== pager || viewport.spacer.get() !== spacer || viewport.params !== params) {
            restoreHomeViewport()
            viewport = if (params is RelativeLayout.LayoutParams) {
                HomeViewport(pager, spacer, params, params::getRule) { rule, value -> params.addRule(rule, value) }
            } else {
                val type = params.javaClass.takeIf { it.name == "X.1f8a" } ?: return false
                val read = type.getDeclaredField("LIZIZ").apply { isAccessible = true }
                val rules = read.get(params) as? IntArray ?: return false
                val write = type.getDeclaredMethod("LIZ", Int::class.javaPrimitiveType, Int::class.javaPrimitiveType)
                HomeViewport(pager, spacer, params, { rules[it] }) { rule, value -> write.invoke(params, rule, value) }
            }
            val matchesReservedMargin = viewport.bottomMargin > 0 && kotlin.math.abs(viewport.bottomMargin - spacer.height) <= 2
            if (viewport.above != spacer.id && (viewport.above != 0 || !matchesReservedMargin)) return false
            if (matchesReservedMargin && params is ViewGroup.MarginLayoutParams) {
                params.bottomMargin = 0
                viewport.clearedMargin = true
            }
            homeViewport = viewport
        }
        val changedRules = viewport.readRule(RelativeLayout.ABOVE) != 0 ||
            viewport.readRule(RelativeLayout.ALIGN_PARENT_BOTTOM) != RelativeLayout.TRUE
        if (changedRules) {
            onViewportWrite(pager, true, false, spacer.id)
            viewport.writeRule(RelativeLayout.ABOVE, 0)
            viewport.writeRule(RelativeLayout.ALIGN_PARENT_BOTTOM, RelativeLayout.TRUE)
        }
        val marginChanged = params is ViewGroup.MarginLayoutParams && viewport.clearedMargin &&
            params.bottomMargin == viewport.bottomMargin
        if (!changedRules && (marginChanged || spacer.alpha != 0f)) onViewportWrite(pager, true, false, spacer.id)
        if (marginChanged) params.bottomMargin = 0
        if (changedRules || marginChanged || spacer.alpha != 0f) pager.layoutParams = params
        if (spacer.alpha != 0f) spacer.alpha = 0f
        true
    }.getOrDefault(false)

    private fun setPadding(view: View, left: Int, top: Int, right: Int, bottom: Int) {
        if (view.paddingLeft != left || view.paddingTop != top || view.paddingRight != right || view.paddingBottom != bottom)
            view.setPadding(left, top, right, bottom)
    }

    private fun allowContentInPadding(view: View) {
        (view as? ViewGroup)?.let {
            clipping.putIfAbsent(it, it.clipToPadding)
            if (it.clipToPadding) it.clipToPadding = false
        }
    }

    private fun insetForeground(view: View, height: Int) {
        val params = view.layoutParams as? ViewGroup.MarginLayoutParams ?: return
        val original = margins.getOrPut(view) { params.bottomMargin }
        val expected = original + height
        appliedMargins[view] = expected
        if (params.bottomMargin != expected) {
            audit("foreground ${view.id} margin ${params.bottomMargin} -> $expected")
            params.bottomMargin = expected
            view.layoutParams = params
        }
    }

    private fun hide(view: View) {
        alphas.putIfAbsent(view, view.alpha)
        if (view.alpha != 0f) view.alpha = 0f
    }

    /** Release only when disabled/destroyed. Focus changes can occur halfway
     * through native comment/speed animations and must keep their viewport. */
    fun restoreMedia() {
        audit("restoreMedia rules=${rules.size} margins=${margins.size}")
        for ((view, original) in rules) {
            val params = original.params
            if (view.layoutParams === params && params.getRule(RelativeLayout.ABOVE) == 0 &&
                params.getRule(RelativeLayout.ALIGN_PARENT_BOTTOM) == RelativeLayout.TRUE) {
                onViewportWrite(view, false, true, original.above)
                params.addRule(RelativeLayout.ABOVE, original.above)
                params.addRule(RelativeLayout.ALIGN_PARENT_BOTTOM, original.alignBottom)
                view.layoutParams = params
            }
        }
        for ((view, margin) in margins) {
            val params = view.layoutParams as? ViewGroup.MarginLayoutParams ?: continue
            if (params.bottomMargin == appliedMargins[view]) {
                params.bottomMargin = margin
                view.layoutParams = params
            }
        }
        rules.clear(); margins.clear(); appliedMargins.clear()
        restoreHomeViewport()
    }

    private fun restoreHomeViewport() {
        val viewport = homeViewport ?: return
        homeViewport = null
        viewport.spacer.get()?.let { if (it.alpha == 0f) it.alpha = viewport.spacerAlpha }
        val pager = viewport.pager.get()?.takeIf { it.layoutParams === viewport.params } ?: return
        runCatching {
            onViewportWrite(pager, true, true, viewport.spacer.get()?.id ?: viewport.above)
            if (viewport.readRule(RelativeLayout.ABOVE) == 0 && viewport.readRule(RelativeLayout.ALIGN_PARENT_BOTTOM) == RelativeLayout.TRUE) {
                viewport.writeRule(RelativeLayout.ABOVE, viewport.above)
                viewport.writeRule(RelativeLayout.ALIGN_PARENT_BOTTOM, viewport.alignBottom)
            }
            val params = viewport.params as? ViewGroup.MarginLayoutParams
            if (viewport.clearedMargin && params?.bottomMargin == 0) params.bottomMargin = viewport.bottomMargin
            pager.layoutParams = viewport.params
        }
    }

    private fun restorePlayerControls() {
        for ((view, translation) in playerControlTranslations) {
            if (view.translationY != translation) view.translationY = translation
        }
        playerControlTranslations.clear()
    }

    fun restoreListViewports() {
        restorePageInset()
        restoreGrouponViewport()
    }

    fun applyInboxDockClearance(list: View?, dockTop: Int) {
        if (inboxClearance?.view !== list) restoreInboxDockClearance()
        if (list == null || list.javaClass.name != INBOX_LIST || !list.isShown) return
        val bounds = ScreenGeometry.bounds(list) ?: return restoreInboxDockClearance()
        val visible = ScreenGeometry.visibleBounds(list) ?: return restoreInboxDockClearance()
        val scale = bounds.height().toFloat() / list.height.coerceAtLeast(1)
        val density = list.resources.displayMetrics.density
        val overlap = inboxDockOcclusion(visible.bottom, dockTop, (6 * density).toInt(), (84 * density).toInt())
        if (overlap == 0) return restoreInboxDockClearance()
        val state = inboxClearance ?: InboxClearance(list, list.paddingBottom, list.paddingBottom).also { inboxClearance = it }
        if (list.paddingBottom != state.appliedPadding) state.nativePadding = list.paddingBottom
        val targetPadding = maxOf(state.nativePadding, (overlap / scale.coerceAtLeast(.1f)).toInt())
        state.appliedPadding = targetPadding
        setPadding(list, list.paddingLeft, list.paddingTop, list.paddingRight, targetPadding)
    }

    fun restoreInboxDockClearance() {
        val state = inboxClearance ?: return
        inboxClearance = null
        val list = state.view
        if (list.paddingBottom == state.appliedPadding) {
            setPadding(list, list.paddingLeft, list.paddingTop, list.paddingRight, state.nativePadding)
        }
    }

    fun restore() {
        restoreInboxDockClearance()
        restoreListViewports()
        restorePageSpacers()
        restoreBottomChrome()
        restoreMedia()
        restorePlayerControls()
        for ((view, margin) in reservedMargins) {
            val params = view.layoutParams as? ViewGroup.MarginLayoutParams ?: continue
            params.bottomMargin = margin
            view.layoutParams = params
        }
        for ((view, padding) in paddings) setPadding(view, padding.left, padding.top, padding.right, padding.bottom)
        for ((view, original) in clipping) view.clipToPadding = original
        for ((view, original) in headerTranslations) view.translationY = original
        headerTranslations.clear()
        paddings.clear(); clipping.clear()
        reservedMargins.clear()
    }

    private fun within(child: View, parent: View): Boolean {
        var current: View? = child
        while (current != null) {
            if (current === parent) return true
            current = current.parent as? View
        }
        return false
    }

    companion object {
        const val GROUPON_LIST = "com.bytedance.locallife.groupon.guesslike.contain.GuessLikeRecyclerView"
        const val MALL_LIST = "com.bytedance.android.ec.hybrid.list.view.ECHybridRecyclerView"
        const val INBOX_LIST = "com.ss.android.ugc.aweme.im.sdk.module.session.rips.list.SessionListCheckDrawRV"
        const val PROFILE_LIST = "com.ss.android.ugc.aweme.profile.ui.widget.FpsRecyclerViewTouchLog"
    }
}
