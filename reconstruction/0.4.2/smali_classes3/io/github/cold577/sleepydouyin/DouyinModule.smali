.class public final Lio/github/cold577/sleepydouyin/DouyinModule;
.super Lio/github/libxposed/api/XposedModule;
.source "DouyinModule.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/DouyinModule$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDouyinModule.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DouyinModule.kt\nio/github/cold577/sleepydouyin/DouyinModule\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 5 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,310:1\n1#2:311\n3938#3:312\n4474#3,2:313\n3938#3:315\n4474#3,2:316\n2118#4,4:318\n2199#4,2:322\n2091#4,3:338\n2091#4,3:348\n460#5,7:324\n460#5,7:331\n460#5,7:341\n*S KotlinDebug\n*F\n+ 1 DouyinModule.kt\nio/github/cold577/sleepydouyin/DouyinModule\n*L\n62#1:312\n62#1:313,2\n82#1:315\n82#1:316,2\n293#1:318,4\n92#1:322,2\n125#1:338,3\n198#1:348,3\n105#1:324,7\n122#1:331,7\n175#1:341,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000v\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u0000 (2\u00020\u0001:\u0001(B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001eH\u0016J\u0010\u0010\u001f\u001a\u00020\u001c2\u0006\u0010 \u001a\u00020!H\u0002J\u0010\u0010\"\u001a\u00020\u001c2\u0006\u0010 \u001a\u00020!H\u0002J\u0014\u0010#\u001a\u00020\u001c2\n\u0010$\u001a\u0006\u0012\u0002\u0008\u00030%H\u0002J\u0010\u0010&\u001a\u00020\u001c2\u0006\u0010\'\u001a\u00020\u0006H\u0002R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000c0\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\r\u001a\u0014\u0012\u0004\u0012\u00020\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00060\u000f0\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000RN\u0010\u0010\u001aB\u0012\u000c\u0012\n \u0013*\u0004\u0018\u00010\u00120\u0012\u0012\u000c\u0012\n \u0013*\u0004\u0018\u00010\t0\t \u0013* \u0012\u000c\u0012\n \u0013*\u0004\u0018\u00010\u00120\u0012\u0012\u000c\u0012\n \u0013*\u0004\u0018\u00010\t0\t\u0018\u00010\u00110\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008*\u0012\u0008\u0008+\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006)"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/DouyinModule;",
        "Lio/github/libxposed/api/XposedModule;",
        "<init>",
        "()V",
        "adapters",
        "Ljava/util/WeakHashMap;",
        "Landroid/app/Activity;",
        "Lio/github/cold577/sleepydouyin/HostGlassAdapter;",
        "reportedAttach",
        "",
        "capturedStartupContract",
        "frameRates",
        "Lio/github/cold577/sleepydouyin/GlassFrameRate;",
        "activeChats",
        "",
        "Ljava/lang/ref/WeakReference;",
        "hookedCallbacks",
        "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;",
        "Ljava/lang/reflect/Method;",
        "kotlin.jvm.PlatformType",
        "mainHandler",
        "Landroid/os/Handler;",
        "playerEvents",
        "Ljava/util/concurrent/atomic/AtomicInteger;",
        "playerPostPending",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "sourceChangePending",
        "onPackageReady",
        "",
        "param",
        "Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;",
        "hookChatLifecycle",
        "loader",
        "Ljava/lang/ClassLoader;",
        "hookPlayerDispatchers",
        "hookListenerClass",
        "listenerClass",
        "Ljava/lang/Class;",
        "dumpContract",
        "activity",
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

.field public static final Companion:Lio/github/cold577/sleepydouyin/DouyinModule$Companion;

.field private static final FRAME_REQUEST_EVENTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final HOME_ACTIVITIES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MAIN:Ljava/lang/String; = "com.ss.android.ugc.aweme.main.MainActivity"

.field private static final NAV_LABELS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SOURCE_CHANGE_EVENTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final STOP_EVENTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final TAG:Ljava/lang/String; = "SleepyDouyin"

.field public static final TARGET:Ljava/lang/String; = "com.ss.android.ugc.aweme"

.field private static final installed:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field private final activeChats:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;>;"
        }
    .end annotation
.end field

.field private final adapters:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lio/github/cold577/sleepydouyin/HostGlassAdapter;",
            ">;"
        }
    .end annotation
.end field

.field private capturedStartupContract:Z

.field private final frameRates:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lio/github/cold577/sleepydouyin/GlassFrameRate;",
            ">;"
        }
    .end annotation
.end field

.field private final hookedCallbacks:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/lang/reflect/Method;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mainHandler:Landroid/os/Handler;

.field private final playerEvents:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final playerPostPending:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private reportedAttach:Z

