.class public final Landroidx/compose/material3/ripple/AndroidRippleNode;
.super Landroidx/compose/material3/ripple/RippleNode;
.source "Ripple.android.kt"

# interfaces
.implements Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;
.implements Landroidx/compose/material3/ripple/RippleHostKey;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRipple.android.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Ripple.android.kt\nandroidx/compose/material3/ripple/AndroidRippleNode\n+ 2 DrawScope.kt\nandroidx/compose/ui/graphics/drawscope/DrawScopeKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,197:1\n233#2:198\n1#3:199\n*S KotlinDebug\n*F\n+ 1 Ripple.android.kt\nandroidx/compose/material3/ripple/AndroidRippleNode\n*L\n73#1:198\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0007\u0008\u0001\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u0003B\u001d\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u00a2\u0006\u0004\u0008\t\u0010\nJ\u000c\u0010\u0012\u001a\u00020\u0013*\u00020\u0014H\u0016J\'\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001bH\u0016\u00a2\u0006\u0004\u0008\u001c\u0010\u001dJ\u0010\u0010\u001e\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u0017H\u0016J\u0008\u0010\u001f\u001a\u00020\u0013H\u0016J\u0008\u0010 \u001a\u00020\u0013H\u0016J\u0008\u0010!\u001a\u00020\u000cH\u0002R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\u000f\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e@BX\u0082\u000e\u00a2\u0006\u0008\n\u0000\"\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\""
    }
    d2 = {
        "Landroidx/compose/material3/ripple/AndroidRippleNode;",
        "Landroidx/compose/material3/ripple/RippleNode;",
        "Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;",
        "Landroidx/compose/material3/ripple/RippleHostKey;",
        "interactionSource",
        "Landroidx/compose/foundation/interaction/InteractionSource;",
        "rippleNodeConfiguration",
        "Lkotlin/Function0;",
        "Landroidx/compose/material3/ripple/RippleNodeConfiguration;",
        "<init>",
        "(Landroidx/compose/foundation/interaction/InteractionSource;Lkotlin/jvm/functions/Function0;)V",
        "rippleContainer",
        "Landroidx/compose/material3/ripple/RippleContainer;",
        "value",
        "Landroidx/compose/material3/ripple/RippleHostView;",
        "rippleHostView",
        "setRippleHostView",
        "(Landroidx/compose/material3/ripple/RippleHostView;)V",
        "drawRipples",
        "",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "addRipple",
        "interaction",
        "Landroidx/compose/foundation/interaction/PressInteraction$Press;",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "targetRadius",
        "",
        "addRipple-12SF9DM",
        "(Landroidx/compose/foundation/interaction/PressInteraction$Press;JF)V",
        "removeRipple",
        "onDetach",
        "onResetRippleHostView",
        "getOrCreateRippleContainer",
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
.field private rippleContainer:Landroidx/compose/material3/ripple/RippleContainer;

.field private rippleHostView:Landroidx/compose/material3/ripple/RippleHostView;


# direct methods
.method public static synthetic $r8$lambda$AA43lAAn96HpxLnW9ZVKsI5rCJg(Landroidx/compose/material3/ripple/AndroidRippleNode;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Landroidx/compose/material3/ripple/AndroidRippleNode;->addRipple_12SF9DM$lambda$0$0$0(Landroidx/compose/material3/ripple/AndroidRippleNode;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/compose/foundation/interaction/InteractionSource;Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/interaction/InteractionSource;",
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/material3/ripple/RippleNodeConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 52
    invoke-direct {p0, p1, p2}, Landroidx/compose/material3/ripple/RippleNode;-><init>(Landroidx/compose/foundation/interaction/InteractionSource;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final addRipple_12SF9DM$lambda$0$0$0(Landroidx/compose/material3/ripple/AndroidRippleNode;)Lkotlin/Unit;
    .locals 0

    .line 135
    check-cast p0, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final getOrCreateRippleContainer()Landroidx/compose/material3/ripple/RippleContainer;
    .locals 2

    .line 155
    iget-object v0, p0, Landroidx/compose/material3/ripple/AndroidRippleNode;->rippleContainer:Landroidx/compose/material3/ripple/RippleContainer;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0

    .line 156
    :cond_0
    move-object v0, p0

    check-cast v0, Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;

    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalView()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v1

    check-cast v1, Landroidx/compose/runtime/CompositionLocal;

    invoke-static {v0, v1}, Landroidx/compose/ui/node/CompositionLocalConsumerModifierNodeKt;->currentValueOf(Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Landroidx/compose/material3/ripple/Ripple_androidKt;->access$findNearestViewGroup(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v0

    .line 157
    invoke-static {v0}, Landroidx/compose/material3/ripple/Ripple_androidKt;->access$createAndAttachRippleContainerIfNeeded(Landroid/view/ViewGroup;)Landroidx/compose/material3/ripple/RippleContainer;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/material3/ripple/AndroidRippleNode;->rippleContainer:Landroidx/compose/material3/ripple/RippleContainer;

    .line 158
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final setRippleHostView(Landroidx/compose/material3/ripple/RippleHostView;)V
    .locals 0

    .line 68
    iput-object p1, p0, Landroidx/compose/material3/ripple/AndroidRippleNode;->rippleHostView:Landroidx/compose/material3/ripple/RippleHostView;

    .line 69
    check-cast p0, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    return-void
.end method


# virtual methods
.method public addRipple-12SF9DM(Landroidx/compose/foundation/interaction/PressInteraction$Press;JF)V
    .locals 12

    .line 117
    invoke-direct {p0}, Landroidx/compose/material3/ripple/AndroidRippleNode;->getOrCreateRippleContainer()Landroidx/compose/material3/ripple/RippleContainer;

    move-result-object v0

    .line 118
    move-object v1, p0

    check-cast v1, Landroidx/compose/material3/ripple/RippleHostKey;

    invoke-virtual {v0, v1}, Landroidx/compose/material3/ripple/RippleContainer;->getRippleHostView(Landroidx/compose/material3/ripple/RippleHostKey;)Landroidx/compose/material3/ripple/RippleHostView;

    move-result-object v2

    .line 119
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/AndroidRippleNode;->resolveRippleNodeConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    move-result-object v0

    .line 122
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getPressConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration;

    move-result-object v1

    .line 123
    instance-of v3, v1, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$Opacity;

    if-eqz v3, :cond_0

    .line 124
    check-cast v1, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$Opacity;

    invoke-virtual {v1}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$Opacity;->getAlpha()F

    move-result v1

    :goto_0
    move v10, v1

    goto :goto_1

    .line 125
    :cond_0
    instance-of v1, v1, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$None;

    const/4 v1, 0x0

    goto :goto_0

    .line 130
    :goto_1
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->isBounded()Z

    move-result v4

    .line 132
    invoke-static/range {p4 .. p4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v7

    .line 133
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getColor()Landroidx/compose/ui/graphics/ColorProducer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/ColorProducer;->invoke-0d7_KjU()J

    move-result-wide v8

    .line 128
    new-instance v11, Landroidx/compose/material3/ripple/AndroidRippleNode$$ExternalSyntheticLambda0;

    invoke-direct {v11, p0}, Landroidx/compose/material3/ripple/AndroidRippleNode$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/material3/ripple/AndroidRippleNode;)V

    move-object v3, p1

    move-wide v5, p2

    invoke-virtual/range {v2 .. v11}, Landroidx/compose/material3/ripple/RippleHostView;->addRipple-KOepWvA(Landroidx/compose/foundation/interaction/PressInteraction$Press;ZJIJFLkotlin/jvm/functions/Function0;)V

    .line 116
    invoke-direct {p0, v2}, Landroidx/compose/material3/ripple/AndroidRippleNode;->setRippleHostView(Landroidx/compose/material3/ripple/RippleHostView;)V

    return-void
.end method

.method public drawRipples(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 7

    .line 198
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object p1

    .line 74
    iget-object v0, p0, Landroidx/compose/material3/ripple/AndroidRippleNode;->rippleHostView:Landroidx/compose/material3/ripple/RippleHostView;

    if-eqz v0, :cond_1

    .line 75
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/AndroidRippleNode;->resolveRippleNodeConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    move-result-object v1

    .line 96
    invoke-virtual {v1}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getPressConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration;

    move-result-object v2

    .line 97
    instance-of v3, v2, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$Opacity;

    if-eqz v3, :cond_0

    .line 98
    check-cast v2, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$Opacity;

    invoke-virtual {v2}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$Opacity;->getAlpha()F

    move-result v2

    :goto_0
    move-object v3, v1

    move v6, v2

    goto :goto_1

    .line 99
    :cond_0
    instance-of v2, v2, Landroidx/compose/material3/ripple/RippleNodeConfiguration$PressConfiguration$None;

    const/4 v2, 0x0

    goto :goto_0

    .line 104
    :goto_1
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/AndroidRippleNode;->getRippleSize-NH-jbRc()J

    move-result-wide v1

    .line 105
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/AndroidRippleNode;->getTargetRadius()F

    move-result p0

    invoke-static {p0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p0

    .line 106
    invoke-virtual {v3}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getColor()Landroidx/compose/ui/graphics/ColorProducer;

    move-result-object v3

    invoke-interface {v3}, Landroidx/compose/ui/graphics/ColorProducer;->invoke-0d7_KjU()J

    move-result-wide v4

    move v3, p0

    .line 103
    invoke-virtual/range {v0 .. v6}, Landroidx/compose/material3/ripple/RippleHostView;->setRippleProperties-biQXAtU(JIJF)V

    .line 110
    invoke-static {p1}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/compose/material3/ripple/RippleHostView;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method

.method public onDetach()V
    .locals 2

    .line 146
    iget-object v0, p0, Landroidx/compose/material3/ripple/AndroidRippleNode;->rippleContainer:Landroidx/compose/material3/ripple/RippleContainer;

    if-eqz v0, :cond_0

    move-object v1, p0

    check-cast v1, Landroidx/compose/material3/ripple/RippleHostKey;

    invoke-virtual {v0, v1}, Landroidx/compose/material3/ripple/RippleContainer;->disposeRippleIfNeeded(Landroidx/compose/material3/ripple/RippleHostKey;)V

    .line 147
    :cond_0
    invoke-super {p0}, Landroidx/compose/material3/ripple/RippleNode;->onDetach()V

    return-void
.end method

.method public onResetRippleHostView()V
    .locals 1

    const/4 v0, 0x0

    .line 151
    invoke-direct {p0, v0}, Landroidx/compose/material3/ripple/AndroidRippleNode;->setRippleHostView(Landroidx/compose/material3/ripple/RippleHostView;)V

    return-void
.end method

.method public removeRipple(Landroidx/compose/foundation/interaction/PressInteraction$Press;)V
    .locals 0

    .line 142
    iget-object p0, p0, Landroidx/compose/material3/ripple/AndroidRippleNode;->rippleHostView:Landroidx/compose/material3/ripple/RippleHostView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleHostView;->removeRipple()V

    :cond_0
    return-void
.end method
