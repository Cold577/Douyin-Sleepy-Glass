package io.github.cold577.sleepydouyin

import android.view.View
import java.lang.reflect.Method

/** 41.0.0: HomeTopTabItemViewNew delegates selection to the top-tab ability.
 * Its View.isSelected remains false, including on the currently selected tab.
 * Only invoke the two read-only methods recovered from the supplied APK.
 */
internal object NativeTopTabState {
    private val getters = HashMap<Class<*>, Method?>()
    private val selections = HashMap<Pair<Class<*>, String>, Method?>()

    fun selected(view: View, styled: Boolean = false): Boolean? = runCatching {
        val getter = getters.getOrPut(view.javaClass) {
            view.javaClass.methods.firstOrNull { it.name == "getTabViewDelegate" && it.parameterCount == 0 }
                ?.apply { isAccessible = true }
        } ?: return null
        val delegate = getter.invoke(view) ?: return null
        val method = if (styled) "LJIJ" else "LJIIZILJ"
        val selection = selections.getOrPut(delegate.javaClass to method) {
            delegate.javaClass.methods.firstOrNull { it.name == method && it.parameterCount == 0 &&
                it.returnType == Boolean::class.javaPrimitiveType }?.apply { isAccessible = true }
        } ?: return null
        selection.invoke(delegate) as? Boolean
    }.getOrNull()
}
