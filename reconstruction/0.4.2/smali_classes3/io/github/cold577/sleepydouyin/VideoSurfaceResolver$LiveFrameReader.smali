.class public final Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;
.super Ljava/lang/Object;
.source "VideoSurfaceResolver.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LiveFrameReader"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B=\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0001\u0012\u0006\u0010\u0005\u001a\u00020\u0001\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u000e\u0010\t\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\n0\u0007\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u000e\u0010\u0011\u001a\u00020\u00082\u0006\u0010\u0012\u001a\u00020\u0000R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u000e\u0010\u0004\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u000fR\u0019\u0010\t\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\n0\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000f\u00ca\u0001\u000c\u0008\u0014\u0012\u0008\u0008\u0015\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;",
        "",
        "engine",
        "",
        "client",
        "player",
        "isBound",
        "Lkotlin/Function0;",
        "",
        "readFrame",
        "Landroid/graphics/Bitmap;",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V",
        "getEngine",
        "()Ljava/lang/String;",
        "()Lkotlin/jvm/functions/Function0;",
        "getReadFrame",
        "samePlayer",
        "other",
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
.field private final client:Ljava/lang/Object;

.field private final engine:Ljava/lang/String;

.field private final isBound:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final player:Ljava/lang/Object;

.field private final readFrame:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    const-string v0, "engine"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "client"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "player"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "isBound"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "readFrame"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->engine:Ljava/lang/String;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->client:Ljava/lang/Object;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->player:Ljava/lang/Object;

    .line 80
    iput-object p4, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->isBound:Lkotlin/jvm/functions/Function0;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->readFrame:Lkotlin/jvm/functions/Function0;

    return-void
.end method


# virtual methods
.method public final getEngine()Ljava/lang/String;
    .locals 0

    .line 79
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->engine:Ljava/lang/String;

    return-object p0
.end method

.method public final getReadFrame()Lkotlin/jvm/functions/Function0;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->readFrame:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public final isBound()Lkotlin/jvm/functions/Function0;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->isBound:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public final samePlayer(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;)Z
    .locals 2

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->client:Ljava/lang/Object;

    iget-object v1, p1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->client:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->player:Ljava/lang/Object;

    iget-object p1, p1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->player:Ljava/lang/Object;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
