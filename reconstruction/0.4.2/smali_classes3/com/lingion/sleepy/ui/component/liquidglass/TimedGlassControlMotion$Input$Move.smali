.class public final Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;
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
    name = "Move"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0011\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J1\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005H\u00c6\u0001J\u0014\u0010\u0017\u001a\u00020\u00072\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0019H\u00d6\u0083\u0004J\n\u0010\u001a\u001a\u00020\u001bH\u00d6\u0081\u0004J\n\u0010\u001c\u001a\u00020\u001dH\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000e\u00ca\u0001\u000c\u0008\u001f\u0012\u0008\u0008 \u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;",
        "epoch",
        "",
        "target",
        "",
        "dragging",
        "",
        "visualTarget",
        "<init>",
        "(JFZF)V",
        "getEpoch",
        "()J",
        "getTarget",
        "()F",
        "getDragging",
        "()Z",
        "getVisualTarget",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final dragging:Z

.field private final epoch:J

.field private final target:F

.field private final visualTarget:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JFZF)V
    .locals 0

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->epoch:J

    iput p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->target:F

    iput-boolean p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->dragging:Z

    iput p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->visualTarget:F

    return-void
.end method

.method public synthetic constructor <init>(JFZFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_0

    move p5, p3

    .line 222
    :cond_0
    invoke-direct/range {p0 .. p5}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;-><init>(JFZF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;JFZFILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;
    .locals 6

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->epoch:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p6, 0x2

    if-eqz p1, :cond_1

    iget p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->target:F

    :cond_1
    move v3, p3

    and-int/lit8 p1, p6, 0x4

    if-eqz p1, :cond_2

    iget-boolean p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->dragging:Z

    :cond_2
    move v4, p4

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_3

    iget p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->visualTarget:F

    :cond_3
    move-object v0, p0

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->copy(JFZF)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->epoch:J

    return-wide v0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->target:F

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->dragging:Z

    return p0
.end method

.method public final component4()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->visualTarget:F

    return p0
.end method

.method public final copy(JFZF)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;
    .locals 0

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;

    invoke-direct/range {p0 .. p5}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;-><init>(JFZF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->epoch:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->epoch:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->target:F

    iget v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->target:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->dragging:Z

    iget-boolean v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->dragging:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->visualTarget:F

    iget p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->visualTarget:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getDragging()Z
    .locals 0

    .line 222
    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->dragging:Z

    return p0
.end method

.method public final getEpoch()J
    .locals 2

    .line 222
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->epoch:J

    return-wide v0
.end method

.method public final getTarget()F
    .locals 0

    .line 222
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->target:F

    return p0
.end method

.method public final getVisualTarget()F
    .locals 0

    .line 222
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->visualTarget:F

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->epoch:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->target:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->dragging:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->visualTarget:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->epoch:J

    iget v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->target:F

    iget-boolean v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->dragging:Z

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->visualTarget:F

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Move(epoch="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", target="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dragging="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", visualTarget="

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
