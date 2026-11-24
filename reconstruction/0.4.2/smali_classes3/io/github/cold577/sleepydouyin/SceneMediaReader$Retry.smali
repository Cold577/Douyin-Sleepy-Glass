.class final Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;
.super Ljava/lang/Object;
.source "SceneMediaReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/SceneMediaReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Retry"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0018\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B9\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0010\u0008\u0002\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u001d\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0005H\u00c6\u0003J\u0011\u0010\u001f\u001a\n\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007H\u00c6\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\nH\u00c6\u0003J;\u0010!\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0010\u0008\u0002\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u00072\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\nH\u00c6\u0001J\u0014\u0010\"\u001a\u00020#2\u0008\u0010$\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010%\u001a\u00020\u0003H\u00d6\u0081\u0004J\n\u0010&\u001a\u00020\nH\u00d6\u0081\u0004R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014R\"\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R\u001c\u0010\t\u001a\u0004\u0018\u00010\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u001a\"\u0004\u0008\u001b\u0010\u001c\u00a8\u0006\'"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;",
        "",
        "failures",
        "",
        "after",
        "",
        "snapshotProducers",
        "",
        "Landroid/view/Surface;",
        "lastEngine",
        "",
        "<init>",
        "(IJLjava/util/List;Ljava/lang/String;)V",
        "getFailures",
        "()I",
        "setFailures",
        "(I)V",
        "getAfter",
        "()J",
        "setAfter",
        "(J)V",
        "getSnapshotProducers",
        "()Ljava/util/List;",
        "setSnapshotProducers",
        "(Ljava/util/List;)V",
        "getLastEngine",
        "()Ljava/lang/String;",
        "setLastEngine",
        "(Ljava/lang/String;)V",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private after:J

.field private failures:I

.field private lastEngine:Ljava/lang/String;

.field private snapshotProducers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 8

    const/16 v6, 0xf

    const/4 v7, 0x0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;-><init>(IJLjava/util/List;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(IJLjava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IJ",
            "Ljava/util/List<",
            "+",
            "Landroid/view/Surface;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->failures:I

    iput-wide p2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->after:J

    .line 31
    iput-object p4, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->snapshotProducers:Ljava/util/List;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->lastEngine:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(IJLjava/util/List;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    const/4 p1, 0x0

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    const-wide/16 p2, 0x0

    :cond_1
    and-int/lit8 p7, p6, 0x4

    const/4 v0, 0x0

    if-eqz p7, :cond_2

    move-object p4, v0

    :cond_2
    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_3

    move-object p7, v0

    goto :goto_0

    :cond_3
    move-object p7, p5

    :goto_0
    move-object p6, p4

    move-wide p4, p2

    move-object p2, p0

    move p3, p1

    .line 30
    invoke-direct/range {p2 .. p7}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;-><init>(IJLjava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;IJLjava/util/List;Ljava/lang/String;ILjava/lang/Object;)Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->failures:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-wide p2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->after:J

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget-object p4, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->snapshotProducers:Ljava/util/List;

    :cond_2
    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_3

    iget-object p5, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->lastEngine:Ljava/lang/String;

    :cond_3
    move-object p6, p4

    move-object p7, p5

    move-wide p4, p2

    move-object p2, p0

    move p3, p1

    invoke-virtual/range {p2 .. p7}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->copy(IJLjava/util/List;Ljava/lang/String;)Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->failures:I

    return p0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->after:J

    return-wide v0
.end method

.method public final component3()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->snapshotProducers:Ljava/util/List;

    return-object p0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->lastEngine:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(IJLjava/util/List;Ljava/lang/String;)Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IJ",
            "Ljava/util/List<",
            "+",
            "Landroid/view/Surface;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;"
        }
    .end annotation

    new-instance p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;

    invoke-direct/range {p0 .. p5}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;-><init>(IJLjava/util/List;Ljava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;

    iget v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->failures:I

    iget v3, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->failures:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->after:J

    iget-wide v5, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->after:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->snapshotProducers:Ljava/util/List;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->snapshotProducers:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->lastEngine:Ljava/lang/String;

    iget-object p1, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->lastEngine:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getAfter()J
    .locals 2

    .line 30
    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->after:J

    return-wide v0
.end method

.method public final getFailures()I
    .locals 0

    .line 30
    iget p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->failures:I

    return p0
.end method

.method public final getLastEngine()Ljava/lang/String;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->lastEngine:Ljava/lang/String;

    return-object p0
.end method

.method public final getSnapshotProducers()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->snapshotProducers:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->failures:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->after:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->snapshotProducers:Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->lastEngine:Ljava/lang/String;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    :cond_1
    add-int/2addr v0, v2

    return v0
.end method

.method public final setAfter(J)V
    .locals 0

    .line 30
    iput-wide p1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->after:J

    return-void
.end method

.method public final setFailures(I)V
    .locals 0

    .line 30
    iput p1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->failures:I

    return-void
.end method

.method public final setLastEngine(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->lastEngine:Ljava/lang/String;

    return-void
.end method

.method public final setSnapshotProducers(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/view/Surface;",
            ">;)V"
        }
    .end annotation

    .line 31
    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->snapshotProducers:Ljava/util/List;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->failures:I

    iget-wide v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->after:J

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->snapshotProducers:Ljava/util/List;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;->lastEngine:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Retry(failures="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", after="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", snapshotProducers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lastEngine="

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
