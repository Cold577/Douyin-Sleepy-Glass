.class public final Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;
.super Ljava/lang/Object;
.source "LiquidGlassPhysics.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiquidGlassPhysics.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiquidGlassPhysics.kt\ncom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,469:1\n1#2:470\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\u0007J\u001a\u0010\n\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\r\u001a\u00020\u0007\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;",
        "",
        "<init>",
        "()V",
        "withDampingRatio",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;",
        "mass",
        "",
        "stiffness",
        "ratio",
        "withDurationAndBounce",
        "durationMs",
        "",
        "bounce",
        "SleepyDYYT:runtime"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;-><init>()V

    return-void
.end method

.method public static synthetic withDampingRatio$default(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;DDDILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 7

    and-int/lit8 p7, p7, 0x4

    if-eqz p7, :cond_0

    const-wide/high16 p5, 0x3ff0000000000000L    # 1.0

    :cond_0
    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    .line 33
    invoke-virtual/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDampingRatio(DDD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic withDurationAndBounce$default(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;JDILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    const-wide/16 p1, 0x1f4

    :cond_0
    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_1

    const-wide/16 p3, 0x0

    .line 55
    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDurationAndBounce(JD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final withDampingRatio(DDD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 7

    const-wide/16 v0, 0x0

    cmpl-double p0, p1, v0

    if-lez p0, :cond_2

    cmpl-double p0, p3, v0

    if-lez p0, :cond_1

    cmpl-double p0, p5, v0

    if-ltz p0, :cond_0

    .line 41
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    mul-double/2addr p5, v1

    mul-double v1, p1, p3

    .line 44
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    mul-double v5, p5, v1

    move-wide v1, p1

    move-wide v3, p3

    .line 41
    invoke-direct/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;-><init>(DDD)V

    return-object v0

    .line 40
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Damping ratio must be non-negative"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 39
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Stiffness must be positive"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 38
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Mass must be positive"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final withDurationAndBounce(JD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 9

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-lez p0, :cond_1

    long-to-double p0, p1

    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double/2addr p0, v0

    const-wide v0, 0x4043bd3cc9be45deL    # 39.47841760435743

    mul-double/2addr p0, p0

    div-double v5, v0, p0

    const-wide/16 p0, 0x0

    cmpl-double p0, p3, p0

    const-wide/high16 p1, 0x3ff0000000000000L    # 1.0

    if-lez p0, :cond_0

    sub-double/2addr p1, p3

    goto :goto_0

    :cond_0
    add-double/2addr p3, p1

    div-double/2addr p1, p3

    :goto_0
    const-wide/high16 p3, 0x4000000000000000L    # 2.0

    mul-double/2addr p1, p3

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    mul-double p3, v5, v3

    .line 64
    invoke-static {p3, p4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p3

    mul-double v7, p1, p3

    .line 65
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    invoke-direct/range {v2 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;-><init>(DDD)V

    return-object v2

    .line 59
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Duration must be positive"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
