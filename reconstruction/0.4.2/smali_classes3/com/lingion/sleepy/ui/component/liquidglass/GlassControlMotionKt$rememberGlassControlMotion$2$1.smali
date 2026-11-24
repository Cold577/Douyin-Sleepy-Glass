.class final Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "GlassControlMotion.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt;->rememberGlassControlMotion(FZZIZLcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionSpec;FLandroidx/compose/runtime/Composer;II)Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;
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
    c = "com.lingion.sleepy.ui.component.liquidglass.GlassControlMotionKt$rememberGlassControlMotion$2$1"
    f = "GlassControlMotion.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $activation:I

.field final synthetic $dragging:Z

.field final synthetic $enabled:Z

.field final synthetic $motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

.field final synthetic $pressed:Z

.field final synthetic $target:F

.field label:I


# direct methods
.method constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;FZZZILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;",
            "FZZZI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    iput p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$target:F

    iput-boolean p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$pressed:Z

    iput-boolean p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$enabled:Z

    iput-boolean p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$dragging:Z

    iput p6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$activation:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    iget v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$target:F

    iget-boolean v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$pressed:Z

    iget-boolean v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$enabled:Z

    iget-boolean v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$dragging:Z

    iget v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$activation:I

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;FZZZILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 408
    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->label:I

    if-nez v0, :cond_3

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 409
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    iget v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$target:F

    iget-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$pressed:Z

    const/4 v0, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$enabled:Z

    if-eqz p1, :cond_0

    move p1, v3

    move v3, v0

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_0
    iget-boolean v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$dragging:Z

    if-eqz v4, :cond_1

    iget-boolean v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$enabled:Z

    if-eqz v4, :cond_1

    move v4, v0

    goto :goto_1

    :cond_1
    move v4, p1

    :goto_1
    iget v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$activation:I

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->update$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;FZZIFILjava/lang/Object;)V

    .line 410
    iget-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$enabled:Z

    if-nez p1, :cond_2

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionKt$rememberGlassControlMotion$2$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->finish()V

    .line 411
    :cond_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 408
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
