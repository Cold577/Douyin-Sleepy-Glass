.class public final Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;
.super Ljava/lang/Object;
.source "ArticleGlassAdapter.kt"

# interfaces
.implements Lio/github/cold577/sleepydouyin/HostGlassAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nArticleGlassAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ArticleGlassAdapter.kt\nio/github/cold577/sleepydouyin/ArticleGlassAdapter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 5 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 6 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,119:1\n1#2:120\n1#2:154\n2199#3,2:121\n2199#3,2:123\n777#3:125\n873#3,2:126\n777#3:128\n873#3,2:129\n296#3,2:131\n1801#3,10:143\n2199#3:153\n2200#3:155\n1811#3:156\n777#3:157\n873#3:158\n2091#3,3:159\n874#3:162\n2199#3,2:163\n2199#3,2:169\n479#4:133\n128#4,2:137\n1578#4,2:167\n460#5,3:134\n463#5,4:139\n221#6,2:165\n*S KotlinDebug\n*F\n+ 1 ArticleGlassAdapter.kt\nio/github/cold577/sleepydouyin/ArticleGlassAdapter\n*L\n103#1:154\n49#1:121,2\n59#1:123,2\n74#1:125\n74#1:126,2\n78#1:128\n78#1:129,2\n81#1:131,2\n103#1:143,10\n103#1:153\n103#1:155\n103#1:156\n104#1:157\n104#1:158\n106#1:159,3\n104#1:162\n115#1:163,2\n42#1:169,2\n84#1:133\n86#1:137,2\n102#1:167,2\n85#1:134,3\n85#1:139,4\n116#1:165,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000|\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u0000 *2\u00020\u0001:\u0001*B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0008\u0010&\u001a\u00020\u0007H\u0016J\u0008\u0010\'\u001a\u00020\u0007H\u0016J\u0008\u0010(\u001a\u00020\u0007H\u0002J\u0008\u0010)\u001a\u00020\u0007H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00120\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00140\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u001fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020!X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008,\u0012\u0008\u0008-\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006+"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;",
        "Lio/github/cold577/sleepydouyin/HostGlassAdapter;",
        "activity",
        "Landroid/app/Activity;",
        "report",
        "Lkotlin/Function1;",
        "",
        "",
        "<init>",
        "(Landroid/app/Activity;Lkotlin/jvm/functions/Function1;)V",
        "root",
        "Landroid/view/View;",
        "hostIds",
        "Lio/github/cold577/sleepydouyin/HostResourceIds;",
        "handler",
        "Landroid/os/Handler;",
        "panes",
        "Ljava/util/IdentityHashMap;",
        "Lio/github/cold577/sleepydouyin/GlassPane;",
        "alphas",
        "",
        "sampler",
        "Lio/github/cold577/sleepydouyin/VideoSampler;",
        "settings",
        "Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;",
        "active",
        "",
        "closed",
        "observer",
        "Landroid/view/ViewTreeObserver;",
        "settingsObserver",
        "Lkotlin/Function0;",
        "scan",
        "Ljava/lang/Runnable;",
        "layout",
        "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;",
        "draw",
        "Landroid/view/ViewTreeObserver$OnPreDrawListener;",
        "resume",
        "pause",
        "discover",
        "close",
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

.field public static final ACTIVITY:Ljava/lang/String; = "com.ss.android.ugc.aweme.searcharticle.detail.ArticleDetailActivity"

.field public static final Companion:Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$Companion;


# instance fields
.field private active:Z

.field private final activity:Landroid/app/Activity;

.field private final alphas:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private closed:Z

.field private final draw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private final handler:Landroid/os/Handler;

.field private final hostIds:Lio/github/cold577/sleepydouyin/HostResourceIds;

.field private final layout:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private observer:Landroid/view/ViewTreeObserver;

.field private final panes:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            ">;"
        }
    .end annotation
.end field

.field private final report:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final root:Landroid/view/View;

.field private final sampler:Lio/github/cold577/sleepydouyin/VideoSampler;

.field private final scan:Ljava/lang/Runnable;

.field private settings:Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;

