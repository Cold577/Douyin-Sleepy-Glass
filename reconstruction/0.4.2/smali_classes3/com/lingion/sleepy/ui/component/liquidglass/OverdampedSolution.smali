.class final Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;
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
        "Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringSolution;",
        "r1",
        "",
        "r2",
        "c1",
        "c2",
        "<init>",
        "(DDDD)V",
        "r1Val",
        "r2Val",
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

.field private final r1Val:D

.field private final r2Val:D


# direct methods
.method public constructor <init>(DDDD)V
    .locals 0

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->r1Val:D

    .line 135
    iput-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->r2Val:D

    .line 136
    iput-wide p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->c1Val:D

    .line 137
    iput-wide p7, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->c2Val:D

    return-void
.end method


# virtual methods
.method public dx(D)D
    .locals 6

    .line 142
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->c1Val:D

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->r1Val:D

    mul-double/2addr v0, v2

    mul-double/2addr v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->c2Val:D

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->r2Val:D

    mul-double/2addr v2, v4

    mul-double/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    mul-double/2addr v2, p0

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public x(D)D
    .locals 6

    .line 139
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->c1Val:D

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->r1Val:D

    mul-double/2addr v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->c2Val:D

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/OverdampedSolution;->r2Val:D

    mul-double/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    mul-double/2addr v2, p0

    add-double/2addr v0, v2

    return-wide v0
.end method
