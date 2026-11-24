.class public final Landroidx/compose/animation/SharedMutableTransformState;
.super Ljava/lang/Object;
.source "DeferredEnterExitTransition.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDeferredEnterExitTransition.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeferredEnterExitTransition.kt\nandroidx/compose/animation/SharedMutableTransformState\n+ 2 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 5 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 6 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 7 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,405:1\n85#2:406\n117#2,2:407\n1#3:409\n273#4:410\n30#4:416\n65#5:411\n69#5:414\n60#6:412\n70#6:415\n53#6,3:417\n22#7:413\n*S KotlinDebug\n*F\n+ 1 DeferredEnterExitTransition.kt\nandroidx/compose/animation/SharedMutableTransformState\n*L\n210#1:406\n210#1:407,2\n303#1:410\n327#1:416\n304#1:411\n304#1:414\n304#1:412\n304#1:415\n327#1:417,3\n304#1:413\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0090\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008/\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0008\u0001\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010q\u001a\u00020r2\u0006\u0010\u0007\u001a\u00020\u001dH\u0002J\u0017\u0010s\u001a\u00020r2\u0006\u0010\u0007\u001a\u00020!H\u0002\u00a2\u0006\u0004\u0008t\u00109J\u0015\u0010u\u001a\u00020r2\u0006\u0010v\u001a\u00020w\u00a2\u0006\u0004\u0008x\u00109J\u000e\u0010y\u001a\u00020\u001d2\u0006\u0010z\u001a\u00020\u001dJ\u000e\u0010{\u001a\u00020\u001d2\u0006\u0010z\u001a\u00020\u001dJ\u0015\u0010|\u001a\u00020%2\u0006\u0010z\u001a\u00020%\u00a2\u0006\u0004\u0008}\u0010~J\u001f\u0010\u007f\u001a\u00020!2\u0006\u0010z\u001a\u00020!2\u0006\u0010v\u001a\u00020w\u00a2\u0006\u0006\u0008\u0080\u0001\u0010\u0081\u0001J\u0017\u0010\u0082\u0001\u001a\u0002062\u0006\u0010z\u001a\u000206\u00a2\u0006\u0005\u0008\u0083\u0001\u0010~J\u0007\u0010\u0084\u0001\u001a\u00020rR\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R$\u0010\u0008\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00068F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR+\u0010\r\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\u00068F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u000f\u0010\u0010\u001a\u0004\u0008\r\u0010\t\"\u0004\u0008\u000e\u0010\u000bR\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R(\u0010\u0013\u001a\u0004\u0018\u00010\u00122\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0012@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\"\u0004\u0008\u0016\u0010\u0017R\u0014\u0010\u0018\u001a\u00020\u0019X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0014\u0010\u001c\u001a\u00020\u001d8@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001e\u0010\u001fR\u0014\u0010 \u001a\u00020!8@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\"\u0010#R\u0014\u0010$\u001a\u00020%8@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008&\u0010#R\u000e\u0010\'\u001a\u00020(X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u00020*X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010+R\u0014\u0010,\u001a\u00020-8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008.\u0010#R(\u00100\u001a\u0004\u0018\u00010/2\u0008\u0010\u0007\u001a\u0004\u0018\u00010/@@X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00081\u00102\"\u0004\u00083\u00104R\u001c\u00105\u001a\u000206X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010+\u001a\u0004\u00087\u0010#\"\u0004\u00088\u00109R\u001a\u0010:\u001a\u00020\u001dX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008;\u0010\u001f\"\u0004\u0008<\u0010=R\u001a\u0010>\u001a\u00020\u001dX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008?\u0010\u001f\"\u0004\u0008@\u0010=R\u001c\u0010A\u001a\u00020%X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010+\u001a\u0004\u0008B\u0010#\"\u0004\u0008C\u00109R\u001c\u0010D\u001a\u00020!X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010+\u001a\u0004\u0008E\u0010#\"\u0004\u0008F\u00109R\u001a\u0010G\u001a\u00020\u001dX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008H\u0010\u001f\"\u0004\u0008I\u0010=R\u001c\u0010J\u001a\u00020!X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010+\u001a\u0004\u0008K\u0010#\"\u0004\u0008L\u00109R\u0011\u0010M\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008N\u0010\tR\u0011\u0010O\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008P\u0010\tR\u0011\u0010Q\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008R\u0010\tR\u0011\u0010S\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008T\u0010\tR\u0011\u0010U\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008V\u0010\tR\u0013\u0010W\u001a\u0004\u0018\u0001068F\u00a2\u0006\u0006\u001a\u0004\u0008X\u0010YR\u0013\u0010Z\u001a\u0004\u0018\u00010\u001d8F\u00a2\u0006\u0006\u001a\u0004\u0008[\u0010\\R\u0013\u0010]\u001a\u0004\u0018\u00010\u001d8F\u00a2\u0006\u0006\u001a\u0004\u0008^\u0010\\R\u0013\u0010_\u001a\u0004\u0018\u00010%8F\u00a2\u0006\u0006\u001a\u0004\u0008`\u0010aR\u0013\u0010b\u001a\u0004\u0018\u00010!8F\u00a2\u0006\u0006\u001a\u0004\u0008c\u0010dR\u0010\u0010e\u001a\u0004\u0018\u00010fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010g\u001a\u0004\u0018\u00010hX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0013\u0010i\u001a\u0004\u0018\u00010j8F\u00a2\u0006\u0006\u001a\u0004\u0008k\u0010lR\u0013\u0010m\u001a\u0004\u0018\u00010n8F\u00a2\u0006\u0006\u001a\u0004\u0008o\u0010p\u00a8\u0006\u0085\u0001"
    }
    d2 = {
        "Landroidx/compose/animation/SharedMutableTransformState;",
        "",
        "<init>",
        "()V",
        "_isMutating",
        "Landroidx/compose/runtime/MutableState;",
        "",
        "value",
        "isMutating",
        "()Z",
        "setMutating",
        "(Z)V",
        "<set-?>",
        "isHandoffActive",
        "setHandoffActive",
        "isHandoffActive$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "lastMutableData",
        "Landroidx/compose/animation/MutableTransform;",
        "mutableData",
        "getMutableData",
        "()Landroidx/compose/animation/MutableTransform;",
        "setMutableData",
        "(Landroidx/compose/animation/MutableTransform;)V",
        "transformScope",
        "Landroidx/compose/animation/TransformScopeImpl;",
        "getTransformScope$animation",
        "()Landroidx/compose/animation/TransformScopeImpl;",
        "activeScale",
        "",
        "getActiveScale$animation",
        "()F",
        "activeOffset",
        "Landroidx/compose/ui/unit/IntOffset;",
        "getActiveOffset-nOcc-ac$animation",
        "()J",
        "activeTransformOrigin",
        "Landroidx/compose/ui/graphics/TransformOrigin;",
        "getActiveTransformOrigin-SzJe1aQ$animation",
        "timeSource",
        "Lkotlin/time/TimeSource$Monotonic;",
        "startTime",
        "Lkotlin/time/TimeSource$Monotonic$ValueTimeMark;",
        "J",
        "currentMillis",
        "",
        "getCurrentMillis",
        "Landroidx/compose/ui/layout/LayoutCoordinates;",
        "parentLayoutCoordinates",
        "getParentLayoutCoordinates",
        "()Landroidx/compose/ui/layout/LayoutCoordinates;",
        "setParentLayoutCoordinates$animation",
        "(Landroidx/compose/ui/layout/LayoutCoordinates;)V",
        "lastVeil",
        "Landroidx/compose/ui/graphics/Color;",
        "getLastVeil-0d7_KjU",
        "setLastVeil-8_81llA",
        "(J)V",
        "lastAlpha",
        "getLastAlpha",
        "setLastAlpha",
        "(F)V",
        "lastScale",
        "getLastScale",
        "setLastScale",
        "lastTransformOrigin",
        "getLastTransformOrigin-SzJe1aQ",
        "setLastTransformOrigin-__ExYCQ",
        "lastSlide",
        "getLastSlide-nOcc-ac",
        "setLastSlide--gyyYBs",
        "lastManualScale",
        "getLastManualScale",
        "setLastManualScale",
        "lastManualSlide",
        "getLastManualSlide-nOcc-ac",
        "setLastManualSlide--gyyYBs",
        "veilRequiresAnimation",
        "getVeilRequiresAnimation",
        "alphaRequiresAnimation",
        "getAlphaRequiresAnimation",
        "scaleRequiresAnimation",
        "getScaleRequiresAnimation",
        "transformOriginRequiresAnimation",
        "getTransformOriginRequiresAnimation",
        "slideRequiresAnimation",
        "getSlideRequiresAnimation",
        "veilHandoffValue",
        "getVeilHandoffValue-QN2ZGVo",
        "()Landroidx/compose/ui/graphics/Color;",
        "alphaHandoffValue",
        "getAlphaHandoffValue",
        "()Ljava/lang/Float;",
        "scaleHandoffValue",
        "getScaleHandoffValue",
        "transformOriginHandoffValue",
        "getTransformOriginHandoffValue-0uW6WK0",
        "()Landroidx/compose/ui/graphics/TransformOrigin;",
        "slideHandoffValue",
        "getSlideHandoffValue-JyOPPKE",
        "()Landroidx/compose/ui/unit/IntOffset;",
        "scaleVelocityTracker",
        "Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;",
        "offsetVelocityTracker",
        "Landroidx/compose/ui/input/pointer/util/VelocityTracker;",
        "scaleHandoffVelocity",
        "Landroidx/compose/animation/core/AnimationVector1D;",
        "getScaleHandoffVelocity",
        "()Landroidx/compose/animation/core/AnimationVector1D;",
        "slideHandoffVelocity",
        "Landroidx/compose/animation/core/AnimationVector2D;",
        "getSlideHandoffVelocity",
        "()Landroidx/compose/animation/core/AnimationVector2D;",
        "trackScaleVelocity",
        "",
        "trackSlideVelocity",
        "trackSlideVelocity--gyyYBs",
        "evaluateTransformBlock",
        "fullSize",
        "Landroidx/compose/ui/unit/IntSize;",
        "evaluateTransformBlock-ozmzZPI",
        "combinedAlpha",
        "transitionValue",
        "combinedScale",
        "combinedTransformOrigin",
        "combinedTransformOrigin-488XkdY",
        "(J)J",
        "combinedSlide",
        "combinedSlide-zPqKDFQ",
        "(JJ)J",
        "combinedVeil",
        "combinedVeil-l2rxGTc",
        "clear",
        "animation"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final _isMutating:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final isHandoffActive$delegate:Landroidx/compose/runtime/MutableState;

.field private lastAlpha:F

.field private lastManualScale:F

.field private lastManualSlide:J

.field private lastMutableData:Landroidx/compose/animation/MutableTransform;

.field private lastScale:F

.field private lastSlide:J

.field private lastTransformOrigin:J

.field private lastVeil:J

.field private mutableData:Landroidx/compose/animation/MutableTransform;

.field private offsetVelocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker;

.field private parentLayoutCoordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

.field private scaleVelocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;

.field private final startTime:J

.field private final timeSource:Lkotlin/time/TimeSource$Monotonic;

.field private final transformScope:Landroidx/compose/animation/TransformScopeImpl;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 198
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, v1, v2, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v3

    iput-object v3, p0, Landroidx/compose/animation/SharedMutableTransformState;->_isMutating:Landroidx/compose/runtime/MutableState;

    .line 210
    invoke-static {v0, v1, v2, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->isHandoffActive$delegate:Landroidx/compose/runtime/MutableState;

    .line 223
    new-instance v0, Landroidx/compose/animation/TransformScopeImpl;

    invoke-direct {v0}, Landroidx/compose/animation/TransformScopeImpl;-><init>()V

    iput-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    .line 236
    sget-object v0, Lkotlin/time/TimeSource$Monotonic;->INSTANCE:Lkotlin/time/TimeSource$Monotonic;

    iput-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->timeSource:Lkotlin/time/TimeSource$Monotonic;

    .line 237
    invoke-virtual {v0}, Lkotlin/time/TimeSource$Monotonic;->markNow-z9LOYto()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->startTime:J

    .line 244
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getTransparent-0d7_KjU()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastVeil:J

    const/high16 v0, 0x3f800000    # 1.0f

    .line 245
    iput v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastAlpha:F

    .line 246
    iput v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastScale:F

    .line 247
    sget-object v1, Landroidx/compose/ui/graphics/TransformOrigin;->Companion:Landroidx/compose/ui/graphics/TransformOrigin$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/TransformOrigin$Companion;->getCenter-SzJe1aQ()J

    move-result-wide v1

    iput-wide v1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastTransformOrigin:J

    .line 248
    sget-object v1, Landroidx/compose/ui/unit/IntOffset;->Companion:Landroidx/compose/ui/unit/IntOffset$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/unit/IntOffset$Companion;->getZero-nOcc-ac()J

    move-result-wide v1

    iput-wide v1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastSlide:J

    .line 250
    iput v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastManualScale:F

    .line 251
    sget-object v0, Landroidx/compose/ui/unit/IntOffset;->Companion:Landroidx/compose/ui/unit/IntOffset$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/unit/IntOffset$Companion;->getZero-nOcc-ac()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastManualSlide:J

    return-void
.end method

.method private final getCurrentMillis()J
    .locals 2

    .line 239
    invoke-static {}, Landroidx/compose/animation/DeferredEnterExitTransitionKt;->getTestTimeSource()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_0
    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->startTime:J

    invoke-static {v0, v1}, Lkotlin/time/TimeSource$Monotonic$ValueTimeMark;->elapsedNow-UwyO8pc(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Lkotlin/time/Duration;->getInWholeMilliseconds-impl(J)J

    move-result-wide v0

    return-wide v0
.end method

.method private final setHandoffActive(Z)V
    .locals 0

    .line 210
    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->isHandoffActive$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 407
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private final trackScaleVelocity(F)V
    .locals 3

    .line 315
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->scaleVelocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;

    if-nez v0, :cond_0

    .line 316
    new-instance v0, Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;-><init>(Z)V

    iput-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->scaleVelocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;

    :cond_0
    if-eqz v0, :cond_1

    .line 318
    invoke-direct {p0}, Landroidx/compose/animation/SharedMutableTransformState;->getCurrentMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p1}, Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;->addDataPoint(JF)V

    :cond_1
    return-void
.end method

.method private final trackSlideVelocity--gyyYBs(J)V
    .locals 7

    .line 322
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->offsetVelocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker;

    if-nez v0, :cond_0

    .line 323
    new-instance v0, Landroidx/compose/ui/input/pointer/util/VelocityTracker;

    invoke-direct {v0}, Landroidx/compose/ui/input/pointer/util/VelocityTracker;-><init>()V

    iput-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->offsetVelocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker;

    :cond_0
    if-eqz v0, :cond_1

    .line 326
    invoke-direct {p0}, Landroidx/compose/animation/SharedMutableTransformState;->getCurrentMillis()J

    move-result-wide v1

    .line 327
    invoke-static {p1, p2}, Landroidx/compose/ui/unit/IntOffset;->getX-impl(J)I

    move-result p0

    int-to-float p0, p0

    invoke-static {p1, p2}, Landroidx/compose/ui/unit/IntOffset;->getY-impl(J)I

    move-result p1

    int-to-float p1, p1

    .line 417
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long v3, p0

    .line 418
    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long p0, p0

    const/16 p2, 0x20

    shl-long/2addr v3, p2

    const-wide v5, 0xffffffffL

    and-long/2addr p0, v5

    or-long/2addr v3, p0

    .line 416
    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide p0

    .line 325
    invoke-virtual {v0, v1, v2, p0, p1}, Landroidx/compose/ui/input/pointer/util/VelocityTracker;->addPosition-Uv8p0NA(JJ)V

    :cond_1
    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 3

    const/4 v0, 0x0

    .line 389
    invoke-direct {p0, v0}, Landroidx/compose/animation/SharedMutableTransformState;->setHandoffActive(Z)V

    .line 390
    invoke-virtual {p0, v0}, Landroidx/compose/animation/SharedMutableTransformState;->setMutating(Z)V

    .line 391
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->reset()V

    .line 392
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getTransparent-0d7_KjU()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastVeil:J

    const/high16 v0, 0x3f800000    # 1.0f

    .line 393
    iput v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastAlpha:F

    .line 394
    iput v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastScale:F

    .line 395
    iget-object v1, p0, Landroidx/compose/animation/SharedMutableTransformState;->scaleVelocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;->resetTracking()V

    .line 396
    :cond_0
    sget-object v1, Landroidx/compose/ui/graphics/TransformOrigin;->Companion:Landroidx/compose/ui/graphics/TransformOrigin$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/TransformOrigin$Companion;->getCenter-SzJe1aQ()J

    move-result-wide v1

    iput-wide v1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastTransformOrigin:J

    .line 397
    sget-object v1, Landroidx/compose/ui/unit/IntOffset;->Companion:Landroidx/compose/ui/unit/IntOffset$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/unit/IntOffset$Companion;->getZero-nOcc-ac()J

    move-result-wide v1

    iput-wide v1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastSlide:J

    .line 398
    iput v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastManualScale:F

    .line 399
    sget-object v0, Landroidx/compose/ui/unit/IntOffset;->Companion:Landroidx/compose/ui/unit/IntOffset$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/unit/IntOffset$Companion;->getZero-nOcc-ac()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastManualSlide:J

    .line 400
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->offsetVelocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroidx/compose/ui/input/pointer/util/VelocityTracker;->resetTracking()V

    :cond_1
    const/4 v0, 0x0

    .line 401
    iput-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastMutableData:Landroidx/compose/animation/MutableTransform;

    .line 402
    invoke-virtual {p0, v0}, Landroidx/compose/animation/SharedMutableTransformState;->setMutableData(Landroidx/compose/animation/MutableTransform;)V

    return-void
.end method

.method public final combinedAlpha(F)F
    .locals 1

    .line 338
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isAlphaMutated()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 339
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->getAlpha()F

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    mul-float/2addr p1, v0

    .line 341
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 342
    iput p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastAlpha:F

    :cond_1
    return p1
.end method

.method public final combinedScale(F)F
    .locals 3

    .line 348
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isScaleMutated()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1

    .line 349
    iget-object v2, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v2}, Landroidx/compose/animation/TransformScopeImpl;->getScale()F

    move-result v2

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    mul-float/2addr p1, v2

    .line 351
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 352
    iput p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastScale:F

    if-eqz v0, :cond_2

    .line 353
    iget-object v1, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v1}, Landroidx/compose/animation/TransformScopeImpl;->getScale()F

    move-result v1

    :cond_2
    iput v1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastManualScale:F

    if-eqz v0, :cond_3

    .line 354
    invoke-direct {p0, p1}, Landroidx/compose/animation/SharedMutableTransformState;->trackScaleVelocity(F)V

    :cond_3
    return p1
