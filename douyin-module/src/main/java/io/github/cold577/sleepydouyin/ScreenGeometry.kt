package io.github.cold577.sleepydouyin

import android.graphics.Matrix
import android.graphics.Rect
import android.graphics.RectF
import android.view.View

/** Local content to screen coordinates, including the host sidebar's scale/translation. */
internal object ScreenGeometry {
    /** A source batch shares one window-to-screen correction. Views keep their own transforms. */
    class Frame(root: View) {
        private val offset: FloatArray = floatArrayOf(0f, 0f).also { origin ->
            Matrix().also { root.transformMatrixToGlobal(it) }.mapPoints(origin)
            val screen = IntArray(2).also { root.getLocationOnScreen(it) }
            origin[0] = screen[0] - origin[0]
            origin[1] = screen[1] - origin[1]
        }
        fun matrix(view: View): Matrix = Matrix().also {
            view.transformMatrixToGlobal(it)
            it.postTranslate(offset[0], offset[1])
        }
    }
    fun matrix(view: View): Matrix = Matrix().also { matrix ->
        view.transformMatrixToGlobal(matrix)
        val origin = floatArrayOf(0f, 0f)
        val root = view.rootView
        val rootMatrix = Matrix().also { root.transformMatrixToGlobal(it) }
        rootMatrix.mapPoints(origin)
        val screen = IntArray(2).also { root.getLocationOnScreen(it) }
        matrix.postTranslate(screen[0] - origin[0], screen[1] - origin[1])
    }

    fun bounds(view: View): Rect? {
        if (!view.isShown || !view.getGlobalVisibleRect(Rect())) return null
        val rect = RectF(0f, 0f, view.width.toFloat(), view.height.toFloat())
        matrix(view).mapRect(rect)
        return Rect().also { rect.roundOut(it) }.takeIf { it.width() > 0 && it.height() > 0 }
    }

    fun visibleBounds(view: View): Rect? {
        val local = Rect()
        if (!view.isShown || !view.getLocalVisibleRect(local)) return null
        val rect = RectF(local)
        matrix(view).mapRect(rect)
        return Rect().also { rect.roundOut(it) }.takeIf { it.width() > 0 && it.height() > 0 }
    }
}
