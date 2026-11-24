.class public interface abstract Lcom/kyant/shapes/RoundedRectangularShape;
.super Ljava/lang/Object;
.source "RoundedRectangularShape.kt"

# interfaces
.implements Landroidx/compose/ui/graphics/Shape;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kyant/shapes/RoundedRectangularShape$Corners;,
        Lcom/kyant/shapes/RoundedRectangularShape$DefaultImpls;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0008w\u0018\u00002\u00020\u0001:\u0001\u0011J\'\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH&\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ\u0010\u0010\u0010\u001a\u00020\u00002\u0006\u0010\u0002\u001a\u00020\u0003H&R\u0016\u0010\u0002\u001a\u0004\u0018\u00010\u00038VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0004\u0010\u0005\u0082\u0001\u0006\u0012\u0013\u0014\u0015\u0016\u0017\u00ca\u0001\u0002\u0008\u0019\u00a8\u0006\u0018\u00c0\u0006\u0003"
    }
    d2 = {
        "Lcom/kyant/shapes/RoundedRectangularShape;",
        "Landroidx/compose/ui/graphics/Shape;",
        "style",
        "Lcom/kyant/shapes/RoundedCornerStyle;",
        "getStyle",
        "()Lcom/kyant/shapes/RoundedCornerStyle;",
        "corners",
        "Lcom/kyant/shapes/RoundedRectangularShape$Corners;",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "corners-Pq9zytI",
        "(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;",
        "copy",
        "Corners",
        "Lcom/kyant/shapes/Capsule;",
        "Lcom/kyant/shapes/CopyRoundedRectangle;",
        "Lcom/kyant/shapes/LerpRoundedRectangle;",
        "Lcom/kyant/shapes/Rectangle;",
        "Lcom/kyant/shapes/RoundedRectangle;",
        "Lcom/kyant/shapes/UnevenRoundedRectangle;",
        "Shapes:shapes",
        "Landroidx/compose/runtime/Immutable;"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic access$getStyle$jd(Lcom/kyant/shapes/RoundedRectangularShape;)Lcom/kyant/shapes/RoundedCornerStyle;
    .locals 0

    .line 9
    invoke-super {p0}, Lcom/kyant/shapes/RoundedRectangularShape;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangularShape;
.end method

.method public abstract corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;
.end method

.method public getStyle()Lcom/kyant/shapes/RoundedCornerStyle;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method
