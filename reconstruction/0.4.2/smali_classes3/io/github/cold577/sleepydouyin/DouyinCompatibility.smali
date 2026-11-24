.class public final Lio/github/cold577/sleepydouyin/DouyinCompatibility;
.super Ljava/lang/Object;
.source "DouyinCompatibility.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDouyinCompatibility.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DouyinCompatibility.kt\nio/github/cold577/sleepydouyin/DouyinCompatibility\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,30:1\n2091#2,3:31\n2091#2,3:34\n*S KotlinDebug\n*F\n+ 1 DouyinCompatibility.kt\nio/github/cold577/sleepydouyin/DouyinCompatibility\n*L\n16#1:31,3\n18#1:34,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\u0008\u00c1\u0002\u0018\u00002\u00020\u0001:\u0001\u0014B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cJ\u000e\u0010\r\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\u000fJ\u0018\u0010\u0012\u001a\u00020\u000c2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0013\u001a\u00020\nR\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0017\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0008\u00ca\u0001\u000c\u0008\u0016\u0012\u0008\u0008\u0017\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u0015"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/DouyinCompatibility;",
        "",
        "<init>",
        "()V",
        "adaptedBuilds",
        "",
        "Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;",
        "getAdaptedBuilds",
        "()Ljava/util/List;",
        "supports",
        "",
        "version",
        "",
        "includes",
        "host",
        "Lio/github/cold577/sleepydouyin/InstalledHost;",
        "bindingCandidates",
        "getBindingCandidates",
        "status",
        "connected",
        "Build",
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

.field public static final INSTANCE:Lio/github/cold577/sleepydouyin/DouyinCompatibility;

.field private static final adaptedBuilds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;",
            ">;"
        }
    .end annotation
.end field

.field private static final bindingCandidates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lio/github/cold577/sleepydouyin/DouyinCompatibility;

    invoke-direct {v0}, Lio/github/cold577/sleepydouyin/DouyinCompatibility;-><init>()V

    sput-object v0, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->INSTANCE:Lio/github/cold577/sleepydouyin/DouyinCompatibility;

    const/4 v0, 0x3

    .line 11
    new-array v1, v0, [Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;

    new-instance v2, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;

    const-wide/32 v3, 0x64259

    const-string/jumbo v5, "\u666e\u901a\u89c6\u9891\u5df2\u6709\u53d6\u5e27\u8bb0\u5f55\uff1b\u76f4\u64ad\u9884\u89c8\u5df2\u8865\u53d6\u5e27\u8def\u5f84\uff0c\u5f85\u5b9e\u673a\u786e\u8ba4\u3002"

    const-string v6, "41.2.0"

    invoke-direct {v2, v6, v3, v4, v5}, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 12
    new-instance v2, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;

    const-wide/32 v4, 0x641f5

    const-string/jumbo v6, "\u666e\u901a\u89c6\u9891\u5df2\u6709\u63a5\u5165\u548c\u53d6\u5e27\u8bb0\u5f55\u3002"

    const-string v7, "41.1.0"

    invoke-direct {v2, v7, v4, v5, v6}, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 13
    new-instance v2, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;

    const-wide/32 v5, 0x64190

    const-string/jumbo v7, "\u4fdd\u7559\u539f\u6709\u9002\u914d\u3002"

    const-string v8, "41.0.0"

    invoke-direct {v2, v8, v5, v6, v7}, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    const/4 v5, 0x2

    aput-object v2, v1, v5

    .line 10
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->adaptedBuilds:Ljava/util/List;

    .line 20
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "X.1E0b"

    aput-object v1, v0, v3

    const-string v1, "X.1I4H"

    aput-object v1, v0, v4

    const-string v1, "X.1I5f"

    aput-object v1, v0, v5

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->bindingCandidates:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAdaptedBuilds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;",
            ">;"
        }
    .end annotation

    .line 10
    sget-object p0, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->adaptedBuilds:Ljava/util/List;

    return-object p0
.end method

.method public final getBindingCandidates()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 20
    sget-object p0, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->bindingCandidates:Ljava/util/List;

    return-object p0
.end method

.method public final includes(Lio/github/cold577/sleepydouyin/InstalledHost;)Z
    .locals 6

    const-string p0, "host"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    sget-object p0, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->adaptedBuilds:Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    .line 34
    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 35
    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;

    .line 18
    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/InstalledHost;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;->getCode()J

    move-result-wide v2

    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/InstalledHost;->getCode()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public final status(Lio/github/cold577/sleepydouyin/InstalledHost;Z)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    .line 23
    const-string/jumbo p0, "\u5f85\u5b89\u88c5"

    return-object p0

    :cond_0
    if-eqz p2, :cond_1

    .line 24
    const-string/jumbo p0, "\u5f53\u524d\u7248\u672c\u5df2\u56de\u62a5\u63a5\u5165"

    return-object p0

    .line 25
    :cond_1
    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->includes(Lio/github/cold577/sleepydouyin/InstalledHost;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string/jumbo p0, "\u5df2\u9002\u914d\u6b64\u7248\u672c \u00b7 \u7b49\u5f85\u63a5\u5165\u62a5\u544a"

    return-object p0

    .line 26
    :cond_2
    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/InstalledHost;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->supports(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string/jumbo p0, "\u540c\u7248\u672c\u7684\u5176\u4ed6\u6784\u5efa \u00b7 \u5f85\u786e\u8ba4"

    return-object p0

    .line 27
    :cond_3
    const-string/jumbo p0, "\u6b64\u7248\u672c\u5c1a\u672a\u9002\u914d"

    return-object p0
.end method

.method public final supports(Ljava/lang/String;)Z
    .locals 2

    .line 16
    sget-object p0, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->adaptedBuilds:Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    .line 31
    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 32
    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;

    .line 16
    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/DouyinCompatibility$Build;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method
