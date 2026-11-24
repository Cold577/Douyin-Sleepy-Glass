.class public final enum Lio/github/cold577/sleepydouyin/SidebarIcon;
.super Ljava/lang/Enum;
.source "SidebarIconShape.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/github/cold577/sleepydouyin/SidebarIcon;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u000c\u0008\u0080\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B#\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010j\u0002\u0008\u0011\u00a8\u0006\u0012"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/SidebarIcon;",
        "",
        "option",
        "",
        "nativeClass",
        "fill",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;F)V",
        "getOption",
        "()Ljava/lang/String;",
        "getNativeClass",
        "getFill",
        "()F",
        "Like",
        "Comment",
        "Collect",
        "Share",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lio/github/cold577/sleepydouyin/SidebarIcon;

.field public static final enum Collect:Lio/github/cold577/sleepydouyin/SidebarIcon;

.field public static final enum Comment:Lio/github/cold577/sleepydouyin/SidebarIcon;

.field public static final enum Like:Lio/github/cold577/sleepydouyin/SidebarIcon;

.field public static final enum Share:Lio/github/cold577/sleepydouyin/SidebarIcon;


# instance fields
.field private final fill:F

.field private final nativeClass:Ljava/lang/String;

.field private final option:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lio/github/cold577/sleepydouyin/SidebarIcon;
    .locals 4

    sget-object v0, Lio/github/cold577/sleepydouyin/SidebarIcon;->Like:Lio/github/cold577/sleepydouyin/SidebarIcon;

    sget-object v1, Lio/github/cold577/sleepydouyin/SidebarIcon;->Comment:Lio/github/cold577/sleepydouyin/SidebarIcon;

    sget-object v2, Lio/github/cold577/sleepydouyin/SidebarIcon;->Collect:Lio/github/cold577/sleepydouyin/SidebarIcon;

    sget-object v3, Lio/github/cold577/sleepydouyin/SidebarIcon;->Share:Lio/github/cold577/sleepydouyin/SidebarIcon;

    filled-new-array {v0, v1, v2, v3}, [Lio/github/cold577/sleepydouyin/SidebarIcon;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 11

    .line 16
    new-instance v0, Lio/github/cold577/sleepydouyin/SidebarIcon;

    const/4 v6, 0x4

    const/4 v7, 0x0

    const-string v1, "Like"

    const/4 v2, 0x0

    const-string v3, "sidebar_like"

    const-string v4, "DiggAnimationView"

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Lio/github/cold577/sleepydouyin/SidebarIcon;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/SidebarIcon;->Like:Lio/github/cold577/sleepydouyin/SidebarIcon;

    .line 17
    new-instance v1, Lio/github/cold577/sleepydouyin/SidebarIcon;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v2, "Comment"

    const/4 v3, 0x1

    const-string v4, "sidebar_comment"

    const-string v5, "FeedCommentImageView"

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v8}, Lio/github/cold577/sleepydouyin/SidebarIcon;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v1, Lio/github/cold577/sleepydouyin/SidebarIcon;->Comment:Lio/github/cold577/sleepydouyin/SidebarIcon;

    .line 18
    new-instance v2, Lio/github/cold577/sleepydouyin/SidebarIcon;

    const-string v6, "FeedCollectAnimationView"

    const/high16 v7, 0x3f000000    # 0.5f

    const-string v3, "Collect"

    const/4 v4, 0x2

    const-string v5, "sidebar_collect"

    invoke-direct/range {v2 .. v7}, Lio/github/cold577/sleepydouyin/SidebarIcon;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;F)V

    sput-object v2, Lio/github/cold577/sleepydouyin/SidebarIcon;->Collect:Lio/github/cold577/sleepydouyin/SidebarIcon;

    .line 19
    new-instance v3, Lio/github/cold577/sleepydouyin/SidebarIcon;

    const/4 v9, 0x4

    const/4 v10, 0x0

    const-string v4, "Share"

    const/4 v5, 0x3

    const-string v6, "sidebar_share"

    const-string v7, "FeedShareImageView"

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v10}, Lio/github/cold577/sleepydouyin/SidebarIcon;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v3, Lio/github/cold577/sleepydouyin/SidebarIcon;->Share:Lio/github/cold577/sleepydouyin/SidebarIcon;

    invoke-static {}, Lio/github/cold577/sleepydouyin/SidebarIcon;->$values()[Lio/github/cold577/sleepydouyin/SidebarIcon;

    move-result-object v0

    sput-object v0, Lio/github/cold577/sleepydouyin/SidebarIcon;->$VALUES:[Lio/github/cold577/sleepydouyin/SidebarIcon;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lio/github/cold577/sleepydouyin/SidebarIcon;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "F)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/SidebarIcon;->option:Ljava/lang/String;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/SidebarIcon;->nativeClass:Ljava/lang/String;

    iput p5, p0, Lio/github/cold577/sleepydouyin/SidebarIcon;->fill:F

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;FILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    and-int/lit8 p6, p6, 0x4

    if-eqz p6, :cond_0

    const p5, 0x3f51eb85    # 0.82f

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    .line 15
    invoke-direct/range {v0 .. v5}, Lio/github/cold577/sleepydouyin/SidebarIcon;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;F)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lio/github/cold577/sleepydouyin/SidebarIcon;",
            ">;"
        }
    .end annotation

    sget-object v0, Lio/github/cold577/sleepydouyin/SidebarIcon;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/github/cold577/sleepydouyin/SidebarIcon;
    .locals 1

    const-class v0, Lio/github/cold577/sleepydouyin/SidebarIcon;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/SidebarIcon;

    return-object p0
.end method

.method public static values()[Lio/github/cold577/sleepydouyin/SidebarIcon;
    .locals 1

    sget-object v0, Lio/github/cold577/sleepydouyin/SidebarIcon;->$VALUES:[Lio/github/cold577/sleepydouyin/SidebarIcon;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/github/cold577/sleepydouyin/SidebarIcon;

    return-object v0
.end method


# virtual methods
.method public final getFill()F
    .locals 0

    .line 15
    iget p0, p0, Lio/github/cold577/sleepydouyin/SidebarIcon;->fill:F

    return p0
.end method

.method public final getNativeClass()Ljava/lang/String;
    .locals 0

    .line 15
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SidebarIcon;->nativeClass:Ljava/lang/String;

    return-object p0
.end method

.method public final getOption()Ljava/lang/String;
    .locals 0

    .line 15
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SidebarIcon;->option:Ljava/lang/String;

    return-object p0
.end method
