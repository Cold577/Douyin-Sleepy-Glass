.class final Lcom/kyant/shapes/CopyRoundedRectangle;
.super Ljava/lang/Object;
.source "Copy.kt"

# interfaces
.implements Lcom/kyant/shapes/RoundedRectangularShape;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kyant/shapes/CopyRoundedRectangle$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCopy.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Copy.kt\ncom/kyant/shapes/CopyRoundedRectangle\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 MathHelpers.kt\nandroidx/compose/ui/util/MathHelpersKt\n*L\n1#1,120:1\n102#2:121\n102#2:132\n102#2:143\n102#2:154\n102#2:165\n102#2:176\n102#2:187\n102#2:198\n65#3,10:122\n65#3,10:133\n65#3,10:144\n65#3,10:155\n65#3,10:166\n65#3,10:177\n65#3,10:188\n65#3,10:199\n*S KotlinDebug\n*F\n+ 1 Copy.kt\ncom/kyant/shapes/CopyRoundedRectangle\n*L\n75#1:121\n76#1:132\n77#1:143\n78#1:154\n82#1:165\n83#1:176\n84#1:187\n85#1:198\n75#1:122,10\n76#1:133,10\n77#1:144,10\n78#1:155,10\n82#1:166,10\n83#1:177,10\n84#1:188,10\n85#1:199,10\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\u0008\u0083\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0004\u0012\u0006\u0010\u0006\u001a\u00020\u0004\u0012\u0006\u0010\u0007\u001a\u00020\u0004\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\'\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dH\u0016\u00a2\u0006\u0004\u0008\u001e\u0010\u001fJ\'\u0010 \u001a\u00020!2\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dH\u0016\u00a2\u0006\u0004\u0008\"\u0010#J\u0010\u0010$\u001a\u00020\u00002\u0006\u0010\u0008\u001a\u00020\tH\u0016J\t\u0010%\u001a\u00020\u0001H\u00c6\u0003J\u0010\u0010&\u001a\u00020\u0004H\u00c6\u0003\u00a2\u0006\u0004\u0008\'\u0010\u000fJ\u0010\u0010(\u001a\u00020\u0004H\u00c6\u0003\u00a2\u0006\u0004\u0008)\u0010\u000fJ\u0010\u0010*\u001a\u00020\u0004H\u00c6\u0003\u00a2\u0006\u0004\u0008+\u0010\u000fJ\u0010\u0010,\u001a\u00020\u0004H\u00c6\u0003\u00a2\u0006\u0004\u0008-\u0010\u000fJ\t\u0010.\u001a\u00020\tH\u00c6\u0003JL\u0010$\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001\u00a2\u0006\u0004\u0008/\u00100J\u0014\u00101\u001a\u0002022\u0008\u00103\u001a\u0004\u0018\u000104H\u00d6\u0083\u0004J\n\u00105\u001a\u000206H\u00d6\u0081\u0004J\n\u00107\u001a\u000208H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000fR\u0013\u0010\u0005\u001a\u00020\u0004\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u0011\u0010\u000fR\u0013\u0010\u0006\u001a\u00020\u0004\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u0012\u0010\u000fR\u0013\u0010\u0007\u001a\u00020\u0004\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u0013\u0010\u000fR\u0014\u0010\u0008\u001a\u00020\tX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00ca\u0001\u0002\u0008:\u00a8\u00069"
    }
    d2 = {
        "Lcom/kyant/shapes/CopyRoundedRectangle;",
        "Lcom/kyant/shapes/RoundedRectangularShape;",
        "shape",
        "topStart",
        "Landroidx/compose/ui/unit/Dp;",
        "topEnd",
        "bottomEnd",
        "bottomStart",
        "style",
        "Lcom/kyant/shapes/RoundedCornerStyle;",
        "<init>",
        "(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;Lkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getShape",
        "()Lcom/kyant/shapes/RoundedRectangularShape;",
        "getTopStart-D9Ej5fM",
        "()F",
        "F",
        "getTopEnd-D9Ej5fM",
        "getBottomEnd-D9Ej5fM",
        "getBottomStart-D9Ej5fM",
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
        "component2-D9Ej5fM",
        "component3",
        "component3-D9Ej5fM",
        "component4",
        "component4-D9Ej5fM",
        "component5",
        "component5-D9Ej5fM",
        "component6",
        "copy-YLPp7PM",
        "(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/CopyRoundedRectangle;",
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
.field private final bottomEnd:F

.field private final bottomStart:F

.field private final shape:Lcom/kyant/shapes/RoundedRectangularShape;

.field private final style:Lcom/kyant/shapes/RoundedCornerStyle;

.field private final topEnd:F

.field private final topStart:F


# direct methods
.method private constructor <init>(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;)V
    .locals 1

    const-string v0, "shape"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "style"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->shape:Lcom/kyant/shapes/RoundedRectangularShape;

    .line 53
    iput p2, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    .line 54
    iput p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    .line 55
    iput p4, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    .line 56
    iput p5, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    .line 57
    iput-object p6, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/kyant/shapes/CopyRoundedRectangle;-><init>(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;)V

    return-void
.end method

.method public static synthetic copy-YLPp7PM$default(Lcom/kyant/shapes/CopyRoundedRectangle;Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;ILjava/lang/Object;)Lcom/kyant/shapes/CopyRoundedRectangle;
    .locals 0

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->shape:Lcom/kyant/shapes/RoundedRectangularShape;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    :cond_1
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_2

    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    :cond_2
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_3

    iget p4, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    :cond_3
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_4

    iget p5, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    :cond_4
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_5

    iget-object p6, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    :cond_5
    move p7, p5

    move-object p8, p6

    move p5, p3

    move p6, p4

    move-object p3, p1

    move p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p8}, Lcom/kyant/shapes/CopyRoundedRectangle;->copy-YLPp7PM(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/CopyRoundedRectangle;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    iget-object p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->shape:Lcom/kyant/shapes/RoundedRectangularShape;

    return-object p0
.end method

.method public final component2-D9Ej5fM()F
    .locals 0

    iget p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    return p0
.end method

.method public final component3-D9Ej5fM()F
    .locals 0

    iget p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    return p0
.end method

.method public final component4-D9Ej5fM()F
    .locals 0

    iget p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    return p0
.end method

.method public final component5-D9Ej5fM()F
    .locals 0

    iget p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    return p0
.end method

.method public final component6()Lcom/kyant/shapes/RoundedCornerStyle;
    .locals 0

    iget-object p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    return-object p0
.end method

.method public copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/CopyRoundedRectangle;
    .locals 9

    const-string/jumbo v0, "style"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 111
    new-instance v1, Lcom/kyant/shapes/CopyRoundedRectangle;

    .line 112
    iget-object v2, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->shape:Lcom/kyant/shapes/RoundedRectangularShape;

    .line 113
    iget v3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    .line 114
    iget v4, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    .line 115
    iget v5, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    .line 116
    iget v6, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    const/4 v8, 0x0

    move-object v7, p1

    .line 111
    invoke-direct/range {v1 .. v8}, Lcom/kyant/shapes/CopyRoundedRectangle;-><init>(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public bridge synthetic copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    .line 50
    invoke-virtual {p0, p1}, Lcom/kyant/shapes/CopyRoundedRectangle;->copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/CopyRoundedRectangle;

    move-result-object p0

    check-cast p0, Lcom/kyant/shapes/RoundedRectangularShape;

    return-object p0
.end method

.method public final copy-YLPp7PM(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/CopyRoundedRectangle;
    .locals 8

    const-string p0, "shape"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p0, "style"

    invoke-static {p6, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/kyant/shapes/CopyRoundedRectangle;

    const/4 v7, 0x0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/kyant/shapes/CopyRoundedRectangle;-><init>(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;
    .locals 5

    const-string v0, "layoutDirection"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "density"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    iget-object v0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->shape:Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/kyant/shapes/RoundedRectangularShape;->corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    move-result-object v0

    .line 66
    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/Size;->getMinDimension-impl(J)F

    move-result p1

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float/2addr p1, p2

    .line 68
    invoke-virtual {v0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopLeft()F

    move-result p2

    .line 69
    invoke-virtual {v0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopRight()F

    move-result v1

    .line 70
    invoke-virtual {v0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomRight()F

    move-result v2

    .line 71
    invoke-virtual {v0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomLeft()F

    move-result v0

    .line 73
    sget-object v3, Lcom/kyant/shapes/CopyRoundedRectangle$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p3}, Landroidx/compose/ui/unit/LayoutDirection;->ordinal()I

    move-result p3

    aget p3, v3, p3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq p3, v3, :cond_b

    const/4 v3, 0x2

    if-ne p3, v3, :cond_a

    .line 82
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    .line 165
    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_2

    .line 82
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    invoke-interface {p4, p3}, Landroidx/compose/ui/unit/Density;->toPx-0680j_4(F)F

    move-result p3

    cmpg-float v1, p3, v4

    if-gez v1, :cond_0

    move p3, v4

    :cond_0
    cmpl-float v1, p3, p1

    if-lez v1, :cond_1

    move v1, p1

    goto :goto_0

    :cond_1
    move v1, p3

    .line 83
    :cond_2
    :goto_0
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    .line 176
    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_4

    .line 83
    iget p2, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    invoke-interface {p4, p2}, Landroidx/compose/ui/unit/Density;->toPx-0680j_4(F)F

    move-result p2

    cmpg-float p3, p2, v4

    if-gez p3, :cond_3

    move p2, v4

    :cond_3
    cmpl-float p3, p2, p1

    if-lez p3, :cond_4

    move p2, p1

    .line 84
    :cond_4
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    .line 187
    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_7

    .line 84
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    invoke-interface {p4, p3}, Landroidx/compose/ui/unit/Density;->toPx-0680j_4(F)F

    move-result p3

    cmpg-float v0, p3, v4

    if-gez v0, :cond_5

    move p3, v4

    :cond_5
    cmpl-float v0, p3, p1

    if-lez v0, :cond_6

    move v0, p1

    goto :goto_1

    :cond_6
    move v0, p3

    .line 85
    :cond_7
    :goto_1
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    .line 198
    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_16

    .line 85
    iget p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    invoke-interface {p4, p0}, Landroidx/compose/ui/unit/Density;->toPx-0680j_4(F)F

    move-result p0

    cmpg-float p3, p0, v4

    if-ltz p3, :cond_8

    move v4, p0

    :cond_8
    cmpl-float p0, v4, p1

    if-gtz p0, :cond_9

    move p1, v4

    :cond_9
    move v2, p1

    goto/16 :goto_4

    .line 73
    :cond_a
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 75
    :cond_b
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    .line 121
    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_d

    .line 75
    iget p2, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    invoke-interface {p4, p2}, Landroidx/compose/ui/unit/Density;->toPx-0680j_4(F)F

    move-result p2

    cmpg-float p3, p2, v4

    if-gez p3, :cond_c

    move p2, v4

    :cond_c
    cmpl-float p3, p2, p1

    if-lez p3, :cond_d

    move p2, p1

    .line 76
    :cond_d
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    .line 132
    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_10

    .line 76
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    invoke-interface {p4, p3}, Landroidx/compose/ui/unit/Density;->toPx-0680j_4(F)F

    move-result p3

    cmpg-float v1, p3, v4

    if-gez v1, :cond_e

    move p3, v4

    :cond_e
    cmpl-float v1, p3, p1

    if-lez v1, :cond_f

    move v1, p1

    goto :goto_2

    :cond_f
    move v1, p3

    .line 77
    :cond_10
    :goto_2
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    .line 143
    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_13

    .line 77
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    invoke-interface {p4, p3}, Landroidx/compose/ui/unit/Density;->toPx-0680j_4(F)F

    move-result p3

    cmpg-float v2, p3, v4

    if-gez v2, :cond_11

    move p3, v4

    :cond_11
    cmpl-float v2, p3, p1

    if-lez v2, :cond_12

    move v2, p1

    goto :goto_3

    :cond_12
    move v2, p3

    .line 78
    :cond_13
    :goto_3
    iget p3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    .line 154
    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_16

    .line 78
    iget p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    invoke-interface {p4, p0}, Landroidx/compose/ui/unit/Density;->toPx-0680j_4(F)F

    move-result p0

    cmpg-float p3, p0, v4

    if-ltz p3, :cond_14

    move v4, p0

    :cond_14
    cmpl-float p0, v4, p1

    if-gtz p0, :cond_15

    move p1, v4

    :cond_15
    move v0, p1

    .line 90
    :cond_16
    :goto_4
    new-instance p0, Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    invoke-direct {p0, p2, v1, v2, v0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;-><init>(FFFF)V

    return-object p0
.end method

.method public createOutline-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;
    .locals 7

    const-string v0, "layoutDirection"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "density"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/kyant/shapes/CopyRoundedRectangle;->corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    move-result-object p3

    .line 102
    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopLeft()F

    move-result v2

    .line 103
    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopRight()F

    move-result v3

    .line 104
    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomRight()F

    move-result v4

    .line 105
    invoke-virtual {p3}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomLeft()F

    move-result v5

    .line 106
    invoke-virtual {p0}, Lcom/kyant/shapes/CopyRoundedRectangle;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object v6

    move-wide v0, p1

    .line 100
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
    instance-of v1, p1, Lcom/kyant/shapes/CopyRoundedRectangle;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/kyant/shapes/CopyRoundedRectangle;

    iget-object v1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->shape:Lcom/kyant/shapes/RoundedRectangularShape;

    iget-object v3, p1, Lcom/kyant/shapes/CopyRoundedRectangle;->shape:Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    iget v3, p1, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    invoke-static {v1, v3}, Landroidx/compose/ui/unit/Dp;->equals-impl0(FF)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    iget v3, p1, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    invoke-static {v1, v3}, Landroidx/compose/ui/unit/Dp;->equals-impl0(FF)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    iget v3, p1, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    invoke-static {v1, v3}, Landroidx/compose/ui/unit/Dp;->equals-impl0(FF)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    iget v3, p1, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    invoke-static {v1, v3}, Landroidx/compose/ui/unit/Dp;->equals-impl0(FF)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    iget-object p1, p1, Lcom/kyant/shapes/CopyRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    if-eq p0, p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getBottomEnd-D9Ej5fM()F
    .locals 0

    .line 55
    iget p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    return p0
.end method

.method public final getBottomStart-D9Ej5fM()F
    .locals 0

    .line 56
    iget p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    return p0
.end method

.method public final getShape()Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->shape:Lcom/kyant/shapes/RoundedRectangularShape;

    return-object p0
.end method

.method public getStyle()Lcom/kyant/shapes/RoundedCornerStyle;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    return-object p0
.end method

.method public final getTopEnd-D9Ej5fM()F
    .locals 0

    .line 54
    iget p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    return p0
.end method

.method public final getTopStart-D9Ej5fM()F
    .locals 0

    .line 53
    iget p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->shape:Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->hashCode-impl(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->hashCode-impl(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->hashCode-impl(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->hashCode-impl(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    invoke-virtual {p0}, Lcom/kyant/shapes/RoundedCornerStyle;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->shape:Lcom/kyant/shapes/RoundedRectangularShape;

    iget v1, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topStart:F

    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->toString-impl(F)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->topEnd:F

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->toString-impl(F)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomEnd:F

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->toString-impl(F)Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->bottomStart:F

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->toString-impl(F)Ljava/lang/String;

    move-result-object v4

    iget-object p0, p0, Lcom/kyant/shapes/CopyRoundedRectangle;->style:Lcom/kyant/shapes/RoundedCornerStyle;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "CopyRoundedRectangle(shape="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", topStart="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", topEnd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bottomEnd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bottomStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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
