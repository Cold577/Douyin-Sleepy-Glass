.class public final Lcom/lingion/sleepy/ui/component/liquidglass/NativeSegmentedEndpointKt;
.super Ljava/lang/Object;
.source "NativeSegmentedEndpoint.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u001a\u001e\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0001\u00a8\u0006\u0006"
    }
    d2 = {
        "nativeSegmentedDragPosition",
        "",
        "rawLogicalIndex",
        "count",
        "",
        "pitchDp",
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
.method public static final nativeSegmentedDragPosition(FIF)F
    .locals 3

    add-int/lit8 v0, p1, -0x1

    const/4 v1, 0x0

    .line 11
    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 12
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/4 v2, 0x2

    if-lt p1, v2, :cond_1

    cmpg-float p1, p2, v1

    if-lez p1, :cond_1

    .line 13
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_1

    cmpg-float p1, p0, v0

    if-nez p1, :cond_0

    return v0

    :cond_0
    sub-float/2addr p0, v0

    mul-float/2addr p0, p2

    .line 17
    sget-object p1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p1, p0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->rubberBand(FF)F

    move-result p0

    div-float/2addr p0, p2

    add-float/2addr v0, p0

    :cond_1
    return v0
.end method