.end method

.method public final combinedSlide-zPqKDFQ(JJ)J
    .locals 2

    .line 368
    invoke-virtual {p0, p3, p4}, Landroidx/compose/animation/SharedMutableTransformState;->evaluateTransformBlock-ozmzZPI(J)V

    .line 369
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result p3

    if-eqz p3, :cond_0

    iget-object p3, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {p3}, Landroidx/compose/animation/TransformScopeImpl;->isOffsetMutated()Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    if-eqz p3, :cond_1

    .line 370
    iget-object p4, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {p4}, Landroidx/compose/animation/TransformScopeImpl;->getOffset-nOcc-ac()J

    move-result-wide v0

    goto :goto_1

    :cond_1
    sget-object p4, Landroidx/compose/ui/unit/IntOffset;->Companion:Landroidx/compose/ui/unit/IntOffset$Companion;

    invoke-virtual {p4}, Landroidx/compose/ui/unit/IntOffset$Companion;->getZero-nOcc-ac()J

    move-result-wide v0

    :goto_1
    invoke-static {p1, p2, v0, v1}, Landroidx/compose/ui/unit/IntOffset;->plus-qkQi6aY(JJ)J

    move-result-wide p1

    .line 372
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result p4

    if-eqz p4, :cond_3

    .line 373
    iput-wide p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastSlide:J

    if-eqz p3, :cond_2

    .line 374
    iget-object p4, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {p4}, Landroidx/compose/animation/TransformScopeImpl;->getOffset-nOcc-ac()J

    move-result-wide v0

    goto :goto_2

    :cond_2
    sget-object p4, Landroidx/compose/ui/unit/IntOffset;->Companion:Landroidx/compose/ui/unit/IntOffset$Companion;

    invoke-virtual {p4}, Landroidx/compose/ui/unit/IntOffset$Companion;->getZero-nOcc-ac()J

    move-result-wide v0

    :goto_2
    iput-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastManualSlide:J

    if-eqz p3, :cond_3

    .line 375
    invoke-direct {p0, p1, p2}, Landroidx/compose/animation/SharedMutableTransformState;->trackSlideVelocity--gyyYBs(J)V

    :cond_3
    return-wide p1
