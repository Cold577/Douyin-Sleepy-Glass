.class public final Lcom/kyant/shapes/CopyKt;
.super Ljava/lang/Object;
.source "Copy.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u001a)\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u0007b\u0002\u0008\t\u00a2\u0006\u0004\u0008\u0007\u0010\u0008\u001a\"\u0010\u0000\u001a\u00020\n*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u0007b\u0002\u0008\t\u001aI\u0010\u0000\u001a\u00020\u0002*\u00020\u00022\u0008\u0008\u0002\u0010\r\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u0007b\u0002\u0008\t\u00a2\u0006\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u0013"
    }
    d2 = {
        "copy",
        "Lcom/kyant/shapes/RoundedRectangle;",
        "Lcom/kyant/shapes/RoundedRectangularShape;",
        "cornerRadius",
        "Landroidx/compose/ui/unit/Dp;",
        "style",
        "Lcom/kyant/shapes/RoundedCornerStyle;",
        "copy-lG28NQ4",
        "(Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangle;",
        "Landroidx/compose/runtime/Stable;",
        "Lcom/kyant/shapes/UnevenRoundedRectangle;",
        "cornerRadii",
        "Lcom/kyant/shapes/RectangleCornerRadii;",
        "topStart",
        "topEnd",
        "bottomEnd",
        "bottomStart",
        "copy-YLPp7PM",
        "(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangularShape;",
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
.method public static final copy(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RectangleCornerRadii;Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/UnevenRoundedRectangle;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "cornerRadii"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p0, "style"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    new-instance p0, Lcom/kyant/shapes/UnevenRoundedRectangle;

    invoke-direct {p0, p1, p2}, Lcom/kyant/shapes/UnevenRoundedRectangle;-><init>(Lcom/kyant/shapes/RectangleCornerRadii;Lcom/kyant/shapes/RoundedCornerStyle;)V

    return-object p0
.end method

.method public static synthetic copy$default(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RectangleCornerRadii;Lcom/kyant/shapes/RoundedCornerStyle;ILjava/lang/Object;)Lcom/kyant/shapes/UnevenRoundedRectangle;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 26
    invoke-interface {p0}, Lcom/kyant/shapes/RoundedRectangularShape;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p2

    if-nez p2, :cond_0

    sget-object p2, Lcom/kyant/shapes/RoundedCornerStyle;->Continuous:Lcom/kyant/shapes/RoundedCornerStyle;

    .line 24
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/kyant/shapes/CopyKt;->copy(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RectangleCornerRadii;Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/UnevenRoundedRectangle;

    move-result-object p0

    return-object p0
.end method

.method public static final copy-YLPp7PM(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 9

    const-string v0, "$this$copy"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "style"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    new-instance v1, Lcom/kyant/shapes/CopyRoundedRectangle;

    const/4 v8, 0x0

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v8}, Lcom/kyant/shapes/CopyRoundedRectangle;-><init>(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v1, Lcom/kyant/shapes/RoundedRectangularShape;

    return-object v1
.end method

.method public static synthetic copy-YLPp7PM$default(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;ILjava/lang/Object;)Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    .line 35
    sget-object p1, Landroidx/compose/ui/unit/Dp;->Companion:Landroidx/compose/ui/unit/Dp$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/unit/Dp$Companion;->getUnspecified-D9Ej5fM()F

    move-result p1

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    .line 36
    sget-object p2, Landroidx/compose/ui/unit/Dp;->Companion:Landroidx/compose/ui/unit/Dp$Companion;

    invoke-virtual {p2}, Landroidx/compose/ui/unit/Dp$Companion;->getUnspecified-D9Ej5fM()F

    move-result p2

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    .line 37
    sget-object p3, Landroidx/compose/ui/unit/Dp;->Companion:Landroidx/compose/ui/unit/Dp$Companion;

    invoke-virtual {p3}, Landroidx/compose/ui/unit/Dp$Companion;->getUnspecified-D9Ej5fM()F

    move-result p3

    :cond_2
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_3

    .line 38
    sget-object p4, Landroidx/compose/ui/unit/Dp;->Companion:Landroidx/compose/ui/unit/Dp$Companion;

    invoke-virtual {p4}, Landroidx/compose/ui/unit/Dp$Companion;->getUnspecified-D9Ej5fM()F

    move-result p4

    :cond_3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_4

    .line 39
    invoke-interface {p0}, Lcom/kyant/shapes/RoundedRectangularShape;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p5

    if-nez p5, :cond_4

    sget-object p5, Lcom/kyant/shapes/RoundedCornerStyle;->Continuous:Lcom/kyant/shapes/RoundedCornerStyle;

    :cond_4
    move p6, p4

    move-object p7, p5

    move p4, p2

    move p5, p3

    move-object p2, p0

    move p3, p1

    .line 34
    invoke-static/range {p2 .. p7}, Lcom/kyant/shapes/CopyKt;->copy-YLPp7PM(Lcom/kyant/shapes/RoundedRectangularShape;FFFFLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangularShape;

    move-result-object p0

    return-object p0
.end method

.method public static final copy-lG28NQ4(Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangle;
    .locals 1

    const-string v0, "$this$copy"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p0, "style"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    new-instance p0, Lcom/kyant/shapes/RoundedRectangle;

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/kyant/shapes/RoundedRectangle;-><init>(FLcom/kyant/shapes/RoundedCornerStyle;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p0
.end method

.method public static synthetic copy-lG28NQ4$default(Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;ILjava/lang/Object;)Lcom/kyant/shapes/RoundedRectangle;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 16
    invoke-interface {p0}, Lcom/kyant/shapes/RoundedRectangularShape;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p2

    if-nez p2, :cond_0

    sget-object p2, Lcom/kyant/shapes/RoundedCornerStyle;->Continuous:Lcom/kyant/shapes/RoundedCornerStyle;

    .line 14
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/kyant/shapes/CopyKt;->copy-lG28NQ4(Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangle;

    move-result-object p0

    return-object p0
.end method
