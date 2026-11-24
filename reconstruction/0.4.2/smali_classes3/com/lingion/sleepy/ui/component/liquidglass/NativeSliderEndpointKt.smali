.class public final Lcom/lingion/sleepy/ui/component/liquidglass/NativeSliderEndpointKt;
.super Ljava/lang/Object;
.source "NativeSliderEndpoint.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0005\u001a&\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001\u00a8\u0006\u0006"
    }
    d2 = {
        "nativeSliderVisualPosition",
        "",
        "rawFraction",
        "businessFraction",
        "controlWidthDp",
        "thumbTravelDp",
        "SleepyDYYT:runtime"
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
.method public static final nativeSliderVisualPosition(FFFF)F
    .locals 3

    .line 20
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v0, v1

    const/4 v2, 0x0

    if-gtz v0, :cond_3

    .line 21
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    cmpg-float v0, p2, v2

    if-lez v0, :cond_2

    .line 22
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    cmpg-float v0, p3, v2

    if-lez v0, :cond_2

    cmpg-float v0, p0, v2

    const/high16 v1, 0x3f800000    # 1.0f

    if-ltz v0, :cond_0

    cmpl-float v0, p0, v1

    if-lez v0, :cond_2

    sub-float/2addr p0, v1

    .line 28
    :cond_0
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    mul-float/2addr v0, p2

    const p2, 0x3f1fced9    # 0.62425f

    mul-float/2addr v0, p2

    const p2, 0x4159eb85    # 13.62f

    div-float/2addr v0, p2

    add-float/2addr v0, v1

    div-float v0, v1, v0

    sub-float/2addr v1, v0

    mul-float/2addr v1, p2

    div-float/2addr v1, p3

    cmpg-float p0, p0, v2

    if-gez p0, :cond_1

    neg-float v1, v1

    :cond_1
    add-float/2addr p1, v1

    :cond_2
    return p1

    :cond_3
    return v2
.end method
