.class public final Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;
.super Ljava/lang/Object;
.source "NativeDockDeformation.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Companion;,
        Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNativeDockDeformation.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NativeDockDeformation.kt\ncom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,206:1\n1#2:207\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0006\n\u0002\u0008\u0015\n\u0002\u0010\u000b\n\u0002\u0008\n\n\u0002\u0010\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u0000 92\u00020\u0001:\u000289B\u0011\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010%\u001a\u00020\u00032\u0006\u0010&\u001a\u00020\u0003J\u0010\u0010\'\u001a\u00020\r2\u0006\u0010&\u001a\u00020\u0003H\u0002J\u0008\u0010,\u001a\u00020\rH\u0002J\u0006\u0010-\u001a\u00020.J\u0010\u0010/\u001a\u00020.2\u0006\u00100\u001a\u00020\u0007H\u0002J&\u00101\u001a\u00020.2\u0006\u00102\u001a\u00020\r2\u0006\u00103\u001a\u00020\u00032\u0006\u00104\u001a\u00020#2\u0006\u00105\u001a\u00020\u0003J\u000e\u00106\u001a\u00020.2\u0006\u00107\u001a\u00020\u0003R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u00020\t8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\n\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001a\u001a\u00020\r8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001b\u0010\u001cR\u0011\u0010\u001d\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u001e\u0010\u001fR\u0011\u0010 \u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008!\u0010\u001fR\u0011\u0010\"\u001a\u00020#8F\u00a2\u0006\u0006\u001a\u0004\u0008\"\u0010$R\u0011\u0010(\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008)\u0010\u001fR\u0014\u0010*\u001a\u00020\r8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008+\u0010\u001c\u00ca\u0001\u000c\u0008;\u0012\u0008\u0008<\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006:"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;",
        "",
        "initialPositionDp",
        "",
        "<init>",
        "(F)V",
        "mode",
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;",
        "spec",
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;",
        "getSpec",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;",
        "follower",
        "",
        "followerVelocity",
        "filteredAcceleration",
        "accelerationFilterVelocity",
        "deformation",
        "deformationVelocity",
        "command",
        "lastPhysicalTarget",
        "currentLift",
        "currentLiftVelocity",
        "directCommandDisplacement",
        "verticalResidual",
        "verticalResidualVelocity",
        "gain",
        "getGain",
        "()D",
        "x",
        "getX",
        "()F",
        "velocity",
        "getVelocity",
        "isRunning",
        "",
        "()Z",
        "verticalDeformation",
        "horizontal",
        "rawVerticalDeformation",
        "verticalVelocity",
        "getVerticalVelocity",
        "releaseForce",
        "getReleaseForce",
        "rawVerticalVelocity",
        "beginDirect",
        "",
        "changeMode",
        "next",
        "advance",
        "seconds",
        "targetPositionDp",
        "dragging",
        "lift",
        "reset",
        "positionDp",
        "Mode",
        "Companion",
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
.field public static final $stable:I

.field private static final Companion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Companion;

.field private static final Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

.field public static final DirectAbsoluteAspect:D = -0.1432354008
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DirectAbsoluteLiftAspect:D = -0.09490683115
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DirectCommandLimitDp:D = 236.0425928
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DirectLiftAspect:D = 0.03738114821
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DirectReleaseForce:D = 0.3792058913
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DirectSpeedAspect:D = -0.006529362751
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DirectVelocityAspect:D = -6.08254099E-4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private accelerationFilterVelocity:D

.field private command:D

.field private currentLift:F

.field private currentLiftVelocity:D

.field private deformation:D

.field private deformationVelocity:D

.field private directCommandDisplacement:D

.field private filteredAcceleration:D

.field private follower:D

.field private followerVelocity:D

.field private lastPhysicalTarget:D

.field private mode:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

.field private verticalResidual:D

.field private verticalResidualVelocity:D