.field private final settingsObserver:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$4T-gAeGZQ8dtw0-azjRLjjbFiWA(Landroid/view/View;)Landroid/view/View;
    .locals 0

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->discover$lambda$6$0(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$q2qPJuBYAzuBL1hVCAeoIPGdi8A(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->settingsObserver$lambda$0$0(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->Companion:Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$Companion;

    const/16 v0, 0x8

    sput v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lkotlin/jvm/functions/Function1;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "report"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->report:Lkotlin/jvm/functions/Function1;

    .line 22
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const-string p1, "getDecorView(...)"

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->root:Landroid/view/View;

    .line 23
    sget-object p1, Lio/github/cold577/sleepydouyin/HostResources;->INSTANCE:Lio/github/cold577/sleepydouyin/HostResources;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "getResources(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lio/github/cold577/sleepydouyin/HostResources;->ids(Landroid/content/res/Resources;)Lio/github/cold577/sleepydouyin/HostResourceIds;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->hostIds:Lio/github/cold577/sleepydouyin/HostResourceIds;

    .line 24
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->handler:Landroid/os/Handler;

    .line 25
    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    .line 26
    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->alphas:Ljava/util/IdentityHashMap;

    .line 27
    new-instance v0, Lio/github/cold577/sleepydouyin/VideoSampler;

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lio/github/cold577/sleepydouyin/VideoSampler;-><init>(Landroid/view/View;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->sampler:Lio/github/cold577/sleepydouyin/VideoSampler;

    .line 28
    sget-object p1, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->INSTANCE:Lio/github/cold577/sleepydouyin/HostAppearanceReader;

    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->getLast()Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->settings:Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;

    .line 32
    new-instance p1, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda4;-><init>(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->settingsObserver:Lkotlin/jvm/functions/Function0;

    .line 37
    new-instance p1, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda5;-><init>(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->scan:Ljava/lang/Runnable;

    .line 38
    new-instance p1, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda6;-><init>(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->layout:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 41
    new-instance p1, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda7;-><init>(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->draw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    return-void
.end method

.method private final discover()V
    .locals 24

    move-object/from16 v0, p0

    .line 64
    iget-object v1, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->settings:Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;

    if-nez v1, :cond_0

    return-void

    .line 65
    :cond_0
    iget-object v2, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->sampler:Lio/github/cold577/sleepydouyin/VideoSampler;

    invoke-virtual {v2, v1}, Lio/github/cold577/sleepydouyin/VideoSampler;->setRenderingOptions(Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;)V

    .line 66
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 73
    iget-object v3, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->root:Landroid/view/View;

    invoke-static {v2, v3}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->discover$visit(Ljava/util/ArrayList;Landroid/view/View;)V

    .line 74
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;->getTopGlass()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_3

    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .line 125
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .line 126
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Landroid/view/View;

    .line 75
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "com.ss.android.ugc.aweme.feed.search_article.detail.topbar.LongArticleTopBarGlassView"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const/4 v9, 0x2

    .line 76
    new-array v9, v9, [Ljava/lang/Integer;

    iget-object v10, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->hostIds:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-virtual {v10}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getArticleLeftMask()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v5

    iget-object v10, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->hostIds:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-virtual {v10}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getArticleRightMask()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v4

    invoke-static {v9}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v9

    invoke-virtual {v8}, Landroid/view/View;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v9

    if-lez v9, :cond_1

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v8

    if-lez v8, :cond_1

    .line 126
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 127
    :cond_2
    check-cast v6, Ljava/util/List;

    goto :goto_1

    .line 77
    :cond_3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    .line 78
    :goto_1
    iget-object v3, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    const-string v7, "<get-keys>(...)"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 128
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .line 129
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Landroid/view/View;

    .line 78
    invoke-interface {v6, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 129
    invoke-interface {v7, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 130
    :cond_5
    check-cast v7, Ljava/util/List;

    .line 78
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 79
    iget-object v8, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    invoke-virtual {v8, v7}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lio/github/cold577/sleepydouyin/GlassPane;

    if-eqz v8, :cond_7

    invoke-virtual {v8}, Lio/github/cold577/sleepydouyin/GlassPane;->close()V

    :cond_7
    iget-object v8, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->alphas:Ljava/util/IdentityHashMap;

    invoke-virtual {v8, v7}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    if-eqz v8, :cond_6

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setAlpha(F)V

    goto :goto_3

    .line 81
    :cond_8
    check-cast v2, Ljava/lang/Iterable;

    .line 131
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Landroid/view/View;

    .line 81
    invoke-virtual {v9}, Landroid/view/View;->getId()I

    move-result v9

    iget-object v10, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->hostIds:Lio/github/cold577/sleepydouyin/HostResourceIds;

    invoke-virtual {v10}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getArticleTopBar()I

    move-result v10

    if-ne v9, v10, :cond_9

    goto :goto_4

    :cond_a
    move-object v7, v8

    :goto_4
    check-cast v7, Landroid/view/View;

    if-eqz v7, :cond_b

    .line 82
    invoke-virtual {v7}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    goto :goto_5

    :cond_b
    move-object v3, v8

    :goto_5
    instance-of v9, v3, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v9, :cond_c

    check-cast v3, Landroid/graphics/drawable/ColorDrawable;

    goto :goto_6

    :cond_c
    move-object v3, v8

    :goto_6
    if-eqz v3, :cond_d

    invoke-virtual {v3}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    invoke-static {v9}, Landroid/graphics/Color;->alpha(I)I

    move-result v9

    const/16 v10, 0xdc

    if-gt v9, v10, :cond_e

    :cond_d
    move-object v3, v8

    .line 83
    :cond_e
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_f
    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_19

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    .line 84
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    instance-of v11, v10, Landroid/view/View;

    if-eqz v11, :cond_10

    check-cast v10, Landroid/view/View;

    goto :goto_8

    :cond_10
    move-object v10, v8

    :goto_8
    new-instance v11, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v11}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v10, v11}, Lkotlin/sequences/SequencesKt;->generateSequence(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v10

    .line 133
    sget-object v11, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$discover$$inlined$filterIsInstance$1;->INSTANCE:Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$discover$$inlined$filterIsInstance$1;

    check-cast v11, Lkotlin/jvm/functions/Function1;

    invoke-static {v10, v11}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v10

    const-string v11, "null cannot be cast to non-null type kotlin.sequences.Sequence<R of kotlin.sequences.SequencesKt___SequencesKt.filterIsInstance>"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    invoke-static {v10}, Lkotlin/sequences/SequencesKt;->firstOrNull(Lkotlin/sequences/Sequence;)Ljava/lang/Object;

    move-result-object v10

    move-object v12, v10

    check-cast v12, Landroid/widget/FrameLayout;

    if-eqz v12, :cond_f

    .line 85
    iget-object v10, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    check-cast v10, Ljava/util/Map;

    .line 134
    invoke-interface {v10, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    const v23, 0x3e8f5c29    # 0.28f

    const/4 v13, 0x0

    if-nez v11, :cond_15

    .line 86
    new-instance v11, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v11}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v9, v11}, Lkotlin/sequences/SequencesKt;->generateSequence(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v11

    .line 137
    invoke-interface {v11}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_11
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_14

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/view/View;

    .line 86
    invoke-virtual {v14}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v15

    if-ne v15, v12, :cond_11

    .line 87
    new-instance v11, Lio/github/cold577/sleepydouyin/PaneAppearance;

    invoke-direct {v11, v5, v4, v8}, Lio/github/cold577/sleepydouyin/PaneAppearance;-><init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    if-eqz v3, :cond_13

    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/PaneAppearance;->getDark()Landroidx/compose/runtime/MutableState;

    move-result-object v15

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v16

    invoke-static/range {v16 .. v16}, Landroid/graphics/Color;->luminance(I)F

    move-result v16

    cmpg-float v16, v16, v23

    if-gez v16, :cond_12

    move/from16 v16, v4

    goto :goto_9

    :cond_12
    move/from16 v16, v5

    :goto_9
    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v15, v4}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    :cond_13
    move-object/from16 v17, v11

    .line 88
    new-instance v11, Lio/github/cold577/sleepydouyin/GlassPane;

    iget-object v13, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/view/View;->getId()I

    move-result v15

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "article-glass-"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v14}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v15

    const/16 v21, 0x1c0

    const/16 v22, 0x0

    const/4 v5, 0x0

    const/16 v16, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v14, v4

    move v4, v5

    invoke-direct/range {v11 .. v22}, Lio/github/cold577/sleepydouyin/GlassPane;-><init>(Landroid/widget/FrameLayout;Landroid/app/Activity;Ljava/lang/String;IZLio/github/cold577/sleepydouyin/PaneAppearance;Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;Landroid/view/View;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 90
    iget-object v5, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->alphas:Ljava/util/IdentityHashMap;

    check-cast v5, Ljava/util/Map;

    invoke-virtual {v9}, Landroid/view/View;->getAlpha()F

    move-result v13

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    invoke-interface {v5, v9, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v9, v4}, Landroid/view/View;->setAlpha(F)V

    .line 139
    invoke-interface {v10, v9, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    .line 138
    :cond_14
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Sequence contains no element matching the predicate."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    move v4, v13

    .line 85
    :goto_a
    check-cast v11, Lio/github/cold577/sleepydouyin/GlassPane;

    if-eqz v3, :cond_17

    .line 93
    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/GlassPane;->getAppearance()Lio/github/cold577/sleepydouyin/PaneAppearance;

    move-result-object v5

    invoke-virtual {v5}, Lio/github/cold577/sleepydouyin/PaneAppearance;->getDark()Landroidx/compose/runtime/MutableState;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static {v10}, Landroid/graphics/Color;->luminance(I)F

    move-result v10

    cmpg-float v10, v10, v23

    if-gez v10, :cond_16

    const/4 v10, 0x1

    goto :goto_b

    :cond_16
    const/4 v10, 0x0

    :goto_b
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-interface {v5, v10}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 94
    :cond_17
    invoke-virtual {v11, v1}, Lio/github/cold577/sleepydouyin/GlassPane;->setAppearance(Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;)V

    .line 95
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 96
    sget-object v10, Lio/github/cold577/sleepydouyin/ScreenGeometry;->INSTANCE:Lio/github/cold577/sleepydouyin/ScreenGeometry;

    check-cast v12, Landroid/view/View;

    invoke-virtual {v10, v12}, Lio/github/cold577/sleepydouyin/ScreenGeometry;->matrix(Landroid/view/View;)Landroid/graphics/Matrix;

    move-result-object v10

    invoke-virtual {v10, v5}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    move-result v10

    if-eqz v10, :cond_18

    .line 97
    new-instance v10, Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v13

    int-to-float v13, v13

    invoke-direct {v10, v4, v4, v12, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 98
    sget-object v4, Lio/github/cold577/sleepydouyin/ScreenGeometry;->INSTANCE:Lio/github/cold577/sleepydouyin/ScreenGeometry;

    invoke-virtual {v4, v9}, Lio/github/cold577/sleepydouyin/ScreenGeometry;->matrix(Landroid/view/View;)Landroid/graphics/Matrix;

    move-result-object v4

    invoke-virtual {v4, v10}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    invoke-virtual {v5, v10}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 99
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v10, v4}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    invoke-virtual {v11, v4}, Lio/github/cold577/sleepydouyin/GlassPane;->place(Landroid/graphics/Rect;)V

    :cond_18
    const/4 v4, 0x1

    const/4 v5, 0x0

    goto/16 :goto_7

    .line 103
    :cond_19
    iget-object v1, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const-string v3, "<get-values>(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 143
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 153
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1a
    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 152
    check-cast v5, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 103
    invoke-virtual {v5}, Lio/github/cold577/sleepydouyin/GlassPane;->bounds()Landroid/graphics/Rect;

    move-result-object v5

    if-eqz v5, :cond_1a

    .line 152
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 156
    :cond_1b
    check-cast v4, Ljava/util/List;

    .line 157
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 158
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1c
    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_20

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Landroid/view/View;

    .line 105
    invoke-static {v6, v7}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->discover$inside(Landroid/view/View;Landroid/view/View;)Z

    move-result v8

    if-nez v8, :cond_1c

    invoke-virtual {v6}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v8

    if-nez v8, :cond_1d

    instance-of v8, v6, Landroid/widget/ImageView;

    if-eqz v8, :cond_1c

    :cond_1d
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v8

    int-to-float v8, v8

    iget-object v9, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->root:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    move-result v9

    int-to-float v9, v9

    const v10, 0x3f19999a    # 0.6f

    mul-float/2addr v9, v10

    cmpl-float v8, v8, v9

    if-lez v8, :cond_1c

    .line 106
    new-instance v8, Landroid/graphics/Rect;

    invoke-direct {v8}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v6, v8}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v6

    if-eqz v6, :cond_1c

    move-object v6, v4

    check-cast v6, Ljava/lang/Iterable;

    .line 159
    instance-of v9, v6, Ljava/util/Collection;

    if-eqz v9, :cond_1e

    move-object v9, v6

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_1c

    .line 160
    :cond_1e
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Rect;

    .line 106
    invoke-static {v8, v9}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v9

    if-eqz v9, :cond_1f

    .line 158
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 162
    :cond_20
    move-object v13, v1

    check-cast v13, Ljava/util/List;

    .line 108
    iget-object v10, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->sampler:Lio/github/cold577/sleepydouyin/VideoSampler;

    iget-object v1, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v12

    iget-object v14, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->root:Landroid/view/View;

    const/16 v20, 0x1f0

    const/16 v21, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v10 .. v21}, Lio/github/cold577/sleepydouyin/VideoSampler;->configure$default(Lio/github/cold577/sleepydouyin/VideoSampler;Landroid/view/View;Ljava/util/List;Ljava/util/List;Landroid/view/View;ZLjava/util/Map;Ljava/util/Set;Ljava/util/List;Landroid/view/View;ILjava/lang/Object;)Z

    .line 109
    iget-object v0, v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->sampler:Lio/github/cold577/sleepydouyin/VideoSampler;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-void
.end method

.method private static final discover$inside(Landroid/view/View;Landroid/view/View;)Z
    .locals 1

    if-eqz p1, :cond_1

    .line 102
    new-instance v0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lkotlin/sequences/SequencesKt;->generateSequence(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p0

    .line 167
    invoke-interface {p0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-ne v0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static final discover$inside$lambda$8(Landroid/view/View;)Landroid/view/View;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 102
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/View;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static final discover$lambda$5(Landroid/view/View;)Landroid/view/View;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/View;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static final discover$lambda$6$0(Landroid/view/View;)Landroid/view/View;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/View;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static final discover$visit(Ljava/util/ArrayList;Landroid/view/View;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .line 68
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v2, 0x2

    const/4 v3, 0x0

    const-string v4, "sleepy-independent-pane-"

    invoke-static {v0, v4, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return-void

    .line 69
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 70
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "getChildAt(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v2}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->discover$visit(Ljava/util/ArrayList;Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method static final draw$lambda$0(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;)Z
    .locals 2

    .line 42
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "<get-values>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 169
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 42
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/GlassPane;->syncPlacement()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->sampler:Lio/github/cold577/sleepydouyin/VideoSampler;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->onHostDraw()V

    const/4 p0, 0x1

    return p0
.end method

.method static final layout$lambda$0(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;)V
    .locals 3

    .line 39
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->scan:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->scan:Ljava/lang/Runnable;

    const-wide/16 v1, 0xa0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method static final resume$lambda$2(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;)Lkotlin/Unit;
    .locals 1

    .line 51
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->active:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->closed:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->settings:Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;

    :cond_0
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->scan:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 52
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final scan$lambda$0(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;)V
    .locals 1

    .line 37
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->active:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->settings:Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->discover()V

    :cond_0
    return-void
.end method

.method static final settingsObserver$lambda$0(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;)Lkotlin/Unit;
    .locals 6

    .line 33
    sget-object v0, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->INSTANCE:Lio/github/cold577/sleepydouyin/HostAppearanceReader;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->activity:Landroid/app/Activity;

    check-cast v1, Landroid/content/Context;

    new-instance v3, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda8;-><init>(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->load$default(Lio/github/cold577/sleepydouyin/HostAppearanceReader;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    .line 36
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final settingsObserver$lambda$0$0(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;)Lkotlin/Unit;
    .locals 1

    .line 34
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->active:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->closed:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->settings:Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->scan:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 35
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge cancelSidebarTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 20
    invoke-super {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->cancelSidebarTap(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public close()V
    .locals 13

    .line 112
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 113
    :cond_0
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->pause()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->closed:Z

    .line 114
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->sampler:Lio/github/cold577/sleepydouyin/VideoSampler;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    const/16 v11, 0x1fc

    const/4 v12, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v1 .. v12}, Lio/github/cold577/sleepydouyin/VideoSampler;->configure$default(Lio/github/cold577/sleepydouyin/VideoSampler;Landroid/view/View;Ljava/util/List;Ljava/util/List;Landroid/view/View;ZLjava/util/Map;Ljava/util/Set;Ljava/util/List;Landroid/view/View;ILjava/lang/Object;)Z

    .line 115
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "<get-values>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 163
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 115
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/GlassPane;->close()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    .line 116
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->alphas:Ljava/util/IdentityHashMap;

    check-cast v0, Ljava/util/Map;

    .line 165
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 116
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_1

    :cond_2
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->alphas:Ljava/util/IdentityHashMap;

    invoke-virtual {p0}, Ljava/util/IdentityHashMap;->clear()V

    return-void
.end method

.method public bridge onWindowFocus(Z)V
    .locals 0

    .line 20
    invoke-super {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->onWindowFocus(Z)V

    return-void
.end method

.method public pause()V
    .locals 3

    .line 56
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->active:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->active:Z

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->scan:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->sampler:Lio/github/cold577/sleepydouyin/VideoSampler;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->pause()V

    .line 58
    sget-object v0, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->INSTANCE:Lio/github/cold577/sleepydouyin/HostAppearanceReader;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->settingsObserver:Lkotlin/jvm/functions/Function0;

    invoke-virtual {v0, v1}, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->unobserve(Lkotlin/jvm/functions/Function0;)V

    .line 59
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "<get-values>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 123
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 59
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/GlassPane;->suspendPane()V

    goto :goto_0

    .line 60
    :cond_1
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->observer:Landroid/view/ViewTreeObserver;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v2

    if-nez v2, :cond_2

    move-object v0, v1

    :cond_2
    if-eqz v0, :cond_3

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->layout:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->draw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 61
    :cond_3
    iput-object v1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->observer:Landroid/view/ViewTreeObserver;

    return-void
.end method

.method public bridge pulse(Z)V
    .locals 0

    .line 20
    invoke-super {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->pulse(Z)V

    return-void
.end method

.method public resume()V
    .locals 7

    .line 45
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->closed:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->active:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->active:Z

    .line 47
    sget-object v0, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->INSTANCE:Lio/github/cold577/sleepydouyin/HostAppearanceReader;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->settingsObserver:Lkotlin/jvm/functions/Function0;

    invoke-virtual {v0, v1}, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->observe(Lkotlin/jvm/functions/Function0;)V

    .line 48
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->layout:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->draw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->observer:Landroid/view/ViewTreeObserver;

    .line 49
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->panes:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "<get-values>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 121
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 49
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/GlassPane;->resumePane()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->sampler:Lio/github/cold577/sleepydouyin/VideoSampler;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->resume()V

    .line 50
    sget-object v1, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->INSTANCE:Lio/github/cold577/sleepydouyin/HostAppearanceReader;

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->activity:Landroid/app/Activity;

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    new-instance v4, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter$$ExternalSyntheticLambda1;-><init>(Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->load$default(Lio/github/cold577/sleepydouyin/HostAppearanceReader;Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    .line 53
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;->scan:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public bridge setChatVisible(Z)V
    .locals 0

    .line 20
    invoke-super {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->setChatVisible(Z)V

    return-void
.end method

.method public bridge stopBurst()V
    .locals 0

    .line 20
    invoke-super {p0}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->stopBurst()V

    return-void
.end method

.method public bridge touch(Landroid/view/MotionEvent;)V
    .locals 0

    .line 20
    invoke-super {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->touch(Landroid/view/MotionEvent;)V

    return-void
.end method
