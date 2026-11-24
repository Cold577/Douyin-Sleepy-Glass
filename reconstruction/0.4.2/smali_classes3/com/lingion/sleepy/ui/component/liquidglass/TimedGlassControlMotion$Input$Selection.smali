.class public final Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;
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
    name = "Selection"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000e\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0005H\u00c6\u0003J\'\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001J\u0014\u0010\u0012\u001a\u00020\u00052\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u00d6\u0083\u0004J\n\u0010\u0015\u001a\u00020\u0016H\u00d6\u0081\u0004J\n\u0010\u0017\u001a\u00020\u0018H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000c\u00ca\u0001\u000c\u0008\u001a\u0012\u0008\u0008\u001b\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;",
        "target",
        "",
        "activate",
        "",
        "enabled",
        "<init>",
        "(FZZ)V",
        "getTarget",
        "()F",
        "getActivate",
        "()Z",
        "getEnabled",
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

.field private final enabled:Z

.field private final target:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(FZZ)V
    .locals 0

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->target:F

    iput-boolean p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->activate:Z

    iput-boolean p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->enabled:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;FZZILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->target:F

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-boolean p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->activate:Z

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->enabled:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->copy(FZZ)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->target:F

    return p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->activate:Z

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->enabled:Z

    return p0
.end method

.method public final copy(FZZ)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;
    .locals 0

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;

    invoke-direct {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;-><init>(FZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;

    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->target:F

    iget v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->target:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->activate:Z

    iget-boolean v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->activate:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->enabled:Z

    iget-boolean p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->enabled:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getActivate()Z
    .locals 0

    .line 225
    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->activate:Z

    return p0
.end method

.method public final getEnabled()Z
    .locals 0

    .line 225
    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->enabled:Z

    return p0
.end method

.method public final getTarget()F
    .locals 0

    .line 225
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->target:F

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->target:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->activate:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->enabled:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->target:F

    iget-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->activate:Z

    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->enabled:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Selection(target="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", activate="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", enabled="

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
