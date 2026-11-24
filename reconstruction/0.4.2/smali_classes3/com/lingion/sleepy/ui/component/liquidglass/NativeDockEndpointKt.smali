.class public final Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockEndpointKt;
.super Ljava/lang/Object;
.source "NativeDockEndpoint.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u001a\u001e\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0001\u00a8\u0006\u0006"
    }
    d2 = {
        "nativeDockDragPosition",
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
.method public static final nativeDockDragPosition(FIF)F
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-gt p1, v0, :cond_0

    return v1

    :cond_0
    add-int/lit8 v0, p1, -0x1

    int-to-float v0, v0

    const/4 v2, 0x4

    if-ne p1, v2, :cond_2

    .line 14
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p2, p1, v1

    if-lez p2, :cond_1

    .line 15
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float p2, p2, v2

    if-gtz p2, :cond_1

    const/high16 p2, 0x40800000    # 4.0f

    div-float/2addr p2, p1

    neg-float p1, p2

    add-float/2addr v0, p2

    .line 17
    invoke-static {p0, p1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p0

    return p0

    .line 15
    :cond_1
    invoke-static {p0, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p0

    return p0

    :cond_2
    cmpg-float p1, p0, v1

    const p2, 0x3eb33333    # 0.35f

    if-gez p1, :cond_3

    .line 20
    sget-object p1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;

    invoke-virtual {p1, p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->rubberBand(FF)F

    move-result p0

    return p0

    :cond_3
    cmpl-float p1, p0, v0

    if-lez p1, :cond_4

    .line 21
    sget-object p1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;

    sub-float/2addr p0, v0

    invoke-virtual {p1, p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->rubberBand(FF)F

    move-result p0

    add-float/2addr v0, p0

    return v0

    :cond_4
    return p0
.end method
