.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;
.super Ljava/lang/Object;
.source "LiquidGlassInputBlur.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiquidGlassInputBlur.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiquidGlassInputBlur.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,53:1\n1#2:54\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0081\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0010\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0003J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0014\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0012\u001a\u00020\u0013H\u00d6\u0081\u0004J\n\u0010\u0014\u001a\u00020\u0015H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008\u00ca\u0001\u000c\u0008\u0017\u0012\u0008\u0008\u0018\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;",
        "",
        "additionalBlurPx",
        "",
        "heldBlurPx",
        "<init>",
        "(FF)V",
        "getAdditionalBlurPx",
        "()F",
        "getHeldBlurPx",
        "capturePaddingPx",
        "followingBlurPx",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "SleepyDYYT:runtime",
        "Landroidx/compose/runtime/internal/StabilityInferred;",
        "parameters"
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
.field private final additionalBlurPx:F

.field private final heldBlurPx:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(FF)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->additionalBlurPx:F

    .line 31
    iput p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->heldBlurPx:F

    return-void
.end method

.method public static synthetic capturePaddingPx$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;FILjava/lang/Object;)F
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 34
    :cond_0
    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->capturePaddingPx(F)F

    move-result p0

    return p0
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;FFILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->additionalBlurPx:F

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->heldBlurPx:F

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->copy(FF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final capturePaddingPx(F)F
    .locals 2

    .line 35
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1

    .line 36
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->additionalBlurPx:F

    float-to-double v0, p0

    float-to-double p0, p1

    add-double/2addr v0, p0

    const-wide/high16 p0, 0x4008000000000000L    # 3.0

    mul-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p0

    const-wide v0, 0x47efffffe0000000L    # 3.4028234663852886E38

    cmpg-double v0, p0, v0

    if-gtz v0, :cond_0

    double-to-float p0, p0

    return p0

    .line 37
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Input blur padding overflows"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 35
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Failed requirement."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final component1()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->additionalBlurPx:F

    return p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->heldBlurPx:F

    return p0
.end method

.method public final copy(FF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;
    .locals 0

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;

    invoke-direct {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;-><init>(FF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;

    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->additionalBlurPx:F

    iget v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->additionalBlurPx:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->heldBlurPx:F

    iget p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->heldBlurPx:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getAdditionalBlurPx()F
    .locals 0

    .line 30
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->additionalBlurPx:F

    return p0
.end method

.method public final getHeldBlurPx()F
    .locals 0

    .line 31
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->heldBlurPx:F

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->additionalBlurPx:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->heldBlurPx:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->additionalBlurPx:F

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->heldBlurPx:F

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "LiquidGlassInputBlur(additionalBlurPx="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", heldBlurPx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
