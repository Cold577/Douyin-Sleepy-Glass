.class public final Lcom/kyant/shapes/RectangleCornerRadiiKt;
.super Ljava/lang/Object;
.source "RectangleCornerRadii.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0018\u0002\n\u0000\u001a$\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u0005H\u0007b\u0002\u0008\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "lerp",
        "Lcom/kyant/shapes/RectangleCornerRadii;",
        "start",
        "stop",
        "fraction",
        "",
        "Landroidx/compose/runtime/Stable;",
        "Shapes:shapes"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final lerp(Lcom/kyant/shapes/RectangleCornerRadii;Lcom/kyant/shapes/RectangleCornerRadii;F)Lcom/kyant/shapes/RectangleCornerRadii;
    .locals 7

    const-string/jumbo v0, "start"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "stop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    new-instance v1, Lcom/kyant/shapes/RectangleCornerRadii;

    .line 23
    invoke-virtual {p0}, Lcom/kyant/shapes/RectangleCornerRadii;->getTopStart-D9Ej5fM()F

    move-result v0

    invoke-virtual {p1}, Lcom/kyant/shapes/RectangleCornerRadii;->getTopStart-D9Ej5fM()F

    move-result v2

    invoke-static {v0, v2, p2}, Landroidx/compose/ui/unit/DpKt;->lerp-Md-fbLM(FFF)F

    move-result v2

    .line 24
    invoke-virtual {p0}, Lcom/kyant/shapes/RectangleCornerRadii;->getTopEnd-D9Ej5fM()F

    move-result v0

    invoke-virtual {p1}, Lcom/kyant/shapes/RectangleCornerRadii;->getTopEnd-D9Ej5fM()F

    move-result v3

    invoke-static {v0, v3, p2}, Landroidx/compose/ui/unit/DpKt;->lerp-Md-fbLM(FFF)F

    move-result v3

    .line 25
    invoke-virtual {p0}, Lcom/kyant/shapes/RectangleCornerRadii;->getBottomEnd-D9Ej5fM()F

    move-result v0

    invoke-virtual {p1}, Lcom/kyant/shapes/RectangleCornerRadii;->getBottomEnd-D9Ej5fM()F

    move-result v4

    invoke-static {v0, v4, p2}, Landroidx/compose/ui/unit/DpKt;->lerp-Md-fbLM(FFF)F

    move-result v4

    .line 26
    invoke-virtual {p0}, Lcom/kyant/shapes/RectangleCornerRadii;->getBottomStart-D9Ej5fM()F

    move-result p0

    invoke-virtual {p1}, Lcom/kyant/shapes/RectangleCornerRadii;->getBottomStart-D9Ej5fM()F

    move-result p1

    invoke-static {p0, p1, p2}, Landroidx/compose/ui/unit/DpKt;->lerp-Md-fbLM(FFF)F

    move-result v5

    const/4 v6, 0x0

    .line 22
    invoke-direct/range {v1 .. v6}, Lcom/kyant/shapes/RectangleCornerRadii;-><init>(FFFFLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method
