.class final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;
.super Landroidx/compose/ui/Modifier$Node;
.source "BackdropLumaSampler.kt"

# interfaces
.implements Landroidx/compose/ui/node/DrawModifierNode;
.implements Landroidx/compose/ui/node/GlobalPositionAwareModifierNode;
.implements Landroidx/compose/ui/node/ObserverModifierNode;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBackdropLumaSampler.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BackdropLumaSampler.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 6 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 7 Rect.kt\nandroidx/compose/ui/geometry/Rect\n+ 8 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 9 DrawScope.kt\nandroidx/compose/ui/graphics/drawscope/DrawScopeKt\n+ 10 IntSize.kt\nandroidx/compose/ui/unit/IntSizeKt\n*L\n1#1,376:1\n1#2:377\n30#3:378\n30#3:382\n30#3:434\n30#3:438\n30#3:442\n30#3:446\n30#3:450\n30#3:462\n53#4,3:379\n53#4,3:383\n60#4:387\n70#4:390\n60#4,11:391\n60#4:409\n70#4:412\n60#4:414\n70#4:417\n60#4,11:418\n60#4:430\n70#4:433\n53#4,3:435\n53#4,3:439\n53#4,3:443\n53#4,3:447\n53#4,3:451\n60#4:456\n70#4:460\n53#4,3:463\n60#4:484\n70#4:487\n80#4:500\n57#5:386\n61#5:389\n57#5:408\n61#5:411\n23#6:388\n23#6:410\n23#6:415\n23#6:431\n23#6:457\n23#6:461\n23#6:485\n57#7,6:402\n57#7:454\n62#7:458\n65#8:413\n69#8:416\n65#8:429\n69#8:432\n65#8:455\n69#8:459\n65#8:483\n69#8:486\n202#9,8:466\n249#9,9:474\n120#9,7:488\n259#9,4:495\n30#10:499\n*S KotlinDebug\n*F\n+ 1 BackdropLumaSampler.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode\n*L\n362#1:378\n363#1:382\n215#1:434\n216#1:438\n217#1:442\n218#1:446\n219#1:450\n221#1:462\n362#1:379,3\n363#1:383,3\n364#1:387\n364#1:390\n364#1:391,11\n367#1:409\n367#1:412\n368#1:414\n368#1:417\n368#1:418,11\n369#1:430\n369#1:433\n215#1:435,3\n216#1:439,3\n217#1:443,3\n218#1:447,3\n219#1:451,3\n221#1:456\n222#1:460\n221#1:463,3\n224#1:484\n224#1:487\n210#1:500\n364#1:386\n364#1:389\n367#1:408\n367#1:411\n364#1:388\n367#1:410\n368#1:415\n369#1:431\n221#1:457\n222#1:461\n224#1:485\n366#1:402,6\n221#1:454\n222#1:458\n368#1:413\n368#1:416\n369#1:429\n369#1:432\n221#1:455\n222#1:459\n224#1:483\n224#1:486\n223#1:466,8\n223#1:474,9\n224#1:488,7\n223#1:495,4\n210#1:499\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0002\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u00032\u00020\u0004B?\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c0\n\u0012\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\n\u00a2\u0006\u0004\u0008\u0010\u0010\u0011JE\u0010%\u001a\u00020\u000f2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c0\n2\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\n\u00a2\u0006\u0004\u0008&\u0010\'J\u000c\u0010(\u001a\u00020\u000f*\u00020)H\u0016J\u0008\u0010*\u001a\u00020\u000fH\u0016J\u0010\u0010+\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u0008\u0010,\u001a\u00020\u000fH\u0016J\u0008\u0010-\u001a\u00020\u000fH\u0002J\u0008\u0010.\u001a\u00020\u000fH\u0002J1\u0010/\u001a\u0004\u0018\u00010\u00182\u0006\u00100\u001a\u00020\u00142\u0006\u00101\u001a\u00020\u000b2\u0006\u00102\u001a\u0002032\u0006\u00104\u001a\u000205H\u0002\u00a2\u0006\u0004\u00086\u00107R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0012R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c0\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00068"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;",
        "Landroidx/compose/ui/Modifier$Node;",
        "Landroidx/compose/ui/node/DrawModifierNode;",
        "Landroidx/compose/ui/node/GlobalPositionAwareModifierNode;",
        "Landroidx/compose/ui/node/ObserverModifierNode;",
        "backdrop",
        "Lcom/kyant/backdrop/Backdrop;",
        "transparentBackground",
        "Landroidx/compose/ui/graphics/Color;",
        "sampleBoundsPx",
        "Lkotlin/Function1;",
        "Landroidx/compose/ui/geometry/Size;",
        "Landroidx/compose/ui/geometry/Rect;",
        "onSample",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSample;",
        "",
        "<init>",
        "(Lcom/kyant/backdrop/Backdrop;JLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "J",
        "coordinates",
        "Landroidx/compose/ui/layout/LayoutCoordinates;",
        "sampleLayer",
        "Landroidx/compose/ui/graphics/layer/GraphicsLayer;",
        "geometry",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;",
        "generation",
        "",
        "dirty",
        "",
        "inFlight",
        "requestJob",
        "Lkotlinx/coroutines/Job;",
        "requestSequence",
        "sourceDirtyWhileBusy",
        "acceptedCount",
        "discardedCount",
        "failedCount",
        "update",
        "update-RPmYEkk",
        "(Lcom/kyant/backdrop/Backdrop;JLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V",
        "draw",
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
        "onObservedReadsChanged",
        "onGloballyPositioned",
        "onDetach",
        "markDirty",
        "discardGeometry",
        "geometryOf",
        "target",
        "size",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "direction",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "geometryOf-x_KDEd0",
        "(Landroidx/compose/ui/layout/LayoutCoordinates;JLandroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;",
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
.field private acceptedCount:J

