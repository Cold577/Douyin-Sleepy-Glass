package io.github.cold577.sleepydouyin

import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.RelativeLayout
import java.util.WeakHashMap

/** 41.0.0 native contract: feed pager is ABOVE bottom_space, while media and UI
 * are independent layers. Extend media below the bar; retain the UI's old bottom inset.
 * No player options, buffer geometry or touch callbacks are changed.
 */
internal class FeedEdgeLayout(private val audit: (String) -> Unit = {}) {
    private val fills = WeakHashMap<View, Drawable>()
    private val alphas = WeakHashMap<View, Float>()
    private val rules = WeakHashMap<View, Pair<Int, Int>>()
    private val margins = WeakHashMap<View, Int>()
    private val appliedMargins = WeakHashMap<View, Int>()
    private val reservedMargins = WeakHashMap<View, Int>()
    private val headerTranslations = WeakHashMap<View, Float>()
    private data class Padding(val left: Int, val top: Int, val right: Int, val bottom: Int)
    private val paddings = WeakHashMap<View, Padding>()
    private val clipping = WeakHashMap<ViewGroup, Boolean>()

    fun apply(nodes: List<View>, bottom: FrameLayout, container: FrameLayout, navigationInset: Int = 0,
        controlDrop: Boolean = false) {
        var ancestor: View? = container
        while (ancestor != null) {
            ancestor.background?.takeIf { it is ColorDrawable }?.let {
                fills[ancestor] = it
                ancestor.background = null
            }
            if (ancestor === bottom) break
            ancestor = ancestor.parent as? View
        }
        // This exact image is the native bottom backdrop, not a navigation icon.
        container.findViewById<View>(2131366965)?.let { hide(it) }
        // Separate host-owned bottom mask/divider live outside the backdrop image.
        for (mask in nodes.filter { it.id == 2131415589 || it.id == 2131391918 }) hide(mask)
        val height = bottom.height
        if (height <= 0) return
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
            setPadding(list, original.left, original.top + padding.top, original.right, original.bottom + padding.bottom + navigationInset)
            if (refresh.javaClass.name == "com.bytedance.ies.ugc.aweme.hangout.feed.widget.CustomSwipeRefreshLayout") {
                // The experience search header is a sibling of the list. Keep its
                // original visual/touch position while the list gains edge coverage.
                for (header in nodes.filter { it.id == 2131365481 && within(it, refresh) }) {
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
        // The mall and inbox reserve the same space with a margin on a page host.
        // Restrict the edit to the two observed 41.0.0 contracts. Move the inset to
        // the scrolling content so its final row remains reachable above the bar.
        for (host in nodes) {
            val mall = host.id == 2131370603 && (host.parent as? View)?.id == 2131402701
            val inbox = host.id == View.NO_ID && host is FrameLayout &&
                (host.parent as? View)?.id == 2131389136
            if (!mall && !inbox) continue
            val params = host.layoutParams as? ViewGroup.MarginLayoutParams ?: continue
            val inset = reservedMargins.getOrPut(host) { params.bottomMargin }
            if (inset !in 1..height * 2) continue
            if (params.bottomMargin != 0) { params.bottomMargin = 0; host.layoutParams = params }
            val listClass = if (mall) "com.bytedance.android.ec.hybrid.list.view.ECHybridRecyclerView"
                else "com.ss.android.ugc.aweme.im.sdk.module.session.rips.list.SessionListCheckDrawRV"
            for (list in nodes.filter { within(it, host) && it.javaClass.name == listClass }) {
                val padding = paddings.getOrPut(list) { Padding(list.paddingLeft, list.paddingTop, list.paddingRight, list.paddingBottom) }
                setPadding(list, padding.left, padding.top, padding.right, padding.bottom + inset + navigationInset)
                allowContentInPadding(list)
            }
        }
        // Profile already fills the screen, but its grid clips the last 172px.
        for (list in nodes.filter { it.javaClass.name == "com.ss.android.ugc.aweme.profile.ui.widget.FpsRecyclerViewTouchLog" }) {
            val padding = paddings.getOrPut(list) { Padding(list.paddingLeft, list.paddingTop, list.paddingRight, list.paddingBottom) }
            setPadding(list, padding.left, padding.top, padding.right, padding.bottom + navigationInset)
            allowContentInPadding(list)
        }
        // Groupon uses another page host with the same reserved bottom inset.
        for (page in nodes.filter { it.id == 2131370423 &&
            it.javaClass.name == "com.bytedance.locallife.groupon.container.ui.NearbyFragmentTouchEventLayout" }) {
            val host = page.parent as? FrameLayout ?: continue
            if ((host.parent as? View)?.id != 2131379164) continue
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
            for (coupon in nodes.filter { it.id == 2131368693 && within(it, page) }) insetForeground(coupon, original.bottom + navigationInset)
        }
        for (pager in nodes.filter { it.javaClass.name == "com.ss.android.ugc.aweme.common.widget.RTViewPager" }) {
            val parent = pager.parent as? ViewGroup ?: continue
            if (parent.id != 2131416447 || parent.findViewById<View>(2131364845) == null) continue
            val params = pager.layoutParams as? RelativeLayout.LayoutParams ?: continue
            if (params.getRule(RelativeLayout.ABOVE) == 2131364845) {
                audit("pager rule above bottom-space -> align bottom")
                rules.putIfAbsent(pager, params.getRule(RelativeLayout.ABOVE) to params.getRule(RelativeLayout.ALIGN_PARENT_BOTTOM))
                params.removeRule(RelativeLayout.ABOVE)
                params.addRule(RelativeLayout.ALIGN_PARENT_BOTTOM)
                pager.layoutParams = params
            }
            if (!rules.containsKey(pager)) continue
            // The caption, related search and action column share this foreground root.
            // Photo content belongs to a different sibling and keeps the extended viewport.
            for (foreground in nodes.filter { it.id == 2131362267 && within(it, pager) }) {
                insetForeground(foreground, if (controlDrop) navigationInset else height + navigationInset)
            }
            // Live preview uses a separate Tetris caption slot instead of feed i6.
            // Restore the space lost when extending the pager under the bottom bar.
            for (caption in nodes.filter { it.id == 2131389590 && within(it, pager) }) {
                val liveItem = generateSequence(caption.parent as? View) { it.parent as? View }
                    .firstOrNull { it.javaClass.name == "com.ss.android.ugc.aweme.feed.ui.LivePreviewFrameLayout" }
                    ?: continue
                val slot = caption.parent as? FrameLayout ?: continue
                if (within(slot, liveItem)) insetForeground(slot, if (controlDrop) navigationInset else height + navigationInset)
            }
            // Native tiny corner masks were anchored above the old opaque bottom space.
            for (i in 0 until parent.childCount) {
                val child = parent.getChildAt(i)
                val childParams = child.layoutParams as? RelativeLayout.LayoutParams ?: continue
                if (child.id == View.NO_ID && child.width in 1..32 && child.height in 1..32 &&
                    childParams.getRule(RelativeLayout.ABOVE) == 2131364845) hide(child)
            }
        }
    }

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
            val params = view.layoutParams as? RelativeLayout.LayoutParams ?: continue
            if (params.getRule(RelativeLayout.ABOVE) == 0 && params.getRule(RelativeLayout.ALIGN_PARENT_BOTTOM) != 0) {
                params.addRule(RelativeLayout.ABOVE, original.first)
                params.addRule(RelativeLayout.ALIGN_PARENT_BOTTOM, original.second)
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
    }

    fun restore() {
        for ((view, fill) in fills) if (view.background == null) view.background = fill
        for ((view, alpha) in alphas) if (view.alpha == 0f) view.alpha = alpha
        restoreMedia()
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
        fills.clear(); alphas.clear(); reservedMargins.clear()
    }

    private fun within(child: View, parent: View): Boolean {
        var current: View? = child
        while (current != null) {
            if (current === parent) return true
            current = current.parent as? View
        }
        return false
    }
}
