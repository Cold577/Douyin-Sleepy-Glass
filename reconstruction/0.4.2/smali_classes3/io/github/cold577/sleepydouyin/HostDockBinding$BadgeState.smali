.class final Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;
.super Ljava/lang/Object;
.source "HostDockBinding.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/HostDockBinding;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BadgeState"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J)\u0010\u0019\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u00c6\u0001J\u0014\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u001d\u001a\u00020\u0005H\u00d6\u0081\u0004J\n\u0010\u001e\u001a\u00020\u0007H\u00d6\u0081\u0004R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\rR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u001c\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\u001f"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;",
        "",
        "seenAt",
        "",
        "zeros",
        "",
        "text",
        "",
        "<init>",
        "(JILjava/lang/String;)V",
        "getSeenAt",
        "()J",
        "setSeenAt",
        "(J)V",
        "getZeros",
        "()I",
        "setZeros",
        "(I)V",
        "getText",
        "()Ljava/lang/String;",
        "setText",
        "(Ljava/lang/String;)V",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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
.field private seenAt:J

.field private text:Ljava/lang/String;

.field private zeros:I


# direct methods
.method public constructor <init>(JILjava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->seenAt:J

    iput p3, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->zeros:I

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->text:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;JILjava/lang/String;ILjava/lang/Object;)Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-wide p1, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->seenAt:J

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p3, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->zeros:I

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget-object p4, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->text:Ljava/lang/String;

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->copy(JILjava/lang/String;)Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->seenAt:J

    return-wide v0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->zeros:I

    return p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->text:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(JILjava/lang/String;)Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;
    .locals 0

    new-instance p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;

    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;-><init>(JILjava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;

    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->seenAt:J

    iget-wide v5, p1, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->seenAt:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->zeros:I

    iget v3, p1, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->zeros:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->text:Ljava/lang/String;

    iget-object p1, p1, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->text:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getSeenAt()J
    .locals 2

    .line 35
    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->seenAt:J

    return-wide v0
.end method

.method public final getText()Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->text:Ljava/lang/String;

    return-object p0
.end method

.method public final getZeros()I
    .locals 0

    .line 35
    iget p0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->zeros:I

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->seenAt:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->zeros:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->text:Ljava/lang/String;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    :goto_0
    add-int/2addr v0, p0

    return v0
.end method

.method public final setSeenAt(J)V
    .locals 0

    .line 35
    iput-wide p1, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->seenAt:J

    return-void
.end method

.method public final setText(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->text:Ljava/lang/String;

    return-void
.end method

.method public final setZeros(I)V
    .locals 0

    .line 35
    iput p1, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->zeros:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->seenAt:J

    iget v2, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->zeros:I

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/HostDockBinding$BadgeState;->text:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "BadgeState(seenAt="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", zeros="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", text="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
