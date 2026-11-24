.class public final Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;
.super Ljava/lang/Object;
.source "GlassDockMotion.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGlassDockMotion.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GlassDockMotion.kt\ncom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion\n+ 2 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 3 SnapshotFloatState.kt\nandroidx/compose/runtime/PrimitiveSnapshotStateKt__SnapshotFloatStateKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,262:1\n85#2:263\n117#2,2:264\n85#2:269\n117#2,2:270\n80#3:266\n113#3,2:267\n1#4:272\n*S KotlinDebug\n*F\n+ 1 GlassDockMotion.kt\ncom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion\n*L\n32#1:263\n32#1:264,2\n53#1:269\n53#1:270,2\n51#1:266\n51#1:267,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0010\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0010\u0006\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001:\u0001lB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J;\u0010B\u001a\u00020,2\u0006\u0010C\u001a\u00020\u00032\u0006\u0010D\u001a\u00020,2\u0006\u0010E\u001a\u00020,2\u0008\u0008\u0002\u00109\u001a\u0002082\n\u0008\u0002\u0010F\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008G\u0010HJK\u0010I\u001a\u00020J2\u0006\u0010K\u001a\u00020,2\u0006\u0010C\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u00032\u0006\u0010D\u001a\u00020,2\u0006\u0010E\u001a\u00020,2\u0008\u0008\u0002\u00109\u001a\u0002082\n\u0008\u0002\u0010F\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008L\u0010MJ9\u0010N\u001a\u00020J2\u0006\u0010K\u001a\u00020,2\u0006\u0010O\u001a\u0002082\u0006\u0010D\u001a\u00020,2\u0006\u0010E\u001a\u00020,2\n\u0008\u0002\u0010F\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008P\u0010QJ&\u0010R\u001a\u00020J2\u0006\u0010K\u001a\u00020,2\u0006\u0010C\u001a\u00020\u00032\u0006\u0010D\u001a\u00020,2\u0006\u0010E\u001a\u00020,J\'\u0010S\u001a\u00020J2\u0006\u0010C\u001a\u00020\u00032\u0006\u0010D\u001a\u00020,2\n\u0008\u0002\u0010E\u001a\u0004\u0018\u00010,\u00a2\u0006\u0002\u0010TJ\u0016\u0010U\u001a\u00020J2\u0006\u0010C\u001a\u00020\u00032\u0006\u0010D\u001a\u00020,J\u000e\u0010V\u001a\u00020\u001b2\u0006\u0010W\u001a\u00020\u0003J\u0016\u0010X\u001a\u00020J2\u0006\u0010Y\u001a\u00020Z2\u0006\u0010W\u001a\u00020\u0003J\u0018\u0010[\u001a\u00020J2\u0006\u0010\\\u001a\u00020*2\u0006\u0010W\u001a\u00020\u0003H\u0002J\u0008\u0010]\u001a\u00020JH\u0002J\u0010\u0010^\u001a\u00020J2\u0006\u0010C\u001a\u00020\u0003H\u0002J\u0016\u0010V\u001a\u00020\u001b2\u0006\u0010f\u001a\u00020\u001b2\u0006\u0010W\u001a\u00020\u0003J&\u0010g\u001a\u00020J2\u0006\u0010h\u001a\u00020i2\u0006\u0010W\u001a\u00020\u00032\u0006\u0010j\u001a\u00020\u001b2\u0006\u0010f\u001a\u00020\u001bJ\u0010\u0010k\u001a\u00020J2\u0006\u0010j\u001a\u00020\u001bH\u0002R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0011\u0010\u000c\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\tR\u0011\u0010\u000e\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\tR\u0011\u0010\u0010\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\tR\u0011\u0010\u0012\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\tR\u0011\u0010\u0014\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\tR\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0018\u001a\u00020\u00078F\u00a2\u0006\u0006\u001a\u0004\u0008\u0019\u0010\tR+\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\u001a\u001a\u00020\u001b8F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008!\u0010\"\u001a\u0004\u0008\u001d\u0010\u001e\"\u0004\u0008\u001f\u0010 R\u000e\u0010#\u001a\u00020$X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010(\u001a\u0008\u0012\u0004\u0012\u00020*0)X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010-\u001a\u0004\u0018\u00010,X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010.R\u0012\u0010/\u001a\u0004\u0018\u00010,X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010.R\u000e\u00100\u001a\u00020\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R+\u00102\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u00038F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u00086\u00107\u001a\u0004\u00083\u00104\"\u0004\u00085\u0010\u0005R+\u00109\u001a\u0002082\u0006\u0010\u001a\u001a\u0002088F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008>\u0010\"\u001a\u0004\u0008:\u0010;\"\u0004\u0008<\u0010=R\u0013\u0010?\u001a\u0004\u0018\u00010,8F\u00a2\u0006\u0006\u001a\u0004\u0008@\u0010AR$\u0010`\u001a\u00020\u00032\u0006\u0010_\u001a\u00020\u0003@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008a\u00104\"\u0004\u0008b\u0010\u0005R\u0011\u0010c\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008d\u00104R\u0011\u0010e\u001a\u00020\u001b8F\u00a2\u0006\u0006\u001a\u0004\u0008e\u0010\u001e\u00ca\u0001\u000c\u0008n\u0012\u0008\u0008o\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006m"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;",
        "",
        "initialPosition",
        "",
        "<init>",
        "(F)V",
        "position",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;",
        "getPosition",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;",
        "lift",
        "getLift",
        "swell",
        "getSwell",
        "pull",
        "getPull",
        "jelly",
        "getJelly",
        "glow",
        "getGlow",
        "glowSpread",
        "getGlowSpread",
        "parentMotion",
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;",
        "parentTranslation",
        "getParentTranslation",
        "<set-?>",
        "",
        "dropping",
        "getDropping",
        "()Z",
        "setDropping",
        "(Z)V",
        "dropping$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "dragDeformation",
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;",
        "deformationInteraction",
        "lastDeformationTarget",
        "previouslyHeld",
        "inputClock",
        "Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;",
        "nextEpoch",
        "",
        "requestedEpoch",
        "Ljava/lang/Long;",
        "activeEpoch",
        "inputHeld",
        "inputDragging",
        "requestedPosition",
        "getRequestedPosition",
        "()F",
        "setRequestedPosition",
        "requestedPosition$delegate",
        "Landroidx/compose/runtime/MutableFloatState;",
        "Landroidx/compose/ui/geometry/Offset;",
        "glowAt",
        "getGlowAt-F1C5BW0",
        "()J",
        "setGlowAt-k-4lQ0M",
        "(J)V",
        "glowAt$delegate",
        "appliedPressEpoch",
        "getAppliedPressEpoch",
        "()Ljava/lang/Long;",
        "press",
        "target",
        "receivedNanos",
        "sampleUptimeMillis",
        "fingerXDp",
        "press-Fgt4K4Q",
        "(FJJJLjava/lang/Float;)J",
        "drag",
        "",
        "epoch",
        "drag-jzz79k0",
        "(JFFJJJLjava/lang/Float;)V",
        "trackGlow",
        "at",
        "trackGlow-YqVAtuI",
        "(JJJJLjava/lang/Float;)V",
        "release",
        "cancel",
        "(FJLjava/lang/Long;)V",
        "select",
        "needsFrame",
        "scaleFactor",
        "advanceFrame",
        "frame",
        "Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;",
        "applyInput",
        "input",
        "lowerAccessories",
        "cancelPhysicalInput",
        "value",
        "distancePerPosition",
        "getDistancePerPosition",
        "setDistancePerPosition",
        "stretchY",
        "getStretchY",
        "isRunning",
        "dragging",
        "advance",
        "dt",
        "",
        "held",
        "finish",
        "Input",
        "SleepyDYYT:runtime",
        "Landroidx/compose/runtime/internal/StabilityInferred;",
        "parameters"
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
.field public static final $stable:I = 0x8


