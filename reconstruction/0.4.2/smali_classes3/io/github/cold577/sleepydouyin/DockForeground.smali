.class public final Lio/github/cold577/sleepydouyin/DockForeground;
.super Ljava/lang/Object;
.source "ModuleSleepyDock.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0011\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0081\u0008\u0018\u00002\u00020\u0001B%\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0014\u0010\u0012\u001a\u00020\u00032\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0014\u001a\u00020\u0015H\u00d6\u0081\u0004J\n\u0010\u0016\u001a\u00020\u0017H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0011\u0010\u000c\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\t\u00ca\u0001\u000c\u0008\u0019\u0012\u0008\u0008\u001a\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u0018"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/DockForeground;",
        "",
        "labelsRaised",
        "",
        "iconsRaised",
        "badgesRaised",
        "<init>",
        "(ZZZ)V",
        "getLabelsRaised",
        "()Z",
        "getIconsRaised",
        "getBadgesRaised",
        "anyRaised",
        "getAnyRaised",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "douyin-module",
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
.field private final badgesRaised:Z

.field private final iconsRaised:Z

.field private final labelsRaised:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lio/github/cold577/sleepydouyin/DockForeground;-><init>(ZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(ZZZ)V
    .locals 0

    .line 1173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/DockForeground;->labelsRaised:Z

    iput-boolean p2, p0, Lio/github/cold577/sleepydouyin/DockForeground;->iconsRaised:Z

    .line 1174
    iput-boolean p3, p0, Lio/github/cold577/sleepydouyin/DockForeground;->badgesRaised:Z

    return-void
.end method

.method public synthetic constructor <init>(ZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p5, p4, 0x1

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    move p2, v0

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    move p3, v0

    .line 1173
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/DockForeground;-><init>(ZZZ)V

    return-void
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/DockForeground;ZZZILjava/lang/Object;)Lio/github/cold577/sleepydouyin/DockForeground;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-boolean p1, p0, Lio/github/cold577/sleepydouyin/DockForeground;->labelsRaised:Z

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-boolean p2, p0, Lio/github/cold577/sleepydouyin/DockForeground;->iconsRaised:Z

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lio/github/cold577/sleepydouyin/DockForeground;->badgesRaised:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/DockForeground;->copy(ZZZ)Lio/github/cold577/sleepydouyin/DockForeground;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->labelsRaised:Z

    return p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->iconsRaised:Z

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->badgesRaised:Z

    return p0
.end method

.method public final copy(ZZZ)Lio/github/cold577/sleepydouyin/DockForeground;
    .locals 0

    new-instance p0, Lio/github/cold577/sleepydouyin/DockForeground;

    invoke-direct {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/DockForeground;-><init>(ZZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/DockForeground;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/DockForeground;

    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/DockForeground;->labelsRaised:Z

    iget-boolean v3, p1, Lio/github/cold577/sleepydouyin/DockForeground;->labelsRaised:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/DockForeground;->iconsRaised:Z

    iget-boolean v3, p1, Lio/github/cold577/sleepydouyin/DockForeground;->iconsRaised:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->badgesRaised:Z

    iget-boolean p1, p1, Lio/github/cold577/sleepydouyin/DockForeground;->badgesRaised:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getAnyRaised()Z
    .locals 1

    .line 1175
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->labelsRaised:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->iconsRaised:Z

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->badgesRaised:Z

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final getBadgesRaised()Z
    .locals 0

    .line 1174
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->badgesRaised:Z

    return p0
.end method

.method public final getIconsRaised()Z
    .locals 0

    .line 1173
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->iconsRaised:Z

    return p0
.end method

.method public final getLabelsRaised()Z
    .locals 0

    .line 1173
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->labelsRaised:Z

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->labelsRaised:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/DockForeground;->iconsRaised:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->badgesRaised:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->labelsRaised:Z

    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/DockForeground;->iconsRaised:Z

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DockForeground;->badgesRaised:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DockForeground(labelsRaised="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", iconsRaised="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", badgesRaised="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
