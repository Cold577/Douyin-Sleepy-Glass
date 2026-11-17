// Upstream: Kyant0/AndroidLiquidGlass bebb11a91bd97bf1dabde479f3b332ad9898731f, Apache-2.0.
// Modifications Copyright (c) 2026 Sleepy contributors, GPL-3.0-or-later.
// Original upstream portions retain their Apache-2.0 license.
package com.kyant.backdrop.backdrops

import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.graphics.layer.drawLayer
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.node.DrawModifierNode
import androidx.compose.ui.node.GlobalPositionAwareModifierNode
import androidx.compose.ui.node.ModifierNodeElement
import androidx.compose.ui.node.invalidateDraw
import androidx.compose.ui.platform.InspectorInfo
import com.kyant.backdrop.internal.recordLayer

// Opt in only for ordinary, pane-free source recordings whose onDraw is the
// screen content itself. Custom sampling-only sources retain the original path.
fun Modifier.layerBackdrop(backdrop: LayerBackdrop, drawRecordedContent: Boolean = false): Modifier =
    this then LayerBackdropElement(backdrop, drawRecordedContent)

private class LayerBackdropElement(
    val backdrop: LayerBackdrop,
    val drawRecordedContent: Boolean,
) : ModifierNodeElement<LayerBackdropNode>() {

    override fun create(): LayerBackdropNode {
        return LayerBackdropNode(backdrop, drawRecordedContent)
    }

    override fun update(node: LayerBackdropNode) {
        if (node.backdrop != backdrop) {
            node.backdrop.layerCoordinates = null
            node.backdrop = backdrop
        }
        node.drawRecordedContent = drawRecordedContent
        node.invalidateDraw()
    }

    override fun InspectorInfo.inspectableProperties() {
        name = "layerBackdrop"
        properties["backdrop"] = backdrop
        properties["drawRecordedContent"] = drawRecordedContent
    }

    override fun equals(other: Any?): Boolean {
        if (this === other) return true
        if (other !is LayerBackdropElement) return false

        if (backdrop != other.backdrop) return false
        if (drawRecordedContent != other.drawRecordedContent) return false

        return true
    }

    override fun hashCode(): Int {
        return 31 * backdrop.hashCode() + drawRecordedContent.hashCode()
    }
}

private class LayerBackdropNode(
    var backdrop: LayerBackdrop,
    var drawRecordedContent: Boolean,
) : DrawModifierNode, GlobalPositionAwareModifierNode, Modifier.Node() {

    override fun ContentDrawScope.draw() {
        if (!drawRecordedContent) drawContent()
        recordLayer(backdrop.graphicsLayer) { backdrop.onDraw(this@draw) }
        backdrop.notifyRecorded()
        if (drawRecordedContent) drawLayer(backdrop.graphicsLayer)
    }

    override fun onGloballyPositioned(coordinates: LayoutCoordinates) {
        if (coordinates.isAttached) {
            backdrop.layerCoordinates = coordinates
        }
    }

    override fun onDetach() {
        backdrop.layerCoordinates = null
    }
}