.field private final sourceChangePending:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public static synthetic $r8$lambda$A8U-P6NfACSEgdPa0Gh2lfoal2k(ZLandroid/view/View;Lio/github/cold577/sleepydouyin/DouyinModule;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lio/github/cold577/sleepydouyin/DouyinModule;->onPackageReady$lambda$13$1$1$2(ZLandroid/view/View;Lio/github/cold577/sleepydouyin/DouyinModule;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ITmG6n_38zYPnBFft-TVWixd2v8(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->onPackageReady$lambda$15$2$0$1(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XFTJpWk9zNByhfGn31lPWJR1MR8(Ljava/lang/reflect/Method;Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/reflect/Method;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/DouyinModule;->onPackageReady$lambda$13$1(Ljava/lang/reflect/Method;Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/reflect/Method;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XN-BKCfJi5aTRLYc_CSGjzUeKlg(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2}, Lio/github/cold577/sleepydouyin/DouyinModule;->hookListenerClass$lambda$0$0(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$bciBjSJY7onWxaxfaFsmfDqUQUU(Lio/github/cold577/sleepydouyin/DouyinModule;)V
    .locals 0

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/DouyinModule;->hookListenerClass$lambda$0$0$0(Lio/github/cold577/sleepydouyin/DouyinModule;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sRbT0G29fXlgzG84fVXo2_mZbNM(Ljava/lang/ref/WeakReference;Lio/github/cold577/sleepydouyin/DouyinModule;)V
    .locals 0

    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->onPackageReady$lambda$15$4(Ljava/lang/ref/WeakReference;Lio/github/cold577/sleepydouyin/DouyinModule;)V

    return-void
.end method

.method public static synthetic $r8$lambda$svHq6NRq_e3FyvTJpmdMjAIfVf0(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->onPackageReady$lambda$15$2$0$0(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uxsZncGKG2S1W_Vb_q4ztwzRb80(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->onPackageReady$lambda$7$1(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Lio/github/cold577/sleepydouyin/DouyinModule$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/github/cold577/sleepydouyin/DouyinModule$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/DouyinModule;->Companion:Lio/github/cold577/sleepydouyin/DouyinModule$Companion;

    const/16 v0, 0x8

    sput v0, Lio/github/cold577/sleepydouyin/DouyinModule;->$stable:I

    const/4 v1, 0x3

    .line 301
    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "com.ss.android.ugc.aweme.main.MainActivity"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "com.ss.android.ugc.aweme.splash.SplashActivity"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "com.ss.android.ugc.aweme.searcharticle.detail.ArticleDetailActivity"

    const/4 v6, 0x2

    aput-object v3, v2, v6

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Lio/github/cold577/sleepydouyin/DouyinModule;->HOME_ACTIVITIES:Ljava/util/Set;

    .line 303
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v2, Lio/github/cold577/sleepydouyin/DouyinModule;->installed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x6

    .line 304
    new-array v3, v2, [Ljava/lang/String;

    const-string v7, "onPlayProgressChange"

    aput-object v7, v3, v4

    const-string v7, "onPlaying"

    aput-object v7, v3, v5

    const-string v7, "onResumePlay"

    aput-object v7, v3, v6

    const-string v8, "onRenderFirstFrame"

    aput-object v8, v3, v1

    const/4 v9, 0x4

    const-string v10, "onRenderFirstFrameFromResume"

    aput-object v10, v3, v9

    const-string v11, "onSeekEnd"

    const/4 v12, 0x5

    aput-object v11, v3, v12

    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    sput-object v3, Lio/github/cold577/sleepydouyin/DouyinModule;->FRAME_REQUEST_EVENTS:Ljava/util/Set;

    .line 305
    new-array v3, v1, [Ljava/lang/String;

    aput-object v7, v3, v4

    aput-object v8, v3, v5

    aput-object v10, v3, v6

    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    sput-object v3, Lio/github/cold577/sleepydouyin/DouyinModule;->SOURCE_CHANGE_EVENTS:Ljava/util/Set;

    .line 306
    new-array v3, v12, [Ljava/lang/String;

    const-string v7, "onPausePlay"

    aput-object v7, v3, v4

    const-string v7, "onPlayPause"

    aput-object v7, v3, v5

    const-string v7, "onPlayStop"

    aput-object v7, v3, v6

    const-string v7, "onPlayRelease"

    aput-object v7, v3, v1

    const-string v7, "onPlayFailed"

    aput-object v7, v3, v9

    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    sput-object v3, Lio/github/cold577/sleepydouyin/DouyinModule;->STOP_EVENTS:Ljava/util/Set;

    const/16 v3, 0x10

    .line 307
    new-array v3, v3, [Ljava/lang/String;

    const-string/jumbo v7, "\u9996\u9875"

    aput-object v7, v3, v4

    const-string/jumbo v4, "\u5546\u57ce"

    aput-object v4, v3, v5

    const-string/jumbo v4, "\u670b\u53cb"

    aput-object v4, v3, v6

    const-string/jumbo v4, "\u6d88\u606f"

    aput-object v4, v3, v1

    const-string/jumbo v1, "\u6211"

    aput-object v1, v3, v9

    const-string/jumbo v1, "\u63a8\u8350"

    aput-object v1, v3, v12

    const-string/jumbo v1, "\u540c\u57ce"

    aput-object v1, v3, v2

    const/4 v1, 0x7

    const-string/jumbo v2, "\u5173\u6ce8"

    aput-object v2, v3, v1

    const-string/jumbo v1, "\u7cbe\u9009"

    aput-object v1, v3, v0

    const/16 v0, 0x9

    const-string/jumbo v1, "\u7ecf\u9a8c"

    aput-object v1, v3, v0

    const/16 v0, 0xa

    const-string/jumbo v1, "\u641c\u7d22"

    aput-object v1, v3, v0

    const/16 v0, 0xb

    const-string/jumbo v1, "\u70ed\u70b9"

    aput-object v1, v3, v0

    const/16 v0, 0xc

    const-string/jumbo v1, "\u76f4\u64ad"

    aput-object v1, v3, v0

    const/16 v0, 0xd

    const-string/jumbo v1, "\u56e2\u8d2d"

    aput-object v1, v3, v0

    const/16 v0, 0xe

    const-string/jumbo v1, "\u77ed\u5267"

    aput-object v1, v3, v0

    const/16 v0, 0xf

    const-string/jumbo v1, "\u542c\u6296\u97f3"

    aput-object v1, v3, v0

    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lio/github/cold577/sleepydouyin/DouyinModule;->NAV_LABELS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Lio/github/libxposed/api/XposedModule;-><init>()V

    .line 29
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    .line 32
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->frameRates:Ljava/util/WeakHashMap;

    .line 33
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->activeChats:Ljava/util/WeakHashMap;

    .line 34
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->hookedCallbacks:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->mainHandler:Landroid/os/Handler;

    .line 36
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->playerEvents:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 37
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->playerPostPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 38
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->sourceChangePending:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public static final synthetic access$getNAV_LABELS$cp()Ljava/util/Set;
    .locals 1

    .line 28
    sget-object v0, Lio/github/cold577/sleepydouyin/DouyinModule;->NAV_LABELS:Ljava/util/Set;

    return-object v0
.end method

.method private final dumpContract(Landroid/app/Activity;)V
    .locals 8

    .line 247
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    const-string v0, "getDecorView(...)"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 248
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 249
    new-instance v1, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    const/4 v6, -0x1

    const/4 v7, 0x0

    move-object v5, v3

    move-object v2, p0

    .line 288
    invoke-static/range {v1 .. v7}, Lio/github/cold577/sleepydouyin/DouyinModule;->dumpContract$visit(Lkotlin/jvm/internal/Ref$IntRef;Lio/github/cold577/sleepydouyin/DouyinModule;Landroid/view/View;Lorg/json/JSONArray;Landroid/view/View;II)V

    .line 289
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v0, "target"

    const-string v3, "com.ss.android.ugc.aweme"

    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v5, "activity"

    invoke-virtual {p0, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 290
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    const-string/jumbo v3, "version"

    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 291
    const-string/jumbo v0, "time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {p0, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "nodes"

    invoke-virtual {p0, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 292
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v3, "sleepy-independent-contract.json"

    invoke-direct {v0, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v3, "toString(...)"

    invoke-static {p0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-static {v0, p0, v3, p1, v3}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 293
    iget p0, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result p1

    invoke-static {v5, p1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 318
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 320
    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    move-object v0, p1

    check-cast v0, Lkotlin/collections/IntIterator;

    invoke-virtual {v0}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v0

    .line 294
    invoke-virtual {v4, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "source"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    add-int/lit8 v5, v5, 0x1

    if-gez v5, :cond_1

    .line 320
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_0

    .line 321
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "contract saved; nodes="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " sources="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x4

    .line 293
    const-string v0, "SleepyDouyin"

    invoke-virtual {v2, p1, v0, p0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static final dumpContract$visit(Lkotlin/jvm/internal/Ref$IntRef;Lio/github/cold577/sleepydouyin/DouyinModule;Landroid/view/View;Lorg/json/JSONArray;Landroid/view/View;II)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v2, p4

    move/from16 v8, p6

    .line 251
    iget v0, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/16 v3, 0x9c4

    if-ge v0, v3, :cond_12

    const/16 v0, 0x40

    if-gt v8, v0, :cond_12

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-lez v0, :cond_12

    .line 252
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v9, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v6, "sleepy-independent-pane-"

    invoke-static {v0, v6, v4, v3, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-ne v0, v9, :cond_0

    return-void

    .line 253
    :cond_0
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    .line 254
    invoke-virtual {v2, v6}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 255
    iget v7, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/lit8 v0, v7, 0x1

    iput v0, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 256
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "index"

    invoke-virtual {v0, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v10, "parent"

    move/from16 v11, p5

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v10, "depth"

    invoke-virtual {v0, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 257
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "class"

    invoke-virtual {v0, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v10, "id"

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v11

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v10

    .line 258
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v11

    invoke-virtual {v0, v11}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    move-object v0, v5

    :cond_1
    const-string v11, "resource"

    invoke-virtual {v10, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 259
    new-instance v10, Lorg/json/JSONArray;

    const/4 v11, 0x4

    new-array v12, v11, [Ljava/lang/Integer;

    iget v13, v6, Landroid/graphics/Rect;->left:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v4

    iget v13, v6, Landroid/graphics/Rect;->top:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v9

    iget v13, v6, Landroid/graphics/Rect;->right:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v3

    iget v13, v6, Landroid/graphics/Rect;->bottom:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v14, 0x3

    aput-object v13, v12, v14

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/util/Collection;

    invoke-direct {v10, v12}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string/jumbo v12, "xyxy"

    invoke-virtual {v0, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 260
    invoke-virtual {v2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    if-eqz v10, :cond_2

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    if-eqz v10, :cond_2

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    goto :goto_1

    :cond_2
    move-object v10, v5

    :goto_1
    const-string v12, "background"

    invoke-virtual {v0, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v10, "clickable"

    invoke-virtual {v2}, Landroid/view/View;->isClickable()Z

    move-result v12

    invoke-virtual {v0, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    .line 261
    const-string v10, "selected"

    invoke-virtual {v2}, Landroid/view/View;->isSelected()Z

    move-result v12

    invoke-virtual {v0, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v10, "activated"

    invoke-virtual {v2}, Landroid/view/View;->isActivated()Z

    move-result v12

    invoke-virtual {v0, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    const-string v12, "alpha"

    invoke-virtual {v0, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 262
    const-string/jumbo v10, "visibility"

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v12

    invoke-virtual {v0, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v10, "isShown"

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v12

    invoke-virtual {v0, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    .line 263
    invoke-virtual {v2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    instance-of v12, v10, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v12, :cond_3

    check-cast v10, Landroid/graphics/drawable/ColorDrawable;

    goto :goto_2

    :cond_3
    move-object v10, v5

    :goto_2
    if-eqz v10, :cond_4

    invoke-virtual {v10}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_3

    :cond_4
    move-object v10, v5

    :goto_3
    const-string v12, "backgroundColor"

    invoke-virtual {v0, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 264
    new-instance v10, Lorg/json/JSONArray;

    new-array v12, v3, [Ljava/lang/Integer;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    if-eqz v13, :cond_5

    iget v13, v13, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    goto :goto_4

    :cond_5
    move-object v13, v5

    :goto_4
    aput-object v13, v12, v4

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    if-eqz v13, :cond_6

    iget v13, v13, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    goto :goto_5

    :cond_6
    move-object v13, v5

    :goto_5
    aput-object v13, v12, v9

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/util/Collection;

    invoke-direct {v10, v12}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v12, "layoutSize"

    invoke-virtual {v0, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 265
    new-instance v10, Lorg/json/JSONArray;

    new-array v12, v11, [Ljava/lang/Integer;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingLeft()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v4

    invoke-virtual {v2}, Landroid/view/View;->getPaddingTop()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v9

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v3

    invoke-virtual {v2}, Landroid/view/View;->getPaddingBottom()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v14

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/util/Collection;

    invoke-direct {v10, v12}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v12, "padding"

    invoke-virtual {v0, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 266
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    instance-of v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v12, :cond_7

    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_6

    :cond_7
    move-object v10, v5

    :goto_6
    if-eqz v10, :cond_8

    .line 267
    new-instance v12, Lorg/json/JSONArray;

    new-array v11, v11, [Ljava/lang/Integer;

    iget v13, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v11, v4

    iget v13, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v11, v9

    iget v13, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v11, v3

    iget v10, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v11, v14

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/util/Collection;

    invoke-direct {v12, v10}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v10, "margins"

    invoke-virtual {v0, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 269
    :cond_8
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    instance-of v11, v10, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v11, :cond_9

    check-cast v10, Landroid/widget/RelativeLayout$LayoutParams;

    goto :goto_7

    :cond_9
    move-object v10, v5

    :goto_7
    if-eqz v10, :cond_a

    .line 270
    new-instance v11, Lorg/json/JSONArray;

    invoke-virtual {v10}, Landroid/widget/RelativeLayout$LayoutParams;->getRules()[I

    move-result-object v10

    const-string v12, "getRules(...)"

    invoke-static {v10, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v10}, Lkotlin/collections/ArraysKt;->toList([I)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/util/Collection;

    invoke-direct {v11, v10}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v10, "relativeRules"

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 272
    :cond_a
    instance-of v10, v2, Landroid/view/TextureView;

    const-string v11, "available"

    const-string v12, "source"

    if-eqz v10, :cond_c

    .line 273
    const-string/jumbo v3, "texture"

    invoke-virtual {v0, v12, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    move-object v6, v2

    check-cast v6, Landroid/view/TextureView;

    invoke-virtual {v6}, Landroid/view/TextureView;->isAvailable()Z

    move-result v10

    invoke-virtual {v3, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3

    .line 274
    invoke-virtual {v6}, Landroid/view/TextureView;->getSurfaceTextureListener()Landroid/view/TextureView$SurfaceTextureListener;

    move-result-object v6

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    goto :goto_8

    :cond_b
    move-object v6, v5

    :goto_8
    const-string v10, "listener"

    invoke-virtual {v3, v10, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_a

    .line 275
    :cond_c
    instance-of v10, v2, Landroid/view/SurfaceView;

    if-eqz v10, :cond_d

    .line 276
    const-string/jumbo v6, "surface"

    invoke-virtual {v0, v12, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    move-object v10, v2

    check-cast v10, Landroid/view/SurfaceView;

    invoke-virtual {v10}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v12

    invoke-interface {v12}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v12

    invoke-virtual {v12}, Landroid/view/Surface;->isValid()Z

    move-result v12

    invoke-virtual {v6, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v6

    .line 277
    new-instance v11, Lorg/json/JSONArray;

    new-array v3, v3, [Ljava/lang/Integer;

    invoke-virtual {v10}, Landroid/view/SurfaceView;->getWidth()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v3, v4

    invoke-virtual {v10}, Landroid/view/SurfaceView;->getHeight()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v3, v9

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-direct {v11, v3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string/jumbo v3, "viewSize"

    invoke-virtual {v6, v3, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 278
    invoke-virtual {v10}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v6

    invoke-interface {v6}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v10, "surfaceFrame"

    invoke-virtual {v3, v10, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_a

    .line 279
    :cond_d
    instance-of v3, v2, Landroid/widget/ImageView;

    if-eqz v3, :cond_f

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-double v10, v3

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-double v13, v3

    const-wide v15, 0x3fe199999999999aL    # 0.55

    mul-double/2addr v13, v15

    cmpl-double v3, v10, v13

    if-lez v3, :cond_f

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-double v10, v3

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-double v13, v3

    const-wide v15, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v13, v15

    cmpl-double v3, v10, v13

    if-lez v3, :cond_f

    .line 280
    const-string v3, "image"

    invoke-virtual {v0, v12, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    move-object v6, v2

    check-cast v6, Landroid/widget/ImageView;

    invoke-virtual {v6}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-eqz v6, :cond_e

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_e

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    goto :goto_9

    :cond_e
    move-object v6, v5

    :goto_9
    const-string v10, "drawable"

    invoke-virtual {v3, v10, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 282
    :cond_f
    :goto_a
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_11

    sget-object v3, Lio/github/cold577/sleepydouyin/DouyinModule;->NAV_LABELS:Ljava/util/Set;

    move-object v6, v2

    check-cast v6, Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v3, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v10, "navLabel"

    invoke-virtual {v0, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 283
    const-string/jumbo v10, "textColor"

    invoke-virtual {v6}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v11

    invoke-virtual {v3, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v6}, Landroid/widget/TextView;->getTextSize()F

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    const-string/jumbo v11, "textSize"

    invoke-virtual {v3, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 284
    invoke-virtual {v6}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v10

    if-eqz v10, :cond_10

    invoke-virtual {v10}, Landroid/graphics/Typeface;->isBold()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    :cond_10
    const-string v10, "bold"

    invoke-virtual {v3, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v6}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/TextPaint;->isFakeBoldText()Z

    move-result v5

    const-string v6, "fakeBold"

    invoke-virtual {v3, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_11
    move-object/from16 v3, p3

    .line 285
    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 286
    instance-of v0, v2, Landroid/view/ViewGroup;

    if-eqz v0, :cond_12

    move-object v0, v2

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    move v11, v4

    :goto_b
    if-ge v11, v10, :cond_12

    invoke-virtual {v0, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    const-string v2, "getChildAt(...)"

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move v6, v7

    add-int/lit8 v7, v8, 0x1

    move-object/from16 v2, p1

    move-object v4, v3

    move-object/from16 v3, p2

    invoke-static/range {v1 .. v7}, Lio/github/cold577/sleepydouyin/DouyinModule;->dumpContract$visit(Lkotlin/jvm/internal/Ref$IntRef;Lio/github/cold577/sleepydouyin/DouyinModule;Landroid/view/View;Lorg/json/JSONArray;Landroid/view/View;II)V

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, p3

    move v7, v6

    goto :goto_b

    :cond_12
    return-void
.end method

.method private final hookChatLifecycle(Ljava/lang/ClassLoader;)V
    .locals 6

    .line 186
    const-string v0, "com.ss.android.ugc.aweme.im.business.chat.root.RipsChatRoomFragment"

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 187
    const-string v0, "getActivity"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x2

    .line 188
    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "onStart"

    aput-object v3, v2, v1

    const/4 v3, 0x1

    const-string v4, "onStop"

    aput-object v4, v2, v3

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 189
    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 190
    check-cast v4, Ljava/lang/reflect/Executable;

    invoke-virtual {p0, v4}, Lio/github/cold577/sleepydouyin/DouyinModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v4

    new-instance v5, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0, v0, v3}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda4;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/reflect/Method;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    goto :goto_0

    :cond_0
    return-void
.end method

.method static final hookChatLifecycle$lambda$0(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/reflect/Method;Ljava/lang/String;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 5

    const-string v0, "chain"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 191
    invoke-interface {p3}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 192
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v3, p1, Landroid/app/Activity;

    if-eqz v3, :cond_0

    check-cast p1, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object p1, v2

    :goto_0
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_1
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object p1, v2

    :cond_1
    check-cast p1, Landroid/app/Activity;

    goto :goto_2

    :cond_2
    move-object p1, v2

    .line 193
    :goto_2
    invoke-interface {p3}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p3

    if-eqz v0, :cond_a

    .line 194
    :try_start_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 195
    const-string v3, "onStart"

    invoke-static {p2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    if-eqz p1, :cond_3

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->activeChats:Ljava/util/WeakHashMap;

    check-cast v3, Ljava/util/Map;

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    :cond_3
    const-string v3, "onStop"

    invoke-static {p2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    iget-object p2, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->activeChats:Ljava/util/WeakHashMap;

    invoke-virtual {p2, v0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/ref/WeakReference;

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Landroid/app/Activity;

    :cond_4
    if-nez p1, :cond_5

    move-object p1, v2

    :cond_5
    if-eqz p1, :cond_9

    .line 198
    iget-object p2, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    invoke-virtual {p2, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    if-eqz p2, :cond_9

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->activeChats:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v2, "<get-values>(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 348
    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_6

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    .line 349
    :cond_6
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    .line 198
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p1, :cond_7

    const/4 v1, 0x1

    :cond_8
    invoke-interface {p2, v1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->setChatVisible(Z)V

    .line 199
    :cond_9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 194
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 199
    :goto_3
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_a

    const-string p2, "SleepyDouyin"

    const-string v0, "chat visibility transition unavailable"

    const/4 v1, 0x5

    invoke-virtual {p0, v1, p2, v0, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_a
    return-object p3
.end method

.method private final hookListenerClass(Ljava/lang/Class;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 219
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "getDeclaredMethods(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const-string v4, "SleepyDouyin"

    if-ge v2, v1, :cond_3

    aget-object v5, v0, v2

    .line 220
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    .line 221
    sget-object v7, Lio/github/cold577/sleepydouyin/DouyinModule;->STOP_EVENTS:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 222
    sget-object v7, Lio/github/cold577/sleepydouyin/DouyinModule;->FRAME_REQUEST_EVENTS:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 223
    :cond_0
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->isInterface()Z

    move-result v7

    if-nez v7, :cond_2

    iget-object v7, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->hookedCallbacks:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v7, v5}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 224
    :try_start_0
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v7, p0

    check-cast v7, Lio/github/cold577/sleepydouyin/DouyinModule;

    .line 225
    move-object v7, v5

    check-cast v7, Ljava/lang/reflect/Executable;

    invoke-virtual {p0, v7}, Lio/github/cold577/sleepydouyin/DouyinModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v7

    new-instance v8, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda9;

    invoke-direct {v8, p0, v6}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda9;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;)V

    invoke-interface {v7, v8}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    add-int/lit8 v6, v3, 0x1

    .line 240
    :try_start_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 224
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v3

    goto :goto_1

    :catchall_1
    move-exception v6

    move-object v9, v6

    move v6, v3

    move-object v3, v9

    :goto_1
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 241
    :goto_2
    invoke-static {v3}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "callback unavailable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x5

    invoke-virtual {p0, v7, v4, v5, v3}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    move v3, v6

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_3
    if-lez v3, :cond_4

    .line 243
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dispatcher mapped class="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " callbacks="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p0, v0, v4, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method private static final hookListenerClass$lambda$0$0(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 4

    const-string v0, "chain"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 226
    invoke-interface {p2}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p2

    .line 227
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->playerEvents:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 228
    rem-int/lit8 v2, v0, 0x78

    if-nez v2, :cond_1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "player event="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " count="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x4

    const-string v3, "SleepyDouyin"

    invoke-virtual {p0, v2, v3, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 230
    :cond_1
    sget-object v0, Lio/github/cold577/sleepydouyin/DouyinModule;->SOURCE_CHANGE_EVENTS:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->sourceChangePending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 231
    :cond_2
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->playerPostPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda5;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-object p2
.end method

.method private static final hookListenerClass$lambda$0$0$0(Lio/github/cold577/sleepydouyin/DouyinModule;)V
    .locals 6

    .line 232
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->playerPostPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 233
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->sourceChangePending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    .line 234
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const-string v2, "<get-values>(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 235
    invoke-interface {v2, v0}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->pulse(Z)V

    .line 236
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 234
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 236
    :goto_1
    invoke-static {v2}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v3, "SleepyDouyin"

    const-string v4, "source event handling failed"

    const/4 v5, 0x5

    invoke-virtual {p0, v5, v3, v4, v2}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private final hookPlayerDispatchers(Ljava/lang/ClassLoader;)V
    .locals 6

    const/4 v0, 0x2

    .line 209
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "com.ss.android.ugc.aweme.o.oplayer.util.DIPlayListenerDispatcher"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    .line 210
    const-string v3, "com.ss.android.ugc.aweme.video.simplayer.listener.base.OnUIPlayListenerList"

    aput-object v3, v0, v1

    .line 208
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 212
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lio/github/cold577/sleepydouyin/DouyinModule;

    invoke-static {v1, v2, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "forName(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lio/github/cold577/sleepydouyin/DouyinModule;->hookListenerClass(Ljava/lang/Class;)V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 213
    :goto_1
    invoke-static {v3}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v3

    if-eqz v3, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "dispatcher unavailable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    const-string v5, "SleepyDouyin"

    invoke-virtual {p0, v4, v5, v1, v3}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static final onPackageReady$lambda$13$1(Ljava/lang/reflect/Method;Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/reflect/Method;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 5

    const-string v0, "chain"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v0, "unBindSafe"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    .line 85
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-interface {p3}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {p2, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_0

    check-cast v2, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :goto_1
    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v2, v1

    :cond_1
    check-cast v2, Landroid/view/View;

    goto :goto_2

    :cond_2
    move-object v2, v1

    .line 86
    :goto_2
    invoke-interface {p3}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v3

    .line 87
    :try_start_1
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    if-nez v2, :cond_4

    .line 88
    invoke-interface {p3}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_3

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p2, p3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    goto :goto_3

    :cond_3
    move-object p2, v1

    :goto_3
    instance-of p3, p2, Landroid/view/View;

    if-eqz p3, :cond_5

    move-object v1, p2

    check-cast v1, Landroid/view/View;

    goto :goto_4

    :cond_4
    move-object v1, v2

    :cond_5
    :goto_4
    if-eqz v1, :cond_7

    .line 94
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-static {p0, v1, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->onPackageReady$lambda$13$1$1$register(ZLandroid/view/View;Lio/github/cold577/sleepydouyin/DouyinModule;)V

    goto :goto_5

    :cond_6
    iget-object p2, p1, Lio/github/cold577/sleepydouyin/DouyinModule;->mainHandler:Landroid/os/Handler;

    new-instance p3, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, v1, p1}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda0;-><init>(ZLandroid/view/View;Lio/github/cold577/sleepydouyin/DouyinModule;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 96
    :cond_7
    :goto_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 87
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception p0

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 96
    :goto_6
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_8

    const-string p2, "SleepyDouyin"

    const-string p3, "article card source observation failed"

    const/4 v0, 0x5

    invoke-virtual {p1, v0, p2, p3, p0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_8
    return-object v3
.end method

.method private static final onPackageReady$lambda$13$1$1$2(ZLandroid/view/View;Lio/github/cold577/sleepydouyin/DouyinModule;)V
    .locals 0

    .line 94
    invoke-static {p0, p1, p2}, Lio/github/cold577/sleepydouyin/DouyinModule;->onPackageReady$lambda$13$1$1$register(ZLandroid/view/View;Lio/github/cold577/sleepydouyin/DouyinModule;)V

    return-void
.end method

.method private static final onPackageReady$lambda$13$1$1$register(ZLandroid/view/View;Lio/github/cold577/sleepydouyin/DouyinModule;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 91
    sget-object p0, Lio/github/cold577/sleepydouyin/ArticleCardSources;->INSTANCE:Lio/github/cold577/sleepydouyin/ArticleCardSources;

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/ArticleCardSources;->remove(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    sget-object p0, Lio/github/cold577/sleepydouyin/ArticleCardSources;->INSTANCE:Lio/github/cold577/sleepydouyin/ArticleCardSources;

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/ArticleCardSources;->register(Landroid/view/View;)V

    .line 92
    :goto_0
    iget-object p0, p2, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    invoke-virtual {p0}, Ljava/util/WeakHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    const-string p1, "<get-values>(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Iterable;

    .line 322
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    const/4 p2, 0x1

    .line 92
    invoke-interface {p1, p2}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->pulse(Z)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method static final onPackageReady$lambda$15(Lio/github/cold577/sleepydouyin/DouyinModule;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string/jumbo v3, "startup report_attach="

    const-string v4, "adapter attach host="

    const-string/jumbo v5, "unrecognized target version="

    const-string v0, "chain"

    move-object/from16 v6, p2

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 102
    invoke-interface {v6}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v7

    .line 103
    invoke-interface {v6}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v0

    instance-of v6, v0, Landroid/app/Activity;

    const/4 v8, 0x0

    if-eqz v6, :cond_0

    check-cast v0, Landroid/app/Activity;

    move-object v6, v0

    goto :goto_0

    :cond_0
    move-object v6, v8

    :goto_0
    if-eqz v6, :cond_1

    .line 104
    invoke-virtual {v6}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v8

    :cond_1
    const-string v9, "com.ss.android.ugc.aweme"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v8, 0x5

    const-string v10, "SleepyDouyin"

    if-eqz v0, :cond_3

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 105
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/DouyinModule;->frameRates:Ljava/util/WeakHashMap;

    check-cast v0, Ljava/util/Map;

    .line 324
    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_2

    .line 105
    new-instance v11, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    invoke-virtual {v6}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v12

    const-string v13, "getWindow(...)"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v11, v12}, Lio/github/cold577/sleepydouyin/GlassFrameRate;-><init>(Landroid/view/Window;)V

    .line 327
    invoke-interface {v0, v6, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    :cond_2
    check-cast v11, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    .line 105
    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->apply()V

    .line 106
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 104
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 106
    :goto_1
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string/jumbo v11, "window frame-rate request unavailable"

    invoke-virtual {v1, v8, v10, v11, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    if-eqz v6, :cond_11

    .line 107
    sget-object v0, Lio/github/cold577/sleepydouyin/DouyinModule;->HOME_ACTIVITIES:Ljava/util/Set;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v11, 0x0

    .line 108
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 109
    invoke-virtual {v6}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v9, v11}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v14

    .line 110
    invoke-virtual {v6}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 111
    sget-object v9, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->INSTANCE:Lio/github/cold577/sleepydouyin/DouyinCompatibility;

    iget-object v12, v14, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v9, v12}, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->supports(Ljava/lang/String;)Z

    move-result v9

    const/4 v12, 0x1

    if-eqz v9, :cond_4

    sget-object v9, Lio/github/cold577/sleepydouyin/HostResources;->INSTANCE:Lio/github/cold577/sleepydouyin/HostResources;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v13, v14, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v9, v0, v13}, Lio/github/cold577/sleepydouyin/HostResources;->matches(Landroid/content/res/Resources;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    move/from16 v16, v12

    goto :goto_2

    :cond_4
    move/from16 v16, v11

    .line 112
    :goto_2
    iget-boolean v9, v1, Lio/github/cold577/sleepydouyin/DouyinModule;->reportedAttach:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v13, "getFrameworkName(...)"

    const/4 v15, 0x4

    if-nez v9, :cond_7

    .line 113
    :try_start_2
    iput-boolean v12, v1, Lio/github/cold577/sleepydouyin/DouyinModule;->reportedAttach:Z

    .line 114
    sget-object v12, Lio/github/cold577/sleepydouyin/ModuleSettings;->INSTANCE:Lio/github/cold577/sleepydouyin/ModuleSettings;

    move-object/from16 v17, v6

    check-cast v17, Landroid/content/Context;

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v9, Lio/github/cold577/sleepydouyin/HostResources;->INSTANCE:Lio/github/cold577/sleepydouyin/HostResources;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v9, v0}, Lio/github/cold577/sleepydouyin/HostResources;->describe(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v9

    .line 115
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/DouyinModule;->getFrameworkName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->contractSummary()Ljava/lang/String;

    move-result-object v18

    if-nez v18, :cond_6

    :cond_5
    const-string v18, "resolver unavailable"

    :cond_6
    move/from16 v19, v15

    move-object v15, v9

    move/from16 v9, v19

    move-object/from16 v19, v17

    move-object/from16 v17, v11

    move-object v11, v13

    move-object/from16 v13, v19

    .line 114
    invoke-virtual/range {v12 .. v18}, Lio/github/cold577/sleepydouyin/ModuleSettings;->reportAttach(Landroid/content/Context;Landroid/content/pm/PackageInfo;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 116
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v13

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, " activity="

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v9, v10, v3}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :cond_7
    move-object v11, v13

    move v9, v15

    .line 118
    :goto_3
    const-string v3, " code="

    if-eqz v16, :cond_f

    .line 119
    :try_start_3
    iget-object v5, v1, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 120
    iget-object v5, v14, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v14}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v12

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 119
    invoke-virtual {v1, v9, v10, v3}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 121
    :cond_8
    iget-object v3, v1, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    sget-object v3, Lio/github/cold577/sleepydouyin/HostResources;->INSTANCE:Lio/github/cold577/sleepydouyin/HostResources;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v0}, Lio/github/cold577/sleepydouyin/HostResources;->describe(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v9, v10, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 122
    :cond_9
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    check-cast v0, Ljava/util/Map;

    .line 331
    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_b

    .line 123
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.ss.android.ugc.aweme.searcharticle.detail.ArticleDetailActivity"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    new-instance v2, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;

    new-instance v3, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda6;

    invoke-direct {v3, v1}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda6;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;)V

    invoke-direct {v2, v6, v3}, Lio/github/cold577/sleepydouyin/ArticleGlassAdapter;-><init>(Landroid/app/Activity;Lkotlin/jvm/functions/Function1;)V

    check-cast v2, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    move-object v3, v2

    goto :goto_4

    .line 124
    :cond_a
    new-instance v3, Lio/github/cold577/sleepydouyin/DouyinAdapter;

    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/DouyinModule;->getFrameworkName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda7;

    invoke-direct {v5, v1}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda7;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;)V

    invoke-direct {v3, v6, v4, v2, v5}, Lio/github/cold577/sleepydouyin/DouyinAdapter;-><init>(Landroid/app/Activity;Ljava/lang/String;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lkotlin/jvm/functions/Function1;)V

    check-cast v3, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    .line 334
    :goto_4
    invoke-interface {v0, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    :cond_b
    move-object v0, v3

    check-cast v0, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    iget-object v2, v1, Lio/github/cold577/sleepydouyin/DouyinModule;->activeChats:Ljava/util/WeakHashMap;

    invoke-virtual {v2}, Ljava/util/WeakHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    const-string v4, "<get-values>(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 338
    instance-of v4, v2, Ljava/util/Collection;

    if-eqz v4, :cond_c

    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_e

    .line 339
    :cond_c
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    .line 125
    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v6, :cond_d

    const/4 v12, 0x1

    goto :goto_5

    :cond_e
    const/4 v12, 0x0

    :goto_5
    invoke-interface {v0, v12}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->setChatVisible(Z)V

    check-cast v3, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    invoke-interface {v3}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->resume()V

    goto :goto_6

    .line 127
    :cond_f
    iget-object v2, v14, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v14}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v11

    .line 128
    sget-object v4, Lio/github/cold577/sleepydouyin/HostResources;->INSTANCE:Lio/github/cold577/sleepydouyin/HostResources;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4, v0}, Lio/github/cold577/sleepydouyin/HostResources;->describe(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; native UI retained"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 126
    invoke-virtual {v1, v8, v10, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 129
    :goto_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 108
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 129
    :goto_7
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_10

    const/4 v2, 0x6

    const-string v3, "adapter attach failed; native UI retained"

    invoke-virtual {v1, v2, v10, v3, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 130
    :cond_10
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    const/4 v2, 0x3

    .line 131
    new-array v3, v2, [J

    fill-array-data v3, :array_0

    const/4 v11, 0x0

    :goto_8
    if-ge v11, v2, :cond_11

    aget-wide v4, v3, v11

    .line 132
    new-instance v6, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v8, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda8;

    invoke-direct {v8, v0, v1}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda8;-><init>(Ljava/lang/ref/WeakReference;Lio/github/cold577/sleepydouyin/DouyinModule;)V

    invoke-virtual {v6, v8, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    :cond_11
    return-object v7

    :array_0
    .array-data 8
        0x2bc
        0x960
        0x157c
    .end array-data
.end method

.method private static final onPackageReady$lambda$15$2$0$0(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 123
    const-string v1, "SleepyDouyin"

    invoke-virtual {p0, v0, v1, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final onPackageReady$lambda$15$2$0$1(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 124
    const-string v1, "SleepyDouyin"

    invoke-virtual {p0, v0, v1, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final onPackageReady$lambda$15$4(Ljava/lang/ref/WeakReference;Lio/github/cold577/sleepydouyin/DouyinModule;)V
    .locals 3

    .line 133
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    if-eqz p0, :cond_2

    .line 134
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 135
    iget-boolean v0, p1, Lio/github/cold577/sleepydouyin/DouyinModule;->capturedStartupContract:Z

    if-eqz v0, :cond_1

    sget-object v0, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->INSTANCE:Lio/github/cold577/sleepydouyin/HostAppearanceReader;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->getLast()Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;->getOptions()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "feed_layout_diagnostics"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string/jumbo v1, "true"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 136
    :cond_1
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-direct {p1, p0}, Lio/github/cold577/sleepydouyin/DouyinModule;->dumpContract(Landroid/app/Activity;)V

    const/4 p0, 0x1

    iput-boolean p0, p1, Lio/github/cold577/sleepydouyin/DouyinModule;->capturedStartupContract:Z

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_1
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 137
    const-string v0, "SleepyDouyin"

    const-string v1, "contract scan failed"

    const/4 v2, 0x6

    invoke-virtual {p1, v2, v0, v1, p0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-void
.end method

.method static final onPackageReady$lambda$16(Lio/github/cold577/sleepydouyin/DouyinModule;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 4

    const-string v0, "chain"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/app/Activity;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object v0, v2

    .line 147
    :goto_0
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->frameRates:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->restore()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    :goto_2
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->pause()V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_2
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_3
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "SleepyDouyin"

    const-string v2, "adapter pause failed"

    const/4 v3, 0x6

    invoke-virtual {p0, v3, v1, v2, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 149
    :cond_3
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static final onPackageReady$lambda$17(Lio/github/cold577/sleepydouyin/DouyinModule;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 5

    const-string v0, "chain"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/app/Activity;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object v0, v2

    .line 153
    :goto_0
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getArgs()Ljava/util/List;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v4, v1, Landroid/view/MotionEvent;

    if-eqz v4, :cond_1

    check-cast v1, Landroid/view/MotionEvent;

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    .line 154
    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    invoke-virtual {v4, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    if-eqz v4, :cond_2

    invoke-interface {v4, v1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->touch(Landroid/view/MotionEvent;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_2
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v2

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_2
    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    const/4 v2, 0x1

    .line 156
    :try_start_1
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    invoke-virtual {p0, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    if-eqz p0, :cond_4

    invoke-interface {p0, v1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->cancelSidebarTap(Landroid/view/MotionEvent;)Z

    move-result p0

    if-ne p0, v2, :cond_4

    move p0, v2

    goto :goto_3

    :cond_4
    move p0, v3

    :goto_3
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_4
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    move-object p0, v0

    :cond_5
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_6

    if-eqz v1, :cond_6

    .line 158
    invoke-static {v1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p0

    const/4 v0, 0x3

    .line 159
    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->setAction(I)V

    .line 160
    :try_start_2
    new-array v0, v2, [Landroid/view/MotionEvent;

    aput-object p0, v0, v3

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed([Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    .line 161
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :catchall_2
    move-exception p1

    .line 160
    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    throw p1

    .line 163
    :cond_6
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static final onPackageReady$lambda$18(Lio/github/cold577/sleepydouyin/DouyinModule;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 4

    const-string v0, "chain"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 166
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/app/Activity;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object v0, v2

    .line 167
    :goto_0
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->frameRates:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->restore()V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    :goto_2
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->close()V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_2
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_3
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "SleepyDouyin"

    const-string v2, "adapter cleanup failed"

    const/4 v3, 0x6

    invoke-virtual {p0, v3, v1, v2, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 169
    :cond_3
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static final onPackageReady$lambda$19(Lio/github/cold577/sleepydouyin/DouyinModule;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 10

    const-string v0, "chain"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 172
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    .line 173
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/app/Activity;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_1

    .line 174
    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v3

    :goto_1
    const-string v4, "com.ss.android.ugc.aweme"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "SleepyDouyin"

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_5

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 175
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getArgs()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->frameRates:Ljava/util/WeakHashMap;

    check-cast v2, Ljava/util/Map;

    .line 341
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_2

    .line 175
    new-instance v7, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v8

    const-string v9, "getWindow(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v7, v8}, Lio/github/cold577/sleepydouyin/GlassFrameRate;-><init>(Landroid/view/Window;)V

    .line 344
    invoke-interface {v2, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    :cond_2
    check-cast v7, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    .line 175
    invoke-virtual {v7}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->apply()V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_2

    .line 176
    :cond_3
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->frameRates:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->restore()V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_2

    :cond_4
    move-object v2, v3

    .line 174
    :goto_2
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v2

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 177
    :goto_3
    invoke-static {v2}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_5

    const/4 v7, 0x5

    const-string/jumbo v8, "window frame-rate transition unavailable"

    invoke-virtual {p0, v7, v4, v8, v2}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 178
    :cond_5
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 179
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/DouyinModule;->adapters:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/HostGlassAdapter;

    if-eqz v1, :cond_6

    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getArgs()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    invoke-interface {v1, p1}, Lio/github/cold577/sleepydouyin/HostGlassAdapter;->onWindowFocus(Z)V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 178
    :cond_6
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 180
    :goto_4
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_7

    const/4 v1, 0x6

    const-string v2, "adapter focus transition failed"

    invoke-virtual {p0, v1, v4, v2, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_7
    return-object v0
.end method

.method static final onPackageReady$lambda$2(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 47
    const-string v1, "SleepyDouyin"

    invoke-virtual {p0, v0, v1, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 48
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final onPackageReady$lambda$7$1(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 1

    const-string v0, "chain"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    .line 65
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->observeLiveClient(Ljava/lang/Object;)V

    :cond_0
    return-object v0
.end method


# virtual methods
.method public onPackageReady(Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;)V
    .locals 18

    move-object/from16 v1, p0

    const-string v2, "getClassLoader(...)"

    const-string v0, "param"

    move-object/from16 v3, p1

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    invoke-interface {v3}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v4, "com.ss.android.ugc.aweme"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-interface {v3}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->isFirstPackage()Z

    move-result v0

    if-eqz v0, :cond_12

    sget-object v0, Lio/github/cold577/sleepydouyin/DouyinModule;->installed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v0, v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 42
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lio/github/cold577/sleepydouyin/DouyinModule;

    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/DouyinModule;->getModuleApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 43
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v6

    const/4 v7, 0x5

    const-string v8, "SleepyDouyin"

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "module resource framework_info="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v7, v8, v6}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 44
    :cond_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    const/4 v9, 0x0

    if-eqz v6, :cond_1

    move-object v0, v9

    :cond_1
    check-cast v0, Ljava/lang/String;

    .line 45
    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_2

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    const-string v6, "available"

    goto :goto_1

    :cond_2
    const-string/jumbo v6, "unavailable"

    :goto_1
    const-string v10, "module resource framework_path="

    invoke-virtual {v10, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x4

    invoke-virtual {v1, v10, v8, v6}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 46
    sget-object v6, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->INSTANCE:Lio/github/cold577/sleepydouyin/ModuleResourceFallback;

    new-instance v11, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda10;

    invoke-direct {v11, v1}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda10;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;)V

    invoke-virtual {v6, v0, v11}, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->configure(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 49
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lio/github/cold577/sleepydouyin/DouyinModule;

    .line 50
    sget-object v0, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->INSTANCE:Lio/github/cold577/sleepydouyin/HostAppearanceReader;

    const-string v6, "sleepy-host-appearance"

    invoke-virtual {v1, v6}, Lio/github/cold577/sleepydouyin/DouyinModule;->getRemotePreferences(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v11, "getRemotePreferences(...)"

    invoke-static {v6, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->connectFramework(Landroid/content/SharedPreferences;)V

    .line 51
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 49
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 51
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v6, "framework settings listener unavailable"

    invoke-virtual {v1, v7, v8, v6, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 52
    :cond_3
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/DouyinModule;->getFrameworkName()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v11, "independent adapter loaded; framework="

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " module=0.4.2/116"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v10, v8, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 53
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lio/github/cold577/sleepydouyin/DouyinModule;

    .line 54
    new-instance v0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    invoke-interface {v3}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-static {v6, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v6}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;-><init>(Ljava/lang/ClassLoader;)V

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->contractSummary()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v10, v8, v6}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 53
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 55
    :goto_3
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 56
    const-string v11, "player Surface binding unavailable; direct-holder mode only"

    invoke-virtual {v1, v7, v8, v11, v6}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 57
    :cond_4
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    move-object v9, v0

    :cond_5
    check-cast v9, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    .line 58
    const-string v6, "getDeclaredMethods(...)"

    if-eqz v9, :cond_a

    :try_start_3
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lio/github/cold577/sleepydouyin/DouyinModule;

    .line 59
    const-string v0, "com.bytedance.android.livesdk.player.LivePlayerClient"

    invoke-interface {v3}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v11

    invoke-static {v0, v4, v11}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, [Ljava/lang/Object;

    .line 312
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/Collection;

    .line 313
    array-length v12, v0

    move v13, v4

    :goto_4
    if-ge v13, v12, :cond_8

    aget-object v14, v0, v13

    move-object v15, v14

    check-cast v15, Ljava/lang/reflect/Method;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    move/from16 v16, v5

    .line 62
    :try_start_4
    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v4, "LLLZZIL"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v15}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "getRenderView"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 313
    :cond_6
    invoke-interface {v11, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v13, v13, 0x1

    move/from16 v5, v16

    goto :goto_4

    :cond_8
    move/from16 v16, v5

    .line 314
    check-cast v11, Ljava/util/List;

    .line 62
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/reflect/Method;

    .line 63
    check-cast v4, Ljava/lang/reflect/Executable;

    invoke-virtual {v1, v4}, Lio/github/cold577/sleepydouyin/DouyinModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v4

    new-instance v5, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda11;

    invoke-direct {v5, v9}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda11;-><init>(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;)V

    invoke-interface {v4, v5}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    goto :goto_5

    .line 69
    :cond_9
    const-string v0, "live client Surface binding observation registered"

    invoke-virtual {v1, v10, v8, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 70
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 58
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v0

    goto :goto_6

    :catchall_4
    move-exception v0

    move/from16 v16, v5

    :goto_6
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 70
    :goto_7
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_b

    const-string v4, "live client observation unavailable"

    invoke-virtual {v1, v7, v8, v4, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8

    :cond_a
    move/from16 v16, v5

    .line 71
    :cond_b
    :goto_8
    :try_start_5
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lio/github/cold577/sleepydouyin/DouyinModule;

    invoke-interface {v3}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->hookChatLifecycle(Ljava/lang/ClassLoader;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_9
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 72
    const-string v4, "chat lifecycle observation unavailable"

    invoke-virtual {v1, v7, v8, v4, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 74
    :cond_c
    :try_start_6
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lio/github/cold577/sleepydouyin/DouyinModule;

    invoke-interface {v3}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->hookPlayerDispatchers(Ljava/lang/ClassLoader;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_a

    :catchall_6
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_a
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 75
    const-string v2, "player event registration unavailable; initial samples only"

    invoke-virtual {v1, v7, v8, v2, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 77
    :cond_d
    :try_start_7
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lio/github/cold577/sleepydouyin/DouyinModule;

    .line 78
    const-string v0, "com.ss.android.ugc.aweme.feed.search_article.nativecard.LongArticleMiniAppCardPresenter"

    invoke-interface {v3}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 79
    const-string v2, "getView"

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 82
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, [Ljava/lang/Object;

    .line 315
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 316
    array-length v4, v0

    const/4 v5, 0x0

    :goto_b
    if-ge v5, v4, :cond_f

    aget-object v6, v0, v5

    move-object v11, v6

    check-cast v11, Ljava/lang/reflect/Method;

    .line 82
    new-array v12, v10, [Ljava/lang/String;

    const-string v13, "onBindSafe"

    const/16 v17, 0x0

    aput-object v13, v12, v17

    const-string v13, "LLLJ"

    aput-object v13, v12, v16

    const-string v13, "LLLJIL"

    const/4 v14, 0x2

    aput-object v13, v12, v14

    const-string/jumbo v13, "unBindSafe"

    const/4 v14, 0x3

    aput-object v13, v12, v14

    invoke-static {v12}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v12

    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v12, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_e

    .line 316
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_e
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    .line 317
    :cond_f
    check-cast v3, Ljava/util/List;

    .line 82
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Method;

    .line 83
    move-object v4, v3

    check-cast v4, Ljava/lang/reflect/Executable;

    invoke-virtual {v1, v4}, Lio/github/cold577/sleepydouyin/DouyinModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v4

    new-instance v5, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda12;

    invoke-direct {v5, v3, v1, v2}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda12;-><init>(Ljava/lang/reflect/Method;Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/reflect/Method;)V

    invoke-interface {v4, v5}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    goto :goto_c

    .line 100
    :cond_10
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 77
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_d

    :catchall_7
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 100
    :goto_d
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_11

    const-string v2, "article card source registration unavailable"

    invoke-virtual {v1, v7, v8, v2, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 101
    :cond_11
    const-class v0, Landroid/app/Activity;

    const-string v2, "onResume"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Executable;

    invoke-virtual {v1, v2}, Lio/github/cold577/sleepydouyin/DouyinModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v2

    new-instance v4, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda13;

    invoke-direct {v4, v1, v9}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda13;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;)V

    invoke-interface {v2, v4}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 145
    const-string v2, "onPause"

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Executable;

    invoke-virtual {v1, v2}, Lio/github/cold577/sleepydouyin/DouyinModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v2

    new-instance v4, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda14;

    invoke-direct {v4, v1}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda14;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;)V

    invoke-interface {v2, v4}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    move/from16 v2, v16

    .line 151
    new-array v4, v2, [Ljava/lang/Class;

    const-class v2, Landroid/view/MotionEvent;

    aput-object v2, v4, v3

    const-string v2, "dispatchTouchEvent"

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Executable;

    invoke-virtual {v1, v2}, Lio/github/cold577/sleepydouyin/DouyinModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v2

    new-instance v4, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda1;

    invoke-direct {v4, v1}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda1;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;)V

    invoke-interface {v2, v4}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 165
    const-string v2, "onDestroy"

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Executable;

    invoke-virtual {v1, v2}, Lio/github/cold577/sleepydouyin/DouyinModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v2

    new-instance v4, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda2;

    invoke-direct {v4, v1}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda2;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;)V

    invoke-interface {v2, v4}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    const/4 v2, 0x1

    .line 171
    new-array v2, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const-string v3, "onWindowFocusChanged"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Executable;

    invoke-virtual {v1, v0}, Lio/github/cold577/sleepydouyin/DouyinModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    new-instance v2, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1}, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda3;-><init>(Lio/github/cold577/sleepydouyin/DouyinModule;)V

    invoke-interface {v0, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    :cond_12
    return-void
.end method
