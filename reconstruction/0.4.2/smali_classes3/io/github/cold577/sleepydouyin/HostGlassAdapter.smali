.class public interface abstract Lio/github/cold577/sleepydouyin/HostGlassAdapter;
.super Ljava/lang/Object;
.source "HostGlassAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/HostGlassAdapter$DefaultImpls;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008`\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H&J\u0008\u0010\u0004\u001a\u00020\u0003H&J\u0010\u0010\u0005\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0008\u0010\u0008\u001a\u00020\u0003H&J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u0007H\u0016J\u0012\u0010\u000b\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0007H\u0016J\u0008\u0010\r\u001a\u00020\u0003H\u0016J\u0010\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010H\u0016J\u0010\u0010\u0011\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u00020\u0010H\u0016\u00a8\u0006\u0012\u00c0\u0006\u0003"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/HostGlassAdapter;",
        "",
        "resume",
        "",
        "pause",
        "onWindowFocus",
        "focused",
        "",
        "close",
        "setChatVisible",
        "visible",
        "pulse",
        "changed",
        "stopBurst",
        "touch",
        "event",
        "Landroid/view/MotionEvent;",
        "cancelSidebarTap",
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


# direct methods
.method public static synthetic access$cancelSidebarTap$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 5
    invoke-super {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->cancelSidebarTap(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic access$onWindowFocus$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Z)V
    .locals 0

    .line 5
    invoke-super {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->onWindowFocus(Z)V

    return-void
.end method

.method public static synthetic access$pulse$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Z)V
    .locals 0

    .line 5
    invoke-super {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->pulse(Z)V

    return-void
.end method

.method public static synthetic access$setChatVisible$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Z)V
    .locals 0

    .line 5
    invoke-super {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->setChatVisible(Z)V

    return-void
.end method

.method public static synthetic access$stopBurst$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;)V
    .locals 0

    .line 5
    invoke-super {p0}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->stopBurst()V

    return-void
.end method

.method public static synthetic access$touch$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Landroid/view/MotionEvent;)V
    .locals 0

    .line 5
    invoke-super {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->touch(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public static synthetic pulse$default(Lio/github/cold577/sleepydouyin/HostGlassAdapter;ZILjava/lang/Object;)V
    .locals 0

    if-nez p3, :cond_1

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 11
    :cond_0
    invoke-interface {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->pulse(Z)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: pulse"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public cancelSidebarTap(Landroid/view/MotionEvent;)Z
    .locals 0

    const-string p0, "event"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public abstract close()V
.end method

.method public onWindowFocus(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 8
    invoke-interface {p0}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->resume()V

    return-void

    :cond_0
    invoke-interface {p0}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->pause()V

    return-void
.end method

.method public abstract pause()V
.end method

.method public pulse(Z)V
    .locals 0

    return-void
.end method

.method public abstract resume()V
.end method

.method public setChatVisible(Z)V
    .locals 0

    return-void
.end method

.method public stopBurst()V
    .locals 0

    return-void
.end method

.method public touch(Landroid/view/MotionEvent;)V
    .locals 0

    const-string p0, "event"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
