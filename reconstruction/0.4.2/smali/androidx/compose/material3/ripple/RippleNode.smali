.class public abstract Landroidx/compose/material3/ripple/RippleNode;
.super Landroidx/compose/ui/Modifier$Node;
.source "Ripple.kt"

# interfaces
.implements Landroidx/compose/ui/node/ObserverModifierNode;
.implements Landroidx/compose/ui/node/DrawModifierNode;
.implements Landroidx/compose/ui/node/LayoutAwareModifierNode;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRipple.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Ripple.kt\nandroidx/compose/material3/ripple/RippleNode\n+ 2 ObjectList.kt\nandroidx/collection/ObjectListKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 4 ObjectList.kt\nandroidx/collection/ObjectList\n+ 5 DrawScope.kt\nandroidx/compose/ui/graphics/drawscope/DrawScopeKt\n+ 6 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 7 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 8 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 9 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 10 Dp.kt\nandroidx/compose/ui/unit/Dp\n*L\n1#1,495:1\n1516#2:496\n107#3:497\n287#4,6:498\n202#5,4:504\n206#5:511\n207#5,3:514\n249#5,14:517\n57#6:508\n61#6:512\n60#7:509\n70#7:513\n23#8:510\n1#9:531\n66#10:532\n66#10:533\n66#10:534\n66#10:535\n*S KotlinDebug\n*F\n+ 1 Ripple.kt\nandroidx/compose/material3/ripple/RippleNode\n*L\n135#1:496\n194#1:497\n225#1:498,6\n390#1:504,4\n390#1:511\n390#1:514,3\n390#1:517,14\n390#1:508\n390#1:512\n390#1:509\n390#1:513\n390#1:510\n416#1:532\n417#1:533\n423#1:534\n424#1:535\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0084\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008!\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u00032\u00020\u0004:\u0001CB\u001d\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u0008\u0010(\u001a\u00020\tH\u0004J\u0012\u0010)\u001a\u00020\t2\u0008\u0008\u0002\u0010*\u001a\u00020\rH\u0002J\u0010\u0010+\u001a\u00020\r2\u0006\u0010,\u001a\u00020\tH\u0002J\u0008\u0010-\u001a\u00020.H\u0016J\u0017\u0010/\u001a\u00020.2\u0006\u00100\u001a\u000201H\u0016\u00a2\u0006\u0004\u00082\u00103J\u0008\u00104\u001a\u00020.H\u0016J\u0008\u00105\u001a\u00020.H\u0016J\u0010\u00106\u001a\u00020.2\u0006\u00107\u001a\u00020\u001fH\u0002J\u000c\u00108\u001a\u00020.*\u000209H\u0016J\u000c\u0010:\u001a\u00020.*\u00020;H\u0002J\u000c\u0010<\u001a\u00020.*\u00020;H&J\'\u0010=\u001a\u00020.2\u0006\u0010>\u001a\u00020?2\u0006\u00100\u001a\u00020\u00172\u0006\u0010\u0010\u001a\u00020\u0011H&\u00a2\u0006\u0004\u0008@\u0010AJ\u0010\u0010B\u001a\u00020.2\u0006\u0010>\u001a\u00020?H&R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u00020\rX\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u001a\u0010\u0010\u001a\u00020\u0011X\u0084\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R \u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0016\u001a\u00020\u0017@BX\u0084\u000e\u00a2\u0006\n\n\u0002\u0010\u001b\u001a\u0004\u0008\u0019\u0010\u001aR\u000e\u0010\u001c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u001f0\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010 \u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\"0!X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010#\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\"0!X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010$\u001a\u0008\u0018\u00010%R\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010&\u001a\u0008\u0018\u00010%R\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\'\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006D"
    }
    d2 = {
        "Landroidx/compose/material3/ripple/RippleNode;",
        "Landroidx/compose/ui/Modifier$Node;",
        "Landroidx/compose/ui/node/ObserverModifierNode;",
        "Landroidx/compose/ui/node/DrawModifierNode;",
        "Landroidx/compose/ui/node/LayoutAwareModifierNode;",
        "interactionSource",
        "Landroidx/compose/foundation/interaction/InteractionSource;",
        "rippleNodeConfiguration",
        "Lkotlin/Function0;",
        "Landroidx/compose/material3/ripple/RippleNodeConfiguration;",
        "<init>",
        "(Landroidx/compose/foundation/interaction/InteractionSource;Lkotlin/jvm/functions/Function0;)V",
        "shouldAutoInvalidate",
        "",
        "getShouldAutoInvalidate",
        "()Z",
        "targetRadius",
        "",
        "getTargetRadius",
        "()F",
        "setTargetRadius",
        "(F)V",
        "value",
        "Landroidx/compose/ui/geometry/Size;",
        "rippleSize",
        "getRippleSize-NH-jbRc",
        "()J",
        "J",
        "hasValidSize",
        "pendingInteractions",
        "Landroidx/collection/MutableObjectList;",
        "Landroidx/compose/foundation/interaction/PressInteraction;",
        "animatedAlpha",
        "Landroidx/compose/animation/core/Animatable;",
        "Landroidx/compose/animation/core/AnimationVector1D;",
        "animatedFocusRingInterpolation",
        "innerFocusedBorderLogic",
        "Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;",
        "outerFocusedBorderLogic",
        "_rippleNodeConfiguration",
        "resolveRippleNodeConfiguration",
        "getRippleNodeConfiguration",
        "forceConfigurationRefresh",
        "updateTargetRadius",
        "configuration",
        "onObservedReadsChanged",
        "",
        "onRemeasured",
        "size",
        "Landroidx/compose/ui/unit/IntSize;",
        "onRemeasured-ozmzZPI",
        "(J)V",
        "onAttach",
        "onDetach",
        "handlePressInteraction",
        "pressInteraction",
        "draw",
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
        "drawStateLayers",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "drawRipples",
        "addRipple",
        "interaction",
        "Landroidx/compose/foundation/interaction/PressInteraction$Press;",
        "addRipple-12SF9DM",
        "(Landroidx/compose/foundation/interaction/PressInteraction$Press;JF)V",
        "removeRipple",
        "BorderLogicLayerDelegate",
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
.field private _rippleNodeConfiguration:Landroidx/compose/material3/ripple/RippleNodeConfiguration;

.field private final animatedAlpha:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field private final animatedFocusRingInterpolation:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field private hasValidSize:Z

.field private innerFocusedBorderLogic:Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

.field private final interactionSource:Landroidx/compose/foundation/interaction/InteractionSource;

.field private outerFocusedBorderLogic:Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

.field private final pendingInteractions:Landroidx/collection/MutableObjectList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/interaction/PressInteraction;",
            ">;"
        }
    .end annotation
