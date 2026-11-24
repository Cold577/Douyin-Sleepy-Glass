.class final Landroidx/compose/material3/NonInteractiveScrollbarNode;
.super Landroidx/compose/ui/node/DelegatingNode;
.source "Scrollbar.kt"

# interfaces
.implements Landroidx/compose/ui/node/DrawModifierNode;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nScrollbar.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Scrollbar.kt\nandroidx/compose/material3/NonInteractiveScrollbarNode\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 CornerRadius.kt\nandroidx/compose/ui/geometry/CornerRadiusKt\n+ 6 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 7 Size.kt\nandroidx/compose/ui/geometry/SizeKt\n*L\n1#1,585:1\n61#2:586\n57#2:589\n57#2:596\n61#2:615\n57#2:618\n70#3:587\n60#3:590\n53#3,3:593\n60#3:597\n53#3,3:600\n53#3,3:604\n53#3,3:608\n53#3,3:612\n70#3:616\n60#3:619\n53#3,3:622\n53#3,3:626\n53#3,3:630\n53#3,3:634\n23#4:588\n23#4:591\n23#4:598\n23#4:617\n23#4:620\n33#5:592\n30#6:599\n30#6:607\n30#6:621\n30#6:629\n33#7:603\n33#7:611\n33#7:625\n33#7:633\n*S KotlinDebug\n*F\n+ 1 Scrollbar.kt\nandroidx/compose/material3/NonInteractiveScrollbarNode\n*L\n499#1:586\n501#1:589\n535#1:596\n558#1:615\n563#1:618\n499#1:587\n501#1:590\n527#1:593,3\n535#1:597\n544#1:600,3\n545#1:604,3\n552#1:608,3\n553#1:612,3\n558#1:616\n563#1:619\n569#1:622,3\n570#1:626,3\n577#1:630,3\n578#1:634,3\n499#1:588\n501#1:591\n535#1:598\n558#1:617\n563#1:620\n527#1:592\n544#1:599\n552#1:607\n569#1:621\n577#1:629\n545#1:603\n553#1:611\n570#1:625\n578#1:633\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000p\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0002\u0018\u00002\u00020\u00012\u00020\u0002Bm\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\u0008\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\u0006\u0010\u000c\u001a\u00020\u000b\u0012\u0006\u0010\r\u001a\u00020\u000e\u0012\u0006\u0010\u000f\u001a\u00020\u0010\u0012\u000c\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0012\u0012\u0006\u0010\u0013\u001a\u00020\u0014\u0012\u0006\u0010\u0015\u001a\u00020\u000b\u0012\u0006\u0010\u0016\u001a\u00020\u000b\u00a2\u0006\u0004\u0008\u0017\u0010\u0018J\u0008\u0010\'\u001a\u00020&H\u0016J\u0008\u0010(\u001a\u00020&H\u0016J\u000c\u0010)\u001a\u00020&*\u00020*H\u0016R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0019R\u0010\u0010\u000c\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0019R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0019R\u0010\u0010\u0016\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0019R\u001a\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u001c0\u001bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001e\u001a\u00020\u001fX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010 R\u000e\u0010!\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010$\u001a\n\u0012\u0004\u0012\u00020&\u0018\u00010%X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006+"
    }
    d2 = {
        "Landroidx/compose/material3/NonInteractiveScrollbarNode;",
        "Landroidx/compose/ui/node/DelegatingNode;",
        "Landroidx/compose/ui/node/DrawModifierNode;",
        "state",
        "Landroidx/compose/foundation/ScrollIndicatorState;",
        "orientation",
        "Landroidx/compose/foundation/gestures/Orientation;",
        "thumbColor",
        "Landroidx/compose/ui/graphics/ColorProducer;",
        "trackColor",
        "thickness",
        "Landroidx/compose/ui/unit/Dp;",
        "thumbMinLength",
        "thumbMaxLengthFraction",
        "",
        "isFadeEnabled",
        "",
        "fadeAnimationSpec",
        "Landroidx/compose/animation/core/FiniteAnimationSpec;",
        "fadeDelayMillis",
        "",
        "mainAxisTrackInset",
        "crossAxisTrackInset",
        "<init>",
        "(Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/graphics/ColorProducer;Landroidx/compose/ui/graphics/ColorProducer;FFFZLandroidx/compose/animation/core/FiniteAnimationSpec;IFFLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "F",
        "alpha",
        "Landroidx/compose/animation/core/Animatable;",
        "Landroidx/compose/animation/core/AnimationVector1D;",
        "cachedThicknessPx",
        "cachedCornerRadius",
        "Landroidx/compose/ui/geometry/CornerRadius;",
        "J",
        "lastOffset",
        "fadeJob",
        "Lkotlinx/coroutines/Job;",
        "scrollEvents",
        "Lkotlinx/coroutines/channels/Channel;",
        "",
        "onAttach",
        "onDetach",
        "draw",
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
        "androidx.compose.material3:material3"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final alpha:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field private cachedCornerRadius:J

.field private cachedThicknessPx:F

.field private final crossAxisTrackInset:F

.field private final fadeAnimationSpec:Landroidx/compose/animation/core/FiniteAnimationSpec;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/FiniteAnimationSpec<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final fadeDelayMillis:I

.field private fadeJob:Lkotlinx/coroutines/Job;

.field private final isFadeEnabled:Z

.field private lastOffset:I

.field private final mainAxisTrackInset:F

.field private final orientation:Landroidx/compose/foundation/gestures/Orientation;

.field private scrollEvents:Lkotlinx/coroutines/channels/Channel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/channels/Channel<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final state:Landroidx/compose/foundation/ScrollIndicatorState;

.field private final thickness:F

.field private final thumbColor:Landroidx/compose/ui/graphics/ColorProducer;

.field private final thumbMaxLengthFraction:F

.field private final thumbMinLength:F

.field private final trackColor:Landroidx/compose/ui/graphics/ColorProducer;


# direct methods
.method private constructor <init>(Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/graphics/ColorProducer;Landroidx/compose/ui/graphics/ColorProducer;FFFZLandroidx/compose/animation/core/FiniteAnimationSpec;IFF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/ScrollIndicatorState;",
            "Landroidx/compose/foundation/gestures/Orientation;",
            "Landroidx/compose/ui/graphics/ColorProducer;",
            "Landroidx/compose/ui/graphics/ColorProducer;",
            "FFFZ",
            "Landroidx/compose/animation/core/FiniteAnimationSpec<",
            "Ljava/lang/Float;",
            ">;IFF)V"
        }
    .end annotation

    .line 391
    invoke-direct {p0}, Landroidx/compose/ui/node/DelegatingNode;-><init>()V

    .line 392
    iput-object p1, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->state:Landroidx/compose/foundation/ScrollIndicatorState;

    .line 393
    iput-object p2, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->orientation:Landroidx/compose/foundation/gestures/Orientation;

    .line 394
    iput-object p3, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->thumbColor:Landroidx/compose/ui/graphics/ColorProducer;

    .line 395
    iput-object p4, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->trackColor:Landroidx/compose/ui/graphics/ColorProducer;

    .line 396
    iput p5, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->thickness:F

    .line 397
    iput p6, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->thumbMinLength:F

    .line 398
    iput p7, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->thumbMaxLengthFraction:F

    .line 399
    iput-boolean p8, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->isFadeEnabled:Z

    .line 400
    iput-object p9, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->fadeAnimationSpec:Landroidx/compose/animation/core/FiniteAnimationSpec;

    .line 401
    iput p10, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->fadeDelayMillis:I

    .line 402
    iput p11, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->mainAxisTrackInset:F

    .line 403
    iput p12, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->crossAxisTrackInset:F

    const/4 p1, 0x0

    if-eqz p8, :cond_0

    move p2, p1

    goto :goto_0

    :cond_0
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_0
    const/4 p3, 0x2

    const/4 p4, 0x0

    .line 405
    invoke-static {p2, p1, p3, p4}, Landroidx/compose/animation/core/AnimatableKt;->Animatable$default(FFILjava/lang/Object;)Landroidx/compose/animation/core/Animatable;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->alpha:Landroidx/compose/animation/core/Animatable;

    const/high16 p1, -0x40800000    # -1.0f

    .line 406
    iput p1, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->cachedThicknessPx:F

    .line 407
    sget-object p1, Landroidx/compose/ui/geometry/CornerRadius;->Companion:Landroidx/compose/ui/geometry/CornerRadius$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/geometry/CornerRadius$Companion;->getZero-kKHJgLs()J

    move-result-wide p1

    iput-wide p1, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->cachedCornerRadius:J

    const/4 p1, -0x1

    .line 408
    iput p1, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->lastOffset:I

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/graphics/ColorProducer;Landroidx/compose/ui/graphics/ColorProducer;FFFZLandroidx/compose/animation/core/FiniteAnimationSpec;IFFLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p12}, Landroidx/compose/material3/NonInteractiveScrollbarNode;-><init>(Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/graphics/ColorProducer;Landroidx/compose/ui/graphics/ColorProducer;FFFZLandroidx/compose/animation/core/FiniteAnimationSpec;IFF)V

    return-void
