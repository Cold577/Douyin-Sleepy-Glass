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

internal data class SidebarIconBounds(
    val icon: SidebarIcon,
    val bounds: IntRect,
    val accent: Int = 0,
    val foregroundBounds: IntRect? = null,
    val plateBounds: IntRect? = null,
) {
    fun relativeTo(origin: IntOffset) = copy(
        bounds = bounds.translate(-origin),
        foregroundBounds = foregroundBounds?.translate(-origin),
        plateBounds = plateBounds?.translate(-origin),
    )
}

/** The CPU clip and Sleepy optics use the same closed silhouette. */
internal class SidebarIconShape(private val icon: SidebarIcon) : Shape, LiquidGlassExactContourShape {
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
            SidebarIcon.Avatar, SidebarIcon.Music -> {
                fillType = PathFillType.EvenOdd
                // Enclose the whole circular bitmap and keep the annulus thick enough
                // that its refraction reads as a frame instead of a hairline.
                addOval(Rect(.25f, .25f, 23.75f, 23.75f))
                addOval(Rect(2.35f, 2.35f, 21.65f, 21.65f))
            }
            SidebarIcon.Like -> {
                moveTo(12f, 4.2f)
                cubicTo(7.8f, -.6f, .5f, 1.2f, .35f, 7.9f)
                cubicTo(.16f, 14f, 8.4f, 20.8f, 11.2f, 23f)
                cubicTo(11.65f, 23.37f, 12.35f, 23.37f, 12.8f, 23f)
                cubicTo(15.6f, 20.8f, 23.84f, 14f, 23.65f, 7.9f)
                cubicTo(23.5f, 1.2f, 16.2f, -.6f, 12f, 4.2f)
            }
            SidebarIcon.Comment -> {
                moveTo(12f, .7f)
                cubicTo(5.6f, .7f, .55f, 5.3f, .55f, 11.2f)
                cubicTo(.55f, 16.7f, 5.3f, 20.8f, 11.5f, 21.2f)
                cubicTo(13f, 21.28f, 13f, 22f, 12.5f, 23f)
                cubicTo(12.2f, 23.7f, 12.9f, 23.8f, 13.6f, 23.5f)
                cubicTo(19.4f, 20.9f, 23.45f, 17.4f, 23.45f, 11.2f)
                cubicTo(23.45f, 5.3f, 18.4f, .7f, 12f, .7f)
            }
            SidebarIcon.Collect -> {
                moveTo(11.15f, 1.1f)
                quadraticTo(12f, -.35f, 12.85f, 1.1f)
                lineTo(16f, 7.45f)
                lineTo(22.95f, 8.48f)
                quadraticTo(24.45f, 8.72f, 23.3f, 9.85f)
                lineTo(18.25f, 14.82f)
                lineTo(19.47f, 21.75f)
                quadraticTo(19.72f, 23.4f, 18.3f, 22.65f)
                lineTo(12f, 19.35f)
                lineTo(5.7f, 22.65f)
                quadraticTo(4.28f, 23.4f, 4.53f, 21.75f)
                lineTo(5.75f, 14.82f)
                lineTo(.7f, 9.85f)
                quadraticTo(-.45f, 8.72f, 1.05f, 8.48f)
                lineTo(8f, 7.45f)
            }
            SidebarIcon.Share -> {
                moveTo(13.3f, 3f)
                quadraticTo(13.3f, 1.6f, 14.45f, 2.55f)
                lineTo(23.2f, 10.4f)
                quadraticTo(24.1f, 11.25f, 23.2f, 12.1f)
                lineTo(14.45f, 20.2f)
                quadraticTo(13.3f, 21.25f, 13.3f, 19.8f)
                lineTo(13.3f, 16.2f)
                cubicTo(8.1f, 16.05f, 4.7f, 17.3f, 1.55f, 20.95f)
                quadraticTo(.55f, 22.1f, .55f, 20.65f)
                cubicTo(.85f, 13.15f, 4.9f, 7.75f, 13.3f, 7.2f)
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
