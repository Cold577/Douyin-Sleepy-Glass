.class final Lio/github/cold577/sleepydouyin/ParentSwitchPress;
.super Ljava/lang/Object;
.source "SleepyToggle.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000f\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0014\u0010\u0014\u001a\u00020\u00072\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0016\u001a\u00020\u0017H\u00d6\u0081\u0004J\n\u0010\u0018\u001a\u00020\u0019H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001a"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/ParentSwitchPress;",
        "",
        "interaction",
        "Landroidx/compose/foundation/interaction/PressInteraction$Press;",
        "epoch",
        "",
        "checked",
        "",
        "<init>",
        "(Landroidx/compose/foundation/interaction/PressInteraction$Press;JZ)V",
        "getInteraction",
        "()Landroidx/compose/foundation/interaction/PressInteraction$Press;",
        "getEpoch",
        "()J",
        "getChecked",
        "()Z",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "douyin-module"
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
.field private final checked:Z

.field private final epoch:J

.field private final interaction:Landroidx/compose/foundation/interaction/PressInteraction$Press;


# direct methods
.method public constructor <init>(Landroidx/compose/foundation/interaction/PressInteraction$Press;JZ)V
    .locals 1

    const-string v0, "interaction"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->interaction:Landroidx/compose/foundation/interaction/PressInteraction$Press;

    .line 198
    iput-wide p2, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->epoch:J

    .line 199
    iput-boolean p4, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->checked:Z

    return-void
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/ParentSwitchPress;Landroidx/compose/foundation/interaction/PressInteraction$Press;JZILjava/lang/Object;)Lio/github/cold577/sleepydouyin/ParentSwitchPress;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->interaction:Landroidx/compose/foundation/interaction/PressInteraction$Press;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-wide p2, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->epoch:J

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget-boolean p4, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->checked:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->copy(Landroidx/compose/foundation/interaction/PressInteraction$Press;JZ)Lio/github/cold577/sleepydouyin/ParentSwitchPress;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroidx/compose/foundation/interaction/PressInteraction$Press;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->interaction:Landroidx/compose/foundation/interaction/PressInteraction$Press;

    return-object p0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->epoch:J

    return-wide v0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->checked:Z

    return p0
.end method

.method public final copy(Landroidx/compose/foundation/interaction/PressInteraction$Press;JZ)Lio/github/cold577/sleepydouyin/ParentSwitchPress;
    .locals 0

    const-string p0, "interaction"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;-><init>(Landroidx/compose/foundation/interaction/PressInteraction$Press;JZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/ParentSwitchPress;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/ParentSwitchPress;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->interaction:Landroidx/compose/foundation/interaction/PressInteraction$Press;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->interaction:Landroidx/compose/foundation/interaction/PressInteraction$Press;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->epoch:J

    iget-wide v5, p1, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->epoch:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->checked:Z

    iget-boolean p1, p1, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->checked:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getChecked()Z
    .locals 0

    .line 199
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->checked:Z

    return p0
.end method

.method public final getEpoch()J
    .locals 2

    .line 198
    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->epoch:J

    return-wide v0
.end method

.method public final getInteraction()Landroidx/compose/foundation/interaction/PressInteraction$Press;
    .locals 0

    .line 197
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->interaction:Landroidx/compose/foundation/interaction/PressInteraction$Press;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->interaction:Landroidx/compose/foundation/interaction/PressInteraction$Press;

    invoke-virtual {v0}, Landroidx/compose/foundation/interaction/PressInteraction$Press;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->epoch:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->checked:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->interaction:Landroidx/compose/foundation/interaction/PressInteraction$Press;

    iget-wide v1, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->epoch:J

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->checked:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ParentSwitchPress(interaction="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", epoch="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", checked="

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
