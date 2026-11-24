.class final enum Lio/github/cold577/sleepydouyin/HostResources$Profile;
.super Ljava/lang/Enum;
.source "HostResources.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/HostResources;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Profile"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/github/cold577/sleepydouyin/HostResources$Profile;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000b\u0008\u0082\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u001b\u0008\u0002\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008j\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\r\u00a8\u0006\u000e"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/HostResources$Profile;",
        "",
        "version",
        "",
        "label",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V",
        "getVersion",
        "()Ljava/lang/String;",
        "getLabel",
        "V410",
        "V411",
        "V412",
        "UNKNOWN",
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

.field private static final synthetic $VALUES:[Lio/github/cold577/sleepydouyin/HostResources$Profile;

.field public static final enum UNKNOWN:Lio/github/cold577/sleepydouyin/HostResources$Profile;

.field public static final enum V410:Lio/github/cold577/sleepydouyin/HostResources$Profile;

.field public static final enum V411:Lio/github/cold577/sleepydouyin/HostResources$Profile;

.field public static final enum V412:Lio/github/cold577/sleepydouyin/HostResources$Profile;


# instance fields
.field private final label:Ljava/lang/String;

.field private final version:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lio/github/cold577/sleepydouyin/HostResources$Profile;
    .locals 4

    sget-object v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->V410:Lio/github/cold577/sleepydouyin/HostResources$Profile;

    sget-object v1, Lio/github/cold577/sleepydouyin/HostResources$Profile;->V411:Lio/github/cold577/sleepydouyin/HostResources$Profile;

    sget-object v2, Lio/github/cold577/sleepydouyin/HostResources$Profile;->V412:Lio/github/cold577/sleepydouyin/HostResources$Profile;

    sget-object v3, Lio/github/cold577/sleepydouyin/HostResources$Profile;->UNKNOWN:Lio/github/cold577/sleepydouyin/HostResources$Profile;

    filled-new-array {v0, v1, v2, v3}, [Lio/github/cold577/sleepydouyin/HostResources$Profile;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 13
    new-instance v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;

    const-string v1, "41.0.0"

    const-string v2, "41.0.0/410000 resource table"

    const-string v3, "V410"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lio/github/cold577/sleepydouyin/HostResources$Profile;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->V410:Lio/github/cold577/sleepydouyin/HostResources$Profile;

    .line 14
    new-instance v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;

    const-string v1, "41.1.0"

    const-string v2, "41.1.0/410101 resource table"

    const-string v3, "V411"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lio/github/cold577/sleepydouyin/HostResources$Profile;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->V411:Lio/github/cold577/sleepydouyin/HostResources$Profile;

    .line 15
    new-instance v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;

    const-string v1, "41.2.0"

    const-string v2, "41.2.0/410201 resource table"

    const-string v3, "V412"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v1, v2}, Lio/github/cold577/sleepydouyin/HostResources$Profile;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->V412:Lio/github/cold577/sleepydouyin/HostResources$Profile;

    .line 16
    new-instance v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;

    const/4 v1, 0x0

    const-string/jumbo v2, "unrecognized resource table"

    const-string v3, "UNKNOWN"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Lio/github/cold577/sleepydouyin/HostResources$Profile;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->UNKNOWN:Lio/github/cold577/sleepydouyin/HostResources$Profile;

    invoke-static {}, Lio/github/cold577/sleepydouyin/HostResources$Profile;->$values()[Lio/github/cold577/sleepydouyin/HostResources$Profile;

    move-result-object v0

    sput-object v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->$VALUES:[Lio/github/cold577/sleepydouyin/HostResources$Profile;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->version:Ljava/lang/String;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->label:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lio/github/cold577/sleepydouyin/HostResources$Profile;",
            ">;"
        }
    .end annotation

    sget-object v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/github/cold577/sleepydouyin/HostResources$Profile;
    .locals 1

    const-class v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/HostResources$Profile;

    return-object p0
.end method

.method public static values()[Lio/github/cold577/sleepydouyin/HostResources$Profile;
    .locals 1

    sget-object v0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->$VALUES:[Lio/github/cold577/sleepydouyin/HostResources$Profile;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/github/cold577/sleepydouyin/HostResources$Profile;

    return-object v0
.end method


# virtual methods
.method public final getLabel()Ljava/lang/String;
    .locals 0

    .line 12
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final getVersion()Ljava/lang/String;
    .locals 0

    .line 12
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/HostResources$Profile;->version:Ljava/lang/String;

    return-object p0
.end method
