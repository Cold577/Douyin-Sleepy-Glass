.class public final Lio/github/cold577/sleepydouyin/FeedEntryVisibility;
.super Ljava/lang/Object;
.source "FeedEntryVisibility.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Companion;,
        Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;,
        Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFeedEntryVisibility.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FeedEntryVisibility.kt\nio/github/cold577/sleepydouyin/FeedEntryVisibility\n+ 2 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,94:1\n221#2,2:95\n*S KotlinDebug\n*F\n+ 1 FeedEntryVisibility.kt\nio/github/cold577/sleepydouyin/FeedEntryVisibility\n*L\n84#1:95,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u0000 \u001c2\u00020\u0001:\u0003\u001a\u001b\u001cB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J$\u0010\r\u001a\u00020\u000e2\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00102\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000bJ\u0006\u0010\u0011\u001a\u00020\u000eJ\u0012\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u0014\u001a\u00020\u0008H\u0002J\u0018\u0010\u0015\u001a\u00020\u000b2\u0006\u0010\u0014\u001a\u00020\u00082\u0006\u0010\u0002\u001a\u00020\u0003H\u0002J\u0010\u0010\u0016\u001a\u00020\u000b2\u0006\u0010\u0014\u001a\u00020\u0008H\u0002J\u0018\u0010\u0017\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u00082\u0006\u0010\u0018\u001a\u00020\tH\u0002J\u0006\u0010\u0019\u001a\u00020\u000eR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008\u001e\u0012\u0008\u0008\u001f\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/FeedEntryVisibility;",
        "",
        "ids",
        "Lio/github/cold577/sleepydouyin/HostResourceIds;",
        "<init>",
        "(Lio/github/cold577/sleepydouyin/HostResourceIds;)V",
        "hidden",
        "Ljava/util/WeakHashMap;",
        "Landroid/view/View;",
        "Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;",
        "hideDaily",
        "",
        "hideListen",
        "update",
        "",
        "nodes",
        "",
        "refresh",
        "kind",
        "Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;",
        "view",
        "inAuthorAvatar",
        "inFeed",
        "restoreView",
        "state",
        "restore",
        "Kind",
        "Hidden",
        "Companion",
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

.field private static final Companion:Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Companion;

.field private static final dailyLabels:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final hidden:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;",
            ">;"
        }
    .end annotation
.end field

.field private hideDaily:Z

.field private hideListen:Z

.field private final ids:Lio/github/cold577/sleepydouyin/HostResourceIds;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->Companion:Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Companion;

    const/16 v0, 0x8

    sput v0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->$stable:I

    const/4 v0, 0x5

    .line 91
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string/jumbo v2, "\u9650\u65f6\u65e5\u5e38"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string/jumbo v2, "\u65e5\u5e38"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string/jumbo v2, "\u9650\u65f6"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string/jumbo v2, "\u67e5\u770b\u65e5\u5e38"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string/jumbo v2, "\u67e5\u770b\u9650\u65f6\u65e5\u5e38"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->dailyLabels:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lio/github/cold577/sleepydouyin/HostResourceIds;)V
    .locals 1

    const-string v0, "ids"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->ids:Lio/github/cold577/sleepydouyin/HostResourceIds;

    .line 11
    new-instance p1, Ljava/util/WeakHashMap;

    invoke-direct {p1}, Ljava/util/WeakHashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hidden:Ljava/util/WeakHashMap;

    return-void
.end method

.method public static final synthetic access$getDailyLabels$cp()Ljava/util/Set;
    .locals 1

    .line 8
    sget-object v0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->dailyLabels:Ljava/util/Set;

    return-object v0
.end method