.end method

.method public final combinedTransformOrigin-488XkdY(J)J
    .locals 1

    .line 360
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isTransformOriginMutated()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 361
    iget-object p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {p1}, Landroidx/compose/animation/TransformScopeImpl;->getTransformOrigin-SzJe1aQ()J

    move-result-wide p1

    .line 363
    :cond_0
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result v0

    if-eqz v0, :cond_1

    iput-wide p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastTransformOrigin:J

    :cond_1
    return-wide p1
.end method

.method public final combinedVeil-l2rxGTc(J)J
    .locals 1

    .line 381
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isVeilMutated()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 382
    iget-object p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {p1}, Landroidx/compose/animation/TransformScopeImpl;->getVeil-0d7_KjU()J

    move-result-wide p1

    .line 384
    :cond_0
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result v0

    if-eqz v0, :cond_1

    iput-wide p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastVeil:J

    :cond_1
    return-wide p1
.end method

.method public final evaluateTransformBlock-ozmzZPI(J)V
    .locals 1

    .line 332
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isMutating()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 333
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->mutableData:Landroidx/compose/animation/MutableTransform;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/compose/animation/MutableTransform;->getBlock$animation()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-static {p1, p2}, Landroidx/compose/ui/unit/IntSize;->box-impl(J)Landroidx/compose/ui/unit/IntSize;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final getActiveOffset-nOcc-ac$animation()J
    .locals 2

    .line 229
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isOffsetMutated()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {p0}, Landroidx/compose/animation/TransformScopeImpl;->getOffset-nOcc-ac()J

    move-result-wide v0

    return-wide v0

    :cond_0
    sget-object p0, Landroidx/compose/ui/unit/IntOffset;->Companion:Landroidx/compose/ui/unit/IntOffset$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/unit/IntOffset$Companion;->getZero-nOcc-ac()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getActiveScale$animation()F
    .locals 1

    .line 226
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isScaleMutated()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {p0}, Landroidx/compose/animation/TransformScopeImpl;->getScale()F

    move-result p0

    return p0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method public final getActiveTransformOrigin-SzJe1aQ$animation()J
    .locals 2

    .line 233
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isTransformOriginMutated()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {p0}, Landroidx/compose/animation/TransformScopeImpl;->getTransformOrigin-SzJe1aQ()J

    move-result-wide v0

    return-wide v0

    .line 234
    :cond_0
    sget-object p0, Landroidx/compose/ui/graphics/TransformOrigin;->Companion:Landroidx/compose/ui/graphics/TransformOrigin$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/TransformOrigin$Companion;->getCenter-SzJe1aQ()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getAlphaHandoffValue()Ljava/lang/Float;
    .locals 1

    .line 278
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isHandoffActive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastAlpha:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getAlphaRequiresAnimation()Z
    .locals 1

    .line 259
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->mutableData:Landroidx/compose/animation/MutableTransform;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/compose/animation/MutableTransform;->getBlock$animation()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isAlphaMutated()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    iget p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastAlpha:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float p0, p0, v0

    if-nez p0, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public final getLastAlpha()F
    .locals 0

    .line 245
    iget p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastAlpha:F

    return p0
