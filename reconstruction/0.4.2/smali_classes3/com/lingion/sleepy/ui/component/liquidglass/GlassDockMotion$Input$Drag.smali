.class public final Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;
.super Ljava/lang/Object;
.source "GlassDockMotion.kt"

# interfaces
.implements Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Drag"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\u0010\u0010\u0015\u001a\u00020\u0008H\u00c6\u0003\u00a2\u0006\u0004\u0008\u0016\u0010\u000cJ8\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001\u00a2\u0006\u0004\u0008\u0018\u0010\u0019J\u0014\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u00d6\u0083\u0004J\n\u0010\u001e\u001a\u00020\u001fH\u00d6\u0081\u0004J\n\u0010 \u001a\u00020!H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0013\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\n\n\u0002\u0010\u0011\u001a\u0004\u0008\u0010\u0010\u000c\u00ca\u0001\u000c\u0008#\u0012\u0008\u0008$\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\""
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;",
        "epoch",
        "",
        "target",
        "",
        "pull",
        "glowAt",
        "Landroidx/compose/ui/geometry/Offset;",
        "<init>",
        "(JFFJLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getEpoch",
        "()J",
        "getTarget",
        "()F",
        "getPull",
        "getGlowAt-F1C5BW0",
        "J",
        "component1",
        "component2",
        "component3",
        "component4",
        "component4-F1C5BW0",
        "copy",
        "copy-moWRBKg",
        "(JFFJ)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;",
        "equals",
        "",
        "other",
        "",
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
.field private final epoch:J

.field private final glowAt:J

.field private final pull:F

.field private final target:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(JFFJ)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->epoch:J

    iput p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->target:F

    iput p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->pull:F

    iput-wide p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->glowAt:J

    return-void
.end method

.method public synthetic constructor <init>(JFFJLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;-><init>(JFFJ)V

    return-void
.end method

.method public static synthetic copy-moWRBKg$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;JFFJILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;
    .locals 7

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->epoch:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    iget p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->target:F

    :cond_1
    move v3, p3

    and-int/lit8 p1, p7, 0x4

    if-eqz p1, :cond_2

    iget p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->pull:F

    :cond_2
    move v4, p4

    and-int/lit8 p7, p7, 0x8

    if-eqz p7, :cond_3

    iget-wide p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->glowAt:J

    :cond_3
    move-object v0, p0

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->copy-moWRBKg(JFFJ)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->epoch:J

    return-wide v0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->target:F

    return p0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->pull:F

    return p0
.end method

.method public final component4-F1C5BW0()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->glowAt:J

    return-wide v0
.end method

.method public final copy-moWRBKg(JFFJ)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;
    .locals 8

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;

    const/4 v7, 0x0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move-wide v5, p5

    invoke-direct/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;-><init>(JFFJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->epoch:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->epoch:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->target:F

    iget v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->target:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->pull:F

    iget v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->pull:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->glowAt:J

    iget-wide p0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->glowAt:J

    invoke-static {v3, v4, p0, p1}, Landroidx/compose/ui/geometry/Offset;->equals-impl0(JJ)Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getEpoch()J
    .locals 2

    .line 39
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->epoch:J

    return-wide v0
.end method

.method public final getGlowAt-F1C5BW0()J
    .locals 2

    .line 39
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->glowAt:J

    return-wide v0
.end method

.method public final getPull()F
    .locals 0

    .line 39
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->pull:F

    return p0
.end method

.method public final getTarget()F
    .locals 0

    .line 39
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->target:F

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->epoch:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->target:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->pull:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->glowAt:J

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Offset;->hashCode-impl(J)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->epoch:J

    iget v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->target:F

    iget v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->pull:F

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Drag;->glowAt:J

    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Offset;->toString-impl(J)Ljava/lang/String;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Drag(epoch="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", target="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pull="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", glowAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
