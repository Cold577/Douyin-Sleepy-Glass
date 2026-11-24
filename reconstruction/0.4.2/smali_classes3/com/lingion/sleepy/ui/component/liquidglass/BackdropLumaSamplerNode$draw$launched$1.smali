.class final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "BackdropLumaSampler.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->draw(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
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
    value = "SMAP\nBackdropLumaSampler.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BackdropLumaSampler.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,376:1\n1#2:377\n*E\n"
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
    c = "com.lingion.sleepy.ui.component.liquidglass.BackdropLumaSamplerNode$draw$launched$1"
    f = "BackdropLumaSampler.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0xf8,
        0xfc
    }
    m = "invokeSuspend"
    n = {
        "frozen",
        "image",
        "snapshotCompleted",
        "snapshotNanos"
    }
    nl = {
        0xf9,
        0x112
    }
    s = {
        "L$0",
        "L$1",
        "J$0",
        "J$1"
    }
    v = 0x2
.end annotation


# instance fields
.field final synthetic $currentGeometry:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

.field final synthetic $layer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

.field final synthetic $recordedRevision:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $request:J

.field final synthetic $requestedGeneration:J

.field final synthetic $source:Lcom/kyant/backdrop/Backdrop;

.field final synthetic $started:J

.field J$0:J

.field J$1:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;


