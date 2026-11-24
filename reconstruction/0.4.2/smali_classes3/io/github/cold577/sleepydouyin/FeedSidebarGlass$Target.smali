.class final Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;
.super Ljava/lang/Object;
.source "FeedSidebarGlass.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/FeedSidebarGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Target"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0006H\u00c6\u0003J\'\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u00c6\u0001J\u0014\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0015\u001a\u00020\u0016H\u00d6\u0081\u0004J\n\u0010\u0017\u001a\u00020\u0018H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0019"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;",
        "",
        "control",
        "Landroid/view/View;",
        "glyph",
        "icon",
        "Lio/github/cold577/sleepydouyin/SidebarIcon;",
        "<init>",
        "(Landroid/view/View;Landroid/view/View;Lio/github/cold577/sleepydouyin/SidebarIcon;)V",
        "getControl",
        "()Landroid/view/View;",
        "getGlyph",
        "getIcon",
        "()Lio/github/cold577/sleepydouyin/SidebarIcon;",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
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
.field private final control:Landroid/view/View;

.field private final glyph:Landroid/view/View;

.field private final icon:Lio/github/cold577/sleepydouyin/SidebarIcon;


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/view/View;Lio/github/cold577/sleepydouyin/SidebarIcon;)V
    .locals 1

    const-string v0, "control"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "glyph"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "icon"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->control:Landroid/view/View;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->glyph:Landroid/view/View;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->icon:Lio/github/cold577/sleepydouyin/SidebarIcon;

    return-void
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;Landroid/view/View;Landroid/view/View;Lio/github/cold577/sleepydouyin/SidebarIcon;ILjava/lang/Object;)Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->control:Landroid/view/View;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->glyph:Landroid/view/View;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->icon:Lio/github/cold577/sleepydouyin/SidebarIcon;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->copy(Landroid/view/View;Landroid/view/View;Lio/github/cold577/sleepydouyin/SidebarIcon;)Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->control:Landroid/view/View;

    return-object p0
.end method

.method public final component2()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->glyph:Landroid/view/View;

    return-object p0
.end method

.method public final component3()Lio/github/cold577/sleepydouyin/SidebarIcon;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->icon:Lio/github/cold577/sleepydouyin/SidebarIcon;

    return-object p0
.end method

.method public final copy(Landroid/view/View;Landroid/view/View;Lio/github/cold577/sleepydouyin/SidebarIcon;)Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;
    .locals 0

    const-string p0, "control"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "glyph"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "icon"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;

    invoke-direct {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;-><init>(Landroid/view/View;Landroid/view/View;Lio/github/cold577/sleepydouyin/SidebarIcon;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->control:Landroid/view/View;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->control:Landroid/view/View;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->glyph:Landroid/view/View;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->glyph:Landroid/view/View;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->icon:Lio/github/cold577/sleepydouyin/SidebarIcon;

    iget-object p1, p1, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->icon:Lio/github/cold577/sleepydouyin/SidebarIcon;

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getControl()Landroid/view/View;
    .locals 0

    .line 17
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->control:Landroid/view/View;

    return-object p0
.end method

.method public final getGlyph()Landroid/view/View;
    .locals 0

    .line 17
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->glyph:Landroid/view/View;

    return-object p0
.end method

.method public final getIcon()Lio/github/cold577/sleepydouyin/SidebarIcon;
    .locals 0

    .line 17
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->icon:Lio/github/cold577/sleepydouyin/SidebarIcon;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->control:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->glyph:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->icon:Lio/github/cold577/sleepydouyin/SidebarIcon;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/SidebarIcon;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->control:Landroid/view/View;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->glyph:Landroid/view/View;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$Target;->icon:Lio/github/cold577/sleepydouyin/SidebarIcon;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Target(control="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", glyph="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", icon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