.field private backdrop:Lcom/kyant/backdrop/Backdrop;

.field private coordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

.field private dirty:Z

.field private discardedCount:J

.field private failedCount:J

.field private generation:J

.field private geometry:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

.field private inFlight:Z

.field private onSample:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSample;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private requestJob:Lkotlinx/coroutines/Job;

.field private requestSequence:J

.field private sampleBoundsPx:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/geometry/Size;",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private sampleLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

.field private sourceDirtyWhileBusy:J

.field private transparentBackground:J


# direct methods
.method public static synthetic $r8$lambda$v1_-nIwWOId-OExJTtldsXBbn7s(JLcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->draw$lambda$5$0(JLcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Lcom/kyant/backdrop/Backdrop;JLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kyant/backdrop/Backdrop;",
            "J",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/geometry/Size;",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSample;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sampleBoundsPx"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSample"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    invoke-direct {p0}, Landroidx/compose/ui/Modifier$Node;-><init>()V

    .line 144
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->backdrop:Lcom/kyant/backdrop/Backdrop;

    .line 145
    iput-wide p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->transparentBackground:J

    .line 146
    iput-object p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->sampleBoundsPx:Lkotlin/jvm/functions/Function1;

    .line 147
    iput-object p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->onSample:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x1

    .line 153
    iput-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->dirty:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/kyant/backdrop/Backdrop;JLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;-><init>(Lcom/kyant/backdrop/Backdrop;JLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final synthetic access$geometryOf-x_KDEd0(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Landroidx/compose/ui/layout/LayoutCoordinates;JLandroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;
    .locals 0

    .line 143
    invoke-direct/range {p0 .. p5}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->geometryOf-x_KDEd0(Landroidx/compose/ui/layout/LayoutCoordinates;JLandroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getAcceptedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J
    .locals 2

    .line 143
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->acceptedCount:J

    return-wide v0
.end method

.method public static final synthetic access$getBackdrop$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)Lcom/kyant/backdrop/Backdrop;
    .locals 0

    .line 143
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->backdrop:Lcom/kyant/backdrop/Backdrop;

    return-object p0
.end method

.method public static final synthetic access$getCoordinates$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)Landroidx/compose/ui/layout/LayoutCoordinates;
    .locals 0

    .line 143
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->coordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

    return-object p0
.end method

.method public static final synthetic access$getDirty$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)Z
    .locals 0

    .line 143
    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->dirty:Z

    return p0
.end method

.method public static final synthetic access$getDiscardedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J
    .locals 2

    .line 143
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->discardedCount:J

    return-wide v0
.end method

.method public static final synthetic access$getFailedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J
    .locals 2

    .line 143
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->failedCount:J

    return-wide v0
.end method

.method public static final synthetic access$getGeneration$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J
    .locals 2

    .line 143
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->generation:J

    return-wide v0
.end method

.method public static final synthetic access$getOnSample$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 143
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->onSample:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getSourceDirtyWhileBusy$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;)J
    .locals 2

    .line 143
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->sourceDirtyWhileBusy:J

    return-wide v0
.end method

.method public static final synthetic access$setAcceptedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;J)V
    .locals 0

    .line 143
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->acceptedCount:J

    return-void