.end field

.field private final rippleNodeConfiguration:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/material3/ripple/RippleNodeConfiguration;",
            ">;"
        }
    .end annotation
.end field

.field private rippleSize:J

.field private final shouldAutoInvalidate:Z

.field private targetRadius:F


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

    .line 114
    invoke-direct {p0}, Landroidx/compose/ui/Modifier$Node;-><init>()V

    .line 115
    iput-object p1, p0, Landroidx/compose/material3/ripple/RippleNode;->interactionSource:Landroidx/compose/foundation/interaction/InteractionSource;

    .line 120
    iput-object p2, p0, Landroidx/compose/material3/ripple/RippleNode;->rippleNodeConfiguration:Lkotlin/jvm/functions/Function0;

    .line 129
    sget-object p1, Landroidx/compose/ui/geometry/Size;->Companion:Landroidx/compose/ui/geometry/Size$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/geometry/Size$Companion;->getZero-NH-jbRc()J

    move-result-wide p1

    iput-wide p1, p0, Landroidx/compose/material3/ripple/RippleNode;->rippleSize:J

    .line 496
    new-instance p1, Landroidx/collection/MutableObjectList;

    const/4 p2, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p1, p2, v0, v1}, Landroidx/collection/MutableObjectList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 135
    iput-object p1, p0, Landroidx/compose/material3/ripple/RippleNode;->pendingInteractions:Landroidx/collection/MutableObjectList;

    const/4 p1, 0x0

    const/4 p2, 0x2

    .line 137
    invoke-static {p1, p1, p2, v1}, Landroidx/compose/animation/core/AnimatableKt;->Animatable$default(FFILjava/lang/Object;)Landroidx/compose/animation/core/Animatable;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/material3/ripple/RippleNode;->animatedAlpha:Landroidx/compose/animation/core/Animatable;

    .line 139
    invoke-static {p1, p1, p2, v1}, Landroidx/compose/animation/core/AnimatableKt;->Animatable$default(FFILjava/lang/Object;)Landroidx/compose/animation/core/Animatable;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/material3/ripple/RippleNode;->animatedFocusRingInterpolation:Landroidx/compose/animation/core/Animatable;

    return-void
