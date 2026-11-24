.class public final Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;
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
    name = "Press"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\u0010\u0010\u0012\u001a\u00020\u0007H\u00c6\u0003\u00a2\u0006\u0004\u0008\u0013\u0010\u000bJ.\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001\u00a2\u0006\u0004\u0008\u0015\u0010\u0016J\u0014\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u00d6\u0083\u0004J\n\u0010\u001b\u001a\u00020\u001cH\u00d6\u0081\u0004J\n\u0010\u001d\u001a\u00020\u001eH\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\u000e\u0010\u000b\u00ca\u0001\u000c\u0008 \u0012\u0008\u0008!\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;",
        "epoch",
        "",
        "target",
        "",
        "glowAt",
        "Landroidx/compose/ui/geometry/Offset;",
        "<init>",
        "(JFJLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getEpoch",
        "()J",
        "getTarget",
        "()F",
        "getGlowAt-F1C5BW0",
        "J",
        "component1",
        "component2",
        "component3",
        "component3-F1C5BW0",
        "copy",
        "copy-0AR0LA0",
        "(JFJ)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;",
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

.field private final target:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(JFJ)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->epoch:J

    iput p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->target:F

    iput-wide p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->glowAt:J

    return-void
.end method

.method public synthetic constructor <init>(JFJLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;-><init>(JFJ)V

    return-void
.end method

.method public static synthetic copy-0AR0LA0$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;JFJILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;
    .locals 6

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->epoch:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p6, 0x2

    if-eqz p1, :cond_1

    iget p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->target:F

    :cond_1
    move v3, p3

    and-int/lit8 p6, p6, 0x4

    if-eqz p6, :cond_2

    iget-wide p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->glowAt:J

    :cond_2
    move-object v0, p0

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->copy-0AR0LA0(JFJ)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->epoch:J

    return-wide v0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->target:F

    return p0
.end method

.method public final component3-F1C5BW0()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->glowAt:J

    return-wide v0
.end method

.method public final copy-0AR0LA0(JFJ)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;
    .locals 7

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;

    const/4 v6, 0x0

    move-wide v1, p1

    move v3, p3

    move-wide v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;-><init>(JFJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->epoch:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->epoch:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->target:F

    iget v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->target:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->glowAt:J

    iget-wide p0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->glowAt:J

    invoke-static {v3, v4, p0, p1}, Landroidx/compose/ui/geometry/Offset;->equals-impl0(JJ)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getEpoch()J
    .locals 2

    .line 38
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->epoch:J

    return-wide v0
.end method

.method public final getGlowAt-F1C5BW0()J
    .locals 2

    .line 38
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->glowAt:J

    return-wide v0
.end method

.method public final getTarget()F
    .locals 0

    .line 38
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->target:F

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->epoch:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->target:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->glowAt:J

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Offset;->hashCode-impl(J)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->epoch:J

    iget v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->target:F

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Press;->glowAt:J

    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->toString-impl(J)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Press(epoch="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", target="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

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