.method private final inAuthorAvatar(Landroid/view/View;Lio/github/cold577/sleepydouyin/HostResourceIds;)Z
    .locals 5

    .line 60
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of v0, p1, Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    const/4 v0, 0x0

    move v2, v0

    :goto_1
    const/16 v3, 0x8

    if-ge v2, v3, :cond_5

    if-nez p1, :cond_1

    return v0

    .line 63
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getAuthorAvatarRoot()I

    move-result v4

    if-ne v3, v4, :cond_3

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getAuthorAvatar()I

    move-result v1

    if-eqz v1, :cond_2

    .line 64
    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getAuthorAvatar()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-direct {p0, p1}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->inFeed(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0

    .line 65
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of v3, p1, Landroid/view/View;

    if-eqz v3, :cond_4

    check-cast p1, Landroid/view/View;

    goto :goto_2

    :cond_4
    move-object p1, v1

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    return v0
.end method

.method private final inFeed(Landroid/view/View;)Z
    .locals 2

    .line 71
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p1, p0, Landroid/view/View;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    check-cast p0, Landroid/view/View;

    :goto_0
    if-eqz p0, :cond_2

    .line 73
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.ss.android.ugc.aweme.common.widget.RTViewPager"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 74
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_1

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_1
    move-object p0, v0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private final kind(Landroid/view/View;)Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;
    .locals 2

    .line 46
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hideListen:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->ids:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getFeedListenEntry()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->ids:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getFeedListenEntry()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 47
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "androidx.constraintlayout.widget.ConstraintLayout"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->ids:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getFeedListenLabel()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->ids:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getFeedListenLabel()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->inFeed(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 49
    sget-object p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;->LISTEN:Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;

    return-object p0

    .line 51
    :cond_0
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hideDaily:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->ids:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getAuthorAvatarRoot()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->ids:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-direct {p0, p1, v0}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->inAuthorAvatar(Landroid/view/View;Lio/github/cold577/sleepydouyin/HostResourceIds;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 52
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->ids:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getAuthorDailyRing()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->ids:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getAuthorDailyRing()I

    move-result p0

    if-ne v0, p0, :cond_1

    .line 53
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "com.ss.android.ugc.aweme.closefriends.colorring.ColorRingView"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;->DAILY_RING:Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;

    return-object p0

    .line 55
    :cond_1
    instance-of p0, p1, Landroid/widget/TextView;

    if-eqz p0, :cond_3

    sget-object p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->dailyLabels:Ljava/util/Set;

    check-cast p0, Ljava/lang/Iterable;

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    move-object p1, v1

    :goto_0
    invoke-static {p0, p1}, Lkotlin/collections/CollectionsKt;->contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;->DAILY_LABEL:Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;

    return-object p0

    :cond_3
    return-object v1
.end method

.method private final restoreView(Landroid/view/View;Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;)V
    .locals 1

    .line 80
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;->getHostVisibility()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final refresh()V
    .locals 5

    .line 31
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hidden:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 32
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 33
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "next(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;

    .line 34
    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->kind(Landroid/view/View;)Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;

    move-result-object v3

    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;->getKind()Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;

    move-result-object v4

    if-ne v3, v4, :cond_1

    .line 37
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/4 v4, 0x4

    if-eq v3, v4, :cond_0

    .line 39
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    invoke-virtual {v1, v3}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;->setHostVisibility(I)V

    .line 40
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 35
    :cond_1
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v2, v1}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->restoreView(Landroid/view/View;Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;)V

    .line 36
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final restore()V
    .locals 3

    .line 84
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hidden:Ljava/util/WeakHashMap;

    check-cast v0, Ljava/util/Map;

    .line 95
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;

    .line 84
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v2, v1}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->restoreView(Landroid/view/View;Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;)V

    goto :goto_0

    .line 85
    :cond_0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hidden:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hideDaily:Z

    .line 87
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hideListen:Z

    return-void
.end method

.method public final update(Ljava/util/List;ZZ)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/view/View;",
            ">;ZZ)V"
        }
    .end annotation

    const-string v0, "nodes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    iput-boolean p2, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hideDaily:Z

    .line 17
    iput-boolean p3, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hideListen:Z

    .line 18
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->refresh()V

    if-nez p2, :cond_0

    if-eqz p3, :cond_2

    .line 20
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    .line 21
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p3

    if-nez p3, :cond_1

    iget-object p3, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hidden:Ljava/util/WeakHashMap;

    invoke-virtual {p3, p2}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 22
    invoke-direct {p0, p2}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->kind(Landroid/view/View;)Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 23
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedEntryVisibility;->hidden:Ljava/util/WeakHashMap;

    check-cast v0, Ljava/util/Map;

    new-instance v1, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v2

    invoke-direct {v1, p3, v2}, Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Hidden;-><init>(Lio/github/cold577/sleepydouyin/FeedEntryVisibility$Kind;I)V

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p3, 0x4

    .line 25
    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_2
    return-void
.end method
