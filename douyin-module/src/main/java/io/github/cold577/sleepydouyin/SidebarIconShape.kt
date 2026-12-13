package io.github.cold577.sleepydouyin

import androidx.compose.ui.geometry.Size
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.graphics.Matrix
import androidx.compose.ui.graphics.Outline
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.PathFillType
import androidx.compose.ui.graphics.Shape
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntRect
import androidx.compose.ui.unit.LayoutDirection
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassCachedOutlineProfile
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassExactContour
import com.lingion.sleepy.ui.component.liquidglass.LiquidGlassExactContourShape

internal enum class SidebarIcon(val option: String, val nativeClass: String, val fill: Float = .88f,
    val replacesGlyph: Boolean = true) {
    Avatar("sidebar_avatar", "", 1f, false),
    Like("sidebar_like", "DiggAnimationView"),
    Comment("sidebar_comment", "FeedCommentImageView"),
    Collect("sidebar_collect", "FeedCollectAnimationView"),
    Share("sidebar_share", "FeedShareImageView"),
    Music("sidebar_music", "", 1f, false),
    ;

    val isActionGlyph: Boolean get() = this == Like || this == Comment || this == Collect || this == Share
}

internal class SidebarGlyphMask(
    val icon: SidebarIcon,
    val body: android.graphics.Bitmap,
    val rim: android.graphics.Bitmap,
)

internal data class SidebarIconBounds(
    val icon: SidebarIcon,
    val bounds: IntRect,
    val accent: Int = 0,
    val foregroundBounds: IntRect? = null,
    val avatarOpeningBounds: IntRect? = null,
    val mask: SidebarGlyphMask? = null,
) {
    fun relativeTo(origin: IntOffset) = copy(
        bounds = bounds.translate(-origin),
        foregroundBounds = foregroundBounds?.translate(-origin),
        avatarOpeningBounds = avatarOpeningBounds?.translate(-origin),
    )
}

