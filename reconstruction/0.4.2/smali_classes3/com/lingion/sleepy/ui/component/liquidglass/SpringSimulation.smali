.class public final Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;
.super Ljava/lang/Object;
.source "LiquidGlassPhysics.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u000e\u0010\u0016\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u0005J\u000e\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u0005J\u000e\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u0017\u001a\u00020\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000fR\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008\u001c\u0012\u0008\u0008\u001d\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;",
        "",
        "spring",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;",
        "start",
        "",
        "end",
        "initialVelocity",
        "tolerance",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;",
        "<init>",
        "(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;DDDLcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;)V",
        "getSpring",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;",
        "getStart",
        "()D",
        "getEnd",
        "getInitialVelocity",
        "getTolerance",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;",
        "solution",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;",
        "x",
        "time",
        "dx",
        "isDone",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final end:D

.field private final initialVelocity:D

.field private final solution:Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;

.field private final spring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private final start:D

.field private final tolerance:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;DDDLcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-object/from16 v8, p8

    const-string/jumbo v9, "spring"

    invoke-static {v1, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v9, "tolerance"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 150
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 151
    iput-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->spring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 152
    iput-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->start:D

    .line 153
    iput-wide v4, v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->end:D

    .line 154
    iput-wide v6, v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->initialVelocity:D

    .line 155
    iput-object v8, v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->tolerance:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    .line 160
    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->getMass()D

    move-result-wide v8

    .line 161
    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->getStiffness()D

    move-result-wide v10

    .line 162
    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->getDamping()D

    move-result-wide v12

    mul-double v14, v12, v12

    const-wide/high16 v16, 0x4010000000000000L    # 4.0

    mul-double v16, v16, v8

    mul-double v16, v16, v10

    sub-double v10, v14, v16

    sub-double v23, v2, v4

    .line 169
    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    const-wide v3, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v1, v1, v3

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    if-gez v1, :cond_0

    neg-double v4, v12

    mul-double/2addr v8, v2

    div-double/2addr v4, v8

    mul-double v1, v4, v23

    sub-double v1, v6, v1

    .line 173
    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/CriticalSolution;

    move-wide/from16 p6, v1

    move-object/from16 p1, v3

    move-wide/from16 p2, v4

    move-wide/from16 p4, v23

    invoke-direct/range {p1 .. p7}, Lcom/lingion/sleepy/ui/component/liquidglass/CriticalSolution;-><init>(DDD)V

    move-object/from16 v1, p1

    move-object v3, v1

    check-cast v3, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;

    goto :goto_0

    :cond_0
    const-wide/16 v4, 0x0

    cmpg-double v1, v10, v4

    if-gez v1, :cond_1

    sub-double v16, v16, v14

    .line 176
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v8, v2

    div-double v19, v4, v8

    neg-double v1, v12

    div-double v21, v1, v8

    mul-double v1, v21, v23

    sub-double v1, v6, v1

    div-double v25, v1, v19

    .line 180
    new-instance v18, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;

    invoke-direct/range {v18 .. v26}, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;-><init>(DDDD)V

    move-object/from16 v3, v18

    check-cast v3, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;

    goto :goto_0

    .line 183
    :cond_1
    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v8, v2

    div-double/2addr v4, v8

    neg-double v1, v12

    div-double/2addr v1, v8

    add-double v7, v1, v4

    sub-double v9, v1, v4

    mul-double v1, v7, v23

    sub-double v1, p6, v1

    sub-double v3, v9, v7

    div-double v13, v1, v3

    sub-double v11, v23, v13

    .line 189
    new-instance v6, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;

    invoke-direct/range {v6 .. v14}, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;-><init>(DDDD)V

    move-object v3, v6

    check-cast v3, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;

    .line 168
    :goto_0
    iput-object v3, v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->solution:Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;DDDLcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 10

    and-int/lit8 v0, p9, 0x10

    if-eqz v0, :cond_0

    .line 155
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance$Companion;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance$Companion;->getDefault()Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    move-result-object v0

    move-object v9, v0

    goto :goto_0

    :cond_0
    move-object/from16 v9, p8

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    .line 150
    invoke-direct/range {v1 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;DDDLcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;)V

    return-void
.end method


# virtual methods
.method public final dx(D)D
    .locals 0

    .line 198
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->solution:Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;

    invoke-interface {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;->dx(D)D

    move-result-wide p0

    return-wide p0
.end method

.method public final getEnd()D
    .locals 2

    .line 153
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->end:D

    return-wide v0
.end method

.method public final getInitialVelocity()D
    .locals 2

    .line 154
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->initialVelocity:D

    return-wide v0
.end method

.method public final getSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 151
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->spring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getStart()D
    .locals 2

    .line 152
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->start:D

    return-wide v0
.end method

.method public final getTolerance()Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;
    .locals 0

    .line 155
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->tolerance:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    return-object p0
.end method

.method public final isDone(D)Z
    .locals 4

    .line 202
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->solution:Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;

    invoke-interface {v0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;->x(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->tolerance:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->getDistance()D

    move-result-wide v2

    cmpg-double v0, v0, v2

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->solution:Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;

    invoke-interface {v0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;->dx(D)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->tolerance:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->getVelocity()D

    move-result-wide v0

    cmpg-double p0, p1, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final x(D)D
    .locals 2

    .line 195
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->end:D

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSimulation;->solution:Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;

    invoke-interface {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;->x(D)D

    move-result-wide p0

    add-double/2addr v0, p0

    return-wide v0
.end method
