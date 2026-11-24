.class final Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "AnimatedShape.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/material3/internal/AnimatedShapeState;->animateToShape(Landroidx/compose/foundation/shape/CornerBasedShape;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x230
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "androidx.compose.material3.internal.AnimatedShapeState"
    f = "AnimatedShape.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3
    }
    l = {
        0x5e,
        0x5f,
        0x76,
        0x77
    }
    m = "animateToShape"
    n = {
        "newTarget",
        "p",
        "v",
        "newTarget",
        "p",
        "v",
        "newTarget",
        "capturedStart",
        "capturedTarget",
        "currentProgress",
        "newTarget",
        "capturedStart",
        "capturedTarget",
        "currentProgress"
    }
    s = {
        "L$0",
        "F$0",
        "F$1",
        "L$0",
        "F$0",
        "F$1",
        "L$0",
        "L$1",
        "L$2",
        "F$0",
        "L$0",
        "L$1",
        "L$2",
        "F$0"
    }
    v = 0x1
.end annotation


# instance fields
.field F$0:F

.field F$1:F

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Landroidx/compose/material3/internal/AnimatedShapeState;


# direct methods
.method constructor <init>(Landroidx/compose/material3/internal/AnimatedShapeState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/material3/internal/AnimatedShapeState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->this$0:Landroidx/compose/material3/internal/AnimatedShapeState;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->result:Ljava/lang/Object;

    iget p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->label:I

    iget-object p1, p0, Landroidx/compose/material3/internal/AnimatedShapeState$animateToShape$1;->this$0:Landroidx/compose/material3/internal/AnimatedShapeState;

    const/4 v0, 0x0

    check-cast p0, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, p0}, Landroidx/compose/material3/internal/AnimatedShapeState;->animateToShape(Landroidx/compose/foundation/shape/CornerBasedShape;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
