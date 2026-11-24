.class public final Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;
.super Ljava/lang/Object;
.source "LiquidGlassPhysics.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u0012\n\u0002\u0010\u0006\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001AB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010)\u001a\u00020\u00052\u0006\u0010*\u001a\u00020\u00052\u0006\u0010+\u001a\u00020\u0005J\u000e\u0010,\u001a\u00020\u00052\u0006\u0010-\u001a\u00020\u0005J@\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020\u00052\u0006\u00101\u001a\u00020\u00052\u0006\u00102\u001a\u00020\u00052\u0006\u00103\u001a\u00020\u00052\u0006\u00104\u001a\u00020\u00052\u0006\u00105\u001a\u00020\u00052\u0008\u0008\u0002\u00106\u001a\u00020\u0005J\u0016\u00107\u001a\u0002082\u0006\u00109\u001a\u00020\u00052\u0006\u0010:\u001a\u00020\rJ\u0016\u0010;\u001a\u00020\u00052\u0006\u0010<\u001a\u00020\u00052\u0006\u0010=\u001a\u00020\u0005J\u0018\u0010>\u001a\u00020\u00052\u0006\u0010?\u001a\u00020\u00052\u0008\u0008\u0002\u0010@\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020 X\u0086T\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008C\u0012\u0008\u0008D\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006B"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;",
        "",
        "<init>",
        "()V",
        "BAR_HEIGHT",
        "",
        "BAR_PADDING",
        "EDGE_MARGIN",
        "SHADOW_ROOM",
        "HIT_SLOP",
        "MAX_ITEM_EXTENT",
        "MIN_LENS_WIDTH",
        "FULL_WIDTH_COUNT",
        "",
        "ICON_SIZE",
        "LABEL_GAP",
        "LABEL_INSET",
        "LABEL_SIZE",
        "LABEL_LEADING",
        "MIN_LABEL_SIZE",
        "PRESS_GROWTH",
        "MAX_PRESS_GROWTH",
        "LENS_GROWTH",
        "LENS_MAGNIFY",
        "LIFT_SNAP",
        "LIFT_RELEASE",
        "JELLY_SPEED",
        "JELLY_STRETCH",
        "JELLY_BRAKE",
        "JELLY_SQUASH",
        "JELLY_ASPECT",
        "JELLY_REST",
        "",
        "GLOW_REACH",
        "GLOW_GROWTH",
        "GLOW_PEAK",
        "GLOW_WASH",
        "OVERDRAG",
        "PULL_LIMIT",
        "PULL_STRETCH",
        "FLING_PROJECTION_SEC",
        "rubberBand",
        "overshoot",
        "limit",
        "saturate",
        "value",
        "lensRect",
        "Landroidx/compose/ui/geometry/Rect;",
        "position",
        "stretch",
        "pitch",
        "width",
        "height",
        "lift",
        "stretchY",
        "dockLayout",
        "Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;",
        "span",
        "count",
        "wobbleTarget",
        "velocity",
        "acceleration",
        "pressGrowthOf",
        "side",
        "maxGrowth",
        "DockLayout",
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

.field public static final BAR_HEIGHT:F = 62.0f

.field public static final BAR_PADDING:F = 4.0f

.field public static final EDGE_MARGIN:F = 21.0f

.field public static final FLING_PROJECTION_SEC:D = 0.1

.field public static final FULL_WIDTH_COUNT:I = 0x5

.field public static final GLOW_GROWTH:F = 3.0f

.field public static final GLOW_PEAK:F = 0.06f

.field public static final GLOW_REACH:F = 28.0f

.field public static final GLOW_WASH:F = 0.7f

.field public static final HIT_SLOP:F = 8.0f

.field public static final ICON_SIZE:F = 28.0f

.field public static final INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;

.field public static final JELLY_ASPECT:F = 1.35f

.field public static final JELLY_BRAKE:F = 25.0f

.field public static final JELLY_REST:D = 0.003

.field public static final JELLY_SPEED:F = 2.4f

.field public static final JELLY_SQUASH:F = 0.16f

.field public static final JELLY_STRETCH:F = 0.24f

.field public static final LABEL_GAP:F = 2.0f

.field public static final LABEL_INSET:F = 2.0f

.field public static final LABEL_LEADING:F = 14.5f

.field public static final LABEL_SIZE:F = 10.0f

.field public static final LENS_GROWTH:F = 8.0f

.field public static final LENS_MAGNIFY:F = 0.16f

.field public static final LIFT_RELEASE:F = 0.04f

.field public static final LIFT_SNAP:F = 0.975f

.field public static final MAX_ITEM_EXTENT:F = 86.0f

.field public static final MAX_PRESS_GROWTH:F = 16.0f

.field public static final MIN_LABEL_SIZE:F = 9.0f

