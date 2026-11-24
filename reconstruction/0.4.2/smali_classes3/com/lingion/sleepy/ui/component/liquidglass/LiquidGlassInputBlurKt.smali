.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;
.super Ljava/lang/Object;
.source "LiquidGlassInputBlur.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiquidGlassInputBlur.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiquidGlassInputBlur.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,53:1\n1#2:54\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001a\u000e\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001\u001a\u000e\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001\u001a\u0018\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00012\u0006\u0010\t\u001a\u00020\u0001H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "ANDROID_BLUR_SIGMA_SCALE",
        "",
        "androidBlurRadiusToSigma",
        "radiusPx",
        "androidBlurSigmaToRadius",
        "sigmaPx",
        "liquidGlassInputBlur",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;",
        "sampledBlurPx",
        "inputBlurPx",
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


# static fields
.field private static final ANDROID_BLUR_SIGMA_SCALE:F = 0.57735f


# direct methods
.method public static final androidBlurRadiusToSigma(F)F
    .locals 2

    .line 12
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-ltz v1, :cond_1

    cmpl-float v1, p0, v0

    if-lez v1, :cond_0

    const v0, 0x3f13cd36

    mul-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    return p0

    :cond_0
    return v0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final androidBlurSigmaToRadius(F)F
    .locals 4

    .line 21
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_3

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-eqz v1, :cond_0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v1, p0, v1

    if-lez v1, :cond_3

    :cond_0
    cmpg-float v1, p0, v0

    if-nez v1, :cond_1

    return v0

    :cond_1
    float-to-double v0, p0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v0, v2

    const-wide v2, 0x3fe279a6c0000000L    # 0.5773500204086304

    div-double/2addr v0, v2

    const-wide v2, 0x47efffffe0000000L    # 3.4028234663852886E38

    cmpg-double p0, v0, v2

    if-gtz p0, :cond_2

    double-to-float p0, v0

    return p0

    .line 24
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Android blur radius overflows"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 21
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final liquidGlassInputBlur(FF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;
    .locals 5

    .line 43
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v0, v1

    const-string v2, "Failed requirement."

    if-gtz v0, :cond_2

    const/4 v0, 0x0

    cmpl-float v3, p0, v0

    if-ltz v3, :cond_2

    .line 44
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v1, v3, v1

    if-gtz v1, :cond_1

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_1

    float-to-double v1, p0

    float-to-double v3, p1

    mul-double/2addr v3, v3

    mul-double/2addr v1, v1

    sub-double/2addr v3, v1

    const-wide/16 v1, 0x0

    .line 47
    invoke-static {v3, v4, v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(DD)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_0

    .line 50
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;

    invoke-direct {p1, v0, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;-><init>(FF)V

    return-object p1

    .line 51
    :cond_0
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;

    invoke-direct {p0, v1, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;-><init>(FF)V

    return-object p0

    .line 44
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 43
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
