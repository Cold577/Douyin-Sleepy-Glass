.class final Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ModuleScreens.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/ModuleScreensKt;->SleepyModuleApp(Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x530
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "io.github.cold577.sleepydouyin.ModuleScreensKt$SleepyModuleApp$1$1$1"
    f = "ModuleScreens.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $page$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $settingsRoute$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showNotices$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $state:Lio/github/cold577/sleepydouyin/ModuleAppState;

.field label:I


# direct methods
.method constructor <init>(Lio/github/cold577/sleepydouyin/ModuleAppState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/github/cold577/sleepydouyin/ModuleAppState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$state:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$page$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$settingsRoute$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$showNotices$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$state:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$page$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$settingsRoute$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$showNotices$delegate:Landroidx/compose/runtime/MutableState;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;-><init>(Lio/github/cold577/sleepydouyin/ModuleAppState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 75
    iget v0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 76
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$state:Lio/github/cold577/sleepydouyin/ModuleAppState;

    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/ModuleAppState;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$page$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v0}, Lio/github/cold577/sleepydouyin/ModuleScreensKt;->access$SleepyModuleApp$lambda$1$1(Landroidx/compose/runtime/MutableIntState;)I

    move-result v0

    const-string/jumbo v1, "ui_page"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$settingsRoute$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lio/github/cold577/sleepydouyin/ModuleScreensKt;->access$SleepyModuleApp$lambda$1$4(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "ui_route"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$1$1;->$showNotices$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/ModuleScreensKt;->access$SleepyModuleApp$lambda$1$7(Landroidx/compose/runtime/MutableState;)Z

    move-result p0

    const-string/jumbo v0, "ui_notices"

    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 77
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 75
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
