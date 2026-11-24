.class public final Landroidx/compose/material3/ripple/CommonRippleNode;
.super Landroidx/compose/material3/ripple/RippleNode;
.source "CommonRipple.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCommonRipple.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CommonRipple.kt\nandroidx/compose/material3/ripple/CommonRippleNode\n+ 2 ScatterMap.kt\nandroidx/collection/ScatterMap\n+ 3 ScatterMap.kt\nandroidx/collection/ScatterMapKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,76:1\n357#2,4:77\n329#2,6:81\n339#2,3:88\n342#2,9:92\n361#2:101\n357#2,4:102\n329#2,6:106\n339#2,3:113\n342#2,2:117\n345#2,6:120\n361#2:126\n1399#3:87\n1270#3:91\n1399#3:112\n1270#3:116\n1#4:119\n*S KotlinDebug\n*F\n+ 1 CommonRipple.kt\nandroidx/compose/material3/ripple/CommonRippleNode\n*L\n35#1:77,4\n35#1:81,6\n35#1:88,3\n35#1:92,9\n35#1:101\n65#1:102,4\n65#1:106,6\n65#1:113,3\n65#1:117,2\n65#1:120,6\n65#1:126\n35#1:87\n35#1:91\n65#1:112\n65#1:116\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0001\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\'\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016\u00a2\u0006\u0004\u0008\u0014\u0010\u0015J\u0010\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000bH\u0016J\u000c\u0010\u0017\u001a\u00020\u000e*\u00020\u0018H\u0016J\u0008\u0010\u0019\u001a\u00020\u000eH\u0016R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c0\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Landroidx/compose/material3/ripple/CommonRippleNode;",
        "Landroidx/compose/material3/ripple/RippleNode;",
        "interactionSource",
        "Landroidx/compose/foundation/interaction/InteractionSource;",
        "rippleNodeConfiguration",
        "Lkotlin/Function0;",
        "Landroidx/compose/material3/ripple/RippleNodeConfiguration;",
        "<init>",
        "(Landroidx/compose/foundation/interaction/InteractionSource;Lkotlin/jvm/functions/Function0;)V",
        "ripples",
        "Landroidx/collection/MutableScatterMap;",
        "Landroidx/compose/foundation/interaction/PressInteraction$Press;",
        "Landroidx/compose/material3/ripple/RippleAnimation;",
        "addRipple",
        "",
        "interaction",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "targetRadius",
        "",
        "addRipple-12SF9DM",
        "(Landroidx/compose/foundation/interaction/PressInteraction$Press;JF)V",
        "removeRipple",
        "drawRipples",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "onDetach",
        "androidx.compose.material3:material3-ripple"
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
.field public static final $stable:I = 0x8


# instance fields
.field private final ripples:Landroidx/collection/MutableScatterMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableScatterMap<",
            "Landroidx/compose/foundation/interaction/PressInteraction$Press;",
            "Landroidx/compose/material3/ripple/RippleAnimation;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/compose/foundation/interaction/InteractionSource;Lkotlin/jvm/functions/Function0;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/interaction/InteractionSource;",
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/material3/ripple/RippleNodeConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Landroidx/compose/material3/ripple/RippleNode;-><init>(Landroidx/compose/foundation/interaction/InteractionSource;Lkotlin/jvm/functions/Function0;)V

    .line 31
    new-instance p1, Landroidx/collection/MutableScatterMap;

    const/4 p2, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p1, v1, p2, v0}, Landroidx/collection/MutableScatterMap;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object p1, p0, Landroidx/compose/material3/ripple/CommonRippleNode;->ripples:Landroidx/collection/MutableScatterMap;

    return-void
.end method

.method public static final synthetic access$getRipples$p(Landroidx/compose/material3/ripple/CommonRippleNode;)Landroidx/collection/MutableScatterMap;
    .locals 0

    .line 27
    iget-object p0, p0, Landroidx/compose/material3/ripple/CommonRippleNode;->ripples:Landroidx/collection/MutableScatterMap;

    return-object p0
.end method


