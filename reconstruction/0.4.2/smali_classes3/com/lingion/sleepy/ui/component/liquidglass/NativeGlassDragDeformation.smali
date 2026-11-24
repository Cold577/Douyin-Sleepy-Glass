.class public final Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;
.super Ljava/lang/Object;
.source "NativeGlassDragDeformation.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u0006\n\u0002\u0008\u0014\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001:\u0001(B\u001b\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000e\u0010 \u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u0005J\u0016\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020\t2\u0006\u0010%\u001a\u00020\u0005J\u000e\u0010&\u001a\u00020#2\u0006\u0010\'\u001a\u00020\u0005R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\u00020\t8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0016\u001a\u00020\u00058F\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u0019\u001a\u00020\u00058F\u00a2\u0006\u0006\u001a\u0004\u0008\u001a\u0010\u0018R\u0011\u0010\u001b\u001a\u00020\u00058F\u00a2\u0006\u0006\u001a\u0004\u0008\u001c\u0010\u0018R\u0011\u0010\u001d\u001a\u00020\u001e8F\u00a2\u0006\u0006\u001a\u0004\u0008\u001d\u0010\u001f\u00ca\u0001\u000c\u0008*\u0012\u0008\u0008+\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006)"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;",
        "",
        "spec",
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;",
        "initialPositionDp",
        "",
        "<init>",
        "(Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;F)V",
        "followerDamping",
        "",
        "deformationDamping",
        "accelerationFilterDamping",
        "follower",
        "followerVelocity",
        "deformation",
        "deformationVelocity",
        "filteredAcceleration",
        "accelerationFilterVelocity",
        "input",
        "gain",
        "getGain",
        "()D",
        "x",
        "getX",
        "()F",
        "y",
        "getY",
        "velocity",
        "getVelocity",
        "isRunning",
        "",
        "()Z",
        "verticalDeformation",
        "horizontal",
        "advance",
        "",
        "seconds",
        "targetPositionDp",
        "reset",
        "positionDp",
        "Spec",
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
.field private final accelerationFilterDamping:D

.field private accelerationFilterVelocity:D

.field private deformation:D

.field private final deformationDamping:D

.field private deformationVelocity:D

.field private filteredAcceleration:D

.field private follower:D

.field private final followerDamping:D

.field private followerVelocity:D

.field private input:D

.field private final spec:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;F)V
    .locals 6

    const-string/jumbo v0, "spec"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->spec:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    .line 58
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getFollowerDampingRatio()D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, v2

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getFollowerStiffness()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v0, v4

    iput-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->followerDamping:D

    .line 59
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getDeformationDampingRatio()D

    move-result-wide v0

    mul-double/2addr v0, v2

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getDeformationStiffness()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v0, v4

    iput-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformationDamping:D

    .line 60
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getAccelerationFilterStiffness()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    mul-double/2addr v0, v2

    iput-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->accelerationFilterDamping:D

    float-to-double p1, p2

    .line 61
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->follower:D

    .line 67
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->input:D

    return-void
.end method

.method public synthetic constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;FILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    .line 27
    sget-object p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec$Companion;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec$Companion;->getSegment()Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    move-result-object p1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/4 p2, 0x0

    .line 26
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;F)V

    return-void
.end method