.end method

.method public final getLastManualScale()F
    .locals 0

    .line 250
    iget p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastManualScale:F

    return p0
.end method

.method public final getLastManualSlide-nOcc-ac()J
    .locals 2

    .line 251
    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastManualSlide:J

    return-wide v0
.end method

.method public final getLastScale()F
    .locals 0

    .line 246
    iget p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastScale:F

    return p0
.end method

.method public final getLastSlide-nOcc-ac()J
    .locals 2

    .line 248
    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastSlide:J

    return-wide v0
.end method

.method public final getLastTransformOrigin-SzJe1aQ()J
    .locals 2

    .line 247
    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastTransformOrigin:J

    return-wide v0
.end method

.method public final getLastVeil-0d7_KjU()J
    .locals 2

    .line 244
    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastVeil:J

    return-wide v0
.end method

.method public final getMutableData()Landroidx/compose/animation/MutableTransform;
    .locals 0

    .line 215
    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->mutableData:Landroidx/compose/animation/MutableTransform;

    return-object p0
.end method

.method public final getParentLayoutCoordinates()Landroidx/compose/ui/layout/LayoutCoordinates;
    .locals 0

    .line 241
    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->parentLayoutCoordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

    return-object p0
.end method

.method public final getScaleHandoffValue()Ljava/lang/Float;
    .locals 1

    .line 281
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isHandoffActive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastScale:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getScaleHandoffVelocity()Landroidx/compose/animation/core/AnimationVector1D;
    .locals 2

    .line 294
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isHandoffActive()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 295
    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->scaleVelocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/compose/ui/input/pointer/util/VelocityTracker1D;->calculateVelocity()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    move-object v1, p0

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 296
    :goto_0
    new-instance v0, Landroidx/compose/animation/core/AnimationVector1D;

    invoke-direct {v0, p0}, Landroidx/compose/animation/core/AnimationVector1D;-><init>(F)V

    return-object v0

    :cond_2
    return-object v1
