.class final Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "CustomizationScreens.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->DockArtworkPicker(Lio/github/cold577/sleepydouyin/ModuleAppState;Landroidx/compose/runtime/Composer;I)V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCustomizationScreens.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CustomizationScreens.kt\nio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,712:1\n1#2:713\n*E\n"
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
    c = "io.github.cold577.sleepydouyin.CustomizationScreensKt$DockArtworkPicker$picker$1$1$1"
    f = "CustomizationScreens.kt"
    i = {}
    l = {
        0x1de
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        0x1df
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $busy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $uri:Landroid/net/Uri;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->$context:Landroid/content/Context;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->$uri:Landroid/net/Uri;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->$context:Landroid/content/Context;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->$uri:Landroid/net/Uri;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p1, v0, v1, p0, p2}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;-><init>(Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 477
    iget v1, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 478
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1$result$1;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->$context:Landroid/content/Context;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->$uri:Landroid/net/Uri;

    const/4 v5, 0x0

    invoke-direct {v1, v3, v4, v5}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1$result$1;-><init>(Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->label:I

    invoke-static {p1, v1, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 479
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->access$DockArtworkPicker$lambda$2(Landroidx/compose/runtime/MutableState;Z)V

    .line 480
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$DockArtworkPicker$picker$1$1$1;->$context:Landroid/content/Context;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3

    const-string/jumbo p1, "\u65e0\u6cd5\u8bfb\u53d6\u56fe\u7247\uff0c\u8bf7\u6362\u4e00\u5f20\u91cd\u8bd5"

    :cond_3
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 481
    :cond_4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
