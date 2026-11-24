.class public final Lio/github/cold577/sleepydouyin/LiveGlassScene;
.super Ljava/lang/Object;
.source "LiveGlassScene.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/LiveGlassScene$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u0000 \"2\u00020\u0001:\u0001\"B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J:\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\n2\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u001c\u001a\u00020\u0008J\u000e\u0010\u001d\u001a\u00020\n2\u0006\u0010\u001c\u001a\u00020\u0008J\"\u0010\u001e\u001a\u00020\n2\u0006\u0010\u0013\u001a\u00020\u00082\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u000f2\u0008\u0010 \u001a\u0004\u0018\u00010\u0011J\u0006\u0010!\u001a\u00020\u001aR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0013\u001a\u00020\u00082\u0006\u0010\u0012\u001a\u00020\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u001e\u0010\u0016\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\n@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\u00ca\u0001\u000c\u0008$\u0012\u0008\u0008%\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006#"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/LiveGlassScene;",
        "",
        "<init>",
        "()V",
        "owner",
        "Landroid/view/View;",
        "render",
        "geometry",
        "",
        "moving",
        "",
        "changedAt",
        "confirmedFrames",
        "",
        "lastSurface",
        "Landroid/view/Surface;",
        "lastBinding",
        "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;",
        "value",
        "epoch",
        "getEpoch",
        "()J",
        "active",
        "getActive",
        "()Z",
        "update",
        "",
        "scoped",
        "now",
        "canRead",
        "confirmFrame",
        "surface",
        "binding",
        "reset",
        "Companion",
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
.field public static final $stable:I

.field private static final Companion:Lio/github/cold577/sleepydouyin/LiveGlassScene$Companion;

.field public static final SETTLE_MS:J = 0x30L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private active:Z

.field private changedAt:J

.field private confirmedFrames:I

.field private epoch:J

.field private geometry:J

.field private lastBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

.field private lastSurface:Landroid/view/Surface;

.field private moving:Z

.field private owner:Landroid/view/View;

.field private render:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lio/github/cold577/sleepydouyin/LiveGlassScene$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/github/cold577/sleepydouyin/LiveGlassScene$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->Companion:Lio/github/cold577/sleepydouyin/LiveGlassScene$Companion;

    const/16 v0, 0x8

    sput v0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final canRead(J)Z
    .locals 2

    .line 36
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->active:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->render:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->moving:Z

    if-nez v0, :cond_0

    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->changedAt:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x30

    cmp-long p0, p1, v0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final confirmFrame(JLandroid/view/Surface;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;)Z
    .locals 4

    .line 39
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->active:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->epoch:J

    cmp-long p1, v2, p1

    if-nez p1, :cond_5

    .line 40
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->lastBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    const/4 p2, 0x1

    if-nez p4, :cond_0

    if-nez p1, :cond_1

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1, p4}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->samePlayer(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;)Z

    move-result p1

    if-ne p1, p2, :cond_1

    :goto_0
    move p1, p2

    goto :goto_1

    :cond_1
    move p1, v1

    .line 41
    :goto_1
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->lastSurface:Landroid/view/Surface;

    if-ne p3, v0, :cond_2

    if-nez p1, :cond_3

    :cond_2
    iput v1, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->confirmedFrames:I

    .line 42
    :cond_3
    iput-object p3, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->lastSurface:Landroid/view/Surface;

    .line 43
    iput-object p4, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->lastBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    .line 45
    iget p1, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->confirmedFrames:I

    const/4 p3, 0x2

    if-ge p1, p3, :cond_4

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->confirmedFrames:I

    :cond_4
    if-ne p1, p3, :cond_5

    return p2

    :cond_5
    return v1
.end method

.method public final getActive()Z
    .locals 0

    .line 18
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->active:Z

    return p0
.end method

.method public final getEpoch()J
    .locals 2

    .line 16
    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->epoch:J

    return-wide v0
.end method

.method public final reset()V
    .locals 4

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->active:Z

    const/4 v1, 0x0

    .line 51
    iput-object v1, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->owner:Landroid/view/View;

    .line 52
    iput-object v1, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->render:Landroid/view/View;

    .line 53
    iput-object v1, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->lastSurface:Landroid/view/Surface;

    .line 54
    iput-object v1, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->lastBinding:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    .line 55
    iput v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->confirmedFrames:I

    .line 56
    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->epoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->epoch:J

    return-void
.end method

.method public final update(ZLandroid/view/View;Landroid/view/View;JZJ)V
    .locals 2

    .line 22
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->active:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_3

    :cond_0
    if-eqz v0, :cond_1

    .line 23
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->owner:Landroid/view/View;

    if-ne v0, p2, :cond_1

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->render:Landroid/view/View;

    if-ne v0, p3, :cond_1

    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->geometry:J

    cmp-long v0, v0, p4

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->moving:Z

    if-eq v0, p6, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->active:Z

    .line 25
    iput-object p2, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->owner:Landroid/view/View;

    .line 26
    iput-object p3, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->render:Landroid/view/View;

    .line 27
    iput-wide p4, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->geometry:J

    .line 28
    iput-boolean p6, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->moving:Z

    .line 29
    iput-wide p7, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->changedAt:J

    const/4 p2, 0x0

    .line 30
    iput p2, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->confirmedFrames:I

    .line 31
    iget-wide p2, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->epoch:J

    const-wide/16 p4, 0x1

    add-long/2addr p2, p4

    iput-wide p2, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->epoch:J

    :cond_2
    if-nez p1, :cond_3

    if-nez p6, :cond_3

    .line 33
    iget-wide p1, p0, Lio/github/cold577/sleepydouyin/LiveGlassScene;->changedAt:J

    sub-long/2addr p7, p1

    const-wide/16 p1, 0x30

    cmp-long p1, p7, p1

    if-ltz p1, :cond_3

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->reset()V

    :cond_3
    return-void
.end method
