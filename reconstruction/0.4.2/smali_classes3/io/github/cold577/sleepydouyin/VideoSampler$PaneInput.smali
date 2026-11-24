.class final Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;
.super Ljava/lang/Object;
.source "VideoSampler.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/VideoSampler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PaneInput"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\tH\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u000bH\u00c6\u0003J=\u0010\u001d\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u000bH\u00c6\u0001J\u0014\u0010\u001e\u001a\u00020\u001f2\u0008\u0010 \u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010!\u001a\u00020\tH\u00d6\u0081\u0004J\n\u0010\"\u001a\u00020#H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\u00a8\u0006$"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;",
        "",
        "bounds",
        "Landroid/graphics/Rect;",
        "media",
        "Landroid/view/View;",
        "serial",
        "",
        "baseColor",
        "",
        "scene",
        "Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;",
        "<init>",
        "(Landroid/graphics/Rect;Landroid/view/View;JILio/github/cold577/sleepydouyin/LocalBackdrop$Frame;)V",
        "getBounds",
        "()Landroid/graphics/Rect;",
        "getMedia",
        "()Landroid/view/View;",
        "getSerial",
        "()J",
        "getBaseColor",
        "()I",
        "getScene",
        "()Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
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
.field private final baseColor:I

.field private final bounds:Landroid/graphics/Rect;

.field private final media:Landroid/view/View;

.field private final scene:Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

.field private final serial:J


# direct methods
.method public constructor <init>(Landroid/graphics/Rect;Landroid/view/View;JILio/github/cold577/sleepydouyin/LocalBackdrop$Frame;)V
    .locals 1

    const-string v0, "bounds"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scene"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->bounds:Landroid/graphics/Rect;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->media:Landroid/view/View;

    iput-wide p3, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->serial:J

    .line 91
    iput p5, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->baseColor:I

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->scene:Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

    return-void
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;Landroid/graphics/Rect;Landroid/view/View;JILio/github/cold577/sleepydouyin/LocalBackdrop$Frame;ILjava/lang/Object;)Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;
    .locals 0

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->bounds:Landroid/graphics/Rect;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->media:Landroid/view/View;

    :cond_1
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_2

    iget-wide p3, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->serial:J

    :cond_2
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_3

    iget p5, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->baseColor:I

    :cond_3
    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_4

    iget-object p6, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->scene:Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

    :cond_4
    move p7, p5

    move-object p8, p6

    move-wide p5, p3

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p8}, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->copy(Landroid/graphics/Rect;Landroid/view/View;JILio/github/cold577/sleepydouyin/LocalBackdrop$Frame;)Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->bounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final component2()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->media:Landroid/view/View;

    return-object p0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->serial:J

    return-wide v0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->baseColor:I

    return p0
.end method

.method public final component5()Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->scene:Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

    return-object p0
.end method

.method public final copy(Landroid/graphics/Rect;Landroid/view/View;JILio/github/cold577/sleepydouyin/LocalBackdrop$Frame;)Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;
    .locals 7

    const-string p0, "bounds"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "scene"

    invoke-static {p6, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;-><init>(Landroid/graphics/Rect;Landroid/view/View;JILio/github/cold577/sleepydouyin/LocalBackdrop$Frame;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->bounds:Landroid/graphics/Rect;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->bounds:Landroid/graphics/Rect;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->media:Landroid/view/View;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->media:Landroid/view/View;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->serial:J

    iget-wide v5, p1, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->serial:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->baseColor:I

    iget v3, p1, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->baseColor:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->scene:Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

    iget-object p1, p1, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->scene:Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getBaseColor()I
    .locals 0

    .line 91
    iget p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->baseColor:I

    return p0
.end method

.method public final getBounds()Landroid/graphics/Rect;
    .locals 0

    .line 90
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->bounds:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getMedia()Landroid/view/View;
    .locals 0

    .line 90
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->media:Landroid/view/View;

    return-object p0
.end method

.method public final getScene()Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->scene:Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

    return-object p0
.end method

.method public final getSerial()J
    .locals 2

    .line 90
    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->serial:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->media:Landroid/view/View;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->serial:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->baseColor:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->scene:Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->bounds:Landroid/graphics/Rect;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->media:Landroid/view/View;

    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->serial:J

    iget v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->baseColor:I

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->scene:Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "PaneInput(bounds="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", media="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", serial="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", baseColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scene="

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
