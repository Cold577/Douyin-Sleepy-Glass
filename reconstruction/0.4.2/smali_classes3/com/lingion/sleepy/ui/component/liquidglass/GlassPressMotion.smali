.class public final Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;
.super Ljava/lang/Object;
.source "GlassPressMotion.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGlassPressMotion.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GlassPressMotion.kt\ncom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,58:1\n65#2:59\n69#2:62\n60#3:60\n70#3:63\n23#4:61\n23#4:64\n*S KotlinDebug\n*F\n+ 1 GlassPressMotion.kt\ncom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion\n*L\n27#1:59\n28#1:62\n27#1:60\n28#1:63\n27#1:61\n28#1:64\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010\u0006\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0011\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u0014\u001a\u00020\u0015J\u001d\u0010\u0016\u001a\u00020\u00152\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a\u00a2\u0006\u0004\u0008\u001b\u0010\u001cJ\u0006\u0010\u001d\u001a\u00020\u0015J\u000e\u0010\u001e\u001a\u00020\u00152\u0006\u0010\u001f\u001a\u00020 J\u0006\u0010!\u001a\u00020\u0015J\u0006\u0010\"\u001a\u00020\u0015R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\r\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u000f\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000cR\u000e\u0010\u0011\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0012\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u0012\u0010\u0013\u00ca\u0001\u000c\u0008$\u0012\u0008\u0008%\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006#"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;",
        "",
        "prominent",
        "",
        "<init>",
        "(Z)V",
        "rise",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;",
        "fall",
        "lift",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;",
        "getLift",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;",
        "pullX",
        "getPullX",
        "pullY",
        "getPullY",
        "held",
        "isRunning",
        "()Z",
        "press",
        "",
        "drag",
        "delta",
        "Landroidx/compose/ui/geometry/Offset;",
        "shortestSide",
        "",
        "drag-3MmeM6k",
        "(JF)V",
        "release",
        "tick",
        "dt",
        "",
        "finish",
        "reset",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final fall:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private held:Z

.field private final lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

.field private final pullX:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

.field private final pullY:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

.field private final rise:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;-><init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 8

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    if-eqz p1, :cond_0

    const-wide v1, 0x407ab00000000000L    # 427.0

    goto :goto_0

    :cond_0
    const-wide v1, 0x4081d00000000000L    # 570.0

    :goto_0
    move-wide v3, v1

    const-wide/high16 v5, 0x3fe4000000000000L    # 0.625

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDampingRatio(DDD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->rise:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 10
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide v3, 0x4072100000000000L    # 289.0

    const-wide v5, 0x3fe2147ae147ae14L    # 0.565

    invoke-virtual/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDampingRatio(DDD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->fall:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 11
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    .line 12
    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullX:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    .line 13
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullY:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-void
.end method

.method public synthetic constructor <init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 6
    :cond_0
    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;-><init>(Z)V

    return-void
.end method

.method private static final drag_3MmeM6k$rubber(FF)F
    .locals 2

    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-lez v1, :cond_0

    .line 26
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;

    invoke-virtual {v0, p1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->rubberBand(FF)F

    move-result p0

    return p0

    :cond_0
    return v0
.end method


# virtual methods
.method public final drag-3MmeM6k(JF)V
    .locals 3

    .line 24
    iget-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->held:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x3e600000    # 0.21875f

    mul-float/2addr p3, v0

    .line 27
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullX:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/16 v1, 0x20

    shr-long v1, p1, v1

    long-to-int v1, v1

    .line 61
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 27
    invoke-static {p3, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->drag_3MmeM6k$rubber(FF)F

    move-result v1

    sget-object v2, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getTrackSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 28
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullY:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    long-to-int p1, p1

    .line 64
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    .line 28
    invoke-static {p3, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->drag_3MmeM6k$rubber(FF)F

    move-result p1

    sget-object p2, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getTrackSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    return-void
.end method

.method public final finish()V
    .locals 3

    .line 48
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    iget-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->held:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 49
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullX:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    iget-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->held:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 50
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullY:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->held:Z

    if-eqz p0, :cond_2

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result v2

    :cond_2
    invoke-virtual {v0, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    return-void
.end method

.method public final getLift()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final getPullX()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullX:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final getPullY()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullY:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final isRunning()Z
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullX:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullY:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final press()V
    .locals 2

    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->held:Z

    .line 20
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/high16 v1, 0x3f800000    # 1.0f

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->rise:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    invoke-virtual {v0, v1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    return-void
.end method

.method public final release()V
    .locals 3

    .line 32
    iget-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->held:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->held:Z

    .line 34
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullX:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getPressSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 35
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullY:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getPressSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 38
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->fall:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    invoke-virtual {v0, v2, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    return-void
.end method

.method public final reset()V
    .locals 1

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->held:Z

    .line 55
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->finish()V

    return-void
.end method

.method public final tick(D)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    .line 43
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullX:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    .line 44
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->pullY:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    return-void
.end method
