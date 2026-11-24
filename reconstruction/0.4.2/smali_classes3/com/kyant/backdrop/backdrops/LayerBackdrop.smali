.class public final Lcom/kyant/backdrop/backdrops/LayerBackdrop;
.super Ljava/lang/Object;
.source "LayerBackdrop.kt"

# interfaces
.implements Lcom/kyant/backdrop/Backdrop;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLayerBackdrop.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LayerBackdrop.kt\ncom/kyant/backdrop/backdrops/LayerBackdrop\n+ 2 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 3 SnapshotIntState.kt\nandroidx/compose/runtime/SnapshotIntStateKt__SnapshotIntStateKt\n+ 4 Snapshot.kt\nandroidx/compose/runtime/snapshots/Snapshot$Companion\n+ 5 DrawScope.kt\nandroidx/compose/ui/graphics/drawscope/DrawScopeKt\n+ 6 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 7 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 8 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 9 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,90:1\n85#2:91\n117#2,2:92\n78#3:94\n111#3,2:95\n614#4,7:97\n249#5,8:104\n257#5,6:118\n1#6:112\n65#7:113\n69#7:116\n60#8:114\n70#8:117\n23#9:115\n*S KotlinDebug\n*F\n+ 1 LayerBackdrop.kt\ncom/kyant/backdrop/backdrops/LayerBackdrop\n*L\n47#1:91\n47#1:92,2\n49#1:94\n49#1:95,2\n56#1:97,7\n68#1:104,8\n68#1:118,6\n79#1:113\n79#1:116\n79#1:114\n79#1:117\n79#1:115\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\\\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\u0008\u0007\u0018\u00002\u00020\u0001B*\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0017\u0010\u0004\u001a\u0013\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u00a2\u0006\u0002\u0008\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\r\u0010%\u001a\u00020\u0007H\u0000\u00a2\u0006\u0002\u0008&J9\u0010)\u001a\u00020\u0007*\u00020*2\u0006\u0010+\u001a\u00020,2\u0008\u0010-\u001a\u0004\u0018\u00010\u00132\u0019\u0010.\u001a\u0015\u0012\u0004\u0012\u00020/\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0005\u00a2\u0006\u0002\u0008\u0008H\u0016J\u0008\u00100\u001a\u00020(H\u0002R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR%\u0010\u0004\u001a\u0013\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u00a2\u0006\u0002\u0008\u0008X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0011R/\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u00138@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0019\u0010\u001a\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R+\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\u0012\u001a\u00020\u001b8B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008!\u0010\"\u001a\u0004\u0008\u001d\u0010\u001e\"\u0004\u0008\u001f\u0010 R\u0011\u0010#\u001a\u00020\u001b8F\u00a2\u0006\u0006\u001a\u0004\u0008$\u0010\u001eR\u0010\u0010\'\u001a\u0004\u0018\u00010(X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u0002\u00082\u00a8\u00061"
    }
    d2 = {
        "Lcom/kyant/backdrop/backdrops/LayerBackdrop;",
        "Lcom/kyant/backdrop/Backdrop;",
        "graphicsLayer",
        "Landroidx/compose/ui/graphics/layer/GraphicsLayer;",
        "onDraw",
        "Lkotlin/Function1;",
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
        "",
        "Lkotlin/ExtensionFunctionType;",
        "<init>",
        "(Landroidx/compose/ui/graphics/layer/GraphicsLayer;Lkotlin/jvm/functions/Function1;)V",
        "getGraphicsLayer",
        "()Landroidx/compose/ui/graphics/layer/GraphicsLayer;",
        "getOnDraw$SleepyDYYT_backdrop",
        "()Lkotlin/jvm/functions/Function1;",
        "isCoordinatesDependent",
        "",
        "()Z",
        "<set-?>",
        "Landroidx/compose/ui/layout/LayoutCoordinates;",
        "layerCoordinates",
        "getLayerCoordinates$SleepyDYYT_backdrop",
        "()Landroidx/compose/ui/layout/LayoutCoordinates;",
        "setLayerCoordinates$SleepyDYYT_backdrop",
        "(Landroidx/compose/ui/layout/LayoutCoordinates;)V",
        "layerCoordinates$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "",
        "recordedVersion",
        "getRecordedVersion",
        "()I",
        "setRecordedVersion",
        "(I)V",
        "recordedVersion$delegate",
        "Landroidx/compose/runtime/MutableIntState;",
        "recordingRevision",
        "getRecordingRevision",
        "notifyRecorded",
        "notifyRecorded$SleepyDYYT_backdrop",
        "inverseLayerScope",
        "Lcom/kyant/backdrop/internal/InverseLayerScope;",
        "drawBackdrop",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "coordinates",
        "layerBlock",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "obtainInverseLayerScope",
        "SleepyDYYT:backdrop",
        "Landroidx/compose/runtime/Stable;"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final graphicsLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

.field private inverseLayerScope:Lcom/kyant/backdrop/internal/InverseLayerScope;

.field private final isCoordinatesDependent:Z

.field private final layerCoordinates$delegate:Landroidx/compose/runtime/MutableState;

.field private final onDraw:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final recordedVersion$delegate:Landroidx/compose/runtime/MutableIntState;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/compose/ui/graphics/layer/GraphicsLayer;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/graphics/layer/GraphicsLayer;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDraw"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->graphicsLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    .line 42
    iput-object p2, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->onDraw:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x1

    .line 45
    iput-boolean p1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->isCoordinatesDependent:Z

    const/4 p1, 0x0

    const/4 p2, 0x2

    .line 47
    invoke-static {p1, p1, p2, p1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    iput-object p1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->layerCoordinates$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x0

    .line 49
    invoke-static {p1}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;

    move-result-object p1

    iput-object p1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->recordedVersion$delegate:Landroidx/compose/runtime/MutableIntState;

    return-void
.end method

.method private final getRecordedVersion()I
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->recordedVersion$delegate:Landroidx/compose/runtime/MutableIntState;

    check-cast p0, Landroidx/compose/runtime/IntState;

    .line 94
    invoke-interface {p0}, Landroidx/compose/runtime/IntState;->getIntValue()I

    move-result p0

    return p0
.end method

.method private final obtainInverseLayerScope()Lcom/kyant/backdrop/internal/InverseLayerScope;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->inverseLayerScope:Lcom/kyant/backdrop/internal/InverseLayerScope;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/kyant/backdrop/internal/InverseLayerScope;->reset()V

    return-object v0

    .line 87
    :cond_0
    new-instance v0, Lcom/kyant/backdrop/internal/InverseLayerScope;

    invoke-direct {v0}, Lcom/kyant/backdrop/internal/InverseLayerScope;-><init>()V

    iput-object v0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->inverseLayerScope:Lcom/kyant/backdrop/internal/InverseLayerScope;

    return-object v0
.end method

.method private final setRecordedVersion(I)V
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->recordedVersion$delegate:Landroidx/compose/runtime/MutableIntState;

    .line 95
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    return-void
.end method


# virtual methods
.method public drawBackdrop(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Lkotlin/jvm/functions/Function1;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Landroidx/compose/ui/unit/Density;",
            "Landroidx/compose/ui/layout/LayoutCoordinates;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "density"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p3, :cond_0

    .line 67
    invoke-virtual {p0}, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->getLayerCoordinates$SleepyDYYT_backdrop()Landroidx/compose/ui/layout/LayoutCoordinates;

    move-result-object v1

    if-nez v1, :cond_1

    :cond_0
    return-void

    .line 104
    :cond_1
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v8

    .line 108
    invoke-interface {v8}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getSize-NH-jbRc()J

    move-result-wide v9

    .line 109
    invoke-interface {v8}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/Canvas;->save()V

    .line 111
    :try_start_0
    invoke-interface {v8}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v0

    if-eqz p4, :cond_2

    .line 70
    invoke-direct {p0}, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->obtainInverseLayerScope()Lcom/kyant/backdrop/internal/InverseLayerScope;

    move-result-object v2

    invoke-virtual {v2, v0, p2, p4}, Lcom/kyant/backdrop/internal/InverseLayerScope;->inverseTransform(Landroidx/compose/ui/graphics/drawscope/DrawTransform;Landroidx/compose/ui/unit/Density;Lkotlin/jvm/functions/Function1;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    const/4 v6, 0x6

    const/4 v7, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-object v2, p3

    .line 74
    :try_start_1
    invoke-static/range {v1 .. v7}, Landroidx/compose/ui/layout/LayoutCoordinates;->localPositionOf-S_NoaFU$default(Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/layout/LayoutCoordinates;JZILjava/lang/Object;)J

    move-result-wide p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 77
    :catch_0
    :try_start_2
    invoke-static {v2}, Landroidx/compose/ui/layout/LayoutCoordinatesKt;->positionInWindow(Landroidx/compose/ui/layout/LayoutCoordinates;)J

    move-result-wide p2

    invoke-static {v1}, Landroidx/compose/ui/layout/LayoutCoordinatesKt;->positionInWindow(Landroidx/compose/ui/layout/LayoutCoordinates;)J

    move-result-wide v1

    invoke-static {p2, p3, v1, v2}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide p2

    :goto_0
    const/16 p4, 0x20

    shr-long v1, p2, p4

    long-to-int p4, v1

    .line 115
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    neg-float p4, p4

    const-wide v1, 0xffffffffL

    and-long/2addr p2, v1

    long-to-int p2, p2

    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    neg-float p2, p2

    .line 79
    invoke-interface {v0, p4, p2}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->translate(FF)V

    .line 81
    iget-object p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->graphicsLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    invoke-static {p1, p0}, Landroidx/compose/ui/graphics/layer/GraphicsLayerKt;->drawLayer(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 120
    invoke-interface {v8}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object p0

    invoke-interface {p0}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 121
    invoke-interface {v8, v9, v10}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 120
    invoke-interface {v8}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 121
    invoke-interface {v8, v9, v10}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    throw p0
.end method

.method public final getGraphicsLayer()Landroidx/compose/ui/graphics/layer/GraphicsLayer;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->graphicsLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    return-object p0
.end method

.method public final getLayerCoordinates$SleepyDYYT_backdrop()Landroidx/compose/ui/layout/LayoutCoordinates;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->layerCoordinates$delegate:Landroidx/compose/runtime/MutableState;

    check-cast p0, Landroidx/compose/runtime/State;

    .line 91
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/layout/LayoutCoordinates;

    return-object p0
.end method

.method public final getOnDraw$SleepyDYYT_backdrop()Lkotlin/jvm/functions/Function1;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->onDraw:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public final getRecordingRevision()I
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->getRecordedVersion()I

    move-result p0

    return p0
.end method

.method public isCoordinatesDependent()Z
    .locals 0

    .line 45
    iget-boolean p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->isCoordinatesDependent:Z

    return p0
.end method

.method public final notifyRecorded$SleepyDYYT_backdrop()V
    .locals 5

    .line 56
    sget-object v0, Landroidx/compose/runtime/snapshots/Snapshot;->Companion:Landroidx/compose/runtime/snapshots/Snapshot$Companion;

    .line 97
    invoke-virtual {v0}, Landroidx/compose/runtime/snapshots/Snapshot$Companion;->getCurrentThreadSnapshot()Landroidx/compose/runtime/snapshots/Snapshot;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 98
    invoke-virtual {v1}, Landroidx/compose/runtime/snapshots/Snapshot;->getReadObserver()Lkotlin/jvm/functions/Function1;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 99
    :goto_0
    invoke-virtual {v0, v1}, Landroidx/compose/runtime/snapshots/Snapshot$Companion;->makeCurrentNonObservable(Landroidx/compose/runtime/snapshots/Snapshot;)Landroidx/compose/runtime/snapshots/Snapshot;

    move-result-object v3

    .line 56
    :try_start_0
    invoke-direct {p0}, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->getRecordedVersion()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-direct {p0, v4}, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->setRecordedVersion(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    invoke-virtual {v0, v1, v3, v2}, Landroidx/compose/runtime/snapshots/Snapshot$Companion;->restoreNonObservable(Landroidx/compose/runtime/snapshots/Snapshot;Landroidx/compose/runtime/snapshots/Snapshot;Lkotlin/jvm/functions/Function1;)V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0, v1, v3, v2}, Landroidx/compose/runtime/snapshots/Snapshot$Companion;->restoreNonObservable(Landroidx/compose/runtime/snapshots/Snapshot;Landroidx/compose/runtime/snapshots/Snapshot;Lkotlin/jvm/functions/Function1;)V

    throw p0
.end method

.method public final setLayerCoordinates$SleepyDYYT_backdrop(Landroidx/compose/ui/layout/LayoutCoordinates;)V
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->layerCoordinates$delegate:Landroidx/compose/runtime/MutableState;

    .line 92
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method