.end method

.method public static final synthetic access$setDirty$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Z)V
    .locals 0

    .line 143
    iput-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->dirty:Z

    return-void
.end method

.method public static final synthetic access$setDiscardedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;J)V
    .locals 0

    .line 143
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->discardedCount:J

    return-void
.end method

.method public static final synthetic access$setFailedCount$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;J)V
    .locals 0

    .line 143
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->failedCount:J

    return-void
.end method

.method public static final synthetic access$setInFlight$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Z)V
    .locals 0

    .line 143
    iput-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->inFlight:Z

    return-void
.end method

.method public static final synthetic access$setRequestJob$p(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;Lkotlinx/coroutines/Job;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->requestJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final discardGeometry()V
    .locals 1

    .line 348
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->geometry:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 349
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->geometry:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    .line 350
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->markDirty()V

    :cond_0
    return-void
.end method

.method static final draw$lambda$5(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/ui/graphics/layer/GraphicsLayer;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;JLcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;Landroidx/compose/ui/layout/LayoutCoordinates;)Lkotlin/Unit;
    .locals 10

    .line 209
    instance-of v0, p1, Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->getRecordingRevision()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_1
    iput-object v1, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 210
    invoke-interface {p4}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v7

    const-wide v0, 0x500000001L

    .line 499
    invoke-static {v0, v1}, Landroidx/compose/ui/unit/IntSize;->constructor-impl(J)J

    move-result-wide v8

    .line 210
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;

    move-object v4, p1

    move-object v5, p3

    move-wide v1, p5

    move-object/from16 v3, p7

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;-><init>(JLcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;)V

    move-object v2, p2

    move-object v3, v5

    move-object v4, v7

    move-wide v5, v8

    move-object v7, v0

    invoke-virtual/range {v2 .. v7}, Landroidx/compose/ui/graphics/layer/GraphicsLayer;->record-mL-hObY(Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;JLkotlin/jvm/functions/Function1;)V

    .line 236
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final draw$lambda$5$0(JLcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;
    .locals 18

    move-object/from16 v1, p6

    const-string v0, "$this$record"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v12, 0x7e

    const/4 v13, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-wide/from16 v2, p0

    .line 211
    invoke-static/range {v1 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 212
    invoke-virtual/range {p2 .. p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;->getBounds()Landroidx/compose/ui/geometry/Rect;

    move-result-object v0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x5

    if-ge v2, v3, :cond_4

    const/high16 v3, 0x3f000000    # 0.5f

    const-wide v4, 0xffffffffL

    const/16 v6, 0x20

    if-eqz v2, :cond_3

    const v7, 0x3e99999a    # 0.3f

    const v8, 0x3e4ccccd    # 0.2f

    const/4 v9, 0x1

    if-eq v2, v9, :cond_2

    const/4 v9, 0x2

    const v10, 0x3f4ccccd    # 0.8f

    if-eq v2, v9, :cond_1

    const/4 v7, 0x3

    const v9, 0x3f333333    # 0.7f

    if-eq v2, v7, :cond_0

    .line 451
    invoke-static {v10}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 452
    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    shl-long/2addr v7, v6

    and-long/2addr v9, v4

    or-long/2addr v7, v9

    .line 450
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v7

    goto :goto_1

    .line 447
    :cond_0
    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 448
    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    shl-long/2addr v7, v6

    and-long/2addr v9, v4

    or-long/2addr v7, v9

    .line 446
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v7

    goto :goto_1

    .line 443
    :cond_1
    invoke-static {v10}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 444
    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v10, v7

    shl-long/2addr v8, v6

    and-long/2addr v10, v4

    or-long/2addr v8, v10

    .line 442
    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v7

    goto :goto_1

    .line 439
    :cond_2
    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 440
    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v10, v7

    shl-long/2addr v8, v6

    and-long/2addr v10, v4

    or-long/2addr v8, v10

    .line 438
    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v7

    goto :goto_1

    .line 435
    :cond_3
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 436
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    shl-long/2addr v7, v6

    and-long/2addr v9, v4

    or-long/2addr v7, v9

    .line 434
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v7

    .line 221
    :goto_1
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v9

    .line 454
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v10

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v11

    sub-float/2addr v10, v11

    shr-long v11, v7, v6

    long-to-int v11, v11

    .line 457
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    .line 222
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v10

    .line 458
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v11

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v12

    sub-float/2addr v11, v12

    and-long/2addr v7, v4

    long-to-int v7, v7

    .line 461
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    mul-float/2addr v11, v7

    add-float/2addr v10, v11

    .line 463
    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 464
    invoke-static {v10}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    shl-long/2addr v7, v6

    and-long/2addr v9, v4

    or-long/2addr v7, v9

    .line 462
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v7

    int-to-float v10, v2

    const/high16 v9, 0x3f800000    # 1.0f

    add-float v12, v10, v9

    .line 471
    sget-object v9, Landroidx/compose/ui/graphics/ClipOp;->Companion:Landroidx/compose/ui/graphics/ClipOp$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/graphics/ClipOp$Companion;->getIntersect-rtfAjoo()I

    move-result v14

    .line 474
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v15

    move/from16 p0, v3

    move-wide/from16 v16, v4

    .line 478
    invoke-interface {v15}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getSize-NH-jbRc()J

    move-result-wide v3

    .line 479
    invoke-interface {v15}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v5

    invoke-interface {v5}, Landroidx/compose/ui/graphics/Canvas;->save()V

    .line 481
    :try_start_0
    invoke-interface {v15}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v9

    const/4 v11, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    .line 473
    invoke-interface/range {v9 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->clipRect-N_I0leg(FFFFI)V

    add-float v10, v10, p0

    shr-long v5, v7, v6

    long-to-int v5, v5

    .line 485
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    sub-float/2addr v10, v5

    and-long v7, v7, v16

    long-to-int v5, v7

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    sub-float v5, p0, v5

    .line 488
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v6

    invoke-interface {v6}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v6

    invoke-interface {v6, v10, v5}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->translate(FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 225
    :try_start_1
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v6

    invoke-interface {v6}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getSize-NH-jbRc()J

    move-result-wide v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 227
    :try_start_2
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v8

    invoke-virtual/range {p2 .. p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;->getSize-NH-jbRc()J

    move-result-wide v11

    invoke-interface {v8, v11, v12}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    const/4 v8, 0x0

    move-object/from16 v9, p3

    move-object/from16 v11, p4

    move-object/from16 v12, p5

    .line 228
    invoke-interface {v9, v1, v11, v12, v8}, Lcom/kyant/backdrop/Backdrop;->drawBackdrop(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Lkotlin/jvm/functions/Function1;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 230
    :try_start_3
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v8

    invoke-interface {v8, v6, v7}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 492
    :try_start_4
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v6

    invoke-interface {v6}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v6

    neg-float v7, v10

    neg-float v5, v5

    invoke-interface {v6, v7, v5}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->translate(FF)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 495
    invoke-interface {v15}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v5

    invoke-interface {v5}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 496
    invoke-interface {v15, v3, v4}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    .line 230
    :try_start_5
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2, v6, v7}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    .line 492
    :try_start_6
    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v1

    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getTransform()Landroidx/compose/ui/graphics/drawscope/DrawTransform;

    move-result-object v1

    neg-float v2, v10

    neg-float v5, v5

    invoke-interface {v1, v2, v5}, Landroidx/compose/ui/graphics/drawscope/DrawTransform;->translate(FF)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    .line 495
    invoke-interface {v15}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v1

    invoke-interface {v1}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 496
    invoke-interface {v15, v3, v4}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->setSize-uvyYCjk(J)V

    throw v0

    .line 235
    :cond_4
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final geometryOf-x_KDEd0(Landroidx/compose/ui/layout/LayoutCoordinates;JLandroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;
    .locals 18

    move-object/from16 v0, p1

    move-object/from16 v2, p0

    .line 360
    :try_start_0
    iget-object v2, v2, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->sampleBoundsPx:Lkotlin/jvm/functions/Function1;

    invoke-static/range {p2 .. p3}, Landroidx/compose/ui/geometry/Size;->box-impl(J)Landroidx/compose/ui/geometry/Size;

    move-result-object v3

    invoke-interface {v2, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroidx/compose/ui/geometry/Rect;

    .line 361
    sget-object v2, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v2

    invoke-interface {v0, v2, v3}, Landroidx/compose/ui/layout/LayoutCoordinates;->localToScreen-MK-Hz9U(J)J

    move-result-wide v7

    const/high16 v2, 0x3f800000    # 1.0f

    .line 379
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    const/4 v5, 0x0

    .line 380
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    const/16 v11, 0x20

    shl-long/2addr v3, v11

    const-wide v12, 0xffffffffL

    and-long/2addr v9, v12

    or-long/2addr v3, v9

    .line 378
    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v3

    .line 362
    invoke-interface {v0, v3, v4}, Landroidx/compose/ui/layout/LayoutCoordinates;->localToScreen-MK-Hz9U(J)J

    move-result-wide v9

    .line 383
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    .line 384
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v14, v2

    shl-long/2addr v3, v11

    and-long/2addr v14, v12

    or-long/2addr v3, v14

    .line 382
    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v2

    .line 363
    invoke-interface {v0, v2, v3}, Landroidx/compose/ui/layout/LayoutCoordinates;->localToScreen-MK-Hz9U(J)J

    move-result-wide v2

    shr-long v14, p2, v11

    long-to-int v0, v14

    .line 388
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 364
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const v14, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v4, v4, v14

    if-gtz v4, :cond_0

    move-wide/from16 p0, v2

    const/16 v17, 0x0

    and-long v1, p2, v12

    long-to-int v1, v1

    .line 388
    :try_start_1
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    .line 364
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v14

    if-gtz v2, :cond_1

    .line 388
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    cmpl-float v2, v2, v5

    if-lez v2, :cond_1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    cmpl-float v2, v2, v5

    if-lez v2, :cond_1

    .line 365
    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v14

    if-gtz v2, :cond_1

    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v14

    if-gtz v2, :cond_1

    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v14

    if-gtz v2, :cond_1

    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v14

    if-gtz v2, :cond_1

    .line 402
    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v2

    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v3

    sub-float/2addr v2, v3

    cmpl-float v2, v2, v5

    if-lez v2, :cond_1

    .line 407
    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v2

    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v3

    sub-float/2addr v2, v3

    cmpl-float v2, v2, v5

    if-lez v2, :cond_1

    .line 366
    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v2

    cmpl-float v2, v2, v5

    if-ltz v2, :cond_1

    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v2

    cmpl-float v2, v2, v5

    if-ltz v2, :cond_1

    .line 367
    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v2

    .line 410
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    cmpg-float v0, v2, v0

    if-gtz v0, :cond_1

    .line 367
    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v0

    .line 410
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    shr-long v0, v7, v11

    long-to-int v0, v0

    .line 415
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 368
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v14

    if-gtz v0, :cond_1

    and-long v0, v7, v12

    long-to-int v0, v0

    .line 415
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 368
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v14

    if-gtz v0, :cond_1

    shr-long v0, v9, v11

    long-to-int v0, v0

    .line 415
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 368
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v14

    if-gtz v0, :cond_1

    and-long v0, v9, v12

    long-to-int v0, v0

    .line 415
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 368
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v14

    if-gtz v0, :cond_1

    shr-long v2, p0, v11

    long-to-int v0, v2

    .line 431
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 369
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v14

    if-gtz v0, :cond_1

    and-long v2, p0, v12

    long-to-int v0, v2

    .line 431
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 369
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v14

    if-gtz v0, :cond_1

    .line 370
    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    invoke-interface/range {p4 .. p4}, Landroidx/compose/ui/unit/Density;->getDensity()F

    move-result v13

    invoke-interface/range {p4 .. p4}, Landroidx/compose/ui/unit/Density;->getFontScale()F

    move-result v14

    const/16 v16, 0x0

    move-wide/from16 v11, p0

    move-wide/from16 v4, p2

    move-object/from16 v15, p5

    invoke-direct/range {v3 .. v16}, Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;-><init>(JLandroidx/compose/ui/geometry/Rect;JJJFFLandroidx/compose/ui/unit/LayoutDirection;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v3

    :cond_0
    const/16 v17, 0x0

    :cond_1
    return-object v17

    :catch_0
    const/16 v17, 0x0

    :catch_1
    return-object v17
.end method

.method private final markDirty()V
    .locals 4

    .line 343
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->generation:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->generation:J

    const/4 v0, 0x1

    .line 344
    iput-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->dirty:Z

    return-void
.end method


# virtual methods
.method public draw(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 28

    move-object/from16 v0, p0

    const-string v1, "<this>"

    move-object/from16 v7, p1

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 179
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 181
    iget-object v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->coordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

    if-eqz v1, :cond_6

    invoke-interface {v1}, Landroidx/compose/ui/layout/LayoutCoordinates;->isAttached()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v1, 0x0

    :cond_0
    if-eqz v1, :cond_6

    .line 185
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getDensity()F

    move-result v2

    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getFontScale()F

    move-result v3

    invoke-static {v2, v3}, Landroidx/compose/ui/unit/DensityKt;->Density(FF)Landroidx/compose/ui/unit/Density;

    move-result-object v4

    .line 186
    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->geometryOf-x_KDEd0(Landroidx/compose/ui/layout/LayoutCoordinates;JLandroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    move-result-object v8

    if-nez v8, :cond_1

    .line 187
    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->discardGeometry()V

    return-void

    .line 190
    :cond_1
    iget-object v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->geometry:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    invoke-static {v2, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 191
    iput-object v8, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->geometry:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    .line 192
    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->markDirty()V

    .line 194
    :cond_2
    iget-boolean v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->dirty:Z

    if-eqz v2, :cond_5

    iget-boolean v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->inFlight:Z

    if-nez v2, :cond_5

    const/4 v12, 0x0

    .line 196
    iput-boolean v12, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->dirty:Z

    const/4 v2, 0x1

    .line 197
    iput-boolean v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->inFlight:Z

    .line 198
    iget-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->requestSequence:J

    const-wide/16 v14, 0x1

    add-long/2addr v2, v14

    iput-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->requestSequence:J

    .line 199
    iget-wide v5, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->generation:J

    move-wide v9, v5

    move-object v6, v4

    .line 200
    iget-object v4, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->backdrop:Lcom/kyant/backdrop/Backdrop;

    move-wide/from16 v16, v9

    move-object v10, v8

    .line 201
    iget-wide v8, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->transparentBackground:J

    .line 202
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v18

    .line 203
    iget-object v5, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->sampleLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    if-nez v5, :cond_3

    move-object v5, v0

    check-cast v5, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v5}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireGraphicsContext(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/graphics/GraphicsContext;

    move-result-object v5

    invoke-interface {v5}, Landroidx/compose/ui/graphics/GraphicsContext;->createGraphicsLayer()Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    move-result-object v5

    .line 204
    sget-object v11, Landroidx/compose/ui/graphics/layer/CompositingStrategy;->Companion:Landroidx/compose/ui/graphics/layer/CompositingStrategy$Companion;

    invoke-virtual {v11}, Landroidx/compose/ui/graphics/layer/CompositingStrategy$Companion;->getOffscreen-ke2Ky5w()I

    move-result v11

    invoke-virtual {v5, v11}, Landroidx/compose/ui/graphics/layer/GraphicsLayer;->setCompositingStrategy-Wpw9cng(I)V

    .line 205
    iput-object v5, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->sampleLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    .line 206
    :cond_3
    new-instance v11, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v11}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 208
    :try_start_0
    move-object v13, v0

    check-cast v13, Landroidx/compose/ui/Modifier$Node;

    move-wide/from16 v20, v2

    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda0;

    move-object v3, v11

    move-object v11, v1

    invoke-direct/range {v2 .. v11}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/ui/graphics/layer/GraphicsLayer;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;JLcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;Landroidx/compose/ui/layout/LayoutCoordinates;)V

    move-object v1, v5

    invoke-static {v13, v2}, Landroidx/compose/ui/node/ObserverModifierNodeKt;->observeReads(Landroidx/compose/ui/Modifier$Node;Lkotlin/jvm/functions/Function0;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 245
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->getCoroutineScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v22

    sget-object v24, Lkotlinx/coroutines/CoroutineStart;->UNDISPATCHED:Lkotlinx/coroutines/CoroutineStart;

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;

    const/4 v12, 0x0

    move-object v11, v3

    move-object v7, v4

    move-object v8, v10

    move-wide/from16 v5, v16

    move-wide/from16 v2, v18

    move-wide/from16 v9, v20

    move-object/from16 v4, p0

    invoke-direct/range {v0 .. v12}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$draw$launched$1;-><init>(Landroidx/compose/ui/graphics/layer/GraphicsLayer;JLcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;JLcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    move-object v1, v0

    move-object v0, v4

    move-object/from16 v25, v1

    check-cast v25, Lkotlin/jvm/functions/Function2;

    const/16 v26, 0x1

    const/16 v27, 0x0

    const/16 v23, 0x0

    invoke-static/range {v22 .. v27}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    .line 315
    invoke-interface {v1}, Lkotlinx/coroutines/Job;->isCompleted()Z

    move-result v2

    if-nez v2, :cond_4

    move-object v13, v1

    goto :goto_0

    :cond_4
    const/4 v13, 0x0

    :goto_0
    iput-object v13, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->requestJob:Lkotlinx/coroutines/Job;

    return-void

    .line 238
    :catch_0
    iget-wide v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->failedCount:J

    add-long/2addr v1, v14

    iput-wide v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->failedCount:J

    .line 239
    iput-boolean v12, v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->inFlight:Z

    :cond_5
    return-void

    .line 182
    :cond_6
    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->discardGeometry()V

    return-void
.end method

.method public onDetach()V
    .locals 3

    .line 333
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->markDirty()V

    const/4 v0, 0x0

    .line 334
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->coordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

    .line 335
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->geometry:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    .line 336
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->requestJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2, v0}, Lkotlinx/coroutines/Job;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 337
    :cond_0
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->requestJob:Lkotlinx/coroutines/Job;

    .line 338
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->sampleLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    if-eqz v1, :cond_1

    move-object v2, p0

    check-cast v2, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v2}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireGraphicsContext(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/graphics/GraphicsContext;

    move-result-object v2

    invoke-interface {v2, v1}, Landroidx/compose/ui/graphics/GraphicsContext;->releaseGraphicsLayer(Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V

    .line 339
    :cond_1
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->sampleLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    return-void
.end method

.method public onGloballyPositioned(Landroidx/compose/ui/layout/LayoutCoordinates;)V
    .locals 1

    const-string v0, "coordinates"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 328
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->coordinates:Landroidx/compose/ui/layout/LayoutCoordinates;

    .line 329
    check-cast p0, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    return-void
.end method

.method public bridge onMeasureResultChanged()V
    .locals 0

    .line 143
    invoke-super {p0}, Landroidx/compose/ui/node/DrawModifierNode;->onMeasureResultChanged()V

    return-void
.end method

.method public onObservedReadsChanged()V
    .locals 4

    .line 319
    iget-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->inFlight:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->sourceDirtyWhileBusy:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->sourceDirtyWhileBusy:J

    :cond_0
    const/4 v0, 0x1

    .line 323
    iput-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->dirty:Z

    .line 324
    check-cast p0, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    return-void
.end method

.method public final update-RPmYEkk(Lcom/kyant/backdrop/Backdrop;JLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kyant/backdrop/Backdrop;",
            "J",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/geometry/Size;",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSample;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sampleBoundsPx"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSample"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->backdrop:Lcom/kyant/backdrop/Backdrop;

    if-ne v0, p1, :cond_0

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->transparentBackground:J

    invoke-static {v0, v1, p2, p3}, Landroidx/compose/ui/graphics/Color;->equals-impl0(JJ)Z

    move-result v0

    if-nez v0, :cond_1

    .line 169
    :cond_0
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->markDirty()V

    .line 171
    :cond_1
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->backdrop:Lcom/kyant/backdrop/Backdrop;

    .line 172
    iput-wide p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->transparentBackground:J

    .line 173
    iput-object p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->sampleBoundsPx:Lkotlin/jvm/functions/Function1;

    .line 174
    iput-object p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->onSample:Lkotlin/jvm/functions/Function1;

    .line 175
    check-cast p0, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    return-void
.end method
