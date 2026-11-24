.class final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;
.super Landroidx/compose/ui/Modifier$Node;
.source "BackdropAwareForeground.kt"

# interfaces
.implements Landroidx/compose/ui/node/DrawModifierNode;
.implements Landroidx/compose/ui/node/GlobalPositionAwareModifierNode;
.implements Landroidx/compose/ui/node/ObserverModifierNode;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBackdropAwareForeground.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BackdropAwareForeground.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 6 Rect.kt\nandroidx/compose/ui/geometry/Rect\n+ 7 DrawScope.kt\nandroidx/compose/ui/graphics/drawscope/DrawScopeKt\n*L\n1#1,245:1\n1#2:246\n57#3:247\n61#3:250\n57#3:252\n61#3:255\n57#3:263\n61#3:266\n60#4:248\n70#4:251\n60#4:253\n70#4:256\n60#4:264\n70#4:267\n23#5:249\n23#5:254\n23#5:265\n57#6,6:257\n202#7,8:268\n249#7,14:276\n202#7,8:290\n249#7,14:298\n202#7,8:312\n249#7,9:320\n120#7,7:329\n259#7,4:336\n*S KotlinDebug\n*F\n+ 1 BackdropAwareForeground.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode\n*L\n140#1:247\n140#1:250\n165#1:252\n165#1:255\n177#1:263\n177#1:266\n140#1:248\n140#1:251\n165#1:253\n165#1:256\n177#1:264\n177#1:267\n140#1:249\n165#1:254\n177#1:265\n167#1:257,6\n177#1:268,8\n177#1:276,14\n157#1:290,8\n157#1:298,14\n160#1:312,8\n160#1:320,9\n161#1:329,7\n160#1:336,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0002\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u00032\u00020\u0004B%\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\n\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u000c\u0010\"\u001a\u00020#*\u00020$H\u0016J\u0008\u0010%\u001a\u00020\u001dH\u0002JD\u0010&\u001a\u00020#*\u00020\'2\u0006\u0010(\u001a\u00020\u001d2\u0006\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020,2\u0017\u0010-\u001a\u0013\u0012\u0004\u0012\u00020\'\u0012\u0004\u0012\u00020#0.\u00a2\u0006\u0002\u0008/H\u0002\u00a2\u0006\u0004\u00080\u00101J\u0010\u00102\u001a\u00020#2\u0006\u0010\u001a\u001a\u00020\u001bH\u0016J\u0008\u00103\u001a\u00020#H\u0016J\u0008\u00104\u001a\u00020#H\u0016R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R \u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00065"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;",
        "Landroidx/compose/ui/Modifier$Node;",
        "Landroidx/compose/ui/node/DrawModifierNode;",
        "Landroidx/compose/ui/node/GlobalPositionAwareModifierNode;",
        "Landroidx/compose/ui/node/ObserverModifierNode;",
        "backdrop",
        "Lcom/kyant/backdrop/Backdrop;",
        "response",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
        "sampleBoundsPx",
        "Lkotlin/Function0;",
        "Landroidx/compose/ui/geometry/Rect;",
        "<init>",
        "(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;)V",
        "getBackdrop",
        "()Lcom/kyant/backdrop/Backdrop;",
        "setBackdrop",
        "(Lcom/kyant/backdrop/Backdrop;)V",
        "getResponse",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
        "setResponse",
        "(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;)V",
        "getSampleBoundsPx",
        "()Lkotlin/jvm/functions/Function0;",
        "setSampleBoundsPx",
        "(Lkotlin/jvm/functions/Function0;)V",
        "coordinates",
        "Landroidx/compose/ui/layout/LayoutCoordinates;",
        "maskLayer",
        "Landroidx/compose/ui/graphics/layer/GraphicsLayer;",
        "atlasLayer",
        "outputLayer",
        "shader",
        "Landroid/graphics/RuntimeShader;",
        "draw",
        "",
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
        "newLayer",
        "recordAt",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "layer",
        "dimensions",
        "Landroidx/compose/ui/unit/IntSize;",
        "recordingDensity",
        "Landroidx/compose/ui/unit/Density;",
        "block",
        "Lkotlin/Function1;",
        "Lkotlin/ExtensionFunctionType;",
        "recordAt-jw68sR4",
        "(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;JLandroidx/compose/ui/unit/Density;Lkotlin/jvm/functions/Function1;)V",
        "onGloballyPositioned",
        "onObservedReadsChanged",
        "onDetach",
        "SleepyDYYT:runtime"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private atlasLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

.field private backdrop:Lcom/kyant/backdrop/Backdrop;

.field private coordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