.method private final getGain()D
    .locals 4

    .line 70
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformation:D

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->spec:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    if-ltz v0, :cond_0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getPositiveGain()D

    move-result-wide v0

    return-wide v0

    :cond_0
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getNegativeGain()D

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method public final advance(DF)V
    .locals 10

    .line 83
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_3

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_3

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_3

    float-to-double v1, p3

    .line 84
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->input:D

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p1, v0

    if-lez v0, :cond_1

    .line 92
    invoke-virtual {p0, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->reset(F)V

    return-void

    :cond_1
    const-wide/high16 v0, 0x406e000000000000L    # 240.0

    mul-double/2addr v0, p1

    .line 95
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    int-to-double v1, v0

    div-double/2addr p1, v1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 98
    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->spec:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getFollowerStiffness()D

    move-result-wide v2

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->input:D

    iget-wide v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->follower:D

    sub-double/2addr v4, v6

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->followerDamping:D

    iget-wide v8, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->followerVelocity:D

    mul-double/2addr v4, v8

    sub-double/2addr v2, v4

    mul-double v4, v2, p1

    add-double/2addr v8, v4

    .line 99
    iput-wide v8, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->followerVelocity:D

    mul-double/2addr v8, p1

    add-double/2addr v6, v8

    .line 100
    iput-wide v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->follower:D

    .line 101
    iget-object v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->spec:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getAccelerationFilterStiffness()D

    move-result-wide v4

    iget-wide v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->filteredAcceleration:D

    sub-double/2addr v2, v6

    mul-double/2addr v4, v2

    .line 102
    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->accelerationFilterDamping:D

    iget-wide v8, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->accelerationFilterVelocity:D

    mul-double/2addr v2, v8

    sub-double/2addr v4, v2

    mul-double/2addr v4, p1

    add-double/2addr v8, v4

    .line 103
    iput-wide v8, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->accelerationFilterVelocity:D

    mul-double/2addr v8, p1

    add-double/2addr v6, v8

    .line 104
    iput-wide v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->filteredAcceleration:D

    .line 105
    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformationDamping:D

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformationVelocity:D

    mul-double/2addr v2, v4

    sub-double/2addr v6, v2

    .line 106
    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->spec:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getDeformationStiffness()D

    move-result-wide v2

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformation:D

    mul-double/2addr v2, v4

    sub-double/2addr v6, v2

    .line 107
    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformationVelocity:D

    mul-double/2addr v6, p1

    add-double/2addr v2, v6

    iput-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformationVelocity:D

    mul-double/2addr v2, p1

    add-double/2addr v4, v2

    .line 108
    iput-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformation:D

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 110
    :cond_2
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->isRunning()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->reset(F)V

    :cond_3
    return-void
.end method

.method public final getVelocity()F
    .locals 4

    .line 73
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->getGain()D

    move-result-wide v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformationVelocity:D

    mul-double/2addr v0, v2

    double-to-float p0, v0

    return p0
.end method

.method public final getX()F
    .locals 10

    .line 71
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->getGain()D

    move-result-wide v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformation:D

    mul-double v4, v0, v2

    const-wide v6, -0x4033d70a3d70a3d7L    # -0.22

    const-wide v8, 0x3fcc28f5c28f5c29L    # 0.22

    invoke-static/range {v4 .. v9}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public final getY()F
    .locals 1

    .line 72
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->getX()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->verticalDeformation(F)F

    move-result p0

    return p0
.end method

.method public final isRunning()Z
    .locals 4

    .line 75
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->input:D

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->follower:D

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->followerVelocity:D

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3f847ae147ae147bL    # 0.01

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    .line 76
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->filteredAcceleration:D

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->accelerationFilterVelocity:D

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3fb999999999999aL    # 0.1

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    .line 77
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->getGain()D

    move-result-wide v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformation:D

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->getGain()D

    move-result-wide v0

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformationVelocity:D

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3f40624dd2f1a9fcL    # 5.0E-4

    cmpl-double p0, v0, v2

    if-gtz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final reset(F)V
    .locals 5

    .line 114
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

    :goto_0
    iput-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->input:D

    .line 115
    iput-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->follower:D

    .line 116
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->followerVelocity:D

    .line 117
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformation:D

    .line 118
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->deformationVelocity:D

    .line 119
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->filteredAcceleration:D

    .line 120
    iput-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->accelerationFilterVelocity:D

    return-void
.end method

.method public final verticalDeformation(F)F
    .locals 3

    neg-float v0, p1

    float-to-double v0, v0

    const/4 v2, 0x0

    cmpl-float p1, p1, v2

    .line 80
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation;->spec:Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;

    if-ltz p1, :cond_0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getPositiveXAspect()D

    move-result-wide p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeGlassDragDeformation$Spec;->getNegativeXAspect()D

    move-result-wide p0

    :goto_0
    mul-double/2addr v0, p0

    double-to-float p0, v0

    return p0
.end method
