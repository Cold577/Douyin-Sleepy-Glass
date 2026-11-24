.class final Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;
.super Ljava/lang/Object;
.source "LiquidGlassGeometry.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u000b\u0008\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u0011\u0010\n\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u0008R\u0011\u0010\u000c\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u0008\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;",
        "",
        "x",
        "",
        "y",
        "<init>",
        "(DD)V",
        "getX",
        "()D",
        "getY",
        "distance",
        "getDistance",
        "direction",
        "getDirection",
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
.field private final x:D

.field private final y:D


# direct methods
.method public constructor <init>(DD)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->x:D

    iput-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->y:D

    return-void
.end method


# virtual methods
.method public final getDirection()D
    .locals 4

    .line 65
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->y:D

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->x:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method public final getDistance()D
    .locals 4

    .line 62
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->x:D

    mul-double/2addr v0, v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->y:D

    mul-double/2addr v2, v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public final getX()D
    .locals 2

    .line 61
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->x:D

    return-wide v0
.end method

.method public final getY()D
    .locals 2

    .line 61
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->y:D

    return-wide v0
.end method
