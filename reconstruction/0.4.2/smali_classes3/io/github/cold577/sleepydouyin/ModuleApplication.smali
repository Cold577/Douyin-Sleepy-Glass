.class public final Lio/github/cold577/sleepydouyin/ModuleApplication;
.super Landroid/app/Application;
.source "ModuleApplication.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016\u00ca\u0001\u000c\u0008\u0007\u0012\u0008\u0008\u0008\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u0006"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/ModuleApplication;",
        "Landroid/app/Application;",
        "<init>",
        "()V",
        "onCreate",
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


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2

    .line 24
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 26
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Lio/github/cold577/sleepydouyin/ModuleApplication;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 27
    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->INSTANCE:Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;

    check-cast p0, Landroid/app/Application;

    invoke-virtual {v0, p0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->start(Landroid/app/Application;)V

    :cond_0
    return-void
.end method
