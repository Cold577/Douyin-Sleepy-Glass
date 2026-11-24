.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;
.super Ljava/lang/Object;
.source "LiquidGlassSuperellipse.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;,
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;,
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;,
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;,
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;,
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;,
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;,
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;,
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u008a\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0012\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\t[\\]^_`abcB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\'\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u00072\u0006\u0010\u001b\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u001c\u001a\u00020\u0007H\u0000\u00a2\u0006\u0002\u0008\u001dJ\u001c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020 0\u001f2\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$J\u001c\u0010%\u001a\u0008\u0012\u0004\u0012\u00020 0\u001f2\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$J\u001e\u0010&\u001a\u00020\u00192\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010\'\u001a\u00020(J\u0016\u0010)\u001a\u00020*2\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$J(\u0010+\u001a\u00020\u00072\u0006\u0010,\u001a\u00020\u00072\u0006\u0010-\u001a\u00020\u00072\u0006\u0010.\u001a\u00020\u00072\u0006\u0010/\u001a\u00020\u0007H\u0002J\u0018\u00100\u001a\u00020(2\u0006\u00101\u001a\u00020(2\u0006\u00102\u001a\u00020(H\u0002J\u0010\u00103\u001a\u00020(2\u0006\u0010\u001a\u001a\u00020(H\u0002J\u0010\u00104\u001a\u00020\u00052\u0006\u00105\u001a\u00020\u0007H\u0002J \u00106\u001a\u00020\u00072\u0006\u00107\u001a\u00020\u00072\u0006\u00108\u001a\u00020\u00072\u0006\u00109\u001a\u00020\u0007H\u0002J \u0010:\u001a\u00020(2\u0006\u0010\u001a\u001a\u00020(2\u0006\u0010\u001b\u001a\u00020(2\u0006\u0010;\u001a\u00020\u0007H\u0002J \u0010<\u001a\u00020=2\u0006\u0010>\u001a\u00020(2\u0006\u0010\u001a\u001a\u00020\u00072\u0006\u0010?\u001a\u00020\u0007H\u0002J(\u0010@\u001a\u00020A2\u0006\u0010>\u001a\u00020(2\u0006\u0010B\u001a\u00020(2\u0006\u0010C\u001a\u00020D2\u0006\u0010E\u001a\u00020(H\u0002J\u0018\u0010F\u001a\u00020\u00192\u0006\u0010G\u001a\u00020=2\u0006\u0010H\u001a\u00020(H\u0002J\"\u0010I\u001a\u00020\u00192\u0006\u0010G\u001a\u00020A2\u0006\u0010H\u001a\u00020(2\u0008\u0008\u0002\u0010J\u001a\u00020\u0019H\u0002J\u0016\u0010K\u001a\u0008\u0012\u0004\u0012\u00020 0\u001f2\u0006\u0010G\u001a\u00020*H\u0002J.\u0010L\u001a\u00020M2\u000c\u0010N\u001a\u0008\u0012\u0004\u0012\u00020 0O2\u0006\u0010G\u001a\u00020A2\u0006\u0010P\u001a\u00020\u00192\u0006\u0010Q\u001a\u00020(H\u0002J6\u0010R\u001a\u00020M2\u000c\u0010N\u001a\u0008\u0012\u0004\u0012\u00020 0O2\u0006\u0010G\u001a\u00020=2\u0006\u0010P\u001a\u00020\u00192\u0006\u00103\u001a\u00020\u00192\u0006\u0010S\u001a\u00020TH\u0002J\u001b\u0010U\u001a\u0008\u0012\u0004\u0012\u00020(0V2\u0006\u0010G\u001a\u00020=H\u0002\u00a2\u0006\u0002\u0010WJ\u001b\u0010X\u001a\u0008\u0012\u0004\u0012\u00020(0V2\u0006\u0010G\u001a\u00020=H\u0002\u00a2\u0006\u0002\u0010WJ\u0010\u0010Y\u001a\u00020\u00052\u0006\u0010Z\u001a\u00020\u0007H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008e\u0012\u0008\u0008f\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006d"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;",
        "",
        "<init>",
        "()V",
        "kPrecomputedVariables",
        "",
        "kMinRatio",
        "",
        "kFirstStepInverse",
        "kFirstMaxRatio",
        "kFirstNumRecords",
        "",
        "kSecondStepInverse",
        "kSecondMaxRatio",
        "kThirdNSlope",
        "kThirdKxjSlope",
        "kNumRecords",
        "kBezierFactors",
        "kBezierNumRecords",
        "kBezierStep",
        "kBezierMinN",
        "kBezierMaxN",
        "kGapFactor",
        "kEhCloseEnough",
        "scalarNearlyEqual",
        "",
        "a",
        "b",
        "tolerance",
        "scalarNearlyEqual$SleepyDYYT_runtime",
        "buildPath",
        "",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
        "bounds",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;",
        "radii",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;",
        "buildUnscaledPath",
        "contains",
        "point",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;",
        "makeBoundsRadii",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;",
        "split",
        "left",
        "right",
        "ratioLeft",
        "ratioRight",
        "replanceNaNWithDefault",
        "input",
        "defaultSize",
        "flip",
        "computeNAndXj",
        "ratio",
        "clamp",
        "value",
        "low",
        "high",
        "findCircleCenter",
        "r",
        "computeOctant",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;",
        "center",
        "radius",
        "computeQuadrant",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;",
        "corner",
        "inRadii",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;",
        "sign",
        "octantContains",
        "param",
        "p",
        "cornerContains",
        "checkQuadrant",
        "dispatch",
        "addQuadrant",
        "",
        "ops",
        "",
        "reverse",
        "scaleSign",
        "addOctant",
        "externalTransform",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;",
        "superellipseArcPoints",
        "",
        "(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;)[Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;",
        "circularArcPoints",
        "superellipseBezierFactors",
        "n",
        "Vec",
        "Size2",
        "Rect2",
        "Mat4",
        "Radii",
        "Octant",
        "Quadrant",
        "SuperellipseParam",
        "PathOp",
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
.field public static final $stable:I = 0x0

.field public static final INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;

.field private static final kBezierFactors:[F

.field private static final kBezierMaxN:F = 15.0f

.field private static final kBezierMinN:F = 2.0f

.field private static final kBezierNumRecords:I = 0xe

.field private static final kBezierStep:F = 1.0f

.field public static final kEhCloseEnough:F = 0.001f

.field private static final kFirstMaxRatio:F = 2.5f

.field private static final kFirstNumRecords:I = 0x6

.field private static final kFirstStepInverse:F = 10.0f

.field public static final kGapFactor:F = 0.29289323f

.field private static final kMinRatio:F = 2.0f

.field private static final kNumRecords:I = 0xb

.field private static final kPrecomputedVariables:[F

.field private static final kSecondMaxRatio:F = 5.0f

.field private static final kSecondStepInverse:F = 2.0f

.field private static final kThirdKxjSlope:F = 0.5228072f

.field private static final kThirdNSlope:F = 1.5595994f


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;-><init>()V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;

    const/16 v0, 0x16

    .line 79
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    .line 57
    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->kPrecomputedVariables:[F

    const/16 v0, 0x1c

    .line 124
    new-array v0, v0, [F

    fill-array-data v0, :array_1

    .line 96
    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->kBezierFactors:[F

    return-void

    :array_0
    .array-data 4
        0x40000000    # 2.0f
        0x3f90fe80
        0x400bbe6f
        0x3f99ffcf
        0x4015b052
        0x3fa4bc05
        0x401f248c
        0x3fae87ce
        0x4027d335
        0x3fb93d30
        0x40301869
        0x3fc45577
        0x40573b1c
        0x3ffdcf1b
        0x4082c49a
        0x400f3d55
        0x409b5a9d
        0x401e70cc
        0x40b42480
        0x402eafe6
        0x40cdc482
        0x403ebbaa
    .end array-data

    :array_1
    .array-data 4
        0x3c5b7485
        0x3d758dd9
        0x3e0beba8
        0x3e0b2ed4
        0x3e7b58ad
        0x3e106109
        0x3ea5a5ec
        0x3e032775
        0x3ec82811
        0x3df02765
        0x3ee59ee9
        0x3ddd5a81
        0x3eff10bb
        0x3dcd5608
        0x3f0a82a3
        0x3dbf5fb8
        0x3f14000d
        0x3db32de0
        0x3f1c4a5c
        0x3da8713b
        0x3f23981e
        0x3d9eeadb
        0x3f2a069c
        0x3d9674fa
        0x3f2fcf12
        0x3d8ed911
        0x3f34ef8e
        0x3d85b973
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final addOctant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;ZZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;",
            "ZZ",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;",
            ")V"
        }
    .end annotation

    .line 841
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;->makeTranslation(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    move-result-object v0

    invoke-virtual {p5, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    move-result-object p5

    if-eqz p4, :cond_0

    .line 843
    sget-object p4, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;

    invoke-virtual {p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;->getKFlip()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    move-result-object p4

    invoke-virtual {p5, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    move-result-object p5

    .line 846
    :cond_0
    invoke-direct {p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->circularArcPoints(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;)[Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p4

    .line 847
    invoke-direct {p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->superellipseArcPoints(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;)[Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    const/4 p2, 0x1

    const/4 v0, 0x2

    if-nez p3, :cond_1

    .line 850
    check-cast p1, Ljava/util/Collection;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;

    .line 851
    aget-object p3, p0, p2

    invoke-virtual {p5, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v2

    aget-object p3, p0, p2

    invoke-virtual {p5, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v3

    .line 852
    aget-object p3, p0, v0

    invoke-virtual {p5, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v4

    aget-object p3, p0, v0

    invoke-virtual {p5, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v5

    const/4 p3, 0x3

    .line 853
    aget-object v6, p0, p3

    invoke-virtual {p5, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v6

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v6

    aget-object p0, p0, p3

    invoke-virtual {p5, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v7

    .line 850
    invoke-direct/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;-><init>(FFFFFF)V

    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 855
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;

    .line 856
    aget-object p0, p4, p2

    invoke-virtual {p5, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v3

    aget-object p0, p4, p2

    invoke-virtual {p5, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v4

    .line 857
    aget-object p0, p4, v0

    invoke-virtual {p5, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v5

    aget-object p0, p4, v0

    invoke-virtual {p5, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v6

    .line 858
    aget-object p0, p4, p3

    invoke-virtual {p5, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v7

    aget-object p0, p4, p3

    invoke-virtual {p5, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v8

    .line 855
    invoke-direct/range {v2 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;-><init>(FFFFFF)V

    invoke-interface {p1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void

    .line 861
    :cond_1
    check-cast p1, Ljava/util/Collection;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;

    .line 862
    aget-object p3, p4, v0

    invoke-virtual {p5, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v2

    aget-object p3, p4, v0

    invoke-virtual {p5, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v3

    .line 863
    aget-object p3, p4, p2

    invoke-virtual {p5, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v4

    aget-object p3, p4, p2

    invoke-virtual {p5, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v5

    const/4 p3, 0x0

    .line 864
    aget-object v6, p4, p3

    invoke-virtual {p5, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v6

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v6

    aget-object p4, p4, p3

    invoke-virtual {p5, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p4

    invoke-virtual {p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v7

    .line 861
    invoke-direct/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;-><init>(FFFFFF)V

    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 866
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;

    .line 867
    aget-object p4, p0, v0

    invoke-virtual {p5, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p4

    invoke-virtual {p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v3

    aget-object p4, p0, v0

    invoke-virtual {p5, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p4

    invoke-virtual {p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v4

    .line 868
    aget-object p4, p0, p2

    invoke-virtual {p5, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p4

    invoke-virtual {p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v5

    aget-object p2, p0, p2

    invoke-virtual {p5, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p2

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v6

    .line 869
    aget-object p2, p0, p3

    invoke-virtual {p5, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p2

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v7

    aget-object p0, p0, p3

    invoke-virtual {p5, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v8

    .line 866
    invoke-direct/range {v2 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;-><init>(FFFFFF)V

    invoke-interface {p1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private final addQuadrant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;",
            "Z",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;",
            ")V"
        }
    .end annotation

    .line 809
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getSignedScale()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    invoke-virtual {v1, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p4

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    invoke-virtual {v0, p4, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;->makeTranslateScale(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    move-result-object v7

    .line 810
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p4

    invoke-virtual {p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeN()F

    move-result p4

    const/high16 v0, 0x40000000    # 2.0f

    cmpg-float p4, p4, v0

    if-ltz p4, :cond_1

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p4

    invoke-virtual {p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeN()F

    move-result p4

    cmpg-float p4, p4, v0

    if-ltz p4, :cond_1

    if-nez p3, :cond_0

    .line 825
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addOctant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;ZZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;)V

    .line 826
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addOctant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;ZZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;)V

    return-void

    :cond_0
    move-object v2, p0

    move-object v3, p1

    .line 828
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addOctant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;ZZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;)V

    .line 829
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addOctant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;ZZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;)V

    return-void

    :cond_1
    move-object v3, p1

    .line 811
    move-object p1, v3

    check-cast p1, Ljava/util/Collection;

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;

    .line 812
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p4

    invoke-virtual {p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p4

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result v1

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {p4, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p4

    invoke-virtual {v7, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p4

    invoke-virtual {p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p4

    .line 813
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result v2

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v0

    .line 811
    invoke-direct {p0, p4, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;-><init>(FF)V

    invoke-interface {p1, p0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    if-nez p3, :cond_2

    .line 816
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    new-instance p4, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p2

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result p2

    invoke-direct {p4, p2, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {v7, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    .line 817
    new-instance p2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p3

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p0

    invoke-direct {p2, p3, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;-><init>(FF)V

    invoke-interface {p1, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void

    .line 819
    :cond_2
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    new-instance p4, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p2

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result p2

    invoke-direct {p4, p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {v7, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    .line 820
    new-instance p2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p3

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p0

    invoke-direct {p2, p3, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;-><init>(FF)V

    invoke-interface {p1, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private final circularArcPoints(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;)[Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;
    .locals 7

    .line 894
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleStart()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleCenter()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    .line 895
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleMaxAngle()F

    move-result v0

    neg-float v0, v0

    invoke-virtual {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->rotate(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    .line 896
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleCenter()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    .line 897
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v3

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v4

    neg-float v4, v4

    invoke-direct {v2, v3, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->normalize()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v2

    .line 898
    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v4

    neg-float v4, v4

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v0

    invoke-direct {v3, v4, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->normalize()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    .line 899
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleMaxAngle()F

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    div-float/2addr v3, v4

    float-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->tan(D)D

    move-result-wide v5

    double-to-float v3, v5

    mul-float/2addr v3, v4

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v3, v4

    .line 900
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->length()F

    move-result p0

    const/4 v4, 0x4

    .line 903
    new-array v4, v4, [Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    const/4 v5, 0x0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleStart()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v6

    aput-object v6, v4, v5

    .line 904
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleStart()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    invoke-virtual {v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    const/4 v2, 0x1

    aput-object p1, v4, v2

    .line 905
    invoke-virtual {v0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    const/4 p1, 0x2

    aput-object p0, v4, p1

    const/4 p0, 0x3

    .line 906
    aput-object v1, v4, p0

    return-object v4
.end method

.method private final clamp(FFF)F
    .locals 0

    cmpg-float p0, p1, p2

    if-gez p0, :cond_0

    return p2

    :cond_0
    cmpl-float p0, p1, p3

    if-lez p0, :cond_1

    return p3

    :cond_1
    return p1
.end method

.method private final computeNAndXj(F)[F
    .locals 9

    const/high16 v0, 0x40a00000    # 5.0f

    cmpl-float v1, p1, v0

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    if-lez v1, :cond_0

    sub-float/2addr p1, v0

    const p0, 0x3fc7a0f4

    mul-float/2addr p0, p1

    .line 613
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->kPrecomputedVariables:[F

    const/16 v1, 0x14

    aget v1, v0, v1

    add-float/2addr p0, v1

    const v1, 0x3f05d6b1

    mul-float/2addr p1, v1

    const/16 v1, 0x15

    .line 615
    aget v0, v0, v1

    add-float/2addr p1, v0

    div-float p1, v4, p1

    sub-float/2addr v4, p1

    .line 616
    new-array p1, v3, [F

    aput p0, p1, v2

    aput v4, p1, v5

    return-object p1

    :cond_0
    const/high16 v1, 0x40000000    # 2.0f

    .line 618
    invoke-direct {p0, p1, v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->clamp(FFF)F

    move-result p1

    const/high16 v0, 0x40200000    # 2.5f

    cmpg-float v6, p1, v0

    if-gez v6, :cond_1

    sub-float/2addr p1, v1

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr p1, v0

    goto :goto_0

    :cond_1
    sub-float/2addr p1, v0

    mul-float/2addr p1, v1

    const/high16 v0, 0x40c00000    # 6.0f

    add-float/2addr p1, v0

    sub-float/2addr p1, v4

    :goto_0
    float-to-double v0, p1

    .line 624
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float v0, v0

    float-to-int v0, v0

    int-to-float v0, v0

    const/4 v1, 0x0

    const/high16 v6, 0x41100000    # 9.0f

    invoke-direct {p0, v0, v1, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->clamp(FFF)F

    move-result p0

    float-to-int p0, p0

    int-to-float v0, p0

    sub-float/2addr p1, v0

    sub-float v0, v4, p1

    .line 627
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->kPrecomputedVariables:[F

    shl-int/lit8 v6, p0, 0x1

    aget v7, v1, v6

    mul-float/2addr v7, v0

    add-int/2addr p0, v5

    shl-int/2addr p0, v5

    .line 628
    aget v8, v1, p0

    mul-float/2addr v8, p1

    add-float/2addr v7, v8

    add-int/2addr v6, v5

    .line 629
    aget v6, v1, v6

    mul-float/2addr v0, v6

    add-int/2addr p0, v5

    .line 630
    aget p0, v1, p0

    mul-float/2addr p1, p0

    add-float/2addr v0, p1

    div-float p0, v4, v0

    sub-float/2addr v4, p0

    .line 631
    new-array p0, v3, [F

    aput v7, p0, v2

    aput v4, p0, v5

    return-object p0
.end method

.method private final computeOctant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;FF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;
    .locals 14

    move/from16 v2, p2

    const/4 v0, 0x0

    cmpg-float v1, p3, v0

    if-gtz v1, :cond_0

    .line 669
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    .line 674
    new-instance v5, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v5, v2, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    .line 675
    new-instance v6, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v6, v0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 669
    invoke-direct/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;FFFLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;F)V

    return-object v0

    :cond_0
    const/high16 v2, 0x40000000    # 2.0f

    mul-float v3, p2, v2

    div-float v3, v3, p3

    const v4, 0x3e95f61a

    mul-float v4, v4, p3

    .line 682
    invoke-direct {p0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeNAndXj(F)[F

    move-result-object v3

    const/4 v5, 0x0

    .line 683
    aget v5, v3, v5

    const/4 v6, 0x1

    .line 684
    aget v7, v3, v6

    mul-float v8, v7, p2

    float-to-double v9, v7

    float-to-double v11, v5

    .line 687
    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v9

    double-to-float v7, v9

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v7, v9, v7

    float-to-double v10, v7

    div-float v7, v9, v5

    float-to-double v12, v7

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    double-to-float v7, v10

    mul-float v7, v7, p2

    .line 688
    aget v3, v3, v6

    float-to-double v10, v3

    div-float v2, v5, v2

    float-to-double v2, v2

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v2, v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->asin(D)D

    move-result-wide v2

    double-to-float v2, v2

    div-float v3, v8, v7

    float-to-double v10, v3

    sub-float v3, v5, v9

    float-to-double v12, v3

    .line 689
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    double-to-float v3, v10

    mul-float v6, v3, v7

    sub-float v6, v8, v6

    sub-float/2addr v9, v3

    div-float/2addr v6, v9

    sub-float v3, p2, v6

    sub-float/2addr v3, v4

    float-to-double v9, v3

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    .line 692
    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    mul-double/2addr v9, v11

    double-to-float v3, v9

    .line 694
    new-instance v6, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    sub-float v4, p2, v4

    invoke-direct {v6, v4, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    move v4, v5

    .line 695
    new-instance v5, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v5, v8, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    if-nez v1, :cond_1

    move-object p0, v6

    goto :goto_0

    .line 696
    :cond_1
    invoke-direct {p0, v5, v6, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->findCircleCenter(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    :goto_0
    if-eqz v1, :cond_2

    .line 700
    invoke-virtual {v6, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    invoke-virtual {v5, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->angleTo(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)F

    move-result v0

    :cond_2
    move v7, v0

    .line 703
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-object v6, p0

    move-object v1, p1

    move v3, v4

    move v4, v2

    move/from16 v2, p2

    invoke-direct/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;FFFLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;F)V

    return-object v0
.end method

.method private final computeQuadrant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;
    .locals 5

    .line 716
    invoke-virtual {p2, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p2

    .line 717
    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->abs()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object p3

    .line 719
    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->minDimension()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-nez v2, :cond_0

    .line 720
    new-instance p3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p3, v2, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;-><init>(FF)V

    goto :goto_0

    :cond_0
    invoke-virtual {p3, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->div(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object p3

    .line 721
    :goto_0
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->abs()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v2

    invoke-virtual {v2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->div(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    .line 722
    invoke-virtual {p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->div(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p2

    invoke-direct {p0, p2, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->replanceNaNWithDefault(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p2

    .line 724
    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p4

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v2

    sub-float/2addr p4, v2

    .line 726
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    .line 729
    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    neg-float v4, p4

    invoke-direct {v3, v1, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v4

    invoke-direct {p0, v3, v4, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeOctant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;FF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v3

    .line 730
    new-instance v4, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v4, p4, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p3

    invoke-direct {p0, v4, p3, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeOctant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;FF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p0

    .line 726
    invoke-direct {v2, p1, p2, v3, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;)V

    return-object v2
.end method

.method private final cornerContains(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Z)Z
    .locals 4

    .line 754
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p2

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getSignedScale()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->div(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_1

    .line 756
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p3

    cmpg-float p3, p3, v1

    if-ltz p3, :cond_0

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p3

    cmpg-float p3, p3, v1

    if-gez p3, :cond_2

    :cond_0
    return v0

    .line 760
    :cond_1
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->abs()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p2

    .line 762
    :cond_2
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeN()F

    move-result p3

    const/high16 v2, 0x40000000    # 2.0f

    cmpg-float p3, p3, v2

    const/4 v3, 0x0

    if-ltz p3, :cond_4

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeN()F

    move-result p3

    cmpg-float p3, p3, v2

    if-ltz p3, :cond_4

    .line 769
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p3

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    invoke-direct {p0, p3, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->octantContains(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 770
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p3

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->flip(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->octantContains(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v0

    :cond_3
    return v3

    .line 763
    :cond_4
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result p3

    add-float/2addr p0, p3

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p3

    sub-float/2addr p0, p3

    .line 764
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p3

    invoke-virtual {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p3

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result v2

    add-float/2addr p3, v2

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p2

    sub-float/2addr p3, p2

    cmpl-float p2, p0, v1

    if-gtz p2, :cond_6

    cmpg-float p0, p0, v1

    if-nez p0, :cond_5

    .line 765
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getSignedScale()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p0

    cmpg-float p0, p0, v1

    if-ltz p0, :cond_6

    :cond_5
    move p0, v3

    goto :goto_0

    :cond_6
    move p0, v0

    :goto_0
    cmpl-float p2, p3, v1

    if-gtz p2, :cond_8

    cmpg-float p2, p3, v1

    if-nez p2, :cond_7

    .line 766
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getSignedScale()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p1

    cmpg-float p1, p1, v1

    if-ltz p1, :cond_8

    :cond_7
    move p1, v3

    goto :goto_1

    :cond_8
    move p1, v0

    :goto_1
    if-eqz p0, :cond_9

    if-eqz p1, :cond_9

    return v0

    :cond_9
    return v3
.end method

.method static synthetic cornerContains$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;ZILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x1

    .line 753
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->cornerContains(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Z)Z

    move-result p0

    return p0
.end method

.method private final dispatch(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;",
            ")",
            "Ljava/util/List<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;"
        }
    .end annotation

    .line 779
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 780
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    .line 781
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getSignedScale()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v2

    .line 782
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getOffset()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v3

    new-instance v4, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v5

    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;->getTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;

    move-result-object v5

    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result v5

    const/4 v6, 0x0

    invoke-direct {v4, v6, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {v3, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v3

    .line 781
    invoke-virtual {v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v2

    .line 780
    invoke-virtual {v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    .line 783
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Move;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v4

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v5

    invoke-direct {v3, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Move;-><init>(FF)V

    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 785
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getAllCornersSame()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v3, :cond_0

    .line 786
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v3

    new-instance v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v7, v6, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, v3, v5, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addQuadrant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)V

    .line 787
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v3

    new-instance v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    const/high16 v8, -0x40800000    # -1.0f

    invoke-direct {v7, v6, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, v3, v4, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addQuadrant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)V

    .line 788
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v3

    new-instance v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v7, v8, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, v3, v5, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addQuadrant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)V

    .line 789
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object p1

    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v3, v8, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, p1, v4, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addQuadrant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)V

    goto :goto_0

    .line 791
    :cond_0
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v3

    new-instance v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v7, v6, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, v3, v5, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addQuadrant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)V

    .line 792
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getBottomRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v3

    new-instance v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v7, v6, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, v3, v4, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addQuadrant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)V

    .line 793
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getBottomLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v3

    new-instance v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v7, v6, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, v3, v5, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addQuadrant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)V

    .line 794
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object p1

    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v3, v6, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, p1, v4, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->addQuadrant(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)V

    .line 797
    :goto_0
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p1

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v1

    invoke-direct {p0, p1, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;-><init>(FF)V

    invoke-interface {v2, p0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 798
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Close;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Close;

    invoke-interface {v2, p0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private final findCircleCenter(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;
    .locals 2

    .line 654
    invoke-virtual {p2, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    .line 655
    invoke-virtual {p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    const/high16 p2, 0x3f000000    # 0.5f

    invoke-virtual {p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    .line 656
    new-instance p2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v0

    neg-float v0, v0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v1

    invoke-direct {p2, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    .line 657
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->length()F

    move-result p0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p0, v0

    neg-float v0, p0

    mul-float/2addr p3, p3

    .line 659
    invoke-static {v0, p0, p3}, Ljava/lang/Math;->fma(FFF)F

    move-result p0

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p0, v0

    .line 663
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->normalize()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p2

    invoke-virtual {p2, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    return-object p0
.end method

.method private final flip(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;
    .locals 1

    .line 607
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    return-object p0
.end method

.method private final octantContains(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Z
    .locals 7

    .line 740
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p0

    const/4 v0, 0x0

    cmpg-float p0, p0, v0

    const/4 v1, 0x1

    if-ltz p0, :cond_3

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p0

    cmpg-float p0, p0, v0

    if-ltz p0, :cond_3

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p0

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v2

    cmpg-float p0, p0, v2

    if-ltz p0, :cond_3

    .line 743
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleStart()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v2

    cmpg-float p0, p0, v2

    const/4 v2, 0x0

    if-gtz p0, :cond_1

    .line 744
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result p0

    invoke-virtual {p2, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->div(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    .line 745
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result p2

    float-to-double v3, p2

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeN()F

    move-result p2

    float-to-double v5, p2

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    double-to-float p2, v3

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p0

    float-to-double v3, p0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeN()F

    move-result p0

    float-to-double p0, p0

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    double-to-float p0, p0

    add-float/2addr p2, p0

    const/high16 p0, 0x3f800000    # 1.0f

    cmpg-float p0, p2, p0

    if-gtz p0, :cond_0

    return v1

    :cond_0
    return v2

    .line 747
    :cond_1
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleStart()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleCenter()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->distanceSquared(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)F

    move-result p0

    .line 748
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleCenter()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    .line 749
    new-instance p2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {p2, v0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->distanceSquared(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)F

    move-result p1

    cmpg-float p0, p1, p0

    if-gez p0, :cond_2

    return v1

    :cond_2
    return v2

    :cond_3
    return v1
.end method

.method private final replanceNaNWithDefault(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;
    .locals 2

    .line 601
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    .line 602
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v0

    .line 603
    :goto_0
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p1

    .line 601
    :goto_1
    invoke-direct {p0, v0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    return-object p0
.end method

.method public static synthetic scalarNearlyEqual$SleepyDYYT_runtime$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;FFFILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const p3, 0x3a83126f    # 0.001f

    .line 464
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->scalarNearlyEqual$SleepyDYYT_runtime(FFF)Z

    move-result p0

    return p0
.end method

.method private final split(FFFF)F
    .locals 1

    const/4 p0, 0x0

    cmpg-float v0, p3, p0

    if-nez v0, :cond_0

    cmpg-float p0, p4, p0

    if-nez p0, :cond_0

    add-float/2addr p1, p2

    const/high16 p0, 0x40000000    # 2.0f

    div-float/2addr p1, p0

    return p1

    :cond_0
    mul-float/2addr p1, p4

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    add-float/2addr p3, p4

    div-float/2addr p1, p3

    return p1
.end method

.method private final superellipseArcPoints(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;)[Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;
    .locals 6

    .line 876
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    .line 877
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleStart()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v1

    .line 878
    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    .line 879
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleStart()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v2

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getCircleCenter()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->minus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v2

    .line 880
    new-instance v4, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v5

    neg-float v5, v5

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v2

    invoke-direct {v4, v5, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->normalize()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v2

    .line 882
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeN()F

    move-result v4

    invoke-direct {p0, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->superellipseBezierFactors(F)[F

    move-result-object p0

    const/4 v4, 0x4

    .line 885
    new-array v4, v4, [Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    .line 886
    aget v5, p0, v5

    invoke-virtual {v3, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v3

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result v5

    invoke-virtual {v3, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v4, v3

    .line 887
    aget p0, p0, v3

    invoke-virtual {v2, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Octant;->getSeA()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->plus(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    const/4 p1, 0x2

    aput-object p0, v4, p1

    const/4 p0, 0x3

    .line 888
    aput-object v1, v4, p0

    return-object v4
.end method

.method private final superellipseBezierFactors(F)[F
    .locals 8

    const/high16 v0, 0x41700000    # 15.0f

    cmpl-float v0, p1, v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ltz v0, :cond_0

    const-wide v4, 0x3ff4ec2240000000L    # 1.307649850845337

    .line 914
    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float p0, v4

    float-to-double v4, p1

    const-wide v6, -0x401494abc0000000L    # -0.8568516969680786

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float p1, v6

    mul-float/2addr p0, p1

    const p1, 0x3f88f5c3    # 1.07f

    sub-float/2addr p1, p0

    const-wide v6, -0x4012478620000000L    # -0.928769052028656

    .line 915
    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    double-to-float p0, v6

    const-wide v6, -0x401c69c200000000L    # -0.6120901107788086

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v0, v4

    mul-float/2addr p0, v0

    const v0, -0x43dc28f6    # -0.01f

    add-float/2addr p0, v0

    new-array v0, v2, [F

    aput p1, v0, v1

    aput p0, v0, v3

    return-object v0

    :cond_0
    const/high16 v0, 0x40000000    # 2.0f

    sub-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr p1, v0

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x0

    .line 918
    invoke-direct {p0, p1, v5, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->clamp(FFF)F

    move-result p1

    float-to-double v6, p1

    .line 919
    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-float v4, v6

    float-to-int v4, v4

    int-to-float v4, v4

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v4, v5, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->clamp(FFF)F

    move-result p0

    float-to-int p0, p0

    int-to-float v4, p0

    sub-float/2addr p1, v4

    sub-float/2addr v0, p1

    .line 923
    sget-object v4, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->kBezierFactors:[F

    shl-int/lit8 v5, p0, 0x1

    aget v6, v4, v5

    mul-float/2addr v6, v0

    add-int/2addr p0, v3

    shl-int/2addr p0, v3

    aget v7, v4, p0

    mul-float/2addr v7, p1

    add-float/2addr v6, v7

    add-int/2addr v5, v3

    .line 924
    aget v5, v4, v5

    mul-float/2addr v0, v5

    add-int/2addr p0, v3

    aget p0, v4, p0

    mul-float/2addr p1, p0

    add-float/2addr v0, p1

    new-array p0, v2, [F

    aput v6, p0, v1

    aput v0, p0, v3

    return-object p0
.end method


# virtual methods
.method public final buildPath(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;",
            ")",
            "Ljava/util/List<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;"
        }
    .end annotation

    const-string v0, "bounds"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "radii"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 530
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->isFinite()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, v0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;-><init>(FFFF)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getPositive()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;

    move-result-object p1

    .line 531
    :goto_0
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;

    invoke-virtual {v0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;->scaled(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;

    move-result-object p2

    .line 532
    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->makeBoundsRadii(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->dispatch(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final buildUnscaledPath(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;",
            ")",
            "Ljava/util/List<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;"
        }
    .end annotation

    const-string v0, "bounds"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "radii"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 540
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getPositive()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->makeBoundsRadii(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->dispatch(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final contains(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Z
    .locals 7

    const-string v0, "bounds"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "radii"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "point"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 546
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getPositive()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->makeBoundsRadii(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;

    move-result-object p1

    .line 547
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getAllCornersSame()Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 548
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object p1

    invoke-direct {p0, p1, p3, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->cornerContains(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Z)Z

    move-result p0

    return p0

    .line 550
    :cond_0
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v2

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p3

    invoke-static/range {v1 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->cornerContains$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 551
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getBottomRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v2

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->cornerContains$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 552
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getBottomLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v2

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->cornerContains$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 553
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;->getTopLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v2

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->cornerContains$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public final makeBoundsRadii(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;
    .locals 12

    const-string v0, "bounds"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "radii"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 563
    invoke-static {p2, v2, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->areAllCornersSame$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;FILjava/lang/Object;)Z

    move-result v0

    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 564
    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;

    .line 565
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->center()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->rightTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v4

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v5

    new-instance v6, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v6, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, v4, v5, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeQuadrant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v4

    .line 566
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->center()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->rightTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v5

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v6

    new-instance v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v7, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, v5, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeQuadrant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v5

    .line 567
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->center()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->rightTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v6

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v7

    new-instance v8, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v8, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, v6, v7, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeQuadrant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v6

    .line 568
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->center()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->rightTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object p2

    new-instance v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v7, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v0, p1, p2, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeQuadrant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v7

    const/4 v8, 0x1

    .line 564
    invoke-direct/range {v3 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Z)V

    return-object v3

    .line 572
    :cond_0
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getLeft()F

    move-result v0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getRight()F

    move-result v3

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v4

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getWidth()F

    move-result v4

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v5

    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getWidth()F

    move-result v5

    invoke-direct {p0, v0, v3, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->split(FFFF)F

    move-result v0

    .line 573
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getTop()F

    move-result v3

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getBottom()F

    move-result v4

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v5

    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getHeight()F

    move-result v5

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v6

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getHeight()F

    move-result v6

    invoke-direct {p0, v3, v4, v5, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->split(FFFF)F

    move-result v3

    .line 574
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getLeft()F

    move-result v4

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getRight()F

    move-result v5

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v6

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getWidth()F

    move-result v6

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v7

    invoke-virtual {v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getWidth()F

    move-result v7

    invoke-direct {p0, v4, v5, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->split(FFFF)F

    move-result v4

    .line 575
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getTop()F

    move-result v5

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getBottom()F

    move-result v6

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v7

    invoke-virtual {v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getHeight()F

    move-result v7

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v8

    invoke-virtual {v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getHeight()F

    move-result v8

    invoke-direct {p0, v5, v6, v7, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->split(FFFF)F

    move-result v5

    .line 577
    new-instance v6, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;

    .line 578
    new-instance v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v7, v0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->rightTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v8

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v9

    new-instance v10, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v10, v2, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v7, v8, v9, v10}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeQuadrant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v7

    .line 579
    new-instance v8, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v8, v4, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->rightBottom()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v3

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v9

    new-instance v10, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v10, v2, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v8, v3, v9, v10}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeQuadrant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v8

    .line 580
    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v3, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->leftBottom()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object v4

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v9

    new-instance v10, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v10, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v3, v4, v9, v10}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeQuadrant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v9

    .line 581
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v2, v0, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->leftTop()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p1

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object p2

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-direct {v0, v1, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    invoke-direct {p0, v2, p1, p2, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->computeQuadrant(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;

    move-result-object v10

    const/4 v11, 0x0

    .line 577
    invoke-direct/range {v6 .. v11}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$SuperellipseParam;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Quadrant;Z)V

    return-object v6
.end method

.method public final scalarNearlyEqual$SleepyDYYT_runtime(FFF)Z
    .locals 0

    sub-float/2addr p1, p2

    .line 465
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, p3

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