# virtual methods
.method public addRipple-12SF9DM(Landroidx/compose/foundation/interaction/PressInteraction$Press;JF)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 35
    iget-object v2, v0, Landroidx/compose/material3/ripple/CommonRippleNode;->ripples:Landroidx/collection/MutableScatterMap;

    check-cast v2, Landroidx/collection/ScatterMap;

    .line 77
    iget-object v3, v2, Landroidx/collection/ScatterMap;->keys:[Ljava/lang/Object;

    .line 78
    iget-object v4, v2, Landroidx/collection/ScatterMap;->values:[Ljava/lang/Object;

    .line 81
    iget-object v2, v2, Landroidx/collection/ScatterMap;->metadata:[J

    .line 82
    array-length v5, v2

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_3

    const/4 v6, 0x0

    move v7, v6

    .line 85
    :goto_0
    aget-wide v8, v2, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_2

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    move v12, v6

    :goto_1
    if-ge v12, v10, :cond_1

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_0

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    .line 80
    aget-object v14, v3, v13

    aget-object v13, v4, v13

    check-cast v13, Landroidx/compose/material3/ripple/RippleAnimation;

    check-cast v14, Landroidx/compose/foundation/interaction/PressInteraction$Press;

    .line 35
    invoke-virtual {v13}, Landroidx/compose/material3/ripple/RippleAnimation;->finish()V

    :cond_0
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_1
    if-ne v10, v11, :cond_3

    :cond_2
    if-eq v7, v5, :cond_3

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 36
    :cond_3
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/CommonRippleNode;->resolveRippleNodeConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    move-result-object v2

    .line 37
    invoke-virtual {v2}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->isBounded()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_4

    invoke-virtual {v1}, Landroidx/compose/foundation/interaction/PressInteraction$Press;->getPressPosition-F1C5BW0()J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->box-impl(J)Landroidx/compose/ui/geometry/Offset;

    move-result-object v3

    goto :goto_2

    :cond_4
    move-object v3, v4

    .line 39
    :goto_2
    new-instance v5, Landroidx/compose/material3/ripple/RippleAnimation;

    invoke-virtual {v2}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->isBounded()Z

    move-result v2

    move/from16 v6, p4

    invoke-direct {v5, v3, v6, v2, v4}, Landroidx/compose/material3/ripple/RippleAnimation;-><init>(Landroidx/compose/ui/geometry/Offset;FZLkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 40
    iget-object v2, v0, Landroidx/compose/material3/ripple/CommonRippleNode;->ripples:Landroidx/collection/MutableScatterMap;

    invoke-virtual {v2, v1, v5}, Landroidx/collection/MutableScatterMap;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 41
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/CommonRippleNode;->getCoroutineScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    new-instance v2, Landroidx/compose/material3/ripple/CommonRippleNode$addRipple$2;

    invoke-direct {v2, v5, v0, v1, v4}, Landroidx/compose/material3/ripple/CommonRippleNode$addRipple$2;-><init>(Landroidx/compose/material3/ripple/RippleAnimation;Landroidx/compose/material3/ripple/CommonRippleNode;Landroidx/compose/foundation/interaction/PressInteraction$Press;Lkotlin/coroutines/Continuation;)V

    move-object v9, v2

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 49
    check-cast v0, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {v0}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    return-void
.end method

.method public drawRipples(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 23

    .line 57
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/ripple/CommonRippleNode;->resolveRippleNodeConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    move-result-object v0

    .line 59
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getPressConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration;

    move-result-object v1

    .line 60
    instance-of v2, v1, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$Opacity;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$Opacity;

    invoke-virtual {v1}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$Opacity;->getAlpha()F

    move-result v1

    move v6, v1

    goto :goto_0

    .line 61
    :cond_0
    instance-of v1, v1, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$None;

    move v6, v3

    :goto_0
    cmpg-float v1, v6, v3

    if-nez v1, :cond_1

    return-void

    :cond_1
    move-object/from16 v1, p0

    .line 65
    iget-object v1, v1, Landroidx/compose/material3/ripple/CommonRippleNode;->ripples:Landroidx/collection/MutableScatterMap;

    check-cast v1, Landroidx/collection/ScatterMap;

    .line 102
    iget-object v2, v1, Landroidx/collection/ScatterMap;->keys:[Ljava/lang/Object;

    .line 103
    iget-object v3, v1, Landroidx/collection/ScatterMap;->values:[Ljava/lang/Object;

    .line 106
    iget-object v1, v1, Landroidx/collection/ScatterMap;->metadata:[J

    .line 107
    array-length v4, v1

    add-int/lit8 v12, v4, -0x2

    if-ltz v12, :cond_5

    const/4 v14, 0x0

    .line 110
    :goto_1
    aget-wide v4, v1, v14

    not-long v7, v4

    const/4 v9, 0x7

    shl-long/2addr v7, v9

    and-long/2addr v7, v4

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v7, v9

    cmp-long v7, v7, v9

    if-eqz v7, :cond_4

    sub-int v7, v14, v12

    not-int v7, v7

    ushr-int/lit8 v7, v7, 0x1f

    const/16 v15, 0x8

    rsub-int/lit8 v7, v7, 0x8

    move-wide/from16 v16, v4

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v7, :cond_3

    const-wide/16 v8, 0xff

    and-long v8, v16, v8

    const-wide/16 v10, 0x80

    cmp-long v5, v8, v10

    if-gez v5, :cond_2

    shl-int/lit8 v5, v14, 0x3

    add-int/2addr v5, v4

    .line 105
    aget-object v8, v2, v5

    aget-object v5, v3, v5

    check-cast v5, Landroidx/compose/material3/ripple/RippleAnimation;

    check-cast v8, Landroidx/compose/foundation/interaction/PressInteraction$Press;

    .line 66
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getColor()Landroidx/compose/ui/graphics/ColorProducer;

    move-result-object v8

    invoke-interface {v8}, Landroidx/compose/ui/graphics/ColorProducer;->invoke-0d7_KjU()J

    move-result-wide v8

    const/16 v10, 0xe

    const/4 v11, 0x0

    move/from16 v18, v7

    const/4 v7, 0x0

    move-object/from16 v19, v5

    move-wide/from16 v21, v8

    move v9, v4

    move-wide/from16 v4, v21

    const/4 v8, 0x0

    move/from16 v20, v9

    const/4 v9, 0x0

    move/from16 v13, v18

    move/from16 v18, v15

    move-object/from16 v15, v19

    invoke-static/range {v4 .. v11}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v4

    move v7, v6

    move-object/from16 v6, p1

    invoke-virtual {v15, v6, v4, v5}, Landroidx/compose/material3/ripple/RippleAnimation;->draw-4WTKRHQ(Landroidx/compose/ui/graphics/drawscope/DrawScope;J)V

    goto :goto_3

    :cond_2
    move/from16 v20, v4

    move v13, v7

    move/from16 v18, v15

    move v7, v6

    :goto_3
    shr-long v16, v16, v18

    add-int/lit8 v4, v20, 0x1

    move v6, v7

    move v7, v13

    move/from16 v15, v18

    goto :goto_2

    :cond_3
    move v13, v7

    move v4, v15

    move v7, v6

    if-ne v13, v4, :cond_5

    goto :goto_4

    :cond_4
    move v7, v6

    :goto_4
    if-eq v14, v12, :cond_5

    add-int/lit8 v14, v14, 0x1

    move v6, v7

    goto :goto_1

    :cond_5
    return-void
.end method

.method public onDetach()V
    .locals 1

    .line 72
    iget-object v0, p0, Landroidx/compose/material3/ripple/CommonRippleNode;->ripples:Landroidx/collection/MutableScatterMap;

    invoke-virtual {v0}, Landroidx/collection/MutableScatterMap;->clear()V

    .line 73
    invoke-super {p0}, Landroidx/compose/material3/ripple/RippleNode;->onDetach()V

    return-void
.end method

.method public removeRipple(Landroidx/compose/foundation/interaction/PressInteraction$Press;)V
    .locals 0

    .line 53
    iget-object p0, p0, Landroidx/compose/material3/ripple/CommonRippleNode;->ripples:Landroidx/collection/MutableScatterMap;

    invoke-virtual {p0, p1}, Landroidx/collection/MutableScatterMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/material3/ripple/RippleAnimation;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleAnimation;->finish()V

    :cond_0
    return-void
.end method
