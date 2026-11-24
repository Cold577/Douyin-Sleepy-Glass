.class final Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;
.super Ljava/lang/Object;
.source "Ripple.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/material3/ripple/RippleNode$onAttach$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRipple.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Ripple.kt\nandroidx/compose/material3/ripple/RippleNode$onAttach$1$1\n+ 2 ObjectList.kt\nandroidx/collection/MutableObjectList\n+ 3 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n*L\n1#1,495:1\n919#2,2:496\n103#3:498\n35#3,5:499\n104#3:504\n*S KotlinDebug\n*F\n+ 1 Ripple.kt\nandroidx/compose/material3/ripple/RippleNode$onAttach$1$1\n*L\n247#1:496,2\n264#1:498\n264#1:499,5\n264#1:504\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x530
.end annotation


# instance fields
.field final synthetic $$this$launch:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $currentInteraction:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Landroidx/compose/foundation/interaction/Interaction;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $interactions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/foundation/interaction/Interaction;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $isFocused:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic this$0:Landroidx/compose/material3/ripple/RippleNode;


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/material3/ripple/RippleNode;Ljava/util/List;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Landroidx/compose/material3/ripple/RippleNode;",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/interaction/Interaction;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Landroidx/compose/foundation/interaction/Interaction;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$isFocused:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->this$0:Landroidx/compose/material3/ripple/RippleNode;

    iput-object p3, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$interactions:Ljava/util/List;

    iput-object p4, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$currentInteraction:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p5, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Landroidx/compose/foundation/interaction/Interaction;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/interaction/Interaction;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 241
    iget-object p2, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$isFocused:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean p2, p2, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 242
    instance-of v0, p1, Landroidx/compose/foundation/interaction/PressInteraction;

    if-eqz v0, :cond_1

    .line 243
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->this$0:Landroidx/compose/material3/ripple/RippleNode;

    invoke-static {v0}, Landroidx/compose/material3/ripple/RippleNode;->access$getHasValidSize$p(Landroidx/compose/material3/ripple/RippleNode;)Z

    move-result v0

    .line 247
    iget-object v1, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->this$0:Landroidx/compose/material3/ripple/RippleNode;

    if-eqz v0, :cond_0

    .line 244
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/interaction/PressInteraction;

    invoke-static {v1, v0}, Landroidx/compose/material3/ripple/RippleNode;->access$handlePressInteraction(Landroidx/compose/material3/ripple/RippleNode;Landroidx/compose/foundation/interaction/PressInteraction;)V

    goto :goto_0

    .line 247
    :cond_0
    invoke-static {v1}, Landroidx/compose/material3/ripple/RippleNode;->access$getPendingInteractions$p(Landroidx/compose/material3/ripple/RippleNode;)Landroidx/collection/MutableObjectList;

    move-result-object v0

    .line 496
    invoke-virtual {v0, p1}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    .line 252
    :cond_1
    :goto_0
    instance-of v0, p1, Landroidx/compose/foundation/interaction/HoverInteraction$Enter;

    if-eqz v0, :cond_2

    .line 253
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$interactions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto/16 :goto_2

    .line 255
    :cond_2
    instance-of v0, p1, Landroidx/compose/foundation/interaction/HoverInteraction$Exit;

    if-eqz v0, :cond_3

    .line 256
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$interactions:Ljava/util/List;

    move-object v1, p1

    check-cast v1, Landroidx/compose/foundation/interaction/HoverInteraction$Exit;

    invoke-virtual {v1}, Landroidx/compose/foundation/interaction/HoverInteraction$Exit;->getEnter()Landroidx/compose/foundation/interaction/HoverInteraction$Enter;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto/16 :goto_2

    .line 258
    :cond_3
    instance-of v0, p1, Landroidx/compose/foundation/interaction/FocusInteraction$Focus;

    if-eqz v0, :cond_4

    .line 259
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$interactions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 260
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$isFocused:Lkotlin/jvm/internal/Ref$BooleanRef;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_2

    .line 262
    :cond_4
    instance-of v0, p1, Landroidx/compose/foundation/interaction/FocusInteraction$Unfocus;

    if-eqz v0, :cond_7

    .line 263
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$interactions:Ljava/util/List;

    move-object v1, p1

    check-cast v1, Landroidx/compose/foundation/interaction/FocusInteraction$Unfocus;

    invoke-virtual {v1}, Landroidx/compose/foundation/interaction/FocusInteraction$Unfocus;->getFocus()Landroidx/compose/foundation/interaction/FocusInteraction$Focus;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 264
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$interactions:Ljava/util/List;

    .line 499
    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_5

    .line 500
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 498
    check-cast v4, Landroidx/compose/foundation/interaction/Interaction;

    .line 264
    instance-of v4, v4, Landroidx/compose/foundation/interaction/FocusInteraction$Focus;

    if-nez v4, :cond_6

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 265
    :cond_5
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$isFocused:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-boolean v2, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    :cond_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_2

    .line 268
    :cond_7
    instance-of v0, p1, Landroidx/compose/foundation/interaction/DragInteraction$Start;

    if-eqz v0, :cond_8

    .line 269
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$interactions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto :goto_2

    .line 271
    :cond_8
    instance-of v0, p1, Landroidx/compose/foundation/interaction/DragInteraction$Stop;

    if-eqz v0, :cond_9

    .line 272
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$interactions:Ljava/util/List;

    move-object v1, p1

    check-cast v1, Landroidx/compose/foundation/interaction/DragInteraction$Stop;

    invoke-virtual {v1}, Landroidx/compose/foundation/interaction/DragInteraction$Stop;->getStart()Landroidx/compose/foundation/interaction/DragInteraction$Start;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto :goto_2

    .line 274
    :cond_9
    instance-of v0, p1, Landroidx/compose/foundation/interaction/DragInteraction$Cancel;

    if-eqz v0, :cond_15

    .line 275
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$interactions:Ljava/util/List;

    move-object v1, p1

    check-cast v1, Landroidx/compose/foundation/interaction/DragInteraction$Cancel;

    invoke-virtual {v1}, Landroidx/compose/foundation/interaction/DragInteraction$Cancel;->getStart()Landroidx/compose/foundation/interaction/DragInteraction$Start;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    .line 281
    :goto_2
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$interactions:Ljava/util/List;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/compose/foundation/interaction/Interaction;

    .line 283
    iget-object v1, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->this$0:Landroidx/compose/material3/ripple/RippleNode;

    invoke-virtual {v1}, Landroidx/compose/material3/ripple/RippleNode;->resolveRippleNodeConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    move-result-object v6

    .line 284
    iget-object v1, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$currentInteraction:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    .line 288
    instance-of v3, v0, Landroidx/compose/foundation/interaction/HoverInteraction$Enter;

    if-eqz v3, :cond_b

    .line 289
    invoke-virtual {v6}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getHoverConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$HoverConfiguration;

    move-result-object v3

    .line 290
    instance-of v4, v3, Landroidx/compose/material3/ripple/RippleNodeConfiguration$HoverConfiguration$Opacity;

    if-eqz v4, :cond_a

    .line 291
    invoke-virtual {v6}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getHoverConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$HoverConfiguration;

    move-result-object v3

    check-cast v3, Landroidx/compose/material3/ripple/RippleNodeConfiguration$HoverConfiguration$Opacity;

    invoke-virtual {v3}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$HoverConfiguration$Opacity;->getAlpha()F

    move-result v3

    goto :goto_4

    .line 292
    :cond_a
    instance-of v3, v3, Landroidx/compose/material3/ripple/RippleNodeConfiguration$HoverConfiguration$None;

    goto :goto_3

    .line 296
    :cond_b
    instance-of v3, v0, Landroidx/compose/foundation/interaction/FocusInteraction$Focus;

    if-eqz v3, :cond_d

    .line 297
    invoke-virtual {v6}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getFocusConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration;

    move-result-object v3

    .line 298
    instance-of v4, v3, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$Opacity;

    if-eqz v4, :cond_c

    .line 299
    invoke-virtual {v6}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getFocusConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration;

    move-result-object v3

    check-cast v3, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$Opacity;

    invoke-virtual {v3}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$Opacity;->getAlpha()F

    move-result v3

    goto :goto_4

    .line 300
    :cond_c
    instance-of v4, v3, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;

    if-nez v4, :cond_f

    .line 301
    instance-of v3, v3, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$None;

    goto :goto_3

    .line 305
    :cond_d
    instance-of v3, v0, Landroidx/compose/foundation/interaction/DragInteraction$Start;

    if-eqz v3, :cond_f

    .line 306
    invoke-virtual {v6}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getDragConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$DragConfiguration;

    move-result-object v3

    .line 307
    instance-of v4, v3, Landroidx/compose/material3/ripple/RippleNodeConfiguration$DragConfiguration$Opacity;

    if-eqz v4, :cond_e

    .line 308
    invoke-virtual {v6}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getDragConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$DragConfiguration;

    move-result-object v3

    check-cast v3, Landroidx/compose/material3/ripple/RippleNodeConfiguration$DragConfiguration$Opacity;

    invoke-virtual {v3}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$DragConfiguration$Opacity;->getAlpha()F

    move-result v3

    goto :goto_4

    .line 309
    :cond_e
    instance-of v3, v3, Landroidx/compose/material3/ripple/RippleNodeConfiguration$DragConfiguration$None;

    :cond_f
    :goto_3
    move v3, v2

    .line 316
    :goto_4
    invoke-static {v0}, Landroidx/compose/material3/ripple/RippleKt;->access$incomingStateLayerAnimationSpecFor(Landroidx/compose/foundation/interaction/Interaction;)Landroidx/compose/animation/core/AnimationSpec;

    move-result-object v4

    .line 318
    iget-object v7, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1$2;

    iget-object v8, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->this$0:Landroidx/compose/material3/ripple/RippleNode;

    invoke-direct {v5, v8, v3, v4, v1}, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1$2;-><init>(Landroidx/compose/material3/ripple/RippleNode;FLandroidx/compose/animation/core/AnimationSpec;Lkotlin/coroutines/Continuation;)V

    move-object v10, v5

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_5

    .line 321
    :cond_10
    iget-object v3, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$currentInteraction:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v3, Landroidx/compose/foundation/interaction/Interaction;

    invoke-static {v3}, Landroidx/compose/material3/ripple/RippleKt;->access$outgoingStateLayerAnimationSpecFor(Landroidx/compose/foundation/interaction/Interaction;)Landroidx/compose/animation/core/AnimationSpec;

    move-result-object v3

    .line 323
    iget-object v7, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1$3;

    iget-object v5, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->this$0:Landroidx/compose/material3/ripple/RippleNode;

    invoke-direct {v4, v5, v3, v1}, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1$3;-><init>(Landroidx/compose/material3/ripple/RippleNode;Landroidx/compose/animation/core/AnimationSpec;Lkotlin/coroutines/Continuation;)V

    move-object v10, v4

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 326
    :goto_5
    instance-of p1, p1, Landroidx/compose/foundation/interaction/FocusInteraction;

    if-eqz p1, :cond_13

    .line 327
    invoke-virtual {v6}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getFocusConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration;

    move-result-object p1

    .line 328
    instance-of p1, p1, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;

    if-eqz p1, :cond_12

    .line 330
    iget-object p1, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$isFocused:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean p1, p1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eq p2, p1, :cond_13

    .line 331
    iget-object p1, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$isFocused:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean p1, p1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz p1, :cond_11

    const/high16 v2, 0x3f800000    # 1.0f

    :cond_11
    move v4, v2

    .line 332
    iget-object p1, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1$4;

    iget-object v3, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->this$0:Landroidx/compose/material3/ripple/RippleNode;

    iget-object v5, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$isFocused:Lkotlin/jvm/internal/Ref$BooleanRef;

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1$4;-><init>(Landroidx/compose/material3/ripple/RippleNode;FLkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/material3/ripple/RippleNodeConfiguration;Lkotlin/coroutines/Continuation;)V

    move-object v10, v2

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, p1

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_6

    :cond_12
    move-object p1, v1

    .line 345
    iget-object v1, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    new-instance p2, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1$5;

    iget-object v2, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->this$0:Landroidx/compose/material3/ripple/RippleNode;

    invoke-direct {p2, v2, p1}, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1$5;-><init>(Landroidx/compose/material3/ripple/RippleNode;Lkotlin/coroutines/Continuation;)V

    move-object v4, p2

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 350
    :cond_13
    :goto_6
    iget-object p0, p0, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->$currentInteraction:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object v0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 352
    :cond_14
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 277
    :cond_15
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 240
    check-cast p1, Landroidx/compose/foundation/interaction/Interaction;

    invoke-virtual {p0, p1, p2}, Landroidx/compose/material3/ripple/RippleNode$onAttach$1$1;->emit(Landroidx/compose/foundation/interaction/Interaction;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
