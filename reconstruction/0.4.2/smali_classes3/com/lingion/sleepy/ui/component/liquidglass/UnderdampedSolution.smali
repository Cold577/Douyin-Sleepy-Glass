.class final Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;
.super Ljava/lang/Object;
.source "LiquidGlassPhysics.kt"

# interfaces
.implements Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\r\u0008\u0002\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0010\u0010\r\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u0003H\u0016J\u0010\u0010\u000f\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u0003H\u0016R\u000e\u0010\t\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;",
        "w",
        "",
        "r",
        "c1",
        "c2",
        "<init>",
        "(DDDD)V",
        "wVal",
        "rVal",
        "c1Val",
        "c2Val",
        "x",
        "time",
        "dx",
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


# instance fields
.field private final c1Val:D

.field private final c2Val:D

.field private final rVal:D

.field private final wVal:D


# direct methods
.method public constructor <init>(DDDD)V
    .locals 0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->wVal:D

    .line 111
    iput-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->rVal:D

    .line 112
    iput-wide p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->c1Val:D

    .line 113
    iput-wide p7, p0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->c2Val:D

    return-void
.end method


# virtual methods
.method public dx(D)D
    .locals 19

    move-object/from16 v0, p0

    .line 120
    iget-wide v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->rVal:D

    mul-double v1, v1, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    .line 121
    iget-wide v3, v0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->wVal:D

    mul-double v3, v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    .line 122
    iget-wide v5, v0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->wVal:D

    mul-double v5, v5, p1

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    .line 123
    iget-wide v7, v0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->rVal:D

    iget-wide v9, v0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->c1Val:D

    mul-double v11, v7, v9

    iget-wide v13, v0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->wVal:D

    move-wide v15, v1

    iget-wide v0, v0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->c2Val:D

    mul-double v17, v13, v0

    add-double v11, v11, v17

    mul-double/2addr v11, v3

    mul-double/2addr v7, v0

    mul-double/2addr v13, v9

    sub-double/2addr v7, v13

    mul-double/2addr v7, v5

    add-double/2addr v11, v7

    mul-double v1, v15, v11

    return-wide v1
.end method

.method public x(D)D
    .locals 8

    .line 116
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->rVal:D

    mul-double/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->c1Val:D

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->wVal:D

    mul-double/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->c2Val:D

    iget-wide v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/UnderdampedSolution;->wVal:D

    mul-double/2addr v6, p1

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    mul-double/2addr v4, p0

    add-double/2addr v2, v4

    mul-double/2addr v0, v2

    return-wide v0
.end method
