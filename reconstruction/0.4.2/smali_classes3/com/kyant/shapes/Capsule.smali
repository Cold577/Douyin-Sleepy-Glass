.class public final Lcom/kyant/shapes/Capsule;
.super Ljava/lang/Object;
.source "Capsule.kt"

# interfaces
.implements Lcom/kyant/shapes/RoundedRectangularShape;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u0011\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\'\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J\'\u0010\u0012\u001a\u00020\u00132\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016\u00a2\u0006\u0004\u0008\u0014\u0010\u0015J\u0010\u0010\u0016\u001a\u00020\u00002\u0006\u0010\u0002\u001a\u00020\u0003H\u0016J\u0014\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u0096\u0082\u0004J\n\u0010\u001b\u001a\u00020\u001cH\u0096\u0080\u0004J\n\u0010\u001d\u001a\u00020\u001eH\u0096\u0080\u0004R\u0014\u0010\u0002\u001a\u00020\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00ca\u0001\u0002\u0008 \u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/kyant/shapes/Capsule;",
        "Lcom/kyant/shapes/RoundedRectangularShape;",
        "style",
        "Lcom/kyant/shapes/RoundedCornerStyle;",
        "<init>",
        "(Lcom/kyant/shapes/RoundedCornerStyle;)V",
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
        "createOutline",
        "Landroidx/compose/ui/graphics/Outline;",
        "createOutline-Pq9zytI",
        "(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "toString",
        "",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final style:Lcom/kyant/shapes/RoundedCornerStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/kyant/shapes/Capsule;-><init>(Lcom/kyant/shapes/RoundedCornerStyle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/kyant/shapes/RoundedCornerStyle;)V
    .locals 1

    const-string/jumbo v0, "style"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/kyant/shapes/Capsule;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/kyant/shapes/RoundedCornerStyle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 11
    sget-object p1, Lcom/kyant/shapes/RoundedCornerStyle;->Continuous:Lcom/kyant/shapes/RoundedCornerStyle;

    .line 10
    :cond_0
    invoke-direct {p0, p1}, Lcom/kyant/shapes/Capsule;-><init>(Lcom/kyant/shapes/RoundedCornerStyle;)V

    return-void
.end method


# virtual methods
.method public copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/Capsule;
    .locals 0

    const-string/jumbo p0, "style"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    new-instance p0, Lcom/kyant/shapes/Capsule;

    invoke-direct {p0, p1}, Lcom/kyant/shapes/Capsule;-><init>(Lcom/kyant/shapes/RoundedCornerStyle;)V

    return-object p0
.end method

.method public bridge synthetic copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    .line 9
    invoke-virtual {p0, p1}, Lcom/kyant/shapes/Capsule;->copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/Capsule;

    move-result-object p0

    check-cast p0, Lcom/kyant/shapes/RoundedRectangularShape;

    return-object p0
.end method

.method public corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;
    .locals 0

    const-string p0, "layoutDirection"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "density"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/Size;->getMinDimension-impl(J)F

    move-result p0

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float/2addr p0, p1

    .line 20
    new-instance p1, Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    invoke-direct {p1, p0, p0, p0, p0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;-><init>(FFFF)V

    return-object p1
.end method

.method public createOutline-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;
    .locals 1

    const-string v0, "layoutDirection"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "density"

    invoke-static {p4, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/Size;->getMinDimension-impl(J)F

    move-result p3

    const/high16 p4, 0x3f000000    # 0.5f

    mul-float/2addr p3, p4

    .line 33
    invoke-virtual {p0}, Lcom/kyant/shapes/Capsule;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p0

    .line 30
    invoke-static {p1, p2, p3, p0}, Lcom/kyant/shapes/RoundedRectangleOutlineKt;->roundedRectangleOutline-Pq9zytI(JFLcom/kyant/shapes/RoundedCornerStyle;)Landroidx/compose/ui/graphics/Outline;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 42
    :cond_0
    instance-of v1, p1, Lcom/kyant/shapes/Capsule;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 44
    :cond_1
    invoke-virtual {p0}, Lcom/kyant/shapes/Capsule;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p0

    check-cast p1, Lcom/kyant/shapes/Capsule;

    invoke-virtual {p1}, Lcom/kyant/shapes/Capsule;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p1

    if-eq p0, p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public getStyle()Lcom/kyant/shapes/RoundedCornerStyle;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/kyant/shapes/Capsule;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/kyant/shapes/Capsule;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p0

    invoke-virtual {p0}, Lcom/kyant/shapes/RoundedCornerStyle;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 54
    invoke-virtual {p0}, Lcom/kyant/shapes/Capsule;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Capsule(style="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
