.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;
.super Ljava/lang/Object;
.source "LiquidGlassGeometry.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0015\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0081\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010\u0012\u001a\u00020\u0005H\u00c6\u0003\u00a2\u0006\u0004\u0008\u0013\u0010\rJ\u0010\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003\u00a2\u0006\u0004\u0008\u0015\u0010\rJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J8\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003H\u00c6\u0001\u00a2\u0006\u0004\u0008\u0018\u0010\u0019J\u0014\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u001d\u001a\u00020\u001eH\u00d6\u0081\u0004J\n\u0010\u001f\u001a\u00020 H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0013\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u000f\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000b\u00ca\u0001\u000c\u0008\"\u0012\u0008\u0008#\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006!"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;",
        "",
        "n",
        "",
        "joint",
        "Landroidx/compose/ui/geometry/Offset;",
        "center",
        "radius",
        "<init>",
        "(DJJDLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getN",
        "()D",
        "getJoint-F1C5BW0",
        "()J",
        "J",
        "getCenter-F1C5BW0",
        "getRadius",
        "component1",
        "component2",
        "component2-F1C5BW0",
        "component3",
        "component3-F1C5BW0",
        "component4",
        "copy",
        "copy-DUneCvk",
        "(DJJD)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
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


# instance fields
.field private final center:J

.field private final joint:J

.field private final n:D

.field private final radius:D


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(DJJD)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->n:D

    .line 78
    iput-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->joint:J

    .line 79
    iput-wide p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->center:J

    .line 80
    iput-wide p7, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->radius:D

    return-void
.end method

.method public synthetic constructor <init>(DJJDLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;-><init>(DJJD)V

    return-void
.end method

.method public static synthetic copy-DUneCvk$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;DJJDILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;
    .locals 9

    and-int/lit8 v0, p9, 0x1

    if-eqz v0, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->n:D

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p9, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->joint:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p9, 0x4

    if-eqz p1, :cond_2

    iget-wide p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->center:J

    :cond_2
    move-wide v5, p5

    and-int/lit8 p1, p9, 0x8

    if-eqz p1, :cond_3

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->radius:D

    move-wide v7, p1

    goto :goto_0

    :cond_3
    move-wide/from16 v7, p7

    :goto_0
    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->copy-DUneCvk(DJJD)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->n:D

    return-wide v0
.end method

.method public final component2-F1C5BW0()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->joint:J

    return-wide v0
.end method

.method public final component3-F1C5BW0()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->center:J

    return-wide v0
.end method

.method public final component4()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->radius:D

    return-wide v0
.end method

.method public final copy-DUneCvk(DJJD)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;
    .locals 10

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    const/4 v9, 0x0

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    move-wide/from16 v7, p7

    invoke-direct/range {v0 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;-><init>(DJJDLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->n:D

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->n:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->joint:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->joint:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/geometry/Offset;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->center:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->center:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/geometry/Offset;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->radius:D

    iget-wide p0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->radius:D

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    if-eqz p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getCenter-F1C5BW0()J
    .locals 2

    .line 79
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->center:J

    return-wide v0
.end method

.method public final getJoint-F1C5BW0()J
    .locals 2

    .line 78
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->joint:J

    return-wide v0
.end method

.method public final getN()D
    .locals 2

    .line 77
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->n:D

    return-wide v0
.end method

.method public final getRadius()D
    .locals 2

    .line 80
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->radius:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->n:D

    invoke-static {v0, v1}, Ljava/lang/Double;->hashCode(D)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->joint:J

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Offset;->hashCode-impl(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->center:J

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Offset;->hashCode-impl(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->radius:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->n:D

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->joint:J

    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/Offset;->toString-impl(J)Ljava/lang/String;

    move-result-object v2

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->center:J

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->toString-impl(J)Ljava/lang/String;

    move-result-object v3

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->radius:D

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v6, "LiquidGlassOctant(n="

    invoke-direct {p0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", joint="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", center="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", radius="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