.end method

.method public static final synthetic access$getAnimatedAlpha$p(Landroidx/compose/material3/ripple/RippleNode;)Landroidx/compose/animation/core/Animatable;
    .locals 0

    .line 114
    iget-object p0, p0, Landroidx/compose/material3/ripple/RippleNode;->animatedAlpha:Landroidx/compose/animation/core/Animatable;

    return-object p0
.end method

.method public static final synthetic access$getAnimatedFocusRingInterpolation$p(Landroidx/compose/material3/ripple/RippleNode;)Landroidx/compose/animation/core/Animatable;
    .locals 0

    .line 114
    iget-object p0, p0, Landroidx/compose/material3/ripple/RippleNode;->animatedFocusRingInterpolation:Landroidx/compose/animation/core/Animatable;

    return-object p0
.end method

.method public static final synthetic access$getHasValidSize$p(Landroidx/compose/material3/ripple/RippleNode;)Z
    .locals 0

    .line 114
    iget-boolean p0, p0, Landroidx/compose/material3/ripple/RippleNode;->hasValidSize:Z

    return p0
.end method

.method public static final synthetic access$getInteractionSource$p(Landroidx/compose/material3/ripple/RippleNode;)Landroidx/compose/foundation/interaction/InteractionSource;
    .locals 0

    .line 114
    iget-object p0, p0, Landroidx/compose/material3/ripple/RippleNode;->interactionSource:Landroidx/compose/foundation/interaction/InteractionSource;

    return-object p0
.end method

.method public static final synthetic access$getPendingInteractions$p(Landroidx/compose/material3/ripple/RippleNode;)Landroidx/collection/MutableObjectList;
    .locals 0

    .line 114
    iget-object p0, p0, Landroidx/compose/material3/ripple/RippleNode;->pendingInteractions:Landroidx/collection/MutableObjectList;

    return-object p0
.end method

.method public static final synthetic access$handlePressInteraction(Landroidx/compose/material3/ripple/RippleNode;Landroidx/compose/foundation/interaction/PressInteraction;)V
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Landroidx/compose/material3/ripple/RippleNode;->handlePressInteraction(Landroidx/compose/foundation/interaction/PressInteraction;)V

    return-void
.end method