# direct methods
.method static constructor <clinit>()V
    .locals 20

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->$stable:I

    .line 23
    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    const-wide v16, 0x3ff49dedeea7e051L    # 1.288556988

    const-wide v18, 0x3ff49dedeea7e051L    # 1.288556988

    const-wide v2, 0x40556187bfb23217L    # 85.52391045

    const-wide v4, 0x3fe4f071425b9be7L    # 0.6543508812

    const-wide v6, 0x405cce6d9b0e0de0L    # 115.2254398

    const-wide v8, 0x406e34850f9ed974L    # 241.6412428

    const-wide v10, 0x3fdc5979007a81daL    # 0.442960978

    const-wide v12, 0x3f8ab1350849cc64L    # 0.01303330833

    const-wide v14, 0x3f8f9df31f0bd3ddL    # 0.01543798388

    invoke-direct/range {v1 .. v19}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;-><init>(DDDDDDDDD)V

    sput-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;-><init>(FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(F)V
    .locals 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->mode:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    float-to-double v0, p1

    .line 45
    iput-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->follower:D

    .line 51
    iput-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->command:D

    .line 52
    iput-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->lastPhysicalTarget:D

    return-void
.end method

.method public synthetic constructor <init>(FILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 19
    :cond_0
    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;-><init>(F)V

    return-void
.end method

.method public static final synthetic access$getDirect$cp()Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;
    .locals 1

    .line 19
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    return-object v0
.end method

.method private final changeMode(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;)V
    .locals 8

    .line 121
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->mode:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    if-ne v0, p1, :cond_0

    return-void

    .line 122
    :cond_0
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getX()F

    move-result v0

    invoke-direct {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->rawVerticalDeformation(F)D

    move-result-wide v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidual:D

    add-double/2addr v0, v2

    .line 123
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->rawVerticalVelocity()D

    move-result-wide v2

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidualVelocity:D

    add-double/2addr v2, v4

    .line 124
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getGain()D

    move-result-wide v4

    .line 125
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->mode:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    .line 128
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getGain()D

    move-result-wide v6

    div-double/2addr v4, v6

    .line 129
    iget-wide v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformation:D

    mul-double/2addr v6, v4

    iput-wide v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformation:D

    .line 130
    iget-wide v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    mul-double/2addr v6, v4

    iput-wide v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    .line 134
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->rawVerticalDeformation(F)D

    move-result-wide v4

    sub-double/2addr v0, v4

    iput-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidual:D

    .line 135
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->rawVerticalVelocity()D

    move-result-wide v0

    sub-double/2addr v2, v0

    iput-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidualVelocity:D

    return-void
.end method

.method private final getGain()D
    .locals 4

    .line 59
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformation:D

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getSpec()Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    move-result-object p0

    if-ltz v0, :cond_0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getPositiveGain()D

    move-result-wide v0

    return-wide v0

    :cond_0
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getNegativeGain()D

    move-result-wide v0

    return-wide v0
.end method

.method private final getReleaseForce()D
    .locals 6

    .line 89
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->mode:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    const-wide/16 v2, 0x0

    if-ne v0, v1, :cond_0

    const-wide v0, 0x3fd844e8c96560c3L    # 0.3792058913

    .line 90
    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->directCommandDisplacement:D

    mul-double/2addr v4, v0

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLiftVelocity:D

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    mul-double/2addr v4, v0

    return-wide v4

    :cond_0
    return-wide v2
.end method

.method private final getSpec()Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;
    .locals 1

    .line 44
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->mode:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    if-ne p0, v0, :cond_0

    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    return-object p0

    :cond_0
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec$Companion;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec$Companion;->getDock()Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    move-result-object p0

    return-object p0
.end method

.method private final rawVerticalDeformation(F)D
    .locals 11

    .line 72
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->mode:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    if-ne v0, v1, :cond_0

    .line 76
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    sget-object v2, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getPositiveGain()D

    move-result-wide v3

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getNegativeGain()D

    move-result-wide v5

    add-double/2addr v3, v5

    mul-double/2addr v0, v3

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v3

    neg-float v3, p1

    float-to-double v3, v3

    .line 77
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getPositiveXAspect()D

    move-result-wide v5

    iget v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLift:F

    float-to-double v7, v2

    const-wide v9, 0x3fa3239f321906a9L    # 0.03738114821

    mul-double/2addr v7, v9

    add-double/2addr v5, v7

    mul-double/2addr v3, v5

    .line 78
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-double v5, p1

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLift:F

    float-to-double p0, p0

    const-wide v7, -0x4047b42f980b3397L    # -0.09490683115

    mul-double/2addr p0, v7

    const-wide v7, -0x403daa765ef79f43L    # -0.1432354008

    add-double/2addr p0, v7

    mul-double/2addr v5, p0

    add-double/2addr v3, v5

    const-wide p0, -0x40bc119844c0e830L    # -6.08254099E-4

    mul-double/2addr p0, v0

    add-double/2addr v3, p0

    .line 79
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    const-wide v0, -0x408541778854ed9aL    # -0.006529362751

    mul-double/2addr p0, v0

    add-double/2addr v3, p0

    return-wide v3

    :cond_0
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    .line 81
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getSpec()Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    move-result-object p0

    if-ltz v0, :cond_1

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getPositiveXAspect()D

    move-result-wide v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getNegativeXAspect()D

    move-result-wide v0

    :goto_0
    neg-float p0, p1

    float-to-double p0, p0

    mul-double/2addr p0, v0

    return-wide p0
.end method

.method private final rawVerticalVelocity()D
    .locals 24

    move-object/from16 v0, p0

    .line 94
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getX()F

    move-result v1

    float-to-double v1, v1

    .line 95
    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getGain()D

    move-result-wide v3

    iget-wide v5, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformation:D

    mul-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    const-wide v5, 0x3fcc28f5c28f5c29L    # 0.22

    cmpl-double v3, v3, v5

    const-wide/16 v4, 0x0

    if-ltz v3, :cond_0

    move-wide v6, v4

    goto :goto_0

    :cond_0
    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getGain()D

    move-result-wide v6

    iget-wide v8, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    mul-double/2addr v6, v8

    .line 96
    :goto_0
    iget-object v3, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->mode:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    sget-object v8, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;->Drag:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    if-ne v3, v8, :cond_2

    neg-double v6, v6

    cmpl-double v1, v1, v4

    .line 97
    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getSpec()Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    move-result-object v0

    if-ltz v1, :cond_1

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getPositiveXAspect()D

    move-result-wide v0

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getNegativeXAspect()D

    move-result-wide v0

    :goto_1
    mul-double/2addr v6, v0

    return-wide v6

    :cond_2
    cmpl-double v3, v1, v4

    if-ltz v3, :cond_3

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    goto :goto_2

    :cond_3
    const-wide/high16 v12, -0x4010000000000000L    # -1.0

    .line 100
    :goto_2
    sget-object v3, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getPositiveGain()D

    move-result-wide v14

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getNegativeGain()D

    move-result-wide v16

    add-double v14, v14, v16

    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    mul-double v14, v14, v16

    move-wide/from16 v16, v4

    .line 101
    iget-wide v4, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    mul-double/2addr v4, v14

    .line 102
    iget-wide v8, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->filteredAcceleration:D

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getReleaseForce()D

    move-result-wide v18

    add-double v8, v8, v18

    const-wide/high16 v18, 0x4000000000000000L    # 2.0

    .line 103
    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getDeformationDampingRatio()D

    move-result-wide v20

    mul-double v20, v20, v18

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getDeformationStiffness()D

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v18

    mul-double v20, v20, v18

    iget-wide v10, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    mul-double v20, v20, v10

    sub-double v8, v8, v20

    .line 104
    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getDeformationStiffness()D

    move-result-wide v10

    move-wide/from16 v20, v1

    iget-wide v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformation:D

    mul-double/2addr v10, v1

    sub-double/2addr v8, v10

    mul-double/2addr v14, v8

    neg-double v1, v6

    .line 106
    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getPositiveXAspect()D

    move-result-wide v8

    iget v3, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLift:F

    float-to-double v10, v3

    const-wide v22, 0x3fa3239f321906a9L    # 0.03738114821

    mul-double v10, v10, v22

    add-double/2addr v8, v10

    mul-double/2addr v1, v8

    mul-double v8, v20, v22

    .line 107
    iget-wide v10, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLiftVelocity:D

    mul-double/2addr v8, v10

    sub-double/2addr v1, v8

    mul-double/2addr v12, v6

    float-to-double v6, v3

    const-wide v8, -0x4047b42f980b3397L    # -0.09490683115

    mul-double/2addr v6, v8

    const-wide v10, -0x403daa765ef79f43L    # -0.1432354008

    add-double/2addr v6, v10

    mul-double/2addr v12, v6

    add-double/2addr v1, v12

    .line 109
    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    mul-double/2addr v6, v8

    iget-wide v8, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLiftVelocity:D

    mul-double/2addr v6, v8

    add-double/2addr v1, v6

    const-wide v6, -0x40bc119844c0e830L    # -6.08254099E-4

    mul-double/2addr v6, v14

    add-double/2addr v1, v6

    cmpl-double v0, v4, v16

    if-ltz v0, :cond_4

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    goto :goto_3

    :cond_4
    const-wide/high16 v8, -0x4010000000000000L    # -1.0

    :goto_3
    mul-double/2addr v8, v14

    const-wide v3, -0x408541778854ed9aL    # -0.006529362751

    mul-double/2addr v8, v3

    add-double/2addr v1, v8

    return-wide v1
.end method


# virtual methods
.method public final advance(DFZF)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p3

    .line 139
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double v2, v2, v4

    if-gtz v2, :cond_9

    const-wide/16 v2, 0x0

    cmpg-double v4, p1, v2

    if-ltz v4, :cond_9

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v6, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_9

    .line 140
    invoke-static/range {p5 .. p5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpg-float v6, v7, v6

    if-lez v6, :cond_0

    const/4 v5, 0x0

    :cond_0
    const/4 v6, 0x0

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v5, v6, v7}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v6

    :cond_1
    if-eqz p4, :cond_2

    .line 141
    sget-object v5, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;->Drag:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    invoke-direct {v0, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->changeMode(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;)V

    :cond_2
    cmpl-double v5, p1, v2

    if-lez v5, :cond_3

    .line 142
    iget v5, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLift:F

    sub-float v5, v6, v5

    float-to-double v7, v5

    div-double v7, v7, p1

    goto :goto_0

    :cond_3
    iget-wide v7, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLiftVelocity:D

    :goto_0
    iput-wide v7, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLiftVelocity:D

    .line 143
    iput v6, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLift:F

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    cmpl-double v5, p1, v5

    if-lez v5, :cond_4

    .line 145
    invoke-virtual {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->reset(F)V

    return-void

    :cond_4
    float-to-double v5, v1

    .line 149
    iget-wide v7, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->lastPhysicalTarget:D

    sub-double v7, v5, v7

    .line 150
    iget-object v9, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->mode:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    sget-object v10, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    .line 154
    iget-wide v11, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->command:D

    if-ne v9, v10, :cond_5

    const-wide v9, 0x406d815ceb936171L    # 236.0425928

    div-double v13, v7, v9

    .line 151
    invoke-static {v13, v14}, Ljava/lang/Math;->tanh(D)D

    move-result-wide v13

    mul-double/2addr v13, v9

    add-double/2addr v11, v13

    .line 152
    iput-wide v11, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->command:D

    cmpg-double v2, v7, v2

    if-eqz v2, :cond_6

    .line 153
    iput-wide v13, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->directCommandDisplacement:D

    goto :goto_1

    :cond_5
    add-double/2addr v11, v7

    .line 154
    iput-wide v11, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->command:D

    .line 155
    :cond_6
    :goto_1
    iput-wide v5, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->lastPhysicalTarget:D

    if-nez v4, :cond_7

    return-void

    .line 160
    :cond_7
    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getSpec()Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    move-result-object v2

    .line 161
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getFollowerDampingRatio()D

    move-result-wide v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v5

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getFollowerStiffness()D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    mul-double/2addr v3, v7

    .line 162
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getAccelerationFilterStiffness()D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    mul-double/2addr v7, v5

    .line 163
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getDeformationDampingRatio()D

    move-result-wide v9

    mul-double/2addr v9, v5

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getDeformationStiffness()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    mul-double/2addr v9, v5

    .line 166
    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getReleaseForce()D

    move-result-wide v5

    const-wide/high16 v11, 0x406e000000000000L    # 240.0

    mul-double v11, v11, p1

    .line 167
    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    double-to-int v11, v11

    const/4 v12, 0x1

    invoke-static {v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v11

    int-to-double v12, v11

    div-double v12, p1, v12

    const/4 v14, 0x0

    :goto_2
    if-ge v14, v11, :cond_8

    .line 170
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getFollowerStiffness()D

    move-result-wide v15

    move-object/from16 p4, v2

    move-wide/from16 v17, v3

    iget-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->command:D

    move-wide/from16 v19, v2

    iget-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->follower:D

    sub-double v19, v19, v2

    mul-double v15, v15, v19

    move-wide/from16 v19, v2

    iget-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->followerVelocity:D

    mul-double v21, v17, v2

    sub-double v15, v15, v21

    mul-double v21, v15, v12

    add-double v2, v2, v21

    .line 171
    iput-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->followerVelocity:D

    mul-double/2addr v2, v12

    add-double v2, v19, v2

    .line 172
    iput-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->follower:D

    .line 173
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getAccelerationFilterStiffness()D

    move-result-wide v2

    move-wide/from16 v19, v2

    iget-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->filteredAcceleration:D

    sub-double/2addr v15, v2

    mul-double v15, v15, v19

    move-wide/from16 v19, v2

    .line 174
    iget-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->accelerationFilterVelocity:D

    mul-double v21, v7, v2

    sub-double v15, v15, v21

    mul-double/2addr v15, v12

    add-double/2addr v2, v15

    .line 175
    iput-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->accelerationFilterVelocity:D

    mul-double/2addr v2, v12

    add-double v2, v19, v2

    .line 176
    iput-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->filteredAcceleration:D

    add-double/2addr v2, v5

    move-wide v15, v2

    .line 177
    iget-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    mul-double/2addr v2, v9

    sub-double v2, v15, v2

    .line 178
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getDeformationStiffness()D

    move-result-wide v15

    move-wide/from16 v19, v2

    iget-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformation:D

    mul-double/2addr v15, v2

    sub-double v15, v19, v15

    move-wide/from16 v19, v2

    .line 179
    iget-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    mul-double/2addr v15, v12

    add-double/2addr v2, v15

    iput-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    mul-double/2addr v2, v12

    add-double v2, v19, v2

    .line 180
    iput-wide v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformation:D

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, p4

    move-wide/from16 v3, v17

    goto :goto_2

    :cond_8
    move-object/from16 p4, v2

    .line 182
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getDeformationStiffness()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    .line 183
    iget-wide v4, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidualVelocity:D

    iget-wide v6, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidual:D

    mul-double/2addr v6, v2

    add-double/2addr v4, v6

    neg-double v6, v2

    mul-double v6, v6, p1

    .line 184
    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    .line 185
    iget-wide v8, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidual:D

    mul-double v10, v4, p1

    add-double/2addr v8, v10

    mul-double/2addr v8, v6

    iput-wide v8, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidual:D

    .line 186
    iget-wide v8, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidualVelocity:D

    mul-double/2addr v2, v4

    mul-double v2, v2, p1

    sub-double/2addr v8, v2

    mul-double/2addr v8, v6

    iput-wide v8, v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidualVelocity:D

    .line 187
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->isRunning()Z

    move-result v2

    if-nez v2, :cond_9

    invoke-virtual {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->reset(F)V

    :cond_9
    return-void
.end method

.method public final beginDirect()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 116
    iput-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->directCommandDisplacement:D

    .line 117
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;->Direct:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;

    invoke-direct {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->changeMode(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation$Mode;)V

    return-void
.end method

.method public final getVelocity()F
    .locals 4

    .line 61
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getGain()D

    move-result-wide v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    mul-double/2addr v0, v2

    double-to-float p0, v0

    return p0
.end method

.method public final getVerticalVelocity()F
    .locals 4

    .line 86
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->rawVerticalVelocity()D

    move-result-wide v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidualVelocity:D

    add-double/2addr v0, v2

    double-to-float p0, v0

    return p0
.end method

.method public final getX()F
    .locals 10

    .line 60
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getGain()D

    move-result-wide v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformation:D

    mul-double v4, v0, v2

    const-wide v6, -0x4033d70a3d70a3d7L    # -0.22

    const-wide v8, 0x3fcc28f5c28f5c29L    # 0.22

    invoke-static/range {v4 .. v9}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public final isRunning()Z
    .locals 6

    .line 63
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->command:D

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->follower:D

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->followerVelocity:D

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3f847ae147ae147bL    # 0.01

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    .line 64
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->filteredAcceleration:D

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->accelerationFilterVelocity:D

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3fb999999999999aL    # 0.1

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    .line 65
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getGain()D

    move-result-wide v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformation:D

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->getGain()D

    move-result-wide v0

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    mul-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v4, 0x3f40624dd2f1a9fcL    # 5.0E-4

    cmpl-double v0, v0, v4

    if-gtz v0, :cond_0

    .line 66
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidual:D

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidualVelocity:D

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    cmpl-double p0, v0, v4

    if-gtz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final reset(F)V
    .locals 5

    .line 191
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v0, v1

    const-wide/16 v1, 0x0

    if-gtz v0, :cond_0

    float-to-double v3, p1

    goto :goto_0

    :cond_0
    move-wide v3, v1

    .line 192
    :goto_0
    iput-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->command:D

    .line 193
    iput-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->lastPhysicalTarget:D

    .line 194
    iput-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->follower:D

    .line 195
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->followerVelocity:D

    .line 196
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->filteredAcceleration:D

    .line 197
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->accelerationFilterVelocity:D

    .line 198
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformation:D

    .line 199
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->deformationVelocity:D

    .line 200
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->directCommandDisplacement:D

    .line 201
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->currentLiftVelocity:D

    .line 202
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidual:D

    .line 203
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidualVelocity:D

    return-void
.end method

.method public final verticalDeformation(F)F
    .locals 2

    .line 69
    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->rawVerticalDeformation(F)D

    move-result-wide v0

    iget-wide p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockDeformation;->verticalResidual:D

    add-double/2addr v0, p0

    double-to-float p0, v0

    return p0
.end method
