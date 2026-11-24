.class public final Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;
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
    name = "Glow"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010\r\u001a\u00020\u0005H\u00c6\u0003\u00a2\u0006\u0004\u0008\u000e\u0010\tJ$\u0010\u000f\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J\u0014\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u00d6\u0083\u0004J\n\u0010\u0016\u001a\u00020\u0017H\u00d6\u0081\u0004J\n\u0010\u0018\u001a\u00020\u0019H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u000b\u001a\u0004\u0008\n\u0010\t\u00ca\u0001\u000c\u0008\u001b\u0012\u0008\u0008\u001c\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input;",
        "epoch",
        "",
        "at",
        "Landroidx/compose/ui/geometry/Offset;",
        "<init>",
        "(JJLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getEpoch",
        "()J",
        "getAt-F1C5BW0",
        "J",
        "component1",
        "component2",
        "component2-F1C5BW0",
        "copy",
        "copy-Uv8p0NA",
        "(JJ)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;",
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
.field private final at:J

.field private final epoch:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(JJ)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->epoch:J

    iput-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->at:J

    return-void
.end method

.method public synthetic constructor <init>(JJLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;-><init>(JJ)V

    return-void
.end method

.method public static synthetic copy-Uv8p0NA$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;JJILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->epoch:J

    :cond_0
    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_1

    iget-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->at:J

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->copy-Uv8p0NA(JJ)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->epoch:J

    return-wide v0
.end method

.method public final component2-F1C5BW0()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->at:J

    return-wide v0
.end method

.method public final copy-Uv8p0NA(JJ)Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;
    .locals 6

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;

    const/4 v5, 0x0

    move-wide v1, p1

    move-wide v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;-><init>(JJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->epoch:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->epoch:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->at:J

    iget-wide p0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->at:J

    invoke-static {v3, v4, p0, p1}, Landroidx/compose/ui/geometry/Offset;->equals-impl0(JJ)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getAt-F1C5BW0()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->at:J

    return-wide v0
.end method

.method public final getEpoch()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->epoch:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->epoch:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->at:J

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Offset;->hashCode-impl(J)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->epoch:J

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$Input$Glow;->at:J

    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/Offset;->toString-impl(J)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Glow(epoch="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", at="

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