.method private final drawStateLayers(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 23

    move-object/from16 v0, p0

    .line 383
    iget-object v1, v0, Landroidx/compose/material3/ripple/RippleNode;->animatedAlpha:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v4

    const/4 v1, 0x0

    cmpl-float v2, v4, v1

    if-lez v2, :cond_1

    .line 386
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/RippleNode;->resolveRippleNodeConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    move-result-object v10

    .line 387
    invoke-virtual {v10}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getColor()Landroidx/compose/ui/graphics/ColorProducer;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/ColorProducer;->invoke-0d7_KjU()J

    move-result-wide v2

    const/16 v8, 0xe

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v12

    .line 389
    invoke-virtual {v10}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->isBounded()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 507
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    .line 510
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 511
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v2, v2

    .line 510
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 514
    sget-object v2, Landroidx/compose/ui/graphics/ClipOp;->Companion:Landroidx/compose/ui/graphics/ClipOp$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/ClipOp$Companion;->getIntersect-rtfAjoo()I

    move-result v8

    .line 517
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    .line 521
    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getSize-NH-jbRc()J

    move-result-wide v9

    .line 522
    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v3

    invoke-interface {v3}, Landroidx/compose/ui/graphics/Canvas;->save()V

    .line 524
    :try_start_0
    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 516
    invoke-interface/range {v3 .. v8}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->clipRect-N_I0leg(FFFFI)V

    .line 390
    iget v14, v0, Landroidx/compose/material3/ripple/RippleNode;->targetRadius:F

    const/16 v21, 0x7c

    const/16 v22, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v11, p1

    invoke-static/range {v11 .. v22}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 527
    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v3

    invoke-interface {v3}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 528
    invoke-interface {v2, v9, v10}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 527
    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v1

    invoke-interface {v1}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 528
    invoke-interface {v2, v9, v10}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    throw v0

    .line 392
    :cond_0
    iget v14, v0, Landroidx/compose/material3/ripple/RippleNode;->targetRadius:F

    const/16 v21, 0x7c

    const/16 v22, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v11, p1

    invoke-static/range {v11 .. v22}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 396
    :cond_1
    :goto_0
    iget-object v2, v0, Landroidx/compose/material3/ripple/RippleNode;->animatedFocusRingInterpolation:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v2}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    cmpl-float v1, v2, v1

    if-lez v1, :cond_5

    .line 397
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/RippleNode;->resolveRippleNodeConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    move-result-object v1

    .line 399
    invoke-virtual {v1}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getFocusConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration;

    move-result-object v1

    instance-of v2, v1, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;

    const/4 v9, 0x0

    if-eqz v2, :cond_2

    check-cast v1, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;

    goto :goto_1

    :cond_2
    move-object v1, v9

    :goto_1
    if-eqz v1, :cond_5

    .line 403
    invoke-virtual {v1}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;->getShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v2

    .line 404
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .line 405
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v5

    .line 406
    move-object/from16 v6, p1

    check-cast v6, Landroidx/compose/ui/unit/Density;

    .line 403
    invoke-interface {v2, v3, v4, v5, v6}, Landroidx/compose/ui/graphics/Shape;->createOutline-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;

    move-result-object v8

    .line 409
    iget-object v2, v0, Landroidx/compose/material3/ripple/RippleNode;->innerFocusedBorderLogic:Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

    if-nez v2, :cond_3

    .line 410
    new-instance v2, Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

    invoke-direct {v2, v0}, Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;-><init>(Landroidx/compose/material3/ripple/RippleNode;)V

    iput-object v2, v0, Landroidx/compose/material3/ripple/RippleNode;->innerFocusedBorderLogic:Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

    :cond_3
    move-object v3, v2

    .line 412
    iget-object v2, v0, Landroidx/compose/material3/ripple/RippleNode;->outerFocusedBorderLogic:Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

    if-nez v2, :cond_4

    .line 413
    new-instance v2, Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

    invoke-direct {v2, v0}, Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;-><init>(Landroidx/compose/material3/ripple/RippleNode;)V

    iput-object v2, v0, Landroidx/compose/material3/ripple/RippleNode;->outerFocusedBorderLogic:Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

    .line 414
    :cond_4
    new-instance v5, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda0;

    invoke-direct {v5, v1, v0}, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;Landroidx/compose/material3/ripple/RippleNode;)V

    new-instance v6, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda1;

    invoke-direct {v6, v1, v0}, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;Landroidx/compose/material3/ripple/RippleNode;)V

    .line 418
    new-instance v4, Landroidx/compose/ui/graphics/SolidColor;

    invoke-virtual {v1}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;->getInnerStrokeColor()Landroidx/compose/ui/graphics/ColorProducer;

    move-result-object v7

    invoke-interface {v7}, Landroidx/compose/ui/graphics/ColorProducer;->invoke-0d7_KjU()J

    move-result-wide v10

    invoke-direct {v4, v10, v11, v9}, Landroidx/compose/ui/graphics/SolidColor;-><init>(JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v7, v4

    check-cast v7, Landroidx/compose/ui/graphics/Brush;

    move-object/from16 v4, p1

    .line 414
    invoke-virtual/range {v3 .. v8}, Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;->drawBorder(Landroidx/compose/ui/graphics/drawscope/DrawScope;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/graphics/Brush;Landroidx/compose/ui/graphics/Outline;)V

    .line 421
    new-instance v5, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda2;

    invoke-direct {v5, v1, v0}, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda2;-><init>(Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;Landroidx/compose/material3/ripple/RippleNode;)V

    new-instance v6, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda3;

    invoke-direct {v6, v1, v0}, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda3;-><init>(Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;Landroidx/compose/material3/ripple/RippleNode;)V

    .line 425
    new-instance v0, Landroidx/compose/ui/graphics/SolidColor;

    invoke-virtual {v1}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;->getOuterStrokeColor()Landroidx/compose/ui/graphics/ColorProducer;

    move-result-object v1

    invoke-interface {v1}, Landroidx/compose/ui/graphics/ColorProducer;->invoke-0d7_KjU()J

    move-result-wide v3

    invoke-direct {v0, v3, v4, v9}, Landroidx/compose/ui/graphics/SolidColor;-><init>(JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v7, v0

    check-cast v7, Landroidx/compose/ui/graphics/Brush;

    move-object/from16 v4, p1

    move-object v3, v2

    .line 421
    invoke-virtual/range {v3 .. v8}, Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;->drawBorder(Landroidx/compose/ui/graphics/drawscope/DrawScope;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/graphics/Brush;Landroidx/compose/ui/graphics/Outline;)V

    :cond_5
    return-void
.end method

.method static final drawStateLayers$lambda$3(Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;Landroidx/compose/material3/ripple/RippleNode;)Landroidx/compose/ui/unit/Dp;
    .locals 0

    .line 416
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;->getInnerStrokeWidth-D9Ej5fM()F

    move-result p0

    iget-object p1, p1, Landroidx/compose/material3/ripple/RippleNode;->animatedFocusRingInterpolation:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {p1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    mul-float/2addr p0, p1

    .line 532
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->box-impl(F)Landroidx/compose/ui/unit/Dp;

    move-result-object p0

    return-object p0
.end method

.method static final drawStateLayers$lambda$4(Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;Landroidx/compose/material3/ripple/RippleNode;)Landroidx/compose/ui/unit/Dp;
    .locals 0

    .line 417
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;->getInnerStrokeInset-D9Ej5fM()F

    move-result p0

    iget-object p1, p1, Landroidx/compose/material3/ripple/RippleNode;->animatedFocusRingInterpolation:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {p1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    mul-float/2addr p0, p1

    .line 533
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->box-impl(F)Landroidx/compose/ui/unit/Dp;

    move-result-object p0

    return-object p0
.end method

.method static final drawStateLayers$lambda$5(Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;Landroidx/compose/material3/ripple/RippleNode;)Landroidx/compose/ui/unit/Dp;
    .locals 0

    .line 423
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;->getOuterStrokeWidth-D9Ej5fM()F

    move-result p0

    iget-object p1, p1, Landroidx/compose/material3/ripple/RippleNode;->animatedFocusRingInterpolation:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {p1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    mul-float/2addr p0, p1

    .line 534
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->box-impl(F)Landroidx/compose/ui/unit/Dp;

    move-result-object p0

    return-object p0
.end method

.method static final drawStateLayers$lambda$6(Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;Landroidx/compose/material3/ripple/RippleNode;)Landroidx/compose/ui/unit/Dp;
    .locals 0

    .line 424
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;->getOuterStrokeInset-D9Ej5fM()F

    move-result p0

    iget-object p1, p1, Landroidx/compose/material3/ripple/RippleNode;->animatedFocusRingInterpolation:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {p1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    mul-float/2addr p0, p1

    .line 535
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->box-impl(F)Landroidx/compose/ui/unit/Dp;

    move-result-object p0

    return-object p0
.end method

.method private final getRippleNodeConfiguration(Z)Landroidx/compose/material3/ripple/RippleNodeConfiguration;
    .locals 6

    .line 158
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode;->_rippleNodeConfiguration:Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    .line 159
    new-instance v1, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_0

    if-eqz v0, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_0
    const/4 v4, 0x0

    .line 165
    const-string v5, "resolvedConfiguration"

    if-eqz p1, :cond_2

    .line 169
    move-object p1, p0

    check-cast p1, Landroidx/compose/ui/Modifier$Node;

    new-instance v2, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1, p0}, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda4;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/compose/material3/ripple/RippleNode;)V

    invoke-static {p1, v2}, Landroidx/compose/ui/node/ObserverModifierNodeKt;->observeReads(Landroidx/compose/ui/Modifier$Node;Lkotlin/jvm/functions/Function0;)V

    .line 170
    iget-object p1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez p1, :cond_1

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v4

    goto :goto_1

    :cond_1
    iget-object p1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    :goto_1
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 v2, p1, 0x1

    goto :goto_2

    .line 172
    :cond_2
    iput-object v0, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 175
    :goto_2
    iget-object p1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez p1, :cond_3

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v4

    goto :goto_3

    :cond_3
    iget-object p1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    :goto_3
    iput-object p1, p0, Landroidx/compose/material3/ripple/RippleNode;->_rippleNodeConfiguration:Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    if-eqz v2, :cond_5

    .line 178
    iget-object p1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez p1, :cond_4

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v4

    goto :goto_4

    :cond_4
    iget-object p1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    :goto_4
    invoke-direct {p0, p1}, Landroidx/compose/material3/ripple/RippleNode;->updateTargetRadius(Landroidx/compose/material3/ripple/RippleNodeConfiguration;)Z

    .line 179
    check-cast p0, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    .line 182
    :cond_5
    iget-object p0, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez p0, :cond_6

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    return-object v4

    :cond_6
    iget-object p0, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p0, Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    return-object p0
.end method

.method static synthetic getRippleNodeConfiguration$default(Landroidx/compose/material3/ripple/RippleNode;ZILjava/lang/Object;)Landroidx/compose/material3/ripple/RippleNodeConfiguration;
    .locals 0

    if-nez p3, :cond_1

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 154
    :cond_0
    invoke-direct {p0, p1}, Landroidx/compose/material3/ripple/RippleNode;->getRippleNodeConfiguration(Z)Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: getRippleNodeConfiguration"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static final getRippleNodeConfiguration$lambda$0(Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/compose/material3/ripple/RippleNode;)Lkotlin/Unit;
    .locals 0

    .line 169
    iget-object p1, p1, Landroidx/compose/material3/ripple/RippleNode;->rippleNodeConfiguration:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final handlePressInteraction(Landroidx/compose/foundation/interaction/PressInteraction;)V
    .locals 3

    .line 370
    instance-of v0, p1, Landroidx/compose/foundation/interaction/PressInteraction$Press;

    if-eqz v0, :cond_0

    check-cast p1, Landroidx/compose/foundation/interaction/PressInteraction$Press;

    iget-wide v0, p0, Landroidx/compose/material3/ripple/RippleNode;->rippleSize:J

    iget v2, p0, Landroidx/compose/material3/ripple/RippleNode;->targetRadius:F

    invoke-virtual {p0, p1, v0, v1, v2}, Landroidx/compose/material3/ripple/RippleNode;->addRipple-12SF9DM(Landroidx/compose/foundation/interaction/PressInteraction$Press;JF)V

    return-void

    .line 371
    :cond_0
    instance-of v0, p1, Landroidx/compose/foundation/interaction/PressInteraction$Release;

    if-eqz v0, :cond_1

    check-cast p1, Landroidx/compose/foundation/interaction/PressInteraction$Release;

    invoke-virtual {p1}, Landroidx/compose/foundation/interaction/PressInteraction$Release;->getPress()Landroidx/compose/foundation/interaction/PressInteraction$Press;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/compose/material3/ripple/RippleNode;->removeRipple(Landroidx/compose/foundation/interaction/PressInteraction$Press;)V

    return-void

    .line 372
    :cond_1
    instance-of v0, p1, Landroidx/compose/foundation/interaction/PressInteraction$Cancel;

    if-eqz v0, :cond_2

    check-cast p1, Landroidx/compose/foundation/interaction/PressInteraction$Cancel;

    invoke-virtual {p1}, Landroidx/compose/foundation/interaction/PressInteraction$Cancel;->getPress()Landroidx/compose/foundation/interaction/PressInteraction$Press;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/compose/material3/ripple/RippleNode;->removeRipple(Landroidx/compose/foundation/interaction/PressInteraction$Press;)V

    :cond_2
    return-void
.end method

.method private final updateTargetRadius(Landroidx/compose/material3/ripple/RippleNodeConfiguration;)Z
    .locals 4

    .line 191
    iget-boolean v0, p0, Landroidx/compose/material3/ripple/RippleNode;->hasValidSize:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 193
    move-object v0, p0

    check-cast v0, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v0}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireDensity(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/unit/Density;

    move-result-object v0

    .line 194
    invoke-virtual {p1}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getRadius-D9Ej5fM()F

    move-result v2

    .line 497
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 198
    invoke-virtual {p1}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->isBounded()Z

    move-result p1

    iget-wide v2, p0, Landroidx/compose/material3/ripple/RippleNode;->rippleSize:J

    invoke-static {v0, p1, v2, v3}, Landroidx/compose/material3/ripple/RippleAnimationKt;->getRippleEndRadius-cSwnlzA(Landroidx/compose/ui/unit/Density;ZJ)F

    move-result p1

    goto :goto_0

    .line 200
    :cond_0
    invoke-virtual {p1}, Landroidx/compose/material3/ripple/RippleNodeConfiguration;->getRadius-D9Ej5fM()F

    move-result p1

    invoke-interface {v0, p1}, Landroidx/compose/ui/unit/Density;->toPx-0680j_4(F)F

    move-result p1

    .line 203
    :goto_0
    iget v0, p0, Landroidx/compose/material3/ripple/RippleNode;->targetRadius:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    xor-int/lit8 v0, v1, 0x1

    if-nez v1, :cond_2

    .line 205
    iput p1, p0, Landroidx/compose/material3/ripple/RippleNode;->targetRadius:F

    :cond_2
    return v0

    :cond_3
    return v1
.end method


# virtual methods
.method public abstract addRipple-12SF9DM(Landroidx/compose/foundation/interaction/PressInteraction$Press;JF)V
.end method

.method public draw(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 0

    .line 377
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 378
    check-cast p1, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, p1}, Landroidx/compose/material3/ripple/RippleNode;->drawRipples(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    .line 379
    invoke-direct {p0, p1}, Landroidx/compose/material3/ripple/RippleNode;->drawStateLayers(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    return-void
.end method

.method public abstract drawRipples(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
.end method

.method protected final getRippleSize-NH-jbRc()J
    .locals 2

    .line 129
    iget-wide v0, p0, Landroidx/compose/material3/ripple/RippleNode;->rippleSize:J

    return-wide v0
.end method

.method public final getShouldAutoInvalidate()Z
    .locals 0

    .line 122
    iget-boolean p0, p0, Landroidx/compose/material3/ripple/RippleNode;->shouldAutoInvalidate:Z

    return p0
.end method

.method protected final getTargetRadius()F
    .locals 0

    .line 127
    iget p0, p0, Landroidx/compose/material3/ripple/RippleNode;->targetRadius:F

    return p0
.end method

.method public onAttach()V
    .locals 6

    .line 232
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleNode;->resolveRippleNodeConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    .line 234
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleNode;->getCoroutineScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    new-instance v1, Landroidx/compose/material3/ripple/RippleNode$onAttach$1;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroidx/compose/material3/ripple/RippleNode$onAttach$1;-><init>(Landroidx/compose/material3/ripple/RippleNode;Lkotlin/coroutines/Continuation;)V

    move-object v3, v1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onDetach()V
    .locals 2

    .line 357
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode;->innerFocusedBorderLogic:Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;->release()V

    :cond_0
    const/4 v0, 0x0

    .line 358
    iput-object v0, p0, Landroidx/compose/material3/ripple/RippleNode;->innerFocusedBorderLogic:Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

    .line 359
    iget-object v1, p0, Landroidx/compose/material3/ripple/RippleNode;->outerFocusedBorderLogic:Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;->release()V

    .line 360
    :cond_1
    iput-object v0, p0, Landroidx/compose/material3/ripple/RippleNode;->outerFocusedBorderLogic:Landroidx/compose/material3/ripple/RippleNode$BorderLogicLayerDelegate;

    .line 361
    iput-object v0, p0, Landroidx/compose/material3/ripple/RippleNode;->_rippleNodeConfiguration:Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    const/4 v0, 0x0

    .line 362
    iput-boolean v0, p0, Landroidx/compose/material3/ripple/RippleNode;->hasValidSize:Z

    .line 363
    sget-object v0, Landroidx/compose/ui/geometry/Size;->Companion:Landroidx/compose/ui/geometry/Size$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Size$Companion;->getZero-NH-jbRc()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/material3/ripple/RippleNode;->rippleSize:J

    const/4 v0, 0x0

    .line 364
    iput v0, p0, Landroidx/compose/material3/ripple/RippleNode;->targetRadius:F

    .line 365
    iget-object p0, p0, Landroidx/compose/material3/ripple/RippleNode;->pendingInteractions:Landroidx/collection/MutableObjectList;

    invoke-virtual {p0}, Landroidx/collection/MutableObjectList;->clear()V

    return-void
.end method

.method public onObservedReadsChanged()V
    .locals 1

    const/4 v0, 0x1

    .line 214
    invoke-direct {p0, v0}, Landroidx/compose/material3/ripple/RippleNode;->getRippleNodeConfiguration(Z)Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    return-void
.end method

.method public onRemeasured-ozmzZPI(J)V
    .locals 2

    const/4 v0, 0x1

    .line 218
    iput-boolean v0, p0, Landroidx/compose/material3/ripple/RippleNode;->hasValidSize:Z

    .line 219
    invoke-static {p1, p2}, Landroidx/compose/ui/unit/IntSizeKt;->toSize-ozmzZPI(J)J

    move-result-wide p1

    iput-wide p1, p0, Landroidx/compose/material3/ripple/RippleNode;->rippleSize:J

    .line 221
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleNode;->resolveRippleNodeConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    move-result-object p1

    invoke-direct {p0, p1}, Landroidx/compose/material3/ripple/RippleNode;->updateTargetRadius(Landroidx/compose/material3/ripple/RippleNodeConfiguration;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 222
    move-object p1, p0

    check-cast p1, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p1}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    .line 225
    :cond_0
    iget-object p1, p0, Landroidx/compose/material3/ripple/RippleNode;->pendingInteractions:Landroidx/collection/MutableObjectList;

    check-cast p1, Landroidx/collection/ObjectList;

    .line 499
    iget-object p2, p1, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 500
    iget p1, p1, Landroidx/collection/ObjectList;->_size:I

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    .line 501
    aget-object v1, p2, v0

    check-cast v1, Landroidx/compose/foundation/interaction/PressInteraction;

    .line 225
    invoke-direct {p0, v1}, Landroidx/compose/material3/ripple/RippleNode;->handlePressInteraction(Landroidx/compose/foundation/interaction/PressInteraction;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 226
    :cond_1
    iget-object p0, p0, Landroidx/compose/material3/ripple/RippleNode;->pendingInteractions:Landroidx/collection/MutableObjectList;

    invoke-virtual {p0}, Landroidx/collection/MutableObjectList;->clear()V

    return-void
.end method

.method public abstract removeRipple(Landroidx/compose/foundation/interaction/PressInteraction$Press;)V
.end method

.method protected final resolveRippleNodeConfiguration()Landroidx/compose/material3/ripple/RippleNodeConfiguration;
    .locals 1

    const/4 v0, 0x0

    .line 152
    invoke-direct {p0, v0}, Landroidx/compose/material3/ripple/RippleNode;->getRippleNodeConfiguration(Z)Landroidx/compose/material3/ripple/RippleNodeConfiguration;

    move-result-object p0

    return-object p0
.end method

.method protected final setTargetRadius(F)V
    .locals 0

    .line 127
    iput p1, p0, Landroidx/compose/material3/ripple/RippleNode;->targetRadius:F

    return-void
.end method