.end method

.method public final getScaleRequiresAnimation()Z
    .locals 1

    .line 262
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->mutableData:Landroidx/compose/animation/MutableTransform;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/compose/animation/MutableTransform;->getBlock$animation()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isScaleMutated()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    iget p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastScale:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float p0, p0, v0

    if-nez p0, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public final getSlideHandoffValue-JyOPPKE()Landroidx/compose/ui/unit/IntOffset;
    .locals 2

    .line 287
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isHandoffActive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastSlide:J

    invoke-static {v0, v1}, Landroidx/compose/ui/unit/IntOffset;->box-impl(J)Landroidx/compose/ui/unit/IntOffset;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getSlideHandoffVelocity()Landroidx/compose/animation/core/AnimationVector2D;
    .locals 6

    .line 301
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isHandoffActive()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    .line 302
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastMutableData:Landroidx/compose/animation/MutableTransform;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/compose/animation/MutableTransform;->getOffsetVelocityProvider$animation()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/compose/ui/geometry/Offset;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 303
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v2

    const-wide v4, 0x7fffffff7fffffffL

    and-long/2addr v2, v4

    const-wide v4, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1

    .line 304
    new-instance p0, Landroidx/compose/animation/core/AnimationVector2D;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v1

    const/16 v3, 0x20

    shr-long/2addr v1, v3

    long-to-int v1, v1

    .line 413
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 304
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v0, v2

    .line 413
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 304
    invoke-direct {p0, v1, v0}, Landroidx/compose/animation/core/AnimationVector2D;-><init>(FF)V

    return-object p0

    .line 306
    :cond_1
    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->offsetVelocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroidx/compose/ui/input/pointer/util/VelocityTracker;->calculateVelocity-9UxMQ8M()J

    move-result-wide v2

    goto :goto_1

    :cond_2
    sget-object p0, Landroidx/compose/ui/unit/Velocity;->Companion:Landroidx/compose/ui/unit/Velocity$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/unit/Velocity$Companion;->getZero-9UxMQ8M()J

    move-result-wide v2

    .line 308
    :goto_1
    invoke-static {v2, v3}, Landroidx/compose/ui/unit/Velocity;->getX-impl(J)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_3

    move-object p0, v1

    :cond_3
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    goto :goto_2

    :cond_4
    move p0, v0

    .line 309
    :goto_2
    invoke-static {v2, v3}, Landroidx/compose/ui/unit/Velocity;->getY-impl(J)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_5

    move-object v1, v2

    :cond_5
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 307
    :cond_6
    new-instance v1, Landroidx/compose/animation/core/AnimationVector2D;

    invoke-direct {v1, p0, v0}, Landroidx/compose/animation/core/AnimationVector2D;-><init>(FF)V

    :cond_7
    return-object v1