# direct methods
.method constructor <init>(Landroidx/compose/ui/graphics/layer/GraphicsLayer;JLcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;JLcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/graphics/layer/GraphicsLayer;",
            "J",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;",
            "J",
            "Lcom/kyant/backdrop/Backdrop;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;",
            "J",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$layer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    iput-wide p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$started:J

    iput-object p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    iput-wide p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$requestedGeneration:J

    iput-object p7, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$source:Lcom/kyant/backdrop/Backdrop;

    iput-object p8, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$currentGeometry:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    iput-wide p9, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$request:J

    iput-object p11, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$recordedRevision:Lkotlin/jvm/internal/Ref$ObjectRef;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p12}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 13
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

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$layer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$started:J

    iget-object v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    iget-wide v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$requestedGeneration:J

    iget-object v7, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$source:Lcom/kyant/backdrop/Backdrop;

    iget-object v8, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$currentGeometry:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    iget-wide v9, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$request:J

    iget-object v11, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$recordedRevision:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object v12, p2

    invoke-direct/range {v0 .. v12}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;-><init>(Landroidx/compose/ui/graphics/layer/GraphicsLayer;JLcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;JLcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 45

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 245
    iget v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->label:I

    const/4 v3, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_2

    if-eq v2, v6, :cond_1

    if-ne v2, v3, :cond_0

    iget-wide v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->J$1:J

    iget-wide v8, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->J$0:J

    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->L$1:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->L$0:Ljava/lang/Object;

    move-object v10, v0

    check-cast v10, Landroid/graphics/Bitmap;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-wide/from16 v24, v2

    const-wide/16 v15, 0x1

    move-object/from16 v2, p1

    :goto_0
    move-wide/from16 v38, v8

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v2, p1

    goto :goto_1

    :catch_0
    move-object v10, v7

    :catch_1
    const-wide/16 v15, 0x1

    goto/16 :goto_6

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 248
    :try_start_2
    iget-object v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$layer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    move-object v8, v1

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput v6, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->label:I

    invoke-virtual {v2, v8}, Landroidx/compose/ui/graphics/layer/GraphicsLayer;->toImageBitmap(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v0, :cond_3

    :goto_1
    check-cast v2, Landroidx/compose/ui/graphics/ImageBitmap;

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidImageBitmap_androidKt;->asAndroidBitmap(Landroidx/compose/ui/graphics/ImageBitmap;)Landroid/graphics/Bitmap;

    move-result-object v10
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 250
    :try_start_3
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    .line 251
    iget-wide v11, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$started:J

    sub-long v11, v8, v11

    .line 252
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v13, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;

    invoke-direct {v13, v10, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1$readback$1;-><init>(Landroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)V

    check-cast v13, Lkotlin/jvm/functions/Function2;

    move-object v14, v1

    check-cast v14, Lkotlin/coroutines/Continuation;

    iput-object v10, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->L$0:Ljava/lang/Object;
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const-wide/16 v15, 0x1

    :try_start_4
    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->L$1:Ljava/lang/Object;

    iput-wide v8, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->J$0:J

    iput-wide v11, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->J$1:J

    iput v3, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->label:I

    invoke-static {v2, v13, v14}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_4

    :cond_3
    return-object v0

    :cond_4
    move-wide/from16 v24, v11

    goto :goto_0

    .line 245
    :goto_2
    check-cast v2, Lcom/lingion/sleepy/ui/component/liquidglass/LumaReadback;

    .line 274
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getCoordinates$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)Landroidx/compose/ui/layout/LayoutCoordinates;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-interface {v0}, Landroidx/compose/ui/layout/LayoutCoordinates;->isAttached()Z

    move-result v3

    if-eqz v3, :cond_5

    move-object/from16 v18, v0

    goto :goto_3

    :cond_5
    move-object/from16 v18, v7

    :goto_3
    if-eqz v18, :cond_6

    .line 275
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    .line 276
    invoke-interface/range {v18 .. v18}, Landroidx/compose/ui/layout/LayoutCoordinates;->getSize-YbymL2g()J

    move-result-wide v3

    invoke-static {v3, v4}, Landroidx/compose/ui/unit/IntSizeKt;->toSize-ozmzZPI(J)J

    move-result-wide v19

    move-object v3, v0

    check-cast v3, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v3}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireDensity(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/unit/Density;

    move-result-object v21

    move-object v3, v0

    check-cast v3, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v3}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireLayoutDirection(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v22

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v22}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$geometryOf-x_KDEd0(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Landroidx/compose/ui/layout/LayoutCoordinates;JLandroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    move-result-object v0

    goto :goto_4

    :cond_6
    move-object v0, v7

    .line 278
    :goto_4
    iget-object v3, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->isAttached()Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getGeneration$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J

    move-result-wide v3

    iget-wide v8, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$requestedGeneration:J

    cmp-long v3, v3, v8

    if-nez v3, :cond_7

    iget-object v3, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getBackdrop$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)Lcom/kyant/backdrop/Backdrop;

    move-result-object v3

    iget-object v4, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$source:Lcom/kyant/backdrop/Backdrop;

    if-ne v3, v4, :cond_7

    .line 279
    iget-object v3, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$currentGeometry:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 280
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getAcceptedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J

    move-result-wide v3

    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    add-long/2addr v3, v15

    invoke-static {v0, v3, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$setAcceptedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;J)V

    .line 281
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v43

    .line 282
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getOnSample$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)Lkotlin/jvm/functions/Function1;

    move-result-object v0

    new-instance v17, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSample;

    .line 283
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LumaReadback;->getMean()F

    move-result v18

    .line 284
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LumaReadback;->getPixels()[I

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/ArraysKt;->toList([I)Ljava/util/List;

    move-result-object v19

    .line 285
    iget-wide v3, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$request:J

    .line 286
    iget-wide v8, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$requestedGeneration:J

    .line 288
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LumaReadback;->getNanos()J

    move-result-wide v26

    .line 289
    iget-wide v11, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$started:J

    sub-long v28, v43, v11

    .line 290
    iget-object v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getSourceDirtyWhileBusy$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J

    move-result-wide v30

    .line 291
    iget-object v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getAcceptedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J

    move-result-wide v32

    .line 292
    iget-object v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getDiscardedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J

    move-result-wide v34

    .line 293
    iget-object v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getFailedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J

    move-result-wide v36

    .line 295
    iget-object v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$recordedRevision:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v2, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v40, v2

    check-cast v40, Ljava/lang/Integer;

    .line 296
    iget-wide v11, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->$started:J

    move-wide/from16 v20, v3

    move-wide/from16 v22, v8

    move-wide/from16 v41, v11

    .line 282
    invoke-direct/range {v17 .. v44}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSample;-><init>(FLjava/util/List;JJJJJJJJJJLjava/lang/Integer;JJ)V

    move-object/from16 v2, v17

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 300
    :cond_7
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getDiscardedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J

    move-result-wide v2

    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    add-long/2addr v2, v15

    invoke-static {v0, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$setDiscardedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;J)V

    .line 301
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$setDirty$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Z)V
    :try_end_4
    .catch Ljava/util/concurrent/CancellationException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_5
    if-eqz v10, :cond_8

    .line 308
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 309
    :cond_8
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$setInFlight$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Z)V

    .line 310
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$setRequestJob$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Lkotlinx/coroutines/Job;)V

    .line 311
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->isAttached()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getDirty$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_7

    :catch_2
    move-exception v0

    goto :goto_8

    :catchall_0
    move-exception v0

    move-object v10, v7

    goto :goto_9

    :catch_3
    const-wide/16 v15, 0x1

    move-object v10, v7

    .line 306
    :catch_4
    :goto_6
    :try_start_5
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getFailedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J

    move-result-wide v2

    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    add-long/2addr v2, v15

    invoke-static {v0, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$setFailedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;J)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v10, :cond_9

    .line 308
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 309
    :cond_9
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$setInFlight$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Z)V

    .line 310
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$setRequestJob$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Lkotlinx/coroutines/Job;)V

    .line 311
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->isAttached()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getDirty$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)Z

    move-result v0

    if-eqz v0, :cond_a

    :goto_7
    iget-object v0, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    check-cast v0, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {v0}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    .line 313
    :cond_a
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :catch_5
    move-exception v0

    move-object v10, v7

    .line 304
    :goto_8
    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    :goto_9
    if-eqz v10, :cond_b

    .line 308
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 309
    :cond_b
    iget-object v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v2, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$setInFlight$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Z)V

    .line 310
    iget-object v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v2, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$setRequestJob$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Lkotlinx/coroutines/Job;)V

    .line 311
    iget-object v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->isAttached()Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    invoke-static {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->access$getDirty$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v1, v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;->this$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;

    check-cast v1, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {v1}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    :cond_c
    throw v0
.end method
