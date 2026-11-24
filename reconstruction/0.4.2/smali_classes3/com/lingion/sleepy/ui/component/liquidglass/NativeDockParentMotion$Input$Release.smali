.class public final Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;
.super Ljava/lang/Object;
.source "NativeDockParentMotion.kt"

# interfaces
.implements Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Release"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\t\u0010\u0008\u001a\u00020\u0003H\u00c6\u0003J\u0013\u0010\t\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003H\u00c6\u0001J\u0014\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u00d6\u0083\u0004J\n\u0010\u000e\u001a\u00020\u000fH\u00d6\u0081\u0004J\n\u0010\u0010\u001a\u00020\u0011H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00ca\u0001\u000c\u0008\u0013\u0012\u0008\u0008\u0014\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;",
        "epoch",
        "",
        "<init>",
        "(J)V",
        "getEpoch",
        "()J",
        "component1",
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


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;->epoch:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;JILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;->epoch:J

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;->copy(J)Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;->epoch:J

    return-wide v0
.end method

.method public final copy(J)Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;
    .locals 0

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;

    invoke-direct {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;-><init>(J)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;->epoch:J

    iget-wide p0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;->epoch:J

    cmp-long p0, v3, p0

    if-eqz p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getEpoch()J
    .locals 2

    .line 23
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;->epoch:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;->epoch:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;->epoch:J

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Release(epoch="

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