/** The CPU clip and Sleepy optics use the same closed silhouette. */
internal class SidebarIconShape(internal val icon: SidebarIcon) : Shape, LiquidGlassExactContourShape {
    private data class Entry(val size: Size, val density: Float, val outline: Outline.Generic) {
        val exact by lazy { LiquidGlassExactContour.fromPath(outline.path) }
        val profile by lazy {
            LiquidGlassCachedOutlineProfile(Path().apply {
                addPath(outline.path)
                fillType = outline.path.fillType
                transform(Matrix().apply { scale(1f / density, 1f / density) })
            }) { exact }
        }
    }
    private val entries = ArrayList<Entry>(4)
    private val glyph = Path().apply {
        when (icon) {
            SidebarIcon.Avatar -> {
                // A solid circle keeps the Glasmio exact contour valid. The pane
                // clips the native bitmap bounds out above this optical surface.
                addOval(Rect(.25f, .25f, 23.75f, 23.75f))
            }
            SidebarIcon.Music -> {
                fillType = PathFillType.EvenOdd
                addOval(Rect(.25f, .25f, 23.75f, 23.75f))
                addOval(Rect(2.35f, 2.35f, 21.65f, 21.65f))
            }
            SidebarIcon.Like -> {
                moveTo(11.98f, 5.55f)
                cubicTo(9.23f, 1.39f, 2.7f, 1.85f, 1.16f, 7.8f)
                cubicTo(-.14f, 12.85f, 5.92f, 18.76f, 11.2f, 22.85f)
                cubicTo(11.68f, 23.22f, 12.28f, 23.22f, 12.76f, 22.85f)
                cubicTo(18.04f, 18.76f, 24.1f, 12.85f, 22.8f, 7.8f)
                cubicTo(21.26f, 1.85f, 14.73f, 1.39f, 11.98f, 5.55f)
            }
            SidebarIcon.Comment -> {
                moveTo(11.98f, 1.75f)
                cubicTo(6.49f, 1.75f, 2.05f, 5.77f, 2.05f, 10.95f)
                cubicTo(2.05f, 15.72f, 5.9f, 19.54f, 10.86f, 20.07f)
                cubicTo(11.97f, 20.19f, 12.03f, 21.02f, 11.67f, 21.79f)
                cubicTo(11.34f, 22.49f, 11.83f, 23.31f, 12.58f, 23.09f)
                cubicTo(18.29f, 21.28f, 21.91f, 16.53f, 21.91f, 10.95f)
                cubicTo(21.91f, 5.77f, 17.47f, 1.75f, 11.98f, 1.75f)
            }
            SidebarIcon.Collect -> {
                moveTo(11.82f, 1.45f)
                cubicTo(11.94f, 1.19f, 12.06f, 1.19f, 12.18f, 1.45f)
                cubicTo(14.5f, 6.53f, 17.12f, 8.62f, 22.7f, 9.4f)
                cubicTo(23.68f, 9.54f, 24.02f, 10.4f, 23.14f, 11.25f)
                cubicTo(19.12f, 15.13f, 18.03f, 17.62f, 18.88f, 21.4f)
                cubicTo(19.13f, 22.5f, 18.42f, 23.13f, 17.44f, 22.6f)
                cubicTo(12.02f, 19.71f, 11.98f, 19.71f, 6.56f, 22.6f)
                cubicTo(5.58f, 23.13f, 4.87f, 22.5f, 5.12f, 21.4f)
                cubicTo(5.97f, 17.62f, 4.88f, 15.13f, .86f, 11.25f)
                cubicTo(-.02f, 10.4f, .32f, 9.54f, 1.3f, 9.4f)
                cubicTo(6.88f, 8.62f, 9.5f, 6.53f, 11.82f, 1.45f)
            }
            SidebarIcon.Share -> {
                moveTo(13.2f, 3.2f)
                cubicTo(13.2f, 2.37f, 13.77f, 1.74f, 14.52f, 2.31f)
                cubicTo(17.31f, 4.87f, 20.11f, 7.44f, 22.9f, 10.0f)
                cubicTo(23.28f, 10.35f, 23.28f, 10.95f, 22.9f, 11.3f)
                cubicTo(20.11f, 13.86f, 17.31f, 16.43f, 14.52f, 18.99f)
                cubicTo(13.77f, 19.56f, 13.2f, 18.93f, 13.2f, 18.1f)
                cubicTo(13.2f, 16.9f, 13.2f, 15.7f, 13.2f, 14.5f)
                cubicTo(8.7f, 14.9f, 4.8f, 16.9f, 1.4f, 20.4f)
                cubicTo(.9f, 21.1f, -.1f, 20.7f, .3f, 19.7f)
                cubicTo(1.5f, 12.6f, 6.3f, 7.3f, 13.2f, 6.5f)
            }
        }
        close()
    }

    override fun createOutline(size: Size, layoutDirection: LayoutDirection, density: Density): Outline =
        entry(size, density.density).outline

    override fun exactContoursFor(outline: Outline): List<LiquidGlassExactContour>? =
        entries.firstOrNull { it.outline === outline }?.exact?.let(::listOf)

    fun opticalProfile(size: Size, density: Float): LiquidGlassCachedOutlineProfile = entry(size, density).profile

    /** The glyph silhouette at its pixel size, used for the rim stroke over the glass body. */
    fun contourPath(size: Size, density: Float): Path = entry(size, density).outline.path

    private fun entry(size: Size, density: Float): Entry {
        entries.firstOrNull { it.size == size && it.density == density }?.let { return it }
        val path = Path().apply {
            addPath(glyph)
            fillType = glyph.fillType
            transform(Matrix().apply { scale(size.width / 24f, size.height / 24f) })
        }
        return Entry(size, density, Outline.Generic(path)).also {
            if (entries.size == 4) entries.removeAt(0)
            entries += it
        }
    }
}
