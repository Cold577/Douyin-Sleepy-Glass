.class final Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;
.super Ljava/lang/Object;
.source "DockPlatterShape.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Key"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0010\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003\u00a2\u0006\u0004\u0008\u0012\u0010\u000bJ\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0007H\u00c6\u0003J.\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001\u00a2\u0006\u0004\u0008\u0016\u0010\u0017J\u0014\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u001b\u001a\u00020\u001cH\u00d6\u0081\u0004J\n\u0010\u001d\u001a\u00020\u001eH\u00d6\u0081\u0004R\u0013\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\u000c\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;",
        "",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "direction",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "density",
        "",
        "<init>",
        "(JLandroidx/compose/ui/unit/LayoutDirection;FLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getSize-NH-jbRc",
        "()J",
        "J",
        "getDirection",
        "()Landroidx/compose/ui/unit/LayoutDirection;",
        "getDensity",
        "()F",
        "component1",
        "component1-NH-jbRc",
        "component2",
        "component3",
        "copy",
        "copy-Pq9zytI",
        "(JLandroidx/compose/ui/unit/LayoutDirection;F)Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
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
.field private final density:F

.field private final direction:Landroidx/compose/ui/unit/LayoutDirection;

.field private final size:J


# direct methods
.method private constructor <init>(JLandroidx/compose/ui/unit/LayoutDirection;F)V
    .locals 1

    const-string v0, "direction"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->size:J

    iput-object p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->direction:Landroidx/compose/ui/unit/LayoutDirection;

    iput p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->density:F

    return-void
.end method

.method public synthetic constructor <init>(JLandroidx/compose/ui/unit/LayoutDirection;FLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;-><init>(JLandroidx/compose/ui/unit/LayoutDirection;F)V

    return-void
.end method

.method public static synthetic copy-Pq9zytI$default(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;JLandroidx/compose/ui/unit/LayoutDirection;FILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->size:J

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->direction:Landroidx/compose/ui/unit/LayoutDirection;

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->density:F

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->copy-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;F)Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1-NH-jbRc()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->size:J

    return-wide v0
.end method

.method public final component2()Landroidx/compose/ui/unit/LayoutDirection;
    .locals 0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->direction:Landroidx/compose/ui/unit/LayoutDirection;

    return-object p0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->density:F

    return p0
.end method

.method public final copy-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;F)Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;
    .locals 6

    const-string p0, "direction"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;

    const/4 v5, 0x0

    move-wide v1, p1

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;-><init>(JLandroidx/compose/ui/unit/LayoutDirection;FLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->size:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->size:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/geometry/Size;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->direction:Landroidx/compose/ui/unit/LayoutDirection;

    iget-object v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->direction:Landroidx/compose/ui/unit/LayoutDirection;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->density:F

    iget p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->density:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getDensity()F
    .locals 0

    .line 18
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->density:F

    return p0
.end method

.method public final getDirection()Landroidx/compose/ui/unit/LayoutDirection;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->direction:Landroidx/compose/ui/unit/LayoutDirection;

    return-object p0
.end method

.method public final getSize-NH-jbRc()J
    .locals 2

    .line 18
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->size:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->size:J

    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Size;->hashCode-impl(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->direction:Landroidx/compose/ui/unit/LayoutDirection;

    invoke-virtual {v1}, Landroidx/compose/ui/unit/LayoutDirection;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->density:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->size:J

    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Size;->toString-impl(J)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->direction:Landroidx/compose/ui/unit/LayoutDirection;

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->density:F

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Key(size="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", direction="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", density="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
