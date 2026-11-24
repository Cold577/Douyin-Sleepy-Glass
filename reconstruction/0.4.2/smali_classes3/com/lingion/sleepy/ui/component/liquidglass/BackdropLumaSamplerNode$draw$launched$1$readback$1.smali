.class final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "BackdropLumaSampler.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/lingion/sleepy/ui/component/liquidglass/LumaReadback;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBackdropLumaSampler.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BackdropLumaSampler.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,376:1\n1#2:377\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LumaReadback;",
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
    c = "com.lingion.sleepy.ui.component.liquidglass.BackdropLumaSamplerNode$draw$launched$1$readback$1"
    f = "BackdropLumaSampler.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $image:Landroid/graphics/Bitmap;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;->$image:Landroid/graphics/Bitmap;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;->$image:Landroid/graphics/Bitmap;

    invoke-direct {v0, p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;-><init>(Landroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/lingion/sleepy/ui/component/liquidglass/LumaReadback;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 252
    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;->label:I

    if-nez v1, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 253
    invoke-interface {v0}, Lkotlinx/coroutines/CoroutineScope;->getCoroutineContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/JobKt;->ensureActive(Lkotlin/coroutines/CoroutineContext;)V

    .line 254
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    const/4 p1, 0x0

    .line 257
    :try_start_0
    iget-object v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;->$image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    .line 260
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;->$image:Landroid/graphics/Bitmap;

    const/4 v5, 0x0

    if-ne v3, v4, :cond_1

    .line 258
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0, v3, v5}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    move-object v6, p1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 259
    const-string v0, "Unable to copy the tiny hardware sample"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    move-object v6, p0

    :goto_0
    const/4 p0, 0x5

    .line 261
    new-array v7, p0, [I

    const/4 v12, 0x5

    const/4 v13, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x5

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 262
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v3, 0x0

    :goto_1
    if-ge v5, p0, :cond_2

    .line 264
    aget v4, v7, v5

    ushr-int/lit8 v6, v4, 0x10

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    const v8, 0x3e59b3d0    # 0.2126f

    mul-float/2addr v6, v8

    ushr-int/lit8 v8, v4, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-float v8, v8

    const v9, 0x3f371759    # 0.7152f

    mul-float/2addr v8, v9

    add-float/2addr v6, v8

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    const v8, 0x3d93dd98    # 0.0722f

    mul-float/2addr v4, v8

    add-float/2addr v6, v4

    const/high16 v4, 0x437f0000    # 255.0f

    div-float/2addr v6, v4

    add-float/2addr v3, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 268
    :cond_2
    invoke-interface {v0}, Lkotlinx/coroutines/CoroutineScope;->getCoroutineContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/JobKt;->ensureActive(Lkotlin/coroutines/CoroutineContext;)V

    .line 269
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LumaReadback;

    const/high16 v0, 0x40a00000    # 5.0f

    div-float/2addr v3, v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long/2addr v4, v1

    invoke-direct {p0, v7, v3, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LumaReadback;-><init>([IFJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_3

    .line 271
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    return-object p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    move-object v0, p1

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_4
    throw p0

    .line 252
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
