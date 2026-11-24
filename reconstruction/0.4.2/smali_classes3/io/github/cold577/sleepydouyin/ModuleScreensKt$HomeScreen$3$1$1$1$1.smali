.class final Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ModuleScreens.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/ModuleScreensKt;->HomeScreen(Landroidx/compose/foundation/layout/ColumnScope;Lio/github/cold577/sleepydouyin/ModuleAppState;Landroidx/compose/runtime/Composer;I)V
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
    c = "io.github.cold577.sleepydouyin.ModuleScreensKt$HomeScreen$3$1$1$1$1"
    f = "ModuleScreens.kt"
    i = {}
    l = {
        0xfe
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        0xff
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $exporting$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->$context:Landroid/content/Context;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->$context:Landroid/content/Context;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p1, v0, p0, p2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;-><init>(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 252
    iget v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 254
    :try_start_1
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1$archive$1;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->$context:Landroid/content/Context;

    const/4 v5, 0x0

    invoke-direct {v1, v4, v5}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1$archive$1;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->label:I

    invoke-static {p1, v1, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 252
    :cond_2
    :goto_0
    check-cast p1, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;

    .line 255
    sget-object v0, Lio/github/cold577/sleepydouyin/DiagnosticExport;->INSTANCE:Lio/github/cold577/sleepydouyin/DiagnosticExport;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->$context:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Lio/github/cold577/sleepydouyin/DiagnosticExport;->share(Landroid/content/Context;Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;)V

    .line 256
    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->getHasRoot()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->$context:Landroid/content/Context;

    const-string/jumbo v0, "\u5df2\u6253\u5305\u57fa\u7840\u8bca\u65ad\uff0c\u672a\u53d6\u5f97\u5b8c\u6574 Root \u65e5\u5fd7\u3002"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 260
    :catch_0
    :try_start_2
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->$context:Landroid/content/Context;

    const-string/jumbo v0, "\u65e0\u6cd5\u5bfc\u51fa\u8bca\u65ad\u5305\uff0c\u8bf7\u68c0\u67e5\u5b58\u50a8\u7a7a\u95f4\u540e\u91cd\u8bd5\u3002"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 262
    :cond_3
    :goto_1
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0, v2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt;->access$HomeScreen$lambda$5(Landroidx/compose/runtime/MutableState;Z)V

    .line 264
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :catch_1
    move-exception p1

    .line 258
    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p1

    .line 262
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$HomeScreen$3$1$1$1$1;->$exporting$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p0, v2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt;->access$HomeScreen$lambda$5(Landroidx/compose/runtime/MutableState;Z)V

    throw p1
.end method