.end method

.method public final getSlideRequiresAnimation()Z
    .locals 4

    .line 271
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->mutableData:Landroidx/compose/animation/MutableTransform;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/compose/animation/MutableTransform;->getBlock$animation()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isOffsetMutated()Z

    move-result v0

    if-nez v0, :cond_2

    .line 272
    :cond_1
    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastSlide:J

    sget-object p0, Landroidx/compose/ui/unit/IntOffset;->Companion:Landroidx/compose/ui/unit/IntOffset$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/unit/IntOffset$Companion;->getZero-nOcc-ac()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Landroidx/compose/ui/unit/IntOffset;->equals-impl0(JJ)Z

    move-result p0

    if-nez p0, :cond_3

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public final getTransformOriginHandoffValue-0uW6WK0()Landroidx/compose/ui/graphics/TransformOrigin;
    .locals 2

    .line 284
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isHandoffActive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastTransformOrigin:J

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/TransformOrigin;->box-impl(J)Landroidx/compose/ui/graphics/TransformOrigin;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getTransformOriginRequiresAnimation()Z
    .locals 4

    .line 266
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->mutableData:Landroidx/compose/animation/MutableTransform;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/compose/animation/MutableTransform;->getBlock$animation()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isTransformOriginMutated()Z

    move-result v0

    if-nez v0, :cond_2

    .line 267
    :cond_1
    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastTransformOrigin:J

    sget-object p0, Landroidx/compose/ui/graphics/TransformOrigin;->Companion:Landroidx/compose/ui/graphics/TransformOrigin$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/TransformOrigin$Companion;->getCenter-SzJe1aQ()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Landroidx/compose/ui/graphics/TransformOrigin;->equals-impl0(JJ)Z

    move-result p0

    if-nez p0, :cond_3

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public final getTransformScope$animation()Landroidx/compose/animation/TransformScopeImpl;
    .locals 0

    .line 223
    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    return-object p0
