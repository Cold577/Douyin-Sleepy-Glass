.class final Lio/github/cold577/sleepydouyin/HostResources$RoleIds;
.super Ljava/lang/Object;
.source "HostResources.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/HostResources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RoleIds"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/HostResources$RoleIds$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000e\u0010\u000c\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u000eJ\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0014\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0016\u001a\u00020\u0003H\u00d6\u0081\u0004J\n\u0010\u0017\u001a\u00020\u0018H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\t\u00a8\u0006\u0019"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/HostResources$RoleIds;",
        "",
        "v410",
        "",
        "v411",
        "v412",
        "<init>",
        "(III)V",
        "getV410",
        "()I",
        "getV411",
        "getV412",
        "forProfile",
        "profile",
        "Lio/github/cold577/sleepydouyin/HostResources$Profile;",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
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


# instance fields
.field private final v410:I

.field private final v411:I

.field private final v412:I


# direct methods
.method public constructor <init>(III)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v410:I

    iput p2, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v411:I

    iput p3, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v412:I

    return-void
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/HostResources$RoleIds;IIIILjava/lang/Object;)Lio/github/cold577/sleepydouyin/HostResources$RoleIds;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v410:I

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v411:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v412:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->copy(III)Lio/github/cold577/sleepydouyin/HostResources$RoleIds;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v410:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v411:I

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v412:I

    return p0
.end method

.method public final copy(III)Lio/github/cold577/sleepydouyin/HostResources$RoleIds;
    .locals 0

    new-instance p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;

    invoke-direct {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;-><init>(III)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;

    iget v1, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v410:I

    iget v3, p1, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v410:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v411:I

    iget v3, p1, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v411:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v412:I

    iget p1, p1, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v412:I

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final forProfile(Lio/github/cold577/sleepydouyin/HostResources$Profile;)I
    .locals 1

    const-string v0, "profile"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    sget-object v0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/HostResources$Profile;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 p0, 0x4

    if-ne p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 22
    :cond_1
    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v412:I

    return p0

    .line 21
    :cond_2
    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v411:I

    return p0

    .line 20
    :cond_3
    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v410:I

    return p0
.end method

.method public final getV410()I
    .locals 0

    .line 18
    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v410:I

    return p0
.end method

.method public final getV411()I
    .locals 0

    .line 18
    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v411:I

    return p0
.end method

.method public final getV412()I
    .locals 0

    .line 18
    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v412:I

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v410:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v411:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v412:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v410:I

    iget v1, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v411:I

    iget p0, p0, Lio/github/cold577/sleepydouyin/HostResources$RoleIds;->v412:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "RoleIds(v410="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", v411="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", v412="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
