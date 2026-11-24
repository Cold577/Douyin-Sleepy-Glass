.class final Lcom/kyant/shapes/LerpRoundedRectangle;
.super Ljava/lang/Object;
.source "Lerp.kt"

# interfaces
.implements Lcom/kyant/shapes/RoundedRectangularShape;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLerp.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Lerp.kt\ncom/kyant/shapes/LerpRoundedRectangle\n+ 2 MathHelpers.kt\nandroidx/compose/ui/util/MathHelpersKt\n+ 3 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,113:1\n65#2,10:114\n65#2,10:124\n65#2,10:134\n65#2,10:144\n57#3:154\n61#3:157\n60#4:155\n70#4:158\n23#5:156\n*S KotlinDebug\n*F\n+ 1 Lerp.kt\ncom/kyant/shapes/LerpRoundedRectangle\n*L\n71#1:114,10\n73#1:124,10\n75#1:134,10\n77#1:144,10\n85#1:154\n85#1:157\n85#1:155\n85#1:158\n85#1:156\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\u0008\u0083\u0008\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0006\u0010\u0003\u001a\u00020\u0001\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\'\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0018H\u0016\u00a2\u0006\u0004\u0008\u0019\u0010\u001aJ\'\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0018H\u0016\u00a2\u0006\u0004\u0008\u001d\u0010\u001eJ\u0010\u0010\u001f\u001a\u00020\u00002\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\t\u0010 \u001a\u00020\u0001H\u00c6\u0003J\t\u0010!\u001a\u00020\u0001H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0005H\u00c6\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J3\u0010\u001f\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u00c6\u0001J\u0014\u0010$\u001a\u00020%2\u0008\u0010&\u001a\u0004\u0018\u00010\'H\u00d6\u0083\u0004J\n\u0010(\u001a\u00020)H\u00d6\u0081\u0004J\n\u0010*\u001a\u00020+H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0003\u001a\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0016\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\u00ca\u0001\u0002\u0008-\u00a8\u0006,"
    }
    d2 = {
        "Lcom/kyant/shapes/LerpRoundedRectangle;",
        "Lcom/kyant/shapes/RoundedRectangularShape;",
        "start",
        "stop",
        "fraction",
        "",
        "style",
        "Lcom/kyant/shapes/RoundedCornerStyle;",
        "<init>",
        "(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)V",
        "getStart",
        "()Lcom/kyant/shapes/RoundedRectangularShape;",
        "getStop",
        "getFraction",
        "()F",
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
        "component1",
        "component2",
        "component3",
        "component4",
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


# instance fields
.field private final fraction:F

.field private final start:Lcom/kyant/shapes/RoundedRectangularShape;

.field private final stop:Lcom/kyant/shapes/RoundedRectangularShape;

.field private final style:Lcom/kyant/shapes/RoundedCornerStyle;


# direct methods
.method public constructor <init>(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)V
    .locals 1

    const-string/jumbo v0, "start"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "stop"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->start:Lcom/kyant/shapes/RoundedRectangularShape;

    .line 53
    iput-object p2, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->stop:Lcom/kyant/shapes/RoundedRectangularShape;

    .line 54
    iput p3, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    .line 55
    iput-object p4, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    return-void
.end method

.method public static synthetic copy$default(Lcom/kyant/shapes/LerpRoundedRectangle;Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;ILjava/lang/Object;)Lcom/kyant/shapes/LerpRoundedRectangle;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->start:Lcom/kyant/shapes/RoundedRectangularShape;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->stop:Lcom/kyant/shapes/RoundedRectangularShape;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/kyant/shapes/LerpRoundedRectangle;->copy(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/LerpRoundedRectangle;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    iget-object p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->start:Lcom/kyant/shapes/RoundedRectangularShape;

    return-object p0
.end method

.method public final component2()Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    iget-object p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->stop:Lcom/kyant/shapes/RoundedRectangularShape;

    return-object p0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    return p0
.end method

.method public final component4()Lcom/kyant/shapes/RoundedCornerStyle;
    .locals 0

    iget-object p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    return-object p0
.end method

.method public copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/LerpRoundedRectangle;
    .locals 3

    const-string/jumbo v0, "style"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    new-instance v0, Lcom/kyant/shapes/LerpRoundedRectangle;

    .line 107
    iget-object v1, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->start:Lcom/kyant/shapes/RoundedRectangularShape;

    .line 108
    iget-object v2, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->stop:Lcom/kyant/shapes/RoundedRectangularShape;

    .line 109
    iget p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    .line 106
    invoke-direct {v0, v1, v2, p0, p1}, Lcom/kyant/shapes/LerpRoundedRectangle;-><init>(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)V

    return-object v0
.end method

.method public final copy(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/LerpRoundedRectangle;
    .locals 0

    const-string/jumbo p0, "start"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p0, "stop"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/kyant/shapes/LerpRoundedRectangle;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/kyant/shapes/LerpRoundedRectangle;-><init>(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)V

    return-object p0
.end method

.method public bridge synthetic copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    .line 50
    invoke-virtual {p0, p1}, Lcom/kyant/shapes/LerpRoundedRectangle;->copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/LerpRoundedRectangle;

    move-result-object p0

    check-cast p0, Lcom/kyant/shapes/RoundedRectangularShape;

    return-object p0
.end method

.method public corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;
    .locals 6

    const-string v0, "layoutDirection"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "density"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    iget-object v0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->start:Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/kyant/shapes/RoundedRectangularShape;->corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->stop:Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-interface {v1, p1, p2, p3, p4}, Lcom/kyant/shapes/RoundedRectangularShape;->corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    move-result-object p3

    .line 65
    invoke-static {v0, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_0

    return-object v0

    .line 68
    :cond_0
    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/Size;->getMinDimension-impl(J)F

    move-result p1

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float/2addr p1, p2

    .line 69
    new-instance p2, Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    .line 71
    invoke-virtual {v0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopLeft()F

    move-result p4

    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopLeft()F

    move-result v1

    iget v2, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    invoke-static {p4, v1, v2}, Landroidx/compose/ui/util/MathHelpersKt;->lerp(FFF)F

    move-result p4

    const/4 v1, 0x0

    cmpg-float v2, p4, v1

    if-gez v2, :cond_1

    move p4, v1

    :cond_1
    cmpl-float v2, p4, p1

    if-lez v2, :cond_2

    move p4, p1

    .line 73
    :cond_2
    invoke-virtual {v0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopRight()F

    move-result v2

    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopRight()F

    move-result v3

    iget v4, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    invoke-static {v2, v3, v4}, Landroidx/compose/ui/util/MathHelpersKt;->lerp(FFF)F

    move-result v2

    cmpg-float v3, v2, v1

    if-gez v3, :cond_3

    move v2, v1

    :cond_3
    cmpl-float v3, v2, p1

    if-lez v3, :cond_4

    move v2, p1

    .line 75
    :cond_4
    invoke-virtual {v0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomRight()F

    move-result v3

    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomRight()F

    move-result v4

    iget v5, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    invoke-static {v3, v4, v5}, Landroidx/compose/ui/util/MathHelpersKt;->lerp(FFF)F

    move-result v3

    cmpg-float v4, v3, v1

    if-gez v4, :cond_5

    move v3, v1

    :cond_5
    cmpl-float v4, v3, p1

    if-lez v4, :cond_6

    move v3, p1

    .line 77
    :cond_6
    invoke-virtual {v0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomLeft()F

    move-result v0

    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomLeft()F

    move-result p3

    iget p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    invoke-static {v0, p3, p0}, Landroidx/compose/ui/util/MathHelpersKt;->lerp(FFF)F

    move-result p0

    cmpg-float p3, p0, v1

    if-ltz p3, :cond_7

    move v1, p0

    :cond_7
    cmpl-float p0, v1, p1

    if-gtz p0, :cond_8

    move p1, v1

    .line 69
    :cond_8
    invoke-direct {p2, p4, v2, v3, p1}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;-><init>(FFFF)V

    return-object p2
.end method

.method public createOutline-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;
    .locals 7

    const-string v0, "layoutDirection"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "density"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/kyant/shapes/LerpRoundedRectangle;->corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    move-result-object p3

    .line 84
    invoke-virtual {p0}, Lcom/kyant/shapes/LerpRoundedRectangle;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p4

    if-nez p4, :cond_0

    .line 85
    new-instance p0, Landroidx/compose/ui/graphics/Outline$Rectangle;

    new-instance p3, Landroidx/compose/ui/geometry/Rect;

    const/16 p4, 0x20

    shr-long v0, p1, p4

    long-to-int p4, v0

    .line 156
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    const/4 p2, 0x0

    .line 85
    invoke-direct {p3, p2, p2, p4, p1}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    invoke-direct {p0, p3}, Landroidx/compose/ui/graphics/Outline$Rectangle;-><init>(Landroidx/compose/ui/geometry/Rect;)V

    check-cast p0, Landroidx/compose/ui/graphics/Outline;

    return-object p0

    .line 87
    :cond_0
    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopLeft()F

    move-result p4

    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopRight()F

    move-result v0

    cmpg-float p4, p4, v0

    if-nez p4, :cond_1

    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopRight()F

    move-result p4

    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomRight()F

    move-result v0

    cmpg-float p4, p4, v0

    if-nez p4, :cond_1

    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomRight()F

    move-result p4

    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomLeft()F

    move-result v0

    cmpg-float p4, p4, v0

    if-nez p4, :cond_1

    .line 90
    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopLeft()F

    move-result p3

    .line 91
    invoke-virtual {p0}, Lcom/kyant/shapes/LerpRoundedRectangle;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p0

    .line 88
    invoke-static {p1, p2, p3, p0}, Lcom/kyant/shapes/RoundedRectangleOutlineKt;->roundedRectangleOutline-Pq9zytI(JFLcom/kyant/shapes/RoundedCornerStyle;)Landroidx/compose/ui/graphics/Outline;

    move-result-object p0

    return-object p0

    .line 96
    :cond_1
    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopLeft()F

    move-result v2

    .line 97
    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopRight()F

    move-result v3

    .line 98
    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomRight()F

    move-result v4

    .line 99
    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomLeft()F

    move-result v5

    .line 100
    invoke-virtual {p0}, Lcom/kyant/shapes/LerpRoundedRectangle;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object v6

    move-wide v0, p1

    .line 94
    invoke-static/range {v0 .. v6}, Lcom/kyant/shapes/RoundedRectangleOutlineKt;->roundedRectangleOutline-LjSzlW0(JFFFFLcom/kyant/shapes/RoundedCornerStyle;)Landroidx/compose/ui/graphics/Outline;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/kyant/shapes/LerpRoundedRectangle;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/kyant/shapes/LerpRoundedRectangle;

    iget-object v1, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->start:Lcom/kyant/shapes/RoundedRectangularShape;

    iget-object v3, p1, Lcom/kyant/shapes/LerpRoundedRectangle;->start:Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->stop:Lcom/kyant/shapes/RoundedRectangularShape;

    iget-object v3, p1, Lcom/kyant/shapes/LerpRoundedRectangle;->stop:Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    iget v3, p1, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    iget-object p1, p1, Lcom/kyant/shapes/LerpRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getFraction()F
    .locals 0

    .line 54
    iget p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    return p0
.end method

.method public final getStart()Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->start:Lcom/kyant/shapes/RoundedRectangularShape;

    return-object p0
.end method

.method public final getStop()Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->stop:Lcom/kyant/shapes/RoundedRectangularShape;

    return-object p0
.end method

.method public getStyle()Lcom/kyant/shapes/RoundedCornerStyle;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->start:Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->stop:Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/kyant/shapes/RoundedCornerStyle;->hashCode()I

    move-result p0

    :goto_0
    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->start:Lcom/kyant/shapes/RoundedRectangularShape;

    iget-object v1, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->stop:Lcom/kyant/shapes/RoundedRectangularShape;

    iget v2, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->fraction:F

    iget-object p0, p0, Lcom/kyant/shapes/LerpRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "LerpRoundedRectangle(start="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", stop="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fraction="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", style="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
