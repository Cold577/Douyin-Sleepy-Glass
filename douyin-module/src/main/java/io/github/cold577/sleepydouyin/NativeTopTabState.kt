package io.github.cold577.sleepydouyin

import android.view.View
import java.lang.reflect.Method

/** 41.0.0: HomeTopTabItemViewNew delegates selection to the top-tab ability.
 * Its View.isSelected remains false, including on the currently selected tab.
 * Only invoke the two read-only methods recovered from the supplied APK.
 */
internal object NativeTopTabState {
    private val getters = HashMap<Class<*>, Method?>()
    private val selections = HashMap<Class<*>, Method?>()

    fun selected(view: View): Boolean? = runCatching {
        val getter = getters.getOrPut(view.javaClass) {
            view.javaClass.methods.firstOrNull { it.name == "getTabViewDelegate" && it.parameterCount == 0 }
                ?.apply { isAccessible = true }
        } ?: return null
        val delegate = getter.invoke(view) ?: return null
        val selection = selections.getOrPut(delegate.javaClass) {
            delegate.javaClass.methods.firstOrNull { it.name == "LJIIZILJ" && it.parameterCount == 0 &&
                it.returnType == Boolean::class.javaPrimitiveType }?.apply { isAccessible = true }
        } ?: return null
        selection.invoke(delegate) as? Boolean
    }.getOrNull()
}