.field public static final MIN_LENS_WIDTH:F = 94.0f

.field public static final OVERDRAG:F = 0.35f

.field public static final PRESS_GROWTH:F = 0.125f

.field public static final PULL_LIMIT:F = 0.21875f

.field public static final PULL_STRETCH:F = 0.5f

.field public static final SHADOW_ROOM:F = 8.0f


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;-><init>()V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 373
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic lensRect$default(Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;FFFFFFFILjava/lang/Object;)Landroidx/compose/ui/geometry/Rect;
    .locals 9

    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_0

    neg-float v0, p2

    const v1, 0x3faccccd    # 1.35f

    mul-float/2addr v0, v1

    move v8, v0

    goto :goto_0

    :cond_0
    move/from16 v8, p7

    :goto_0
    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    .line 422
    invoke-virtual/range {v1 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->lensRect(FFFFFFF)Landroidx/compose/ui/geometry/Rect;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic pressGrowthOf$default(Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;FFILjava/lang/Object;)F
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/high16 p2, 0x41800000    # 16.0f

    .line 466
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->pressGrowthOf(FF)F

    move-result p0

    return p0
.end method


# virtual methods
.method public final dockLayout(FI)Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;
    .locals 5

    const/high16 p0, 0x40800000    # 4.0f

    const/high16 v0, 0x41000000    # 8.0f

    const/4 v1, 0x1

    if-gt p2, v1, :cond_0

    .line 447
    new-instance p2, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;

    sub-float v0, p1, v0

    invoke-direct {p2, v0, p1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;-><init>(FFF)V

    return-object p2

    :cond_0
    sub-float v2, p1, v0

    int-to-float v3, p2

    div-float/2addr v2, v3

    add-float/2addr v0, v2

    const/high16 v3, 0x42bc0000    # 94.0f

    cmpl-float v4, v0, v3

    if-ltz v4, :cond_1

    .line 451
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;

    invoke-direct {p1, v2, v0, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;-><init>(FFF)V

    return-object p1

    .line 453
    :cond_1
    invoke-static {v3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    sub-float/2addr p1, p0

    sub-int/2addr p2, v1

    int-to-float p2, p2

    div-float/2addr p1, p2

    .line 455
    new-instance p2, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;

    sub-float v0, p0, p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-direct {p2, p1, p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;-><init>(FFF)V

    return-object p2
.end method

.method public final lensRect(FFFFFFF)Landroidx/compose/ui/geometry/Rect;
    .locals 0

    const/high16 p0, 0x41800000    # 16.0f

    mul-float/2addr p6, p0

    add-float/2addr p4, p6

    const/high16 p0, 0x3f800000    # 1.0f

    add-float/2addr p2, p0

    mul-float/2addr p4, p2

    add-float/2addr p6, p5

    add-float/2addr p7, p0

    mul-float/2addr p6, p7

    .line 434
    new-instance p0, Landroidx/compose/ui/geometry/Rect;

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    mul-float/2addr p1, p3

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p4, p2

    sub-float p3, p1, p4

    sub-float p7, p5, p6

    div-float/2addr p7, p2

    add-float/2addr p1, p4

    add-float/2addr p5, p6

    div-float/2addr p5, p2

    invoke-direct {p0, p3, p7, p1, p5}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    return-object p0
.end method

.method public final pressGrowthOf(FF)F
    .locals 0

    const/high16 p0, 0x3e800000    # 0.25f

    div-float/2addr p2, p1

    .line 467
    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method public final rubberBand(FF)F
    .locals 1

    .line 412
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v0, 0x3f0ccccd    # 0.55f

    mul-float/2addr p0, v0

    div-float/2addr p0, p2

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p0, v0

    div-float p0, v0, p0

    sub-float/2addr v0, p0

    mul-float/2addr p2, v0

    .line 413
    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p0

    mul-float/2addr p2, p0

    return p2
.end method

.method public final saturate(F)F
    .locals 4

    float-to-double p0, p1

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double/2addr p0, v0

    .line 418
    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double/2addr p0, v2

    div-double/2addr v0, p0

    sub-double/2addr v2, v0

    double-to-float p0, v2

    return p0
.end method

.method public final wobbleTarget(FF)F
    .locals 1

    neg-float p2, p2

    .line 460
    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result v0

    mul-float/2addr p2, v0

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 461
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x4019999a    # 2.4f

    div-float/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->saturate(F)F

    move-result p1

    const v0, 0x3e75c28f    # 0.24f

    mul-float/2addr p1, v0

    const/high16 v0, 0x41c80000    # 25.0f

    div-float/2addr p2, v0

    .line 462
    invoke-virtual {p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics;->saturate(F)F

    move-result p0

    const p2, 0x3e23d70a    # 0.16f

    mul-float/2addr p0, p2

    sub-float/2addr p1, p0

    return p1
.end method
