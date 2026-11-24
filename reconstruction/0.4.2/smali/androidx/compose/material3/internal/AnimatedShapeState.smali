.class public final Landroidx/compose/material3/internal/AnimatedShapeState;
.super Ljava/lang/Object;
.source "AnimatedShape.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u0001\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0006\u0010\u001a\u001a\u00020\u0003J\u0016\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u0003H\u0086@\u00a2\u0006\u0002\u0010\u001eR\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u001a\u0010\u000b\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001a\u0010\u0010\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\r\"\u0004\u0008\u0012\u0010\u000fR\u001d\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00150\u0014\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u000e\u0010\u0018\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Landroidx/compose/material3/internal/AnimatedShapeState;",
        "",
        "initialShape",
        "Landroidx/compose/foundation/shape/CornerBasedShape;",
        "spec",
        "Landroidx/compose/animation/core/FiniteAnimationSpec;",
        "",
        "<init>",
        "(Landroidx/compose/foundation/shape/CornerBasedShape;Landroidx/compose/animation/core/FiniteAnimationSpec;)V",
        "getSpec",
        "()Landroidx/compose/animation/core/FiniteAnimationSpec;",
        "startShape",
        "getStartShape",
        "()Landroidx/compose/foundation/shape/CornerBasedShape;",
        "setStartShape",
        "(Landroidx/compose/foundation/shape/CornerBasedShape;)V",
        "targetShape",
        "getTargetShape",
        "setTargetShape",
        "progress",
        "Landroidx/compose/animation/core/Animatable;",
        "Landroidx/compose/animation/core/AnimationVector1D;",
        "getProgress",
        "()Landroidx/compose/animation/core/Animatable;",
        "cachedProgress",
        "cachedMorphedShape",
        "getMorphedShape",
        "animateToShape",
        "",
        "newTarget",
        "(Landroidx/compose/foundation/shape/CornerBasedShape;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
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


# static fields
.field public static final $stable:I


# instance fields
.field private cachedMorphedShape:Landroidx/compose/foundation/shape/CornerBasedShape;

.field private cachedProgress:F

.field private final progress:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field private final spec:Landroidx/compose/animation/core/FiniteAnimationSpec;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/FiniteAnimationSpec<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private startShape:Landroidx/compose/foundation/shape/CornerBasedShape;

.field private targetShape:Landroidx/compose/foundation/shape/CornerBasedShape;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/compose/foundation/shape/CornerBasedShape;Landroidx/compose/animation/core/FiniteAnimationSpec;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/shape/CornerBasedShape;",
            "Landroidx/compose/animation/core/FiniteAnimationSpec<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->spec:Landroidx/compose/animation/core/FiniteAnimationSpec;

    .line 51
    iput-object p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->startShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 52
    iput-object p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->targetShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    const/4 p1, 0x2

    const/4 p2, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 53
    invoke-static {v0, v1, p1, p2}, Landroidx/compose/animation/core/AnimatableKt;->Animatable$default(FFILjava/lang/Object;)Landroidx/compose/animation/core/Animatable;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->progress:Landroidx/compose/animation/core/Animatable;

    const/high16 p1, -0x40800000    # -1.0f

    .line 55
    iput p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->cachedProgress:F

    return-void
.end method