# instance fields
.field private activeEpoch:Ljava/lang/Long;

.field private deformationInteraction:Z

.field private distancePerPosition:F

.field private final dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

.field private final dropping$delegate:Landroidx/compose/runtime/MutableState;

.field private final glow:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

.field private final glowAt$delegate:Landroidx/compose/runtime/MutableState;

.field private final glowSpread:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

.field private final inputClock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;",
            ">;"
        }
    .end annotation
.end field

.field private inputDragging:Z

.field private inputHeld:Z

.field private final jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

.field private lastDeformationTarget:F

.field private final lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

.field private nextEpoch:J

.field private final parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

.field private final position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

.field private previouslyHeld:Z

.field private final pull:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

.field private requestedEpoch:Ljava/lang/Long;

.field private final requestedPosition$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final swell:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(F)V
    .locals 11

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-wide/16 v2, 0x0

    move v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    .line 24
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    .line 25
    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->swell:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    .line 26
    new-instance v4, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    invoke-direct/range {v4 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->pull:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    .line 27
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const-wide v2, 0x3f689374bc6a7efaL    # 0.003

    const/4 v0, 0x0

    invoke-direct {p1, v0, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FD)V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    .line 28
    new-instance v4, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-direct/range {v4 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glow:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    .line 29
    new-instance v5, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glowSpread:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    .line 30
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    invoke-direct {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;-><init>()V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    const/4 p1, 0x0

    .line 32
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {p1, v2, v3, v2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dropping$delegate:Landroidx/compose/runtime/MutableState;

    .line 33
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    const/4 v4, 0x1

    invoke-direct {p1, v0, v4, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;-><init>(FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    .line 35
    iput v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lastDeformationTarget:F

    .line 45
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;-><init>(Lkotlin/jvm/functions/Function1;)V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputClock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    .line 51
    invoke-static {v1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->requestedPosition$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 53
    sget-object p1, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Offset;->box-impl(J)Landroidx/compose/ui/geometry/Offset;

    move-result-object p1

    invoke-static {p1, v2, v3, v2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glowAt$delegate:Landroidx/compose/runtime/MutableState;

    return-void
.end method

.method static final advanceFrame$lambda$0(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;FD)Lkotlin/Unit;
    .locals 6

    .line 110
    iget-boolean v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputHeld:Z

    iget-boolean v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputDragging:Z

    move-object v0, p0

    move v3, p1

    move-wide v1, p2

    invoke-virtual/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->advance(DFZZ)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final advanceFrame$lambda$1(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;FLcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 111
    invoke-direct {p0, p2, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->applyInput(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;F)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final applyInput(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;F)V
    .locals 7

    .line 117
    instance-of v0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 118
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->getEpoch()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->activeEpoch:Ljava/lang/Long;

    .line 119
    iput-boolean v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputHeld:Z

    .line 120
    iput-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputDragging:Z

    .line 121
    invoke-virtual {p0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setDropping(Z)V

    .line 123
    iput-boolean v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->previouslyHeld:Z

    .line 124
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->beginDirect()V

    .line 125
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->getGlowAt-F1C5BW0()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setGlowAt-k-4lQ0M(J)V

    .line 126
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->getTarget()F

    move-result p1

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getTravelSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 127
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getLiftSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 128
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->swell:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getPressSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 129
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glowSpread:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 130
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glow:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getGlowInSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    goto/16 :goto_0

    .line 132
    :cond_0
    instance-of v0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;

    if-eqz v0, :cond_1

    .line 133
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->activeEpoch:Ljava/lang/Long;

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->getEpoch()J

    move-result-wide v3

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, v3

    if-nez v0, :cond_3

    .line 134
    iput-boolean v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputDragging:Z

    .line 135
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->getGlowAt-F1C5BW0()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setGlowAt-k-4lQ0M(J)V

    .line 136
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->pull:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->getPull()F

    move-result v1

    sget-object v2, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getTrackSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 137
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->getTarget()F

    move-result p1

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;->getFollowSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    goto :goto_0

    .line 139
    :cond_1
    instance-of v0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;

    if-eqz v0, :cond_2

    .line 140
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->activeEpoch:Ljava/lang/Long;

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->getEpoch()J

    move-result-wide v1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_3

    .line 141
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->getAt-F1C5BW0()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setGlowAt-k-4lQ0M(J)V

    goto :goto_0

    .line 143
    :cond_2
    instance-of v0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Release;

    if-eqz v0, :cond_5

    .line 144
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->activeEpoch:Ljava/lang/Long;

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Release;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Release;->getEpoch()J

    move-result-wide v3

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v0, v5, v3

    if-eqz v0, :cond_4

    :cond_3
    return-void

    :cond_4
    const/4 v0, 0x0

    .line 145
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->activeEpoch:Ljava/lang/Long;

    .line 146
    iput-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputHeld:Z

    .line 147
    iput-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputDragging:Z

    .line 148
    invoke-virtual {p0, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setDropping(Z)V

    .line 149
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Release;->getTarget()F

    move-result p1

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getTravelSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 150
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lowerAccessories()V

    goto :goto_0

    .line 152
    :cond_5
    instance-of v0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Cancel;

    if-eqz v0, :cond_6

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Cancel;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Cancel;->getTarget()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->cancelPhysicalInput(F)V

    goto :goto_0

    .line 153
    :cond_6
    instance-of v0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Selection;

    if-eqz v0, :cond_7

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Selection;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Selection;->getTarget()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->cancelPhysicalInput(F)V

    .line 157
    :goto_0
    iget-boolean v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputHeld:Z

    iget-boolean v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputDragging:Z

    const-wide/16 v1, 0x0

    move-object v0, p0

    move v3, p2

    invoke-virtual/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->advance(DFZZ)V

    return-void

    .line 116
    :cond_7
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0
.end method

.method public static synthetic cancel$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;FJLjava/lang/Long;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 90
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->cancel(FJLjava/lang/Long;)V

    return-void
.end method

.method private final cancelPhysicalInput(F)V
    .locals 2

    const/4 v0, 0x0

    .line 168
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->activeEpoch:Ljava/lang/Long;

    const/4 v0, 0x0

    .line 169
    iput-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputHeld:Z

    .line 170
    iput-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputDragging:Z

    .line 171
    invoke-virtual {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setDropping(Z)V

    .line 172
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getTravelSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 173
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getLiftSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 174
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lowerAccessories()V

    return-void
.end method

.method public static synthetic drag-jzz79k0$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;JFFJJJLjava/lang/Float;ILjava/lang/Object;)V
    .locals 14

    and-int/lit8 v0, p12, 0x20

    if-eqz v0, :cond_0

    .line 68
    sget-object v0, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v0

    move-wide v11, v0

    goto :goto_0

    :cond_0
    move-wide/from16 v11, p9

    :goto_0
    and-int/lit8 v0, p12, 0x40

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    move-object v13, v0

    goto :goto_1

    :cond_1
    move-object/from16 v13, p11

    :goto_1
    move-object v2, p0

    move-wide v3, p1

    move/from16 v5, p3

    move/from16 v6, p4

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    .line 67
    invoke-virtual/range {v2 .. v13}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->drag-jzz79k0(JFFJJJLjava/lang/Float;)V

    return-void
.end method

.method private final finish(Z)V
    .locals 5

    .line 248
    iput-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->previouslyHeld:Z

    .line 249
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 250
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 251
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->swell:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    if-eqz p1, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    invoke-virtual {v0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 252
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->pull:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result v3

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    invoke-virtual {v0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 253
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 254
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    iget-object v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result v3

    iget v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->distancePerPosition:F

    mul-float/2addr v3, v4

    invoke-virtual {v0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->reset(F)V

    const/4 v0, 0x0

    .line 255
    iput-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->deformationInteraction:Z

    .line 256
    iget-object v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result v3

    iput v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lastDeformationTarget:F

    .line 257
    iget-object v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glow:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    if-eqz p1, :cond_3

    move v2, v1

    :cond_3
    invoke-virtual {v3, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 258
    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glowSpread:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    if-eqz p1, :cond_4

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result v1

    :cond_4
    invoke-virtual {v2, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 259
    invoke-virtual {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setDropping(Z)V

    return-void
.end method

.method static final inputClock$lambda$0(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    instance-of p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;

    return p0
.end method

.method private final lowerAccessories()V
    .locals 4

    .line 161
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->pull:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getPressSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 162
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glow:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getGlowOutSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 163
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glowSpread:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getGlowOutSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    .line 164
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->swell:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getPressSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    return-void
.end method

.method public static synthetic press-Fgt4K4Q$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;FJJJLjava/lang/Float;ILjava/lang/Object;)J
    .locals 11

    and-int/lit8 v0, p9, 0x8

    if-eqz v0, :cond_0

    .line 57
    sget-object v0, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v0

    move-wide v8, v0

    goto :goto_0

    :cond_0
    move-wide/from16 v8, p6

    :goto_0
    and-int/lit8 v0, p9, 0x10

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    move-object v10, v0

    goto :goto_1

    :cond_1
    move-object/from16 v10, p8

    :goto_1
    move-object v2, p0

    move v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-virtual/range {v2 .. v10}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->press-Fgt4K4Q(FJJJLjava/lang/Float;)J

    move-result-wide p0

    return-wide p0
.end method

.method private final setGlowAt-k-4lQ0M(J)V
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glowAt$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/Offset;->box-impl(J)Landroidx/compose/ui/geometry/Offset;

    move-result-object p1

    .line 270
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private final setRequestedPosition(F)V
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->requestedPosition$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 267
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method public static synthetic trackGlow-YqVAtuI$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;JJJJLjava/lang/Float;ILjava/lang/Object;)V
    .locals 11

    and-int/lit8 v0, p10, 0x10

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move-object v10, v0

    goto :goto_0

    :cond_0
    move-object/from16 v10, p9

    :goto_0
    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    .line 75
    invoke-virtual/range {v1 .. v10}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->trackGlow-YqVAtuI(JJJJLjava/lang/Float;)V

    return-void
.end method


# virtual methods
.method public final advance(DFZZ)V
    .locals 9

    const/4 v0, 0x0

    cmpg-float v1, p3, v0

    if-gtz v1, :cond_0

    .line 199
    invoke-direct {p0, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->finish(Z)V

    return-void

    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p4, :cond_1

    .line 202
    iget-boolean v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->previouslyHeld:Z

    if-nez v3, :cond_1

    if-nez p5, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    if-eqz v3, :cond_2

    .line 207
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->beginDirect()V

    const-wide/16 p1, 0x0

    goto :goto_1

    :cond_2
    float-to-double v3, p3

    div-double/2addr p1, v3

    :goto_1
    move-wide v4, p1

    .line 208
    iput-boolean p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->previouslyHeld:Z

    .line 209
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result p1

    iget p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lastDeformationTarget:F

    cmpg-float p1, p1, p2

    if-eqz p1, :cond_3

    if-nez p4, :cond_3

    if-nez p5, :cond_3

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->getDropping()Z

    move-result p1

    if-nez p1, :cond_3

    iget-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->deformationInteraction:Z

    if-nez p1, :cond_3

    .line 210
    iput-boolean v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->deformationInteraction:Z

    .line 211
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    iget-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result p2

    iget p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->distancePerPosition:F

    mul-float/2addr p2, p3

    invoke-virtual {p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->reset(F)V

    .line 212
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 214
    :cond_3
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result p1

    iput p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lastDeformationTarget:F

    if-nez p4, :cond_4

    if-nez p5, :cond_4

    .line 215
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->getDropping()Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    iget-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->deformationInteraction:Z

    if-nez p1, :cond_5

    .line 216
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    iget-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getValue()F

    move-result p2

    iget p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->distancePerPosition:F

    mul-float/2addr p2, p3

    invoke-virtual {p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->reset(F)V

    .line 217
    iput-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->deformationInteraction:Z

    .line 219
    :cond_5
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    .line 220
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    .line 221
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->swell:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    .line 222
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->pull:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    .line 223
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glow:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    .line 224
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glowSpread:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    .line 226
    iget p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->distancePerPosition:F

    cmpg-float p1, p1, v0

    if-eqz p1, :cond_6

    iget-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->deformationInteraction:Z

    if-eqz p1, :cond_6

    .line 227
    iget-object v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result p1

    iget p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->distancePerPosition:F

    mul-float v6, p1, p2

    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getValue()F

    move-result v8

    move v7, p5

    invoke-virtual/range {v3 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->advance(DFZF)V

    .line 228
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    iget-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getX()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 229
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    iget-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getVelocity()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->setVelocity$SleepyDYYT_runtime(F)V

    .line 230
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    iget-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->isRunning()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->setRunning$SleepyDYYT_runtime(Z)V

    .line 231
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->isRunning()Z

    move-result p1

    if-nez p1, :cond_7

    if-nez p4, :cond_7

    if-nez v7, :cond_7

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->getDropping()Z

    move-result p1

    if-nez p1, :cond_7

    iput-boolean v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->deformationInteraction:Z

    goto :goto_2

    .line 232
    :cond_6
    iget-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->deformationInteraction:Z

    if-nez p1, :cond_7

    .line 233
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    iget-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result p2

    iget p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->distancePerPosition:F

    mul-float/2addr p2, p3

    invoke-virtual {p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->reset(F)V

    .line 234
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    .line 238
    :cond_7
    :goto_2
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->getDropping()Z

    move-result p1

    if-eqz p1, :cond_9

    if-nez p4, :cond_9

    .line 239
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result p1

    iget-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getValue()F

    move-result p2

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const p2, 0x3d23d70a    # 0.04f

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_9

    .line 240
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getValue()F

    move-result p1

    const p2, 0x3f79999a    # 0.975f

    cmpl-float p1, p1, p2

    if-gez p1, :cond_8

    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result p1

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getValue()F

    move-result p1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_9

    .line 241
    :cond_8
    invoke-virtual {p0, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setDropping(Z)V

    .line 242
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object p1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getLiftSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    :cond_9
    return-void
.end method

.method public final advanceFrame(Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;F)V
    .locals 3

    const-string v0, "frame"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    invoke-virtual {v0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->advanceFrame(Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;F)V

    .line 109
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputClock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda1;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;F)V

    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda2;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;F)V

    invoke-virtual {v0, p1, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->advance(Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final cancel(FJLjava/lang/Long;)V
    .locals 2

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->requestedEpoch:Ljava/lang/Long;

    .line 92
    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setRequestedPosition(F)V

    .line 93
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputClock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Cancel;

    invoke-direct {v1, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Cancel;-><init>(F)V

    invoke-virtual {v0, v1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    .line 94
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    invoke-virtual {p0, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->cancel(J)V

    return-void
.end method

.method public final drag-jzz79k0(JFFJJJLjava/lang/Float;)V
    .locals 9

    .line 69
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->requestedEpoch:Ljava/lang/Long;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-eqz v0, :cond_1

    :cond_0
    return-void

    .line 70
    :cond_1
    invoke-direct {p0, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setRequestedPosition(F)V

    .line 71
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputClock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;

    const/4 v8, 0x0

    move-wide v2, p1

    move v4, p3

    move v5, p4

    move-wide/from16 v6, p9

    invoke-direct/range {v1 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;-><init>(JFFJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static/range {p7 .. p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {v0, v1, p5, p6, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    .line 72
    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    move-wide v3, p1

    move-wide v6, p5

    move-object/from16 v5, p11

    invoke-virtual/range {v2 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->move(JLjava/lang/Float;J)V

    return-void
.end method

.method public final getAppliedPressEpoch()Ljava/lang/Long;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->activeEpoch:Ljava/lang/Long;

    return-object p0
.end method

.method public final getDistancePerPosition()F
    .locals 0

    .line 178
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->distancePerPosition:F

    return p0
.end method

.method public final getDropping()Z
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dropping$delegate:Landroidx/compose/runtime/MutableState;

    check-cast p0, Landroidx/compose/runtime/State;

    .line 263
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final getGlow()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glow:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final getGlowAt-F1C5BW0()J
    .locals 2

    .line 53
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glowAt$delegate:Landroidx/compose/runtime/MutableState;

    check-cast p0, Landroidx/compose/runtime/State;

    .line 269
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getGlowSpread()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glowSpread:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final getJelly()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final getLift()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final getParentTranslation()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->getTranslation()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    move-result-object p0

    return-object p0
.end method

.method public final getPosition()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final getPull()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->pull:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final getRequestedPosition()F
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->requestedPosition$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 266
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method public final getStretchY()F
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getValue()F

    move-result p0

    invoke-virtual {v0, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalDeformation(F)F

    move-result p0

    return p0
.end method

.method public final getSwell()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->swell:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final isRunning()Z
    .locals 1

    .line 190
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->getDropping()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->lift:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->swell:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 191
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->pull:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glow:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->glowSpread:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->getParentTranslation()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final needsFrame(F)Z
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputClock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->getHasPending()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->needsFrame()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputDragging:Z

    invoke-virtual {p0, v0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->needsFrame(ZF)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final needsFrame(ZF)Z
    .locals 0

    .line 194
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->isRunning()Z

    move-result p0

    if-nez p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    cmpl-float p0, p2, p0

    if-gtz p0, :cond_1

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final press-Fgt4K4Q(FJJJLjava/lang/Float;)J
    .locals 11

    .line 59
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->nextEpoch:J

    const-wide/16 v2, 0x1

    add-long v5, v0, v2

    iput-wide v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->nextEpoch:J

    .line 60
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->requestedEpoch:Ljava/lang/Long;

    .line 61
    invoke-direct/range {p0 .. p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setRequestedPosition(F)V

    .line 62
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputClock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v4, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;

    const/4 v10, 0x0

    move v7, p1

    move-wide/from16 v8, p6

    invoke-direct/range {v4 .. v10}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;-><init>(JFJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, v4, p2, p3, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    .line 63
    iget-object v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    move-wide v8, p2

    move-object/from16 v7, p8

    invoke-virtual/range {v4 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->press(JLjava/lang/Float;J)V

    return-wide v5
.end method

.method public final release(JFJJ)V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->requestedEpoch:Ljava/lang/Long;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-eqz v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    .line 84
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->requestedEpoch:Ljava/lang/Long;

    .line 85
    invoke-direct {p0, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setRequestedPosition(F)V

    .line 86
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputClock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Release;

    invoke-direct {v1, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Release;-><init>(JF)V

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {v0, v1, p4, p5, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    .line 87
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    invoke-virtual {p0, p1, p2, p4, p5}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->release(JJ)V

    return-void
.end method

.method public final select(FJ)V
    .locals 8

    const/4 v0, 0x0

    .line 98
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->requestedEpoch:Ljava/lang/Long;

    .line 99
    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->setRequestedPosition(F)V

    .line 100
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputClock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Selection;

    invoke-direct {v2, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Selection;-><init>(F)V

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-wide v3, p2

    invoke-static/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue$default(Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;Ljava/lang/Object;JLjava/lang/Long;ILjava/lang/Object;)V

    .line 101
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    invoke-virtual {p0, v3, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->cancel(J)V

    return-void
.end method

.method public final setDistancePerPosition(F)V
    .locals 3

    .line 180
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v1, v1, v2

    const/4 v2, 0x0

    if-gtz v1, :cond_0

    cmpg-float v0, v0, v2

    if-nez v0, :cond_1

    :cond_0
    const/4 p1, 0x0

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    goto :goto_0

    :cond_2
    move p1, v2

    .line 181
    :goto_0
    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->distancePerPosition:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_3

    return-void

    .line 182
    :cond_3
    iput p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->distancePerPosition:F

    .line 183
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dragDeformation:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->position:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result v1

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->reset(F)V

    .line 184
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->jelly:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p0, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    return-void
.end method

.method public final setDropping(Z)V
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->dropping$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 264
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final trackGlow-YqVAtuI(JJJJLjava/lang/Float;)V
    .locals 13

    .line 77
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->requestedEpoch:Ljava/lang/Long;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-eqz v0, :cond_1

    :cond_0
    return-void

    .line 78
    :cond_1
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->inputClock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;

    const/4 v6, 0x0

    move-wide v2, p1

    move-wide/from16 v4, p3

    invoke-direct/range {v1 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;-><init>(JJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static/range {p7 .. p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    move-wide/from16 v11, p5

    invoke-virtual {v0, v1, v11, v12, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    .line 79
    iget-object v7, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->parentMotion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;

    move-wide v8, p1

    move-object/from16 v10, p9

    invoke-virtual/range {v7 .. v12}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->move(JLjava/lang/Float;J)V

    return-void
.end method
