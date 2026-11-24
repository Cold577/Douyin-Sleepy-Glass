.class public final Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;
.super Ljava/lang/Object;
.source "SceneMediaReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/SceneMediaReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B;\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0005H\u00c6\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\nH\u00c6\u0003JA\u0010\u001b\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00082\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\nH\u00c6\u0001J\u0014\u0010\u001c\u001a\u00020\u00052\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u001e\u001a\u00020\u001fH\u00d6\u0081\u0004J\n\u0010 \u001a\u00020!H\u00d6\u0081\u0004R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0013\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00ca\u0001\u000c\u0008#\u0012\u0008\u0008$\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;",
        "",
        "pixels",
        "Landroid/graphics/Bitmap;",
        "failed",
        "",
        "stale",
        "producer",
        "Landroid/view/Surface;",
        "liveBinding",
        "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;",
        "<init>",
        "(Landroid/graphics/Bitmap;ZZLandroid/view/Surface;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;)V",
        "getPixels",
        "()Landroid/graphics/Bitmap;",
        "getFailed",
        "()Z",
        "getStale",
        "getProducer",
        "()Landroid/view/Surface;",
        "getLiveBinding",
        "()Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "douyin-module",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final failed:Z

.field private final liveBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

.field private final pixels:Landroid/graphics/Bitmap;

.field private final producer:Landroid/view/Surface;

.field private final stale:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap;ZZLandroid/view/Surface;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->pixels:Landroid/graphics/Bitmap;

    iput-boolean p2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->failed:Z

    iput-boolean p3, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->stale:Z

    .line 29
    iput-object p4, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->producer:Landroid/view/Surface;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->liveBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/graphics/Bitmap;ZZLandroid/view/Surface;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_0

    const/4 p3, 0x0

    :cond_0
    move v3, p3

    and-int/lit8 p3, p6, 0x8

    const/4 p7, 0x0

    if-eqz p3, :cond_1

    move-object v4, p7

    goto :goto_0

    :cond_1
    move-object v4, p4

    :goto_0
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_2

    move-object v5, p7

    goto :goto_1

    :cond_2
    move-object v5, p5

    :goto_1
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    .line 28
    invoke-direct/range {v0 .. v5}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;-><init>(Landroid/graphics/Bitmap;ZZLandroid/view/Surface;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;)V

    return-void
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;Landroid/graphics/Bitmap;ZZLandroid/view/Surface;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;ILjava/lang/Object;)Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->pixels:Landroid/graphics/Bitmap;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-boolean p2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->failed:Z

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget-boolean p3, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->stale:Z

    :cond_2
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_3

    iget-object p4, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->producer:Landroid/view/Surface;

    :cond_3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_4

    iget-object p5, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->liveBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    :cond_4
    move-object p6, p4

    move-object p7, p5

    move p4, p2

    move p5, p3

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p7}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->copy(Landroid/graphics/Bitmap;ZZLandroid/view/Surface;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;)Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->pixels:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->failed:Z

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->stale:Z

    return p0
.end method

.method public final component4()Landroid/view/Surface;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->producer:Landroid/view/Surface;

    return-object p0
.end method

.method public final component5()Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->liveBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    return-object p0
.end method

.method public final copy(Landroid/graphics/Bitmap;ZZLandroid/view/Surface;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;)Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;
    .locals 0

    new-instance p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;

    invoke-direct/range {p0 .. p5}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;-><init>(Landroid/graphics/Bitmap;ZZLandroid/view/Surface;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->pixels:Landroid/graphics/Bitmap;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->pixels:Landroid/graphics/Bitmap;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->failed:Z

    iget-boolean v3, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->failed:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->stale:Z

    iget-boolean v3, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->stale:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->producer:Landroid/view/Surface;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->producer:Landroid/view/Surface;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->liveBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    iget-object p1, p1, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->liveBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getFailed()Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->failed:Z

    return p0
.end method

.method public final getLiveBinding()Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;
    .locals 0

    .line 29
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->liveBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    return-object p0
.end method

.method public final getPixels()Landroid/graphics/Bitmap;
    .locals 0

    .line 28
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->pixels:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final getProducer()Landroid/view/Surface;
    .locals 0

    .line 29
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->producer:Landroid/view/Surface;

    return-object p0
.end method

.method public final getStale()Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->stale:Z

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->pixels:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->failed:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->stale:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->producer:Landroid/view/Surface;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Landroid/view/Surface;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->liveBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->hashCode()I

    move-result v1

    :cond_2
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->pixels:Landroid/graphics/Bitmap;

    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->failed:Z

    iget-boolean v2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->stale:Z

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->producer:Landroid/view/Surface;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->liveBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Result(pixels="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", failed="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", stale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", producer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", liveBinding="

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
