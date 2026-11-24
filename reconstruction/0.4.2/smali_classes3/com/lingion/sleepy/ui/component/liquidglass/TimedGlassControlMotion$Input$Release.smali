.class public final Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;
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
    name = "Release"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000e\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0014\u0010\u0014\u001a\u00020\u00072\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u00d6\u0083\u0004J\n\u0010\u0017\u001a\u00020\u0018H\u00d6\u0081\u0004J\n\u0010\u0019\u001a\u00020\u001aH\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00ca\u0001\u000c\u0008\u001c\u0012\u0008\u0008\u001d\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;",
        "epoch",
        "",
        "target",
        "",
        "activate",
        "",
        "<init>",
        "(JFZ)V",
        "getEpoch",
        "()J",
        "getTarget",
        "()F",
        "getActivate",
        "()Z",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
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
.field private final activate:Z

.field private final epoch:J

.field private final target:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JFZ)V
    .locals 0

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->epoch:J

    iput p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->target:F

    iput-boolean p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->activate:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;JFZILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->epoch:J

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->target:F

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget-boolean p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->activate:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->copy(JFZ)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->epoch:J

    return-wide v0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->target:F

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->activate:Z

    return p0
.end method

.method public final copy(JFZ)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;
    .locals 0

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;-><init>(JFZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->epoch:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->epoch:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->target:F

    iget v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->target:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->activate:Z

    iget-boolean p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->activate:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getActivate()Z
    .locals 0

    .line 223
    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->activate:Z

    return p0
.end method

.method public final getEpoch()J
    .locals 2

    .line 223
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->epoch:J

    return-wide v0
.end method

.method public final getTarget()F
    .locals 0

    .line 223
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->target:F

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->epoch:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->target:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->activate:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->epoch:J

    iget v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->target:F

    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->activate:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Release(epoch="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", target="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", activate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