.end method

.method public final getVeilHandoffValue-QN2ZGVo()Landroidx/compose/ui/graphics/Color;
    .locals 2

    .line 275
    invoke-virtual {p0}, Landroidx/compose/animation/SharedMutableTransformState;->isHandoffActive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastVeil:J

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getVeilRequiresAnimation()Z
    .locals 4

    .line 255
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->mutableData:Landroidx/compose/animation/MutableTransform;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/compose/animation/MutableTransform;->getBlock$animation()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->transformScope:Landroidx/compose/animation/TransformScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/animation/TransformScopeImpl;->isVeilMutated()Z

    move-result v0

    if-nez v0, :cond_2

    .line 256
    :cond_1
    iget-wide v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastVeil:J

    sget-object p0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/Color$Companion;->getTransparent-0d7_KjU()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Landroidx/compose/ui/graphics/Color;->equals-impl0(JJ)Z

    move-result p0

    if-nez p0, :cond_3

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public final isHandoffActive()Z
    .locals 0

    .line 210
    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->isHandoffActive$delegate:Landroidx/compose/runtime/MutableState;

    check-cast p0, Landroidx/compose/runtime/State;

    .line 406
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final isMutating()Z
    .locals 0

    .line 200
    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->_isMutating:Landroidx/compose/runtime/MutableState;

    invoke-interface {p0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final setLastAlpha(F)V
    .locals 0

    .line 245
    iput p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastAlpha:F

    return-void
.end method

.method public final setLastManualScale(F)V
    .locals 0

    .line 250
    iput p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastManualScale:F

    return-void
.end method

.method public final setLastManualSlide--gyyYBs(J)V
    .locals 0

    .line 251
    iput-wide p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastManualSlide:J

    return-void
.end method

.method public final setLastScale(F)V
    .locals 0

    .line 246
    iput p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastScale:F

    return-void
.end method

.method public final setLastSlide--gyyYBs(J)V
    .locals 0

    .line 248
    iput-wide p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastSlide:J

    return-void
.end method

.method public final setLastTransformOrigin-__ExYCQ(J)V
    .locals 0

    .line 247
    iput-wide p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastTransformOrigin:J

    return-void
.end method

.method public final setLastVeil-8_81llA(J)V
    .locals 0

    .line 244
    iput-wide p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastVeil:J

    return-void
.end method

.method public final setMutableData(Landroidx/compose/animation/MutableTransform;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 218
    iput-object p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->lastMutableData:Landroidx/compose/animation/MutableTransform;

    .line 220
    :cond_0
    iput-object p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->mutableData:Landroidx/compose/animation/MutableTransform;

    return-void
.end method

.method public final setMutating(Z)V
    .locals 1

    .line 202
    iget-object v0, p0, Landroidx/compose/animation/SharedMutableTransformState;->_isMutating:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    const/4 v0, 0x1

    .line 203
    invoke-direct {p0, v0}, Landroidx/compose/animation/SharedMutableTransformState;->setHandoffActive(Z)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 205
    invoke-direct {p0, v0}, Landroidx/compose/animation/SharedMutableTransformState;->setHandoffActive(Z)V

    .line 207
    :cond_1
    :goto_0
    iget-object p0, p0, Landroidx/compose/animation/SharedMutableTransformState;->_isMutating:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final setParentLayoutCoordinates$animation(Landroidx/compose/ui/layout/LayoutCoordinates;)V
    .locals 0

    .line 242
    iput-object p1, p0, Landroidx/compose/animation/SharedMutableTransformState;->parentLayoutCoordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

    return-void
.end method
