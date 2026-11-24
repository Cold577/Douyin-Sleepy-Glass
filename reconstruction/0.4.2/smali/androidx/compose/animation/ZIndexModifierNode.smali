.class final Landroidx/compose/animation/ZIndexModifierNode;
.super Landroidx/compose/ui/Modifier$Node;
.source "AnimatedContent.kt"

# interfaces
.implements Landroidx/compose/ui/node/LayoutModifierNode;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0002\u0018\u00002\u00020\u00012\u00020\u0002B\u0019\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J#\u0010\u0011\u001a\u00020\u0012*\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0016\u00a2\u0006\u0004\u0008\u0018\u0010\u0019R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u001a"
    }
    d2 = {
        "Landroidx/compose/animation/ZIndexModifierNode;",
        "Landroidx/compose/ui/node/LayoutModifierNode;",
        "Landroidx/compose/ui/Modifier$Node;",
        "zIndex",
        "",
        "stateForContent",
        "",
        "<init>",
        "(FLjava/lang/Object;)V",
        "getZIndex",
        "()F",
        "setZIndex",
        "(F)V",
        "getStateForContent",
        "()Ljava/lang/Object;",
        "setStateForContent",
        "(Ljava/lang/Object;)V",
        "measure",
        "Landroidx/compose/ui/layout/MeasureResult;",
        "Landroidx/compose/ui/layout/MeasureScope;",
        "measurable",
        "Landroidx/compose/ui/layout/Measurable;",
        "constraints",
        "Landroidx/compose/ui/unit/Constraints;",
        "measure-3p2s80s",
        "(Landroidx/compose/ui/layout/MeasureScope;Landroidx/compose/ui/layout/Measurable;J)Landroidx/compose/ui/layout/MeasureResult;",
        "animation"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private stateForContent:Ljava/lang/Object;

.field private zIndex:F


# direct methods
.method public constructor <init>(FLjava/lang/Object;)V
    .locals 0

    .line 1423
    invoke-direct {p0}, Landroidx/compose/ui/Modifier$Node;-><init>()V

    iput p1, p0, Landroidx/compose/animation/ZIndexModifierNode;->zIndex:F

    iput-object p2, p0, Landroidx/compose/animation/ZIndexModifierNode;->stateForContent:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final getStateForContent()Ljava/lang/Object;
    .locals 0

    .line 1423
    iget-object p0, p0, Landroidx/compose/animation/ZIndexModifierNode;->stateForContent:Ljava/lang/Object;

    return-object p0
.end method

.method public final getZIndex()F
    .locals 0

    .line 1423
    iget p0, p0, Landroidx/compose/animation/ZIndexModifierNode;->zIndex:F

    return p0
.end method

.method public measure-3p2s80s(Landroidx/compose/ui/layout/MeasureScope;Landroidx/compose/ui/layout/Measurable;J)Landroidx/compose/ui/layout/MeasureResult;
    .locals 7

    .line 1429
    invoke-interface {p2, p3, p4}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object p2

    .line 1430
    invoke-virtual {p2}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v2

    new-instance p3, Landroidx/compose/animation/ZIndexModifierNode$measure$1;

    invoke-direct {p3, p2, p0}, Landroidx/compose/animation/ZIndexModifierNode$measure$1;-><init>(Landroidx/compose/ui/layout/Placeable;Landroidx/compose/animation/ZIndexModifierNode;)V

    move-object v4, p3

    check-cast v4, Lkotlin/jvm/functions/Function1;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Landroidx/compose/ui/layout/MeasureScope;->layout$default(Landroidx/compose/ui/layout/MeasureScope;IILjava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/layout/MeasureResult;

    move-result-object p0

    return-object p0
.end method

.method public final setStateForContent(Ljava/lang/Object;)V
    .locals 0

    .line 1423
    iput-object p1, p0, Landroidx/compose/animation/ZIndexModifierNode;->stateForContent:Ljava/lang/Object;

    return-void
.end method

.method public final setZIndex(F)V
    .locals 0

    .line 1423
    iput p1, p0, Landroidx/compose/animation/ZIndexModifierNode;->zIndex:F

    return-void
.end method