.field private maskLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

.field private outputLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

.field private response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

.field private sampleBoundsPx:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private shader:Landroid/graphics/RuntimeShader;


# direct methods
.method public static synthetic $r8$lambda$wXBXHQGAk9FeFDscOR25UQHoiBk(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/layer/GraphicsLayer;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->draw$lambda$6$0(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/layer/GraphicsLayer;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kyant/backdrop/Backdrop;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;)V"
        }
    .end annotation

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "response"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sampleBoundsPx"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    invoke-direct {p0}, Landroidx/compose/ui/Modifier$Node;-><init>()V

    .line 126
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->backdrop:Lcom/kyant/backdrop/Backdrop;

    .line 127
    iput-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    .line 128
    iput-object p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method static final draw$lambda$5(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;
    .locals 1

    const-string v0, "$this$recordAt"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    invoke-interface {p0}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final draw$lambda$6(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/layer/GraphicsLayer;)Lkotlin/Unit;
    .locals 6

    .line 156
    check-cast p1, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object v1, p3

    move-object v3, p4

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getAtlasSizePx-YbymL2g()J

    move-result-wide p3

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;

    move-object v2, p0

    move-object v4, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V

    move-object p6, v0

    move-object p5, v3

    invoke-direct/range {p0 .. p6}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->recordAt-jw68sR4(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;JLandroidx/compose/ui/unit/Density;Lkotlin/jvm/functions/Function1;)V

    .line 164
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final draw$lambda$6$0(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/layer/GraphicsLayer;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;
    .locals 10

    const-string v0, "$this$recordAt"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getSceneSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v2

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getSceneSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v3

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getSceneSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v4

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getSceneSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v5

    .line 295
    sget-object v0, Landroidx/compose/ui/graphics/ClipOp;->Companion:Landroidx/compose/ui/graphics/ClipOp$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/ClipOp$Companion;->getIntersect-rtfAjoo()I

    move-result v6

    .line 298
    invoke-interface {p5}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v7

    .line 302
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getSize-NH-jbRc()J

    move-result-wide v8

    .line 303
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/Canvas;->save()V

    .line 305
    :try_start_0
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v1

    .line 297
    invoke-interface/range {v1 .. v6}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->clipRect-N_I0leg(FFFFI)V

    .line 158
    iget-object p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->backdrop:Lcom/kyant/backdrop/Backdrop;

    const/4 v0, 0x0

    invoke-interface {p1, p5, p2, p3, v0}, Lcom/kyant/backdrop/Backdrop;->drawBackdrop(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Lkotlin/jvm/functions/Function1;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 308
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 309
    invoke-interface {v7, v8, v9}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    .line 160
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getMaskSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v1

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getMaskSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v2

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getMaskSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v3

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getMaskSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v4

    .line 317
    sget-object p1, Landroidx/compose/ui/graphics/ClipOp;->Companion:Landroidx/compose/ui/graphics/ClipOp$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/graphics/ClipOp$Companion;->getIntersect-rtfAjoo()I

    move-result v5

    .line 320
    invoke-interface {p5}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object p1

    .line 324
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getSize-NH-jbRc()J

    move-result-wide p2

    .line 325
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/Canvas;->save()V

    .line 327
    :try_start_1
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v0

    .line 319
    invoke-interface/range {v0 .. v5}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->clipRect-N_I0leg(FFFFI)V

    .line 161
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getMaskSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v1

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getMaskSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result p0

    .line 329
    invoke-interface {p5}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v0

    invoke-interface {v0, v1, p0}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->translate(FF)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 161
    :try_start_2
    invoke-static {p5, p4}, Landroidx/compose/ui/graphics/layer/GraphicsLayerKt;->drawLayer(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 333
    :try_start_3
    invoke-interface {p5}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object p4

    invoke-interface {p4}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object p4

    neg-float p5, v1

    neg-float p0, p0

    invoke-interface {p4, p5, p0}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->translate(FF)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 336
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object p0

    invoke-interface {p0}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 337
    invoke-interface {p1, p2, p3}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    .line 163
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :catchall_0
    move-exception v0

    move-object p4, v0

    .line 333
    :try_start_4
    invoke-interface {p5}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object p5

    invoke-interface {p5}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object p5

    neg-float v0, v1

    neg-float p0, p0

    invoke-interface {p5, v0, p0}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->translate(FF)V

    throw p4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    move-object p0, v0

    .line 336
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object p4

    invoke-interface {p4}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 337
    invoke-interface {p1, p2, p3}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    throw p0

    :catchall_2
    move-exception v0

    move-object p0, v0

    .line 308
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 309
    invoke-interface {v7, v8, v9}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    throw p0
.end method

.method static final draw$lambda$7(Landroidx/compose/ui/graphics/layer/GraphicsLayer;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;
    .locals 1

    const-string v0, "$this$recordAt"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 176
    invoke-static {p1, p0}, Landroidx/compose/ui/graphics/layer/GraphicsLayerKt;->drawLayer(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final newLayer()Landroidx/compose/ui/graphics/layer/GraphicsLayer;
    .locals 1

    .line 180
    check-cast p0, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireGraphicsContext(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/graphics/GraphicsContext;

    move-result-object p0

    invoke-interface {p0}, Landroidx/compose/ui/graphics/GraphicsContext;->createGraphicsLayer()Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    move-result-object p0

    .line 181
    sget-object v0, Landroidx/compose/ui/graphics/layer/CompositingStrategy;->Companion:Landroidx/compose/ui/graphics/layer/CompositingStrategy$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/layer/CompositingStrategy$Companion;->getOffscreen-ke2Ky5w()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/compose/ui/graphics/layer/GraphicsLayer;->setCompositingStrategy-Wpw9cng(I)V

    return-object p0
.end method

.method private final recordAt-jw68sR4(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;JLandroidx/compose/ui/unit/Density;Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Landroidx/compose/ui/graphics/layer/GraphicsLayer;",
            "J",
            "Landroidx/compose/ui/unit/Density;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 190
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda1;

    invoke-direct {p0, p5, p6}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/ui/unit/Density;Lkotlin/jvm/functions/Function1;)V

    invoke-interface {p1, p2, p3, p4, p0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->record-JVtK1S4(Landroidx/compose/ui/graphics/layer/GraphicsLayer;JLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method static final recordAt_jw68sR4$lambda$0(Landroidx/compose/ui/unit/Density;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;
    .locals 2

    const-string v0, "$this$record"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 191
    invoke-interface {p2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getDensity()Landroidx/compose/ui/unit/Density;

    move-result-object v0

    .line 192
    invoke-interface {p2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v1

    invoke-interface {v1, p0}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setDensity(Landroidx/compose/ui/unit/Density;)V

    .line 193
    :try_start_0
    invoke-interface {p1, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {p2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object p0

    invoke-interface {p0, v0}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setDensity(Landroidx/compose/ui/unit/Density;)V

    .line 194
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :catchall_0
    move-exception p0

    .line 193
    invoke-interface {p2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object p1

    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setDensity(Landroidx/compose/ui/unit/Density;)V

    throw p0
.end method


# virtual methods
.method public draw(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const-string v1, "<this>"

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->coordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroidx/compose/ui/layout/LayoutCoordinates;->isAttached()Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v8, v1

    goto :goto_0

    :cond_0
    move-object v8, v2

    .line 138
    :goto_0
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroidx/compose/ui/geometry/Rect;

    if-eqz v8, :cond_5

    .line 140
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    const/16 v10, 0x20

    shr-long/2addr v1, v10

    long-to-int v1, v1

    .line 249
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-lez v1, :cond_5

    .line 140
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    const-wide v11, 0xffffffffL

    and-long/2addr v3, v11

    long-to-int v1, v3

    .line 249
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    cmpg-float v1, v1, v2

    if-lez v1, :cond_5

    .line 140
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v9, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundKt;->isBackdropForegroundSampleValid-d16Qtg0(Landroidx/compose/ui/geometry/Rect;J)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 144
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas$Companion;

    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas$Companion;->create-uvyYCjk(J)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;

    move-result-object v13

    .line 145
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getDensity()F

    move-result v1

    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getFontScale()F

    move-result v2

    invoke-static {v1, v2}, Landroidx/compose/ui/unit/DensityKt;->Density(FF)Landroidx/compose/ui/unit/Density;

    move-result-object v5

    .line 146
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->maskLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    if-nez v1, :cond_1

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->newLayer()Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    move-result-object v1

    iput-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->maskLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    :cond_1
    move-object v2, v1

    .line 147
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->atlasLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    if-nez v1, :cond_2

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->newLayer()Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    move-result-object v1

    iput-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->atlasLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    :cond_2
    move-object v14, v1

    .line 148
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->outputLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    if-nez v1, :cond_3

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->newLayer()Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    move-result-object v1

    iput-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->outputLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    :cond_3
    move-object v15, v1

    .line 149
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->shader:Landroid/graphics/RuntimeShader;

    if-nez v1, :cond_4

    new-instance v1, Landroid/graphics/RuntimeShader;

    const-string v3, "\n    uniform shader uTexture;\n    uniform float2 uOutputSize;\n    uniform float2 uMaskOffset;\n    uniform float4 uSampleBounds;\n    uniform float2 uResponse;\n    layout(color) uniform half4 uLow;\n    layout(color) uniform half4 uHigh;\n    layout(color) uniform half4 uBackground;\n\n    float4 sceneAt(float2 relative) {\n        float4 scene = uTexture.eval(uSampleBounds.xy + uSampleBounds.zw * relative);\n        return scene + float4(uBackground.rgb, 1.0) * (1.0 - scene.a);\n    }\n\n    half4 main(float2 point) {\n        if (point.x < 0.0 || point.y < 0.0 ||\n            point.x >= uOutputSize.x || point.y >= uOutputSize.y) return half4(0.0);\n        float mask = uTexture.eval(point + uMaskOffset).a;\n        float4 scene = 0.2 * (sceneAt(float2(0.5, 0.5)) +\n            sceneAt(float2(0.2, 0.3)) + sceneAt(float2(0.8, 0.3)) +\n            sceneAt(float2(0.2, 0.7)) + sceneAt(float2(0.8, 0.7)));\n        float luma = dot(scene.rgb, float3(0.2126, 0.7152, 0.0722));\n        half4 color = mix(uLow, uHigh, smoothstep(uResponse.x, uResponse.y, luma));\n        half alpha = color.a * mask;\n        return half4(color.rgb * alpha, alpha);\n    }\n"

    invoke-direct {v1, v3}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->shader:Landroid/graphics/RuntimeShader;

    :cond_4
    move-object/from16 v16, v1

    .line 152
    move-object v1, v7

    check-cast v1, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {v13}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getContentSizePx-YbymL2g()J

    move-result-wide v3

    new-instance v6, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda2;

    invoke-direct {v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda2;-><init>(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V

    move/from16 v22, v10

    move-object/from16 v10, v16

    invoke-direct/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->recordAt-jw68sR4(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;JLandroidx/compose/ui/unit/Density;Lkotlin/jvm/functions/Function1;)V

    move-object/from16 v23, v1

    .line 155
    move-object/from16 v0, p0

    check-cast v0, Landroidx/compose/ui/Modifier$Node;

    move-object v1, v0

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda3;

    move-object v3, v7

    move-object v7, v2

    move-object v2, v3

    move-object v6, v8

    move-object v4, v13

    move-object v3, v14

    move-object v8, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda3;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V

    move-object/from16 v24, v1

    move-object v1, v0

    move-object/from16 v0, v24

    invoke-static {v8, v1}, Landroidx/compose/ui/node/ObserverModifierNodeKt;->observeReads(Landroidx/compose/ui/Modifier$Node;Lkotlin/jvm/functions/Function0;)V

    .line 165
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    shr-long v1, v1, v22

    long-to-int v1, v1

    .line 254
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 165
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    and-long/2addr v6, v11

    long-to-int v2, v6

    .line 254
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    .line 165
    const-string/jumbo v6, "uOutputSize"

    invoke-virtual {v10, v6, v1, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 166
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getMaskSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v1

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getMaskSlot()Landroidx/compose/ui/geometry/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v2

    const-string/jumbo v6, "uMaskOffset"

    invoke-virtual {v10, v6, v1, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 167
    invoke-virtual {v9}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v18

    invoke-virtual {v9}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v19

    .line 257
    invoke-virtual {v9}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v1

    invoke-virtual {v9}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v2

    sub-float v20, v1, v2

    .line 262
    invoke-virtual {v9}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v1

    invoke-virtual {v9}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v2

    sub-float v21, v1, v2

    .line 167
    const-string/jumbo v17, "uSampleBounds"

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    .line 168
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->getLowerLuma()F

    move-result v1

    iget-object v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->getUpperLuma()F

    move-result v2

    const-string/jumbo v6, "uResponse"

    invoke-virtual {v10, v6, v1, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 169
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->getLowBackground-0d7_KjU()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v1

    const-string/jumbo v2, "uLow"

    invoke-virtual {v10, v2, v1}, Landroid/graphics/RuntimeShader;->setColorUniform(Ljava/lang/String;I)V

    .line 170
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->getHighBackground-0d7_KjU()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v1

    const-string/jumbo v2, "uHigh"

    invoke-virtual {v10, v2, v1}, Landroid/graphics/RuntimeShader;->setColorUniform(Ljava/lang/String;I)V

    .line 171
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->getTransparentBackground-0d7_KjU()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v1

    const-string/jumbo v2, "uBackground"

    invoke-virtual {v10, v2, v1}, Landroid/graphics/RuntimeShader;->setColorUniform(Ljava/lang/String;I)V

    .line 172
    const-string/jumbo v1, "uTexture"

    invoke-static {v10, v1}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v1

    const-string v2, "createRuntimeShaderEffect(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    invoke-static {v1}, Landroidx/compose/ui/graphics/AndroidRenderEffect_androidKt;->asComposeRenderEffect(Landroid/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object v1

    .line 172
    invoke-virtual {v15, v1}, Landroidx/compose/ui/graphics/layer/GraphicsLayer;->setRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    .line 176
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;->getAtlasSizePx-YbymL2g()J

    move-result-wide v1

    new-instance v6, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda4;

    invoke-direct {v6, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda4;-><init>(Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V

    move-wide v3, v1

    move-object v2, v15

    move-object/from16 v1, v23

    invoke-direct/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->recordAt-jw68sR4(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;JLandroidx/compose/ui/unit/Density;Lkotlin/jvm/functions/Function1;)V

    .line 177
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    shr-long v3, v3, v22

    long-to-int v0, v3

    .line 265
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 177
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    and-long/2addr v3, v11

    long-to-int v0, v3

    .line 265
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 273
    sget-object v0, Landroidx/compose/ui/graphics/ClipOp;->Companion:Landroidx/compose/ui/graphics/ClipOp$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/ClipOp$Companion;->getIntersect-rtfAjoo()I

    move-result v8

    .line 276
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v9

    .line 280
    invoke-interface {v9}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getSize-NH-jbRc()J

    move-result-wide v10

    .line 281
    invoke-interface {v9}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/Canvas;->save()V

    .line 283
    :try_start_0
    invoke-interface {v9}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 275
    invoke-interface/range {v3 .. v8}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->clipRect-N_I0leg(FFFFI)V

    .line 177
    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/layer/GraphicsLayerKt;->drawLayer(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 286
    invoke-interface {v9}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 287
    invoke-interface {v9, v10, v11}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    return-void

    :catchall_0
    move-exception v0

    .line 286
    invoke-interface {v9}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v1

    invoke-interface {v1}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 287
    invoke-interface {v9, v10, v11}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    throw v0

    .line 141
    :cond_5
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    return-void
.end method

.method public final getBackdrop()Lcom/kyant/backdrop/Backdrop;
    .locals 0

    .line 126
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->backdrop:Lcom/kyant/backdrop/Backdrop;

    return-object p0
.end method

.method public final getResponse()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;
    .locals 0

    .line 127
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    return-object p0
.end method

.method public final getSampleBoundsPx()Lkotlin/jvm/functions/Function0;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation

    .line 128
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public onDetach()V
    .locals 3

    const/4 v0, 0x0

    .line 205
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->coordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

    .line 206
    move-object v1, p0

    check-cast v1, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v1}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireGraphicsContext(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/graphics/GraphicsContext;

    move-result-object v1

    .line 207
    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->maskLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    if-eqz v2, :cond_0

    invoke-interface {v1, v2}, Landroidx/compose/ui/graphics/GraphicsContext;->releaseGraphicsLayer(Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V

    .line 208
    :cond_0
    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->atlasLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    if-eqz v2, :cond_1

    invoke-interface {v1, v2}, Landroidx/compose/ui/graphics/GraphicsContext;->releaseGraphicsLayer(Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V

    .line 209
    :cond_1
    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->outputLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    if-eqz v2, :cond_2

    invoke-interface {v1, v2}, Landroidx/compose/ui/graphics/GraphicsContext;->releaseGraphicsLayer(Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V

    .line 210
    :cond_2
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->maskLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    .line 211
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->atlasLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    .line 212
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->outputLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    .line 213
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->shader:Landroid/graphics/RuntimeShader;

    return-void
.end method

.method public onGloballyPositioned(Landroidx/compose/ui/layout/LayoutCoordinates;)V
    .locals 1

    const-string v0, "coordinates"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->coordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

    .line 199
    check-cast p0, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    return-void
.end method

.method public bridge onMeasureResultChanged()V
    .locals 0

    .line 125
    invoke-super {p0}, Landroidx/compose/ui/node/DrawModifierNode;->onMeasureResultChanged()V

    return-void
.end method

.method public onObservedReadsChanged()V
    .locals 0

    .line 202
    check-cast p0, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    return-void
.end method

.method public final setBackdrop(Lcom/kyant/backdrop/Backdrop;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->backdrop:Lcom/kyant/backdrop/Backdrop;

    return-void
.end method

.method public final setResponse(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 127
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    return-void
.end method

.method public final setSampleBoundsPx(Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    return-void
.end method