.end method

.method public static final synthetic access$getAlpha$p(Landroidx/compose/material3/NonInteractiveScrollbarNode;)Landroidx/compose/animation/core/Animatable;
    .locals 0

    .line 391
    iget-object p0, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->alpha:Landroidx/compose/animation/core/Animatable;

    return-object p0
.end method

.method public static final synthetic access$getFadeAnimationSpec$p(Landroidx/compose/material3/NonInteractiveScrollbarNode;)Landroidx/compose/animation/core/FiniteAnimationSpec;
    .locals 0

    .line 391
    iget-object p0, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->fadeAnimationSpec:Landroidx/compose/animation/core/FiniteAnimationSpec;

    return-object p0
.end method

.method public static final synthetic access$getFadeDelayMillis$p(Landroidx/compose/material3/NonInteractiveScrollbarNode;)I
    .locals 0

    .line 391
    iget p0, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->fadeDelayMillis:I

    return p0
.end method


# virtual methods
.method public draw(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 38

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 427
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 429
    iget-object v2, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->state:Landroidx/compose/foundation/ScrollIndicatorState;

    invoke-interface {v2}, Landroidx/compose/foundation/ScrollIndicatorState;->getContentSize()I

    move-result v2

    int-to-float v2, v2

    .line 430
    iget-object v3, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->state:Landroidx/compose/foundation/ScrollIndicatorState;

    invoke-interface {v3}, Landroidx/compose/foundation/ScrollIndicatorState;->getViewportSize()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v4, v2, v3

    if-lez v4, :cond_14

    const/4 v4, 0x0

    cmpg-float v5, v3, v4

    if-nez v5, :cond_0

    return-void

    :cond_0
    cmpg-float v5, v2, v4

    if-nez v5, :cond_1

    return-void

    .line 438
    :cond_1
    iget-object v5, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->state:Landroidx/compose/foundation/ScrollIndicatorState;

    invoke-interface {v5}, Landroidx/compose/foundation/ScrollIndicatorState;->getScrollOffset()I

    move-result v5

    .line 439
    iget-boolean v6, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->isFadeEnabled:Z

    const/4 v7, 0x1

    if-eqz v6, :cond_5

    iget v6, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->lastOffset:I

    if-eq v5, v6, :cond_5

    .line 440
    iput v5, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->lastOffset:I

    .line 442
    new-instance v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iget-object v8, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->scrollEvents:Lkotlinx/coroutines/channels/Channel;

    iput-object v8, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 443
    iget-object v8, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    const/4 v9, 0x0

    if-nez v8, :cond_2

    const/4 v8, 0x6

    .line 444
    invoke-static {v7, v9, v9, v8, v9}, Lkotlinx/coroutines/channels/ChannelKt;->Channel$default(ILkotlinx/coroutines/channels/BufferOverflow;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlinx/coroutines/channels/Channel;

    move-result-object v8

    iput-object v8, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 445
    iget-object v8, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/channels/Channel;

    iput-object v8, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->scrollEvents:Lkotlinx/coroutines/channels/Channel;

    .line 447
    :cond_2
    iget-object v8, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/channels/Channel;

    sget-object v10, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {v8, v10}, Lkotlinx/coroutines/channels/Channel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    iget-object v8, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->alpha:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v8}, Landroidx/compose/animation/core/Animatable;->getTargetValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    cmpg-float v8, v8, v4

    if-eqz v8, :cond_3

    iget-object v8, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->fadeJob:Lkotlinx/coroutines/Job;

    if-eqz v8, :cond_3

    if-eqz v8, :cond_5

    invoke-interface {v8}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v8

    if-nez v8, :cond_5

    .line 451
    :cond_3
    iget-object v8, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->fadeJob:Lkotlinx/coroutines/Job;

    if-eqz v8, :cond_4

    invoke-static {v8, v9, v7, v9}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 452
    :cond_4
    invoke-virtual {v0}, Landroidx/compose/material3/NonInteractiveScrollbarNode;->getCoroutineScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    new-instance v8, Landroidx/compose/material3/NonInteractiveScrollbarNode$draw$1;

    invoke-direct {v8, v0, v6, v9}, Landroidx/compose/material3/NonInteractiveScrollbarNode$draw$1;-><init>(Landroidx/compose/material3/NonInteractiveScrollbarNode;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    move-object v13, v8

    check-cast v13, Lkotlin/jvm/functions/Function2;

    const/4 v14, 0x3

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v6

    iput-object v6, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->fadeJob:Lkotlinx/coroutines/Job;

    .line 474
    :cond_5
    iget-boolean v6, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->isFadeEnabled:Z

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v6, :cond_6

    iget-object v6, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->alpha:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v6}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    goto :goto_0

    :cond_6
    move v6, v8

    .line 475
    :goto_0
    iget-object v9, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->thumbColor:Landroidx/compose/ui/graphics/ColorProducer;

    invoke-interface {v9}, Landroidx/compose/ui/graphics/ColorProducer;->invoke-0d7_KjU()J

    move-result-wide v10

    .line 476
    iget-object v9, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->trackColor:Landroidx/compose/ui/graphics/ColorProducer;

    invoke-interface {v9}, Landroidx/compose/ui/graphics/ColorProducer;->invoke-0d7_KjU()J

    move-result-wide v18

    cmpg-float v8, v6, v8

    if-eqz v8, :cond_7

    .line 479
    invoke-static {v10, v11}, Landroidx/compose/ui/graphics/Color;->getAlpha-impl(J)F

    move-result v9

    mul-float v12, v9, v6

    const/16 v16, 0xe

    const/16 v17, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v10 .. v17}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v10

    :cond_7
    move-wide/from16 v21, v10

    if-eqz v8, :cond_8

    .line 482
    invoke-static/range {v18 .. v19}, Landroidx/compose/ui/graphics/Color;->getAlpha-impl(J)F

    move-result v8

    mul-float v14, v8, v6

    move-wide/from16 v12, v18

    const/16 v18, 0xe

    const/16 v19, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v12 .. v19}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v18

    :cond_8
    move-wide/from16 v24, v18

    .line 484
    invoke-static/range {v24 .. v25}, Landroidx/compose/ui/graphics/Color;->getAlpha-impl(J)F

    move-result v6

    cmpl-float v6, v6, v4

    const/4 v8, 0x0

    if-lez v6, :cond_9

    move v6, v7

    goto :goto_1

    :cond_9
    move v6, v8

    .line 485
    :goto_1
    invoke-static/range {v21 .. v22}, Landroidx/compose/ui/graphics/Color;->getAlpha-impl(J)F

    move-result v9

    cmpl-float v9, v9, v4

    if-gtz v9, :cond_a

    move v7, v8

    :cond_a
    if-nez v6, :cond_b

    if-eqz v7, :cond_14

    :cond_b
    int-to-float v5, v5

    .line 494
    iget v8, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->mainAxisTrackInset:F

    invoke-interface {v1, v8}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->toPx-0680j_4(F)F

    move-result v8

    .line 495
    iget v9, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->crossAxisTrackInset:F

    invoke-interface {v1, v9}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->toPx-0680j_4(F)F

    move-result v9

    .line 498
    iget-object v10, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->orientation:Landroidx/compose/foundation/gestures/Orientation;

    sget-object v11, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    const/high16 v12, 0x40000000    # 2.0f

    const-wide v13, 0xffffffffL

    const/16 v15, 0x20

    if-ne v10, v11, :cond_c

    .line 499
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v10

    and-long/2addr v10, v13

    long-to-int v10, v10

    .line 588
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    goto :goto_2

    .line 501
    :cond_c
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v10

    shr-long/2addr v10, v15

    long-to-int v10, v10

    .line 591
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    :goto_2
    mul-float v11, v12, v8

    sub-float/2addr v10, v11

    .line 504
    iget v11, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->thumbMinLength:F

    invoke-interface {v1, v11}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->toPx-0680j_4(F)F

    move-result v11

    cmpg-float v16, v10, v4

    if-lez v16, :cond_14

    cmpg-float v16, v10, v11

    if-ltz v16, :cond_14

    move/from16 v16, v4

    .line 510
    iget v4, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->thumbMaxLengthFraction:F

    mul-float/2addr v4, v10

    move/from16 v17, v12

    .line 512
    iget v12, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->thickness:F

    invoke-interface {v1, v12}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->toPx-0680j_4(F)F

    move-result v12

    div-float v18, v3, v2

    move-wide/from16 v19, v13

    mul-float v13, v10, v18

    .line 515
    invoke-static {v13, v11, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    sub-float/2addr v2, v3

    cmpl-float v3, v2, v16

    if-lez v3, :cond_d

    div-float/2addr v5, v2

    sub-float v2, v10, v4

    mul-float/2addr v2, v5

    move/from16 v16, v2

    .line 525
    :cond_d
    iget v2, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->cachedThicknessPx:F

    cmpg-float v2, v12, v2

    if-eqz v2, :cond_e

    .line 526
    iput v12, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->cachedThicknessPx:F

    div-float v2, v12, v17

    .line 593
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v13, v3

    .line 594
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    shl-long/2addr v13, v15

    and-long v2, v2, v19

    or-long/2addr v13, v2

    .line 592
    invoke-static {v13, v14}, Landroidx/compose/ui/geometry/CornerRadius;->constructor-impl(J)J

    move-result-wide v2

    .line 527
    iput-wide v2, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->cachedCornerRadius:J

    .line 529
    :cond_e
    iget-wide v2, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->cachedCornerRadius:J

    .line 532
    iget-object v0, v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->orientation:Landroidx/compose/foundation/gestures/Orientation;

    sget-object v5, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    if-ne v0, v5, :cond_11

    .line 534
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v0

    sget-object v5, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-ne v0, v5, :cond_f

    .line 535
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v13

    shr-long/2addr v13, v15

    long-to-int v0, v13

    .line 598
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    sub-float/2addr v0, v9

    sub-float v9, v0, v12

    :cond_f
    add-float v16, v8, v16

    if-eqz v6, :cond_10

    .line 542
    move-object/from16 v23, v1

    check-cast v23, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    .line 600
    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v5, v0

    .line 601
    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v13, v0

    shl-long/2addr v5, v15

    and-long v13, v13, v19

    or-long/2addr v5, v13

    .line 599
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v26

    .line 604
    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v5, v0

    .line 605
    invoke-static {v10}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v10, v0

    shl-long/2addr v5, v15

    and-long v10, v10, v19

    or-long/2addr v5, v10

    .line 603
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v28

    const/16 v36, 0xf8

    const/16 v37, 0x0

    const-wide/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    .line 542
    invoke-static/range {v23 .. v37}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-u-Aw5IA$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJJLandroidx/compose/ui/graphics/drawscope/DrawStyle;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    :cond_10
    if-eqz v7, :cond_14

    move-wide/from16 v13, v19

    .line 550
    move-object/from16 v20, v1

    check-cast v20, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    .line 608
    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    .line 609
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    shl-long/2addr v0, v15

    and-long/2addr v5, v13

    or-long/2addr v0, v5

    .line 607
    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v23

    .line 612
    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    .line 613
    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    shl-long/2addr v0, v15

    and-long/2addr v4, v13

    or-long/2addr v0, v4

    .line 611
    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v25

    const/16 v33, 0xf0

    const/16 v34, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-wide/from16 v27, v2

    .line 550
    invoke-static/range {v20 .. v34}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-u-Aw5IA$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJJLandroidx/compose/ui/graphics/drawscope/DrawStyle;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    return-void

    .line 558
    :cond_11
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v17

    and-long v13, v17, v19

    long-to-int v0, v13

    .line 617
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    sub-float/2addr v0, v9

    sub-float/2addr v0, v12

    .line 560
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v5

    sget-object v9, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-ne v5, v9, :cond_12

    add-float v16, v8, v16

    goto :goto_3

    .line 563
    :cond_12
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v13

    shr-long/2addr v13, v15

    long-to-int v5, v13

    .line 620
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    sub-float/2addr v5, v8

    sub-float/2addr v5, v4

    sub-float v16, v5, v16

    :goto_3
    if-eqz v6, :cond_13

    .line 567
    move-object/from16 v23, v1

    check-cast v23, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    .line 622
    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    .line 623
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    shl-long/2addr v5, v15

    and-long v8, v8, v19

    or-long/2addr v5, v8

    .line 621
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v26

    .line 626
    invoke-static {v10}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    .line 627
    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    shl-long/2addr v5, v15

    and-long v8, v8, v19

    or-long/2addr v5, v8

    .line 625
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v28

    const/16 v36, 0xf8

    const/16 v37, 0x0

    const-wide/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    .line 567
    invoke-static/range {v23 .. v37}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-u-Aw5IA$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJJLandroidx/compose/ui/graphics/drawscope/DrawStyle;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    :cond_13
    if-eqz v7, :cond_14

    .line 575
    check-cast v1, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    .line 630
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    .line 631
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v7, v0

    shl-long/2addr v5, v15

    and-long v7, v7, v19

    or-long/2addr v5, v7

    .line 629
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v23

    .line 634
    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v4, v0

    .line 635
    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v6, v0

    shl-long/2addr v4, v15

    and-long v6, v6, v19

    or-long/2addr v4, v6

    .line 633
    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v25

    const/16 v33, 0xf0

    const/16 v34, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object/from16 v20, v1

    move-wide/from16 v27, v2

    .line 575
    invoke-static/range {v20 .. v34}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-u-Aw5IA$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJJLandroidx/compose/ui/graphics/drawscope/DrawStyle;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    :cond_14
    return-void
.end method

.method public onAttach()V
    .locals 1

    .line 413
    invoke-super {p0}, Landroidx/compose/ui/node/DelegatingNode;->onAttach()V

    .line 415
    iget-object v0, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->state:Landroidx/compose/foundation/ScrollIndicatorState;

    invoke-interface {v0}, Landroidx/compose/foundation/ScrollIndicatorState;->getScrollOffset()I

    move-result v0

    iput v0, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->lastOffset:I

    return-void
.end method

.method public onDetach()V
    .locals 3

    .line 419
    iget-object v0, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->fadeJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 420
    :cond_0
    iput-object v2, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->fadeJob:Lkotlinx/coroutines/Job;

    .line 421
    iget-object v0, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->scrollEvents:Lkotlinx/coroutines/channels/Channel;

    if-eqz v0, :cond_1

    check-cast v0, Lkotlinx/coroutines/channels/SendChannel;

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/channels/SendChannel$DefaultImpls;->close$default(Lkotlinx/coroutines/channels/SendChannel;Ljava/lang/Throwable;ILjava/lang/Object;)Z

    .line 422
    :cond_1
    iput-object v2, p0, Landroidx/compose/material3/NonInteractiveScrollbarNode;->scrollEvents:Lkotlinx/coroutines/channels/Channel;

    .line 423
    invoke-super {p0}, Landroidx/compose/ui/node/DelegatingNode;->onDetach()V

    return-void
.end method
