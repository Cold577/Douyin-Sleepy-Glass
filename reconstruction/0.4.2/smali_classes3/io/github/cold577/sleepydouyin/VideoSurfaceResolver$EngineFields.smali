.class final Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;
.super Ljava/lang/Object;
.source "VideoSurfaceResolver.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EngineFields"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B%\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000b\u0010\u000c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J-\u0010\u000f\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0014\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0013\u001a\u00020\u0014H\u00d6\u0081\u0004J\n\u0010\u0015\u001a\u00020\u0016H\u00d6\u0081\u0004R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\t\u00a8\u0006\u0017"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;",
        "",
        "manager",
        "Ljava/lang/reflect/Field;",
        "current",
        "owned",
        "<init>",
        "(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V",
        "getManager",
        "()Ljava/lang/reflect/Field;",
        "getCurrent",
        "getOwned",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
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
.field private final current:Ljava/lang/reflect/Field;

.field private final manager:Ljava/lang/reflect/Field;

.field private final owned:Ljava/lang/reflect/Field;


# direct methods
.method public constructor <init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->manager:Ljava/lang/reflect/Field;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->current:Ljava/lang/reflect/Field;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->owned:Ljava/lang/reflect/Field;

    return-void
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;ILjava/lang/Object;)Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->manager:Ljava/lang/reflect/Field;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->current:Ljava/lang/reflect/Field;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->owned:Ljava/lang/reflect/Field;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->copy(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/reflect/Field;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->manager:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method public final component2()Ljava/lang/reflect/Field;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->current:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method public final component3()Ljava/lang/reflect/Field;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->owned:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method public final copy(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;
    .locals 0

    new-instance p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;

    invoke-direct {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;-><init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->manager:Ljava/lang/reflect/Field;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->manager:Ljava/lang/reflect/Field;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->current:Ljava/lang/reflect/Field;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->current:Ljava/lang/reflect/Field;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->owned:Ljava/lang/reflect/Field;

    iget-object p1, p1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->owned:Ljava/lang/reflect/Field;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getCurrent()Ljava/lang/reflect/Field;
    .locals 0

    .line 54
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->current:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method public final getManager()Ljava/lang/reflect/Field;
    .locals 0

    .line 54
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->manager:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method public final getOwned()Ljava/lang/reflect/Field;
    .locals 0

    .line 54
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->owned:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->manager:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->current:Ljava/lang/reflect/Field;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->owned:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->hashCode()I

    move-result v1

    :cond_2
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->manager:Ljava/lang/reflect/Field;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->current:Ljava/lang/reflect/Field;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->owned:Ljava/lang/reflect/Field;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "EngineFields(manager="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", current="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", owned="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