# virtual methods
.method public final animateToShape(Landroidx/compose/foundation/shape/CornerBasedShape;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/shape/CornerBasedShape;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;

    iget v1, v0, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;

    invoke-direct {v0, p0, p2}, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;-><init>(Landroidx/compose/material3/internal/AnimatedShapeState;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p2, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 81
    iget v1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->label:I

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v1, :cond_5

    if-eq v1, v5, :cond_4

    if-eq v1, v4, :cond_3

    if-eq v1, v3, :cond_2

    if-ne v1, v2, :cond_1

    iget p0, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$0:F

    iget-object p0, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$2:Ljava/lang/Object;

    check-cast p0, Landroidx/compose/foundation/shape/CornerBasedShape;

    iget-object p0, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$1:Ljava/lang/Object;

    check-cast p0, Landroidx/compose/foundation/shape/CornerBasedShape;

    iget-object p0, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$0:Ljava/lang/Object;

    check-cast p0, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$0:F

    iget-object v1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$2:Ljava/lang/Object;

    check-cast v1, Landroidx/compose/foundation/shape/CornerBasedShape;

    iget-object v3, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$1:Ljava/lang/Object;

    check-cast v3, Landroidx/compose/foundation/shape/CornerBasedShape;

    iget-object v4, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$0:Ljava/lang/Object;

    check-cast v4, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move p2, p1

    move-object p1, v4

    goto/16 :goto_4

    :cond_3
    iget p0, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$1:F

    iget p0, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$0:F

    iget-object p0, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$0:Ljava/lang/Object;

    check-cast p0, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_4
    iget p1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$1:F

    iget v1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$0:F

    iget-object v2, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$0:Ljava/lang/Object;

    check-cast v2, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 82
    iget-object p2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->targetShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 84
    :cond_6
    iget-object p2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->startShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    const/4 v1, 0x0

    if-eqz p2, :cond_7

    .line 87
    iget-object p2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->targetShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    iput-object p2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->startShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 88
    iput-object p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->targetShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 89
    iput-object v1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->cachedMorphedShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 91
    iget-object p2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->progress:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {p2}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 92
    iget-object p2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->progress:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {p2}, Landroidx/compose/animation/core/Animatable;->getVelocity()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    .line 94
    iget-object v2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->progress:Landroidx/compose/animation/core/Animatable;

    sub-float v3, v7, v1

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$0:Ljava/lang/Object;

    iput v1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$0:F

    iput p2, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$1:F

    iput v5, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->label:I

    invoke-virtual {v2, v3, v6}, Landroidx/compose/animation/core/Animatable;->snapTo(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v0, :cond_a

    move-object v2, p1

    move p1, p2

    .line 95
    :goto_1
    iget-object p2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->progress:Landroidx/compose/animation/core/Animatable;

    move-object v3, v2

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v2

    iget-object p0, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->spec:Landroidx/compose/animation/core/FiniteAnimationSpec;

    check-cast p0, Landroidx/compose/animation/core/AnimationSpec;

    neg-float v5, p1

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v5

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$0:Ljava/lang/Object;

    iput v1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$0:F

    iput p1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$1:F

    iput v4, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->label:I

    move-object v4, v5

    const/4 v5, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v3, p0

    move-object v1, p2

    invoke-static/range {v1 .. v8}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eq p2, v0, :cond_a

    :goto_2
    check-cast p2, Landroidx/compose/animation/core/AnimationResult;

    goto/16 :goto_6

    .line 99
    :cond_7
    iget-object p2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->progress:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {p2}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    .line 100
    iget-object v4, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->startShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 101
    iget-object v5, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->targetShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    cmpg-float v8, p2, v7

    const/4 v9, 0x0

    if-nez v8, :cond_8

    move-object v8, v5

    goto :goto_3

    :cond_8
    cmpg-float v8, p2, v9

    if-nez v8, :cond_9

    move-object v8, v4

    goto :goto_3

    .line 111
    :cond_9
    sget-object v8, Landroidx/compose/ui/graphics/Interpolatable;->Companion:Landroidx/compose/ui/graphics/Interpolatable$Companion;

    invoke-virtual {v8, v4, v5, p2}, Landroidx/compose/ui/graphics/Interpolatable$Companion;->lerp(Ljava/lang/Object;Ljava/lang/Object;F)Ljava/lang/Object;

    move-result-object v8

    const-string v10, "null cannot be cast to non-null type androidx.compose.foundation.shape.CornerBasedShape"

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 106
    :goto_3
    iput-object v8, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->startShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 116
    iput-object p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->targetShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 117
    iput-object v1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->cachedMorphedShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 118
    iget-object v1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->progress:Landroidx/compose/animation/core/Animatable;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v8

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$0:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$2:Ljava/lang/Object;

    iput p2, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$0:F

    iput v3, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->label:I

    invoke-virtual {v1, v8, v6}, Landroidx/compose/animation/core/Animatable;->snapTo(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, v0, :cond_a

    move-object v3, v4

    move-object v1, v5

    .line 119
    :goto_4
    iget-object v4, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->progress:Landroidx/compose/animation/core/Animatable;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v5

    iget-object p0, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->spec:Landroidx/compose/animation/core/FiniteAnimationSpec;

    check-cast p0, Landroidx/compose/animation/core/AnimationSpec;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$0:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$1:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->L$2:Ljava/lang/Object;

    iput p2, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->F$0:F

    iput v2, v6, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->label:I

    move-object v1, v4

    const/4 v4, 0x0

    move-object v2, v5

    const/4 v5, 0x0

    const/16 v7, 0xc

    const/4 v8, 0x0

    move-object v3, p0

    invoke-static/range {v1 .. v8}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_b

    :cond_a
    return-object v0

    .line 121
    :cond_b
    :goto_5
    check-cast p2, Landroidx/compose/animation/core/AnimationResult;

    :goto_6
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final getMorphedShape()Landroidx/compose/foundation/shape/CornerBasedShape;
    .locals 4

    .line 67
    iget-object v0, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->progress:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v0}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 68
    iget-object v1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->cachedMorphedShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 70
    iget v2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->cachedProgress:F

    cmpg-float v2, v0, v2

    if-nez v2, :cond_0

    if-eqz v1, :cond_0

    return-object v1

    .line 75
    :cond_0
    sget-object v1, Landroidx/compose/ui/graphics/Interpolatable;->Companion:Landroidx/compose/ui/graphics/Interpolatable$Companion;

    iget-object v2, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->startShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    iget-object v3, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->targetShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-virtual {v1, v2, v3, v0}, Landroidx/compose/ui/graphics/Interpolatable$Companion;->lerp(Ljava/lang/Object;Ljava/lang/Object;F)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.compose.foundation.shape.CornerBasedShape"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/compose/foundation/shape/CornerBasedShape;

    .line 76
    iput v0, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->cachedProgress:F

    .line 77
    iput-object v1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->cachedMorphedShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    return-object v1
.end method

.method public final getProgress()Landroidx/compose/animation/core/Animatable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation

    .line 53
    iget-object p0, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->progress:Landroidx/compose/animation/core/Animatable;

    return-object p0
.end method

.method public final getSpec()Landroidx/compose/animation/core/FiniteAnimationSpec;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/animation/core/FiniteAnimationSpec<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 49
    iget-object p0, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->spec:Landroidx/compose/animation/core/FiniteAnimationSpec;

    return-object p0
.end method

.method public final getStartShape()Landroidx/compose/foundation/shape/CornerBasedShape;
    .locals 0

    .line 51
    iget-object p0, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->startShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    return-object p0
.end method

.method public final getTargetShape()Landroidx/compose/foundation/shape/CornerBasedShape;
    .locals 0

    .line 52
    iget-object p0, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->targetShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    return-object p0
.end method

.method public final setStartShape(Landroidx/compose/foundation/shape/CornerBasedShape;)V
    .locals 0

    .line 51
    iput-object p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->startShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    return-void
.end method

.method public final setTargetShape(Landroidx/compose/foundation/shape/CornerBasedShape;)V
    .locals 0

    .line 52
    iput-object p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState;->targetShape:Landroidx/compose/foundation/shape/CornerBasedShape;

    return-void
.end method
