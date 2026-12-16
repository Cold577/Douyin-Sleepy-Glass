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
    val avatarOpeningBounds: IntRect? = null,
    val showNative: Boolean = false,
) {
    val replacesNative: Boolean get() = icon.replacesGlyph && !showNative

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
                moveTo(13.311f, 21.812f)
                cubicTo(12.853f, 22.121f, 12.339f, 22.395f, 11.994f, 22.395f)
                cubicTo(11.651f, 22.395f, 11.147f, 22.121f, 10.689f, 21.812f)
                cubicTo(4.707f, 17.915f, .8f, 13.297f, .8f, 8.646f)
                cubicTo(.8f, 4.452f, 3.710f, 1.610f, 7.239f, 1.610f)
                cubicTo(9.347f, 1.610f, 10.918f, 2.724f, 11.872f, 4.380f)
                cubicTo(11.926f, 4.473f, 12.064f, 4.474f, 12.119f, 4.382f)
                cubicTo(13.091f, 2.726f, 14.652f, 1.610f, 16.761f, 1.610f)
                cubicTo(20.290f, 1.610f, 23.2f, 4.452f, 23.2f, 8.646f)
                cubicTo(23.2f, 13.297f, 19.293f, 17.915f, 13.311f, 21.812f)
            }
            SidebarIcon.Comment -> {
                moveTo(12f, 1.2f)
                cubicTo(5.808f, 1.2f, .8f, 5.262f, .8f, 10.496f)
                cubicTo(.8f, 15.316f, 5.142f, 19.176f, 10.737f, 19.712f)
                cubicTo(11.989f, 19.833f, 12.056f, 20.672f, 11.65f, 21.45f)
                cubicTo(11.278f, 22.157f, 11.831f, 22.986f, 12.677f, 22.764f)
                cubicTo(19.117f, 20.935f, 23.2f, 16.135f, 23.2f, 10.496f)
                cubicTo(23.2f, 5.262f, 18.192f, 1.2f, 12f, 1.2f)
            }
            SidebarIcon.Collect -> {
                moveTo(11.75f, 1.73f)
                quadraticTo(12f, .97f, 12.25f, 1.73f)
                lineTo(15.25f, 8.05f)
                lineTo(22.75f, 9.15f)
                quadraticTo(23.56f, 9.28f, 22.98f, 9.85f)
                lineTo(17.55f, 14.9f)
                lineTo(18.97f, 22.15f)
                quadraticTo(19.02f, 23.2f, 18.4f, 22.45f)
                lineTo(12f, 18.9f)
                lineTo(5.6f, 22.45f)
                quadraticTo(4.98f, 23.2f, 5.03f, 22.15f)
                lineTo(6.45f, 14.9f)
                lineTo(1.02f, 9.85f)
                quadraticTo(.44f, 9.28f, 1.25f, 9.15f)
                lineTo(8.75f, 8.05f)
            }
            SidebarIcon.Share -> {
                moveTo(13.466f, 4.51f)
                cubicTo(13.466f, 3.754f, 14.021f, 3.18f, 14.753f, 3.7f)
                cubicTo(17.473f, 6.032f, 20.202f, 8.373f, 22.922f, 10.705f)
                cubicTo(23.293f, 11.024f, 23.293f, 11.57f, 22.922f, 11.889f)
                cubicTo(20.202f, 14.221f, 17.473f, 16.563f, 14.753f, 18.895f)
                cubicTo(14.021f, 19.414f, 13.466f, 18.84f, 13.466f, 18.084f)
                cubicTo(13.466f, 16.991f, 13.466f, 15.898f, 13.466f, 14.804f)
                cubicTo(9.079f, 15.169f, 5.277f, 16.991f, 1.962f, 20.179f)
                cubicTo(1.475f, 20.817f, .5f, 20.453f, .89f, 19.542f)
                cubicTo(2.06f, 13.074f, 6.739f, 8.245f, 13.466f, 7.517f)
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
