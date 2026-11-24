.class final Lio/github/cold577/sleepydouyin/DestinationTransform;
.super Ljava/lang/Object;
.source "ModuleSleepyDock.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/DestinationTransform$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u001b\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010\u000c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0014\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0010\u001a\u00020\u0011H\u00d6\u0081\u0004J\n\u0010\u0012\u001a\u00020\u0013H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008\u00a8\u0006\u0015"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/DestinationTransform;",
        "",
        "scaleX",
        "",
        "scaleY",
        "<init>",
        "(FF)V",
        "getScaleX",
        "()F",
        "getScaleY",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "Companion",
        "douyin-module"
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
.field public static final Companion:Lio/github/cold577/sleepydouyin/DestinationTransform$Companion;

.field private static final Identity:Lio/github/cold577/sleepydouyin/DestinationTransform;


# instance fields
.field private final scaleX:F

.field private final scaleY:F


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lio/github/cold577/sleepydouyin/DestinationTransform$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/github/cold577/sleepydouyin/DestinationTransform$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/DestinationTransform;->Companion:Lio/github/cold577/sleepydouyin/DestinationTransform$Companion;

    .line 1055
    new-instance v0, Lio/github/cold577/sleepydouyin/DestinationTransform;

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-direct {v0, v2, v2, v3, v1}, Lio/github/cold577/sleepydouyin/DestinationTransform;-><init>(FFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/DestinationTransform;->Identity:Lio/github/cold577/sleepydouyin/DestinationTransform;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v2, v0, v1}, Lio/github/cold577/sleepydouyin/DestinationTransform;-><init>(FFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(FF)V
    .locals 0

    .line 1050
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1051
    iput p1, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleX:F

    .line 1052
    iput p2, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleY:F

    return-void
.end method

.method public synthetic constructor <init>(FFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p4, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move p2, v0

    .line 1050
    :cond_1
    invoke-direct {p0, p1, p2}, Lio/github/cold577/sleepydouyin/DestinationTransform;-><init>(FF)V

    return-void
.end method

.method public static final synthetic access$getIdentity$cp()Lio/github/cold577/sleepydouyin/DestinationTransform;
    .locals 1

    .line 1050
    sget-object v0, Lio/github/cold577/sleepydouyin/DestinationTransform;->Identity:Lio/github/cold577/sleepydouyin/DestinationTransform;

    return-object v0
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/DestinationTransform;FFILjava/lang/Object;)Lio/github/cold577/sleepydouyin/DestinationTransform;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleX:F

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleY:F

    :cond_1
    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/DestinationTransform;->copy(FF)Lio/github/cold577/sleepydouyin/DestinationTransform;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 0

    iget p0, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleX:F

    return p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleY:F

    return p0
.end method

.method public final copy(FF)Lio/github/cold577/sleepydouyin/DestinationTransform;
    .locals 0

    new-instance p0, Lio/github/cold577/sleepydouyin/DestinationTransform;

    invoke-direct {p0, p1, p2}, Lio/github/cold577/sleepydouyin/DestinationTransform;-><init>(FF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/DestinationTransform;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/DestinationTransform;

    iget v1, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleX:F

    iget v3, p1, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleX:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleY:F

    iget p1, p1, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleY:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getScaleX()F
    .locals 0

    .line 1051
    iget p0, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleX:F

    return p0
.end method

.method public final getScaleY()F
    .locals 0

    .line 1052
    iget p0, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleY:F

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleX:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleY:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleX:F

    iget p0, p0, Lio/github/cold577/sleepydouyin/DestinationTransform;->scaleY:F

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DestinationTransform(scaleX="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scaleY="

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
