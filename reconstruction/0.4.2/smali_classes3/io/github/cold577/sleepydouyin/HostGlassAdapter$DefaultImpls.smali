.class public final Lio/github/cold577/sleepydouyin/HostGlassAdapter$DefaultImpls;
.super Ljava/lang/Object;
.source "HostGlassAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/HostGlassAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x330
.end annotation


# direct methods
.method public static cancelSidebarTap(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Landroid/view/MotionEvent;)Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->access$cancelSidebarTap$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static onWindowFocus(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 8
    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->access$onWindowFocus$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Z)V

    return-void
.end method

.method public static pulse(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 11
    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->access$pulse$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Z)V

    return-void
.end method

.method public static synthetic pulse$default(Lio/github/cold577/sleepydouyin/HostGlassAdapter;ZILjava/lang/Object;)V
    .locals 0

    .line 11
    invoke-static {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->pulse$default(Lio/github/cold577/sleepydouyin/HostGlassAdapter;ZILjava/lang/Object;)V

    return-void
.end method

.method public static setChatVisible(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 10
    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->access$setChatVisible$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Z)V

    return-void
.end method

.method public static stopBurst(Lio/github/cold577/sleepydouyin/HostGlassAdapter;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 12
    invoke-static {p0}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->access$stopBurst$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;)V

    return-void
.end method

.method public static touch(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Landroid/view/MotionEvent;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->access$touch$jd(Lio/github/cold577/sleepydouyin/HostGlassAdapter;Landroid/view/MotionEvent;)V

    return-void
.end method
