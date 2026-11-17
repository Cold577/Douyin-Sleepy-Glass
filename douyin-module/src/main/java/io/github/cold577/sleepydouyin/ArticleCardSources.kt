package io.github.cold577.sleepydouyin

import android.view.View
import java.util.WeakHashMap

/** 41.0.0 native article presenter owns this card, never the feed's chrome. */
internal object ArticleCardSources {
    private val cards = WeakHashMap<View, Unit>()
    fun register(view: View) { cards[view] = Unit }
    fun remove(view: View) { cards.remove(view) }
    fun contains(view: View): Boolean = cards.containsKey(view)
}
