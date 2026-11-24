.class public final Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;
.super Ljava/lang/Object;
.source "GlassControlMotion.kt"

# interfaces
.implements Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Cancel"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0014\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u00d6\u0083\u0004J\n\u0010\u0013\u001a\u00020\u0014H\u00d6\u0081\u0004J\n\u0010\u0015\u001a\u00020\u0016H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00ca\u0001\u000c\u0008\u0018\u0012\u0008\u0008\u0019\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;",
        "epoch",
        "",
        "target",
        "",
        "<init>",
        "(JF)V",
        "getEpoch",
        "()J",
        "getTarget",
        "()F",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "",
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
.field private final epoch:J

.field private final target:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JF)V
    .locals 0

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->epoch:J

    iput p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->target:F

    return-void
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;JFILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->epoch:J

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    iget p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->target:F

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->copy(JF)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->epoch:J

    return-wide v0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->target:F

    return p0
.end method

.method public final copy(JF)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;
    .locals 0

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;

    invoke-direct {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;-><init>(JF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->epoch:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->epoch:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->target:F

    iget p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->target:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getEpoch()J
    .locals 2

    .line 224
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->epoch:J

    return-wide v0
.end method

.method public final getTarget()F
    .locals 0

    .line 224
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->target:F

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->epoch:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->target:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->epoch:J

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->target:F

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cancel(epoch="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", target="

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
