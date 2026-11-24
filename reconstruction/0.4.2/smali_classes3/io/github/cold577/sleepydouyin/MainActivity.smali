.class public final Lio/github/cold577/sleepydouyin/MainActivity;
.super Landroidx/activity/ComponentActivity;
.source "MainActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0014J\u0008\u0010\u000e\u001a\u00020\u000bH\u0014J\u0008\u0010\u000f\u001a\u00020\u000bH\u0014J\u0008\u0010\u0010\u001a\u00020\u000bH\u0014J\u0010\u0010\u0011\u001a\u00020\u000b2\u0006\u0010\u0012\u001a\u00020\u0013H\u0016R\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0008\u0010\t\u001a\u0004\u0008\u0006\u0010\u0007\u00ca\u0001\u000c\u0008\u0015\u0012\u0008\u0008\u0016\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/MainActivity;",
        "Landroidx/activity/ComponentActivity;",
        "<init>",
        "()V",
        "glassFrameRate",
        "Lio/github/cold577/sleepydouyin/GlassFrameRate;",
        "getGlassFrameRate",
        "()Lio/github/cold577/sleepydouyin/GlassFrameRate;",
        "glassFrameRate$delegate",
        "Lkotlin/Lazy;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onResume",
        "onDestroy",
        "onPause",
        "onWindowFocusChanged",
        "hasFocus",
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
.field private final glassFrameRate$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    .line 9
    new-instance v0, Lio/github/cold577/sleepydouyin/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lio/github/cold577/sleepydouyin/MainActivity$$ExternalSyntheticLambda1;-><init>(Lio/github/cold577/sleepydouyin/MainActivity;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/MainActivity;->glassFrameRate$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private final getGlassFrameRate()Lio/github/cold577/sleepydouyin/GlassFrameRate;
    .locals 0

    .line 9
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/MainActivity;->glassFrameRate$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    return-object p0
.end method

.method static final glassFrameRate_delegate$lambda$0(Lio/github/cold577/sleepydouyin/MainActivity;)Lio/github/cold577/sleepydouyin/GlassFrameRate;
    .locals 2

    .line 9
    new-instance v0, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const-string v1, "getWindow(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p0}, Lio/github/cold577/sleepydouyin/GlassFrameRate;-><init>(Landroid/view/Window;)V

    return-object v0
.end method

.method static final onResume$lambda$0(Lio/github/cold577/sleepydouyin/MainActivity;)V
    .locals 1

    .line 21
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/MainActivity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 22
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/MainActivity;->getGlassFrameRate()Lio/github/cold577/sleepydouyin/GlassFrameRate;

    move-result-object p0

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->apply()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 11
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 12
    check-cast p0, Landroidx/activity/ComponentActivity;

    const/4 p1, 0x3

    const/4 v0, 0x0

    invoke-static {p0, v0, v0, p1, v0}, Landroidx/activity/EdgeToEdge;->enable$default(Landroidx/activity/ComponentActivity;Landroidx/activity/SystemBarStyle;Landroidx/activity/SystemBarStyle;ILjava/lang/Object;)V

    .line 13
    sget-object p1, Lio/github/cold577/sleepydouyin/ComposableSingletons$MainActivityKt;->INSTANCE:Lio/github/cold577/sleepydouyin/ComposableSingletons$MainActivityKt;

    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/ComposableSingletons$MainActivityKt;->getLambda$-705096628$douyin_module()Lkotlin/jvm/functions/Function2;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {p0, v0, p1, v1, v0}, Landroidx/activity/compose/ComponentActivityKt;->setContent$default(Landroidx/activity/ComponentActivity;Landroidx/compose/runtime/CompositionContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/MainActivity;->getGlassFrameRate()Lio/github/cold577/sleepydouyin/GlassFrameRate;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->restore()V

    .line 28
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 31
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/MainActivity;->getGlassFrameRate()Lio/github/cold577/sleepydouyin/GlassFrameRate;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->restore()V

    .line 32
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 16
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onResume()V

    .line 17
    sget-object v0, Lio/github/cold577/sleepydouyin/ModuleSettings;->INSTANCE:Lio/github/cold577/sleepydouyin/ModuleSettings;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lio/github/cold577/sleepydouyin/ModuleSettings;->exposeSettingsToHost(Landroid/content/Context;)V

    .line 18
    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->INSTANCE:Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/MainActivity;->getApplication()Landroid/app/Application;

    move-result-object v1

    const-string v2, "getApplication(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->start(Landroid/app/Application;)V

    .line 19
    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->INSTANCE:Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->refresh()V

    .line 20
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lio/github/cold577/sleepydouyin/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lio/github/cold577/sleepydouyin/MainActivity$$ExternalSyntheticLambda0;-><init>(Lio/github/cold577/sleepydouyin/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 35
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onWindowFocusChanged(Z)V

    .line 36
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/MainActivity;->getGlassFrameRate()Lio/github/cold577/sleepydouyin/GlassFrameRate;

    move-result-object p0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->apply()V

    return-void

    :cond_0
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->restore()V

    return-void
.end method
