.class public final Lcom/kyant/shapes/LerpKt;
.super Ljava/lang/Object;
.source "Lerp.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a,\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0007b\u0002\u0008\u0008\u001a$\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u0005H\u0007b\u0002\u0008\u0008\u00a8\u0006\t"
    }
    d2 = {
        "lerp",
        "Lcom/kyant/shapes/RoundedRectangularShape;",
        "start",
        "stop",
        "fraction",
        "",
        "style",
        "Lcom/kyant/shapes/RoundedCornerStyle;",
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
.method public static final lerp(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;F)Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 3

    const-string/jumbo v0, "start"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "stop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p2, v0

    if-nez v0, :cond_1

    return-object p1

    .line 37
    :cond_1
    invoke-interface {p0}, Lcom/kyant/shapes/RoundedRectangularShape;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object v0

    .line 38
    invoke-interface {p1}, Lcom/kyant/shapes/RoundedRectangularShape;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object v1

    if-eqz v0, :cond_2

    if-eqz v1, :cond_4

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v2, p2, v2

    if-gez v2, :cond_3

    goto :goto_0

    :cond_2
    if-nez v1, :cond_3

    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    move-object v0, v1

    .line 45
    :cond_4
    :goto_0
    new-instance v1, Lcom/kyant/shapes/LerpRoundedRectangle;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/kyant/shapes/LerpRoundedRectangle;-><init>(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)V

    check-cast v1, Lcom/kyant/shapes/RoundedRectangularShape;

    return-object v1
.end method

.method public static final lerp(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 1

    const-string/jumbo v0, "start"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "stop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "style"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p2, v0

    if-nez v0, :cond_1

    return-object p1

    .line 23
    :cond_1
    new-instance v0, Lcom/kyant/shapes/LerpRoundedRectangle;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/kyant/shapes/LerpRoundedRectangle;-><init>(Lcom/kyant/shapes/RoundedRectangularShape;Lcom/kyant/shapes/RoundedRectangularShape;FLcom/kyant/shapes/RoundedCornerStyle;)V

    check-cast v0, Lcom/kyant/shapes/RoundedRectangularShape;

    return-object v0
.end method
