.class public final Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;
.super Ljava/lang/Object;
.source "VideoSurfaceResolver.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;,
        Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;,
        Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVideoSurfaceResolver.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VideoSurfaceResolver.kt\nio/github/cold577/sleepydouyin/VideoSurfaceResolver\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,156:1\n1801#2,10:157\n2199#2:167\n2200#2:170\n1811#2:171\n777#2:179\n873#2,2:180\n672#2,11:182\n3076#2,3:193\n1#3:168\n1#3:169\n460#4,7:172\n*S KotlinDebug\n*F\n+ 1 VideoSurfaceResolver.kt\nio/github/cold577/sleepydouyin/VideoSurfaceResolver\n*L\n38#1:157,10\n38#1:167\n38#1:170\n38#1:171\n102#1:179\n102#1:180,2\n111#1:182,11\n118#1:193,3\n38#1:169\n56#1:172,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000~\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0010$\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001:\u00039:;B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0016\u0010\t\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0002J0\u0010\r\u001a\u0004\u0018\u00010\u000e2\u000c\u0010\u000f\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u000e\u0008\u0002\u0010\u0010\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\nH\u0002J\u001e\u0010\u0011\u001a\u0004\u0018\u00010\u00012\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u0002J\u0010\u0010&\u001a\u00020$2\u0006\u0010\'\u001a\u00020\u0001H\u0002J\u0006\u0010(\u001a\u00020\u000cJ\u000e\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u0001J\u0010\u0010.\u001a\u0004\u0018\u00010/2\u0006\u00100\u001a\u000201J\u0012\u00102\u001a\u0004\u0018\u00010\u00012\u0006\u00100\u001a\u000201H\u0002J\u0014\u00103\u001a\u0008\u0012\u0004\u0012\u000205042\u0006\u00100\u001a\u000201J\u000e\u00106\u001a\u00020\u000c2\u0006\u00100\u001a\u000201J\u0010\u00107\u001a\u0004\u0018\u0001082\u0006\u00100\u001a\u000201R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u001d\u001a\u0012\u0012\u0008\u0012\u0006\u0012\u0002\u0008\u00030\n\u0012\u0004\u0012\u00020\u000e0\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001f\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R2\u0010\"\u001a&\u0012\u0008\u0012\u0006\u0012\u0002\u0008\u00030\n\u0012\u0004\u0012\u00020$0#j\u0012\u0012\u0008\u0012\u0006\u0012\u0002\u0008\u00030\n\u0012\u0004\u0012\u00020$`%X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010,\u001a\u0004\u0018\u00010-X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008=\u0012\u0008\u0008>\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006<"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;",
        "",
        "loader",
        "Ljava/lang/ClassLoader;",
        "<init>",
        "(Ljava/lang/ClassLoader;)V",
        "liveClients",
        "Ljava/util/WeakHashMap;",
        "",
        "type",
        "Ljava/lang/Class;",
        "name",
        "",
        "field",
        "Ljava/lang/reflect/Field;",
        "owner",
        "expected",
        "read",
        "member",
        "liveType",
        "liveSurface",
        "released",
        "liveContext",
        "contextType",
        "weakRender",
        "weakView",
        "strongView",
        "engineField",
        "controlsField",
        "globalSurfaces",
        "",
        "container",
        "pixels",
        "bindings",
        "engines",
        "Ljava/util/HashMap;",
        "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;",
        "Lkotlin/collections/HashMap;",
        "engineFields",
        "engine",
        "contractSummary",
        "observeLiveClient",
        "",
        "client",
        "liveFrameGetter",
        "Ljava/lang/reflect/Method;",
        "liveFrameReader",
        "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;",
        "view",
        "Landroid/view/SurfaceView;",
        "matchingLiveClient",
        "liveCandidates",
        "",
        "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;",
        "describeLive",
        "resolve",
        "Landroid/view/Surface;",
        "Candidate",
        "EngineFields",
        "LiveFrameReader",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final bindings:Ljava/lang/reflect/Field;

.field private final container:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private final contextType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private final controlsField:Ljava/lang/reflect/Field;

.field private final engineField:Ljava/lang/reflect/Field;

.field private final engines:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Class<",
            "*>;",
            "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;",
            ">;"
        }
    .end annotation
.end field

.field private final globalSurfaces:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private final liveClients:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final liveContext:Ljava/lang/reflect/Field;

.field private final liveFrameGetter:Ljava/lang/reflect/Method;

.field private final liveSurface:Ljava/lang/reflect/Field;

.field private final liveType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private final loader:Ljava/lang/ClassLoader;

.field private final pixels:Ljava/lang/reflect/Field;

.field private final released:Ljava/lang/reflect/Field;

.field private final strongView:Ljava/lang/reflect/Field;

.field private final weakRender:Ljava/lang/reflect/Field;

.field private final weakView:Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/ClassLoader;)V
    .locals 9

    const-string v0, "loader"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->loader:Ljava/lang/ClassLoader;

    .line 18
    new-instance p1, Ljava/util/WeakHashMap;

    invoke-direct {p1}, Ljava/util/WeakHashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveClients:Ljava/util/WeakHashMap;

    .line 27
    const-string p1, "com.bytedance.android.livesdk.player.LivePlayerClient"

    invoke-direct {p0, p1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->type(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    iput-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveType:Ljava/lang/Class;

    .line 28
    const-string p1, "mainSurface"

    const-class v0, Landroid/view/Surface;

    invoke-direct {p0, v2, p1, v0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveSurface:Ljava/lang/reflect/Field;

    .line 29
    const-string p1, "releaseCalled"

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-direct {p0, v2, p1, v0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->released:Ljava/lang/reflect/Field;

    const/4 v5, 0x4

    const/4 v6, 0x0

    .line 30
    const-string v3, "playerContext"

    const/4 v4, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field$default(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;ILjava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object p0

    iput-object p0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveContext:Ljava/lang/reflect/Field;

    const/4 p1, 0x0

    if-eqz p0, :cond_0

    .line 31
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p0

    move-object v2, p0

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    iput-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->contextType:Ljava/lang/Class;

    .line 32
    const-string p0, "h"

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-direct {v1, v2, p0, v0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object p0

    iput-object p0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->weakRender:Ljava/lang/reflect/Field;

    .line 33
    const-string p0, "j"

    const-class v0, Ljava/lang/ref/Reference;

    invoke-direct {v1, v2, p0, v0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object p0

    iput-object p0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->weakView:Ljava/lang/reflect/Field;

    const/4 v5, 0x4

    const/4 v6, 0x0

    .line 34
    const-string v3, "k"

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field$default(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;ILjava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object p0

    iput-object p0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->strongView:Ljava/lang/reflect/Field;

    .line 35
    const-string v3, "m"

    invoke-static/range {v1 .. v6}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field$default(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;ILjava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object p0

    iput-object p0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->engineField:Ljava/lang/reflect/Field;

    .line 37
    const-string p0, "A"

    const-class v0, Ljava/util/Map;

    invoke-direct {v1, v2, p0, v0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object p0

    iput-object p0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->controlsField:Ljava/lang/reflect/Field;

    const/4 p0, 0x2

    .line 38
    new-array v0, p0, [Ljava/lang/String;

    const-string v2, "X.0CxC"

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const-string v2, "X.0CWh"

    const/4 v4, 0x1

    aput-object v2, v0, v4

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 157
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 167
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 166
    check-cast v5, Ljava/lang/String;

    .line 39
    invoke-direct {v1, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->type(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 40
    const-string v6, "LIZLLL"

    const-class v7, Landroid/view/Surface;

    invoke-direct {v1, v5, v6, v7}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-static {v5, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    goto :goto_2

    :cond_2
    move-object v5, p1

    :goto_2
    if-eqz v5, :cond_1

    .line 166
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 171
    :cond_3
    check-cast v2, Ljava/util/List;

    .line 157
    check-cast v2, Ljava/lang/Iterable;

    .line 41
    invoke-static {v2}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->globalSurfaces:Ljava/util/Map;

    .line 43
    const-string v0, "com.ss.android.ugc.aweme.player.sdk.util.SurfaceControlContainer"

    invoke-direct {v1, v0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->type(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->container:Ljava/lang/Class;

    .line 44
    const-string v2, "mSurface"

    const-class v5, Landroid/view/Surface;

    invoke-direct {v1, v0, v2, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->pixels:Ljava/lang/reflect/Field;

    .line 45
    sget-object v0, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->INSTANCE:Lio/github/cold577/sleepydouyin/DouyinCompatibility;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/DouyinCompatibility;->getBindingCandidates()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 46
    invoke-direct {v1, v0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->type(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 47
    const-string v5, "LJFF"

    const-class v6, Ljava/util/Map;

    invoke-direct {v1, v0, v5, v6}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object v5

    if-eqz v5, :cond_6

    .line 49
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    if-eqz v6, :cond_6

    iget-object v6, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->container:Ljava/lang/Class;

    if-eqz v6, :cond_6

    .line 50
    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, v1

    check-cast v6, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    const-string v6, "LIZIZ"

    new-array v7, p0, [Ljava/lang/Class;

    const-class v8, Landroid/view/Surface;

    aput-object v8, v7, v3

    iget-object v8, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->container:Ljava/lang/Class;

    aput-object v8, v7, v4

    invoke-virtual {v0, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    move-object v0, p1

    :cond_5
    check-cast v0, Ljava/lang/reflect/Method;

    if-eqz v0, :cond_6

    .line 51
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    :cond_6
    move-object v5, p1

    :cond_7
    if-eqz v5, :cond_4

    goto :goto_4

    :cond_8
    move-object v5, p1

    .line 45
    :goto_4
    iput-object v5, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->bindings:Ljava/lang/reflect/Field;

    .line 55
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    iput-object p0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->engines:Ljava/util/HashMap;

    .line 76
    :try_start_1
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p0, v1

    check-cast p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    iget-object p0, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveType:Ljava/lang/Class;

    if-eqz p0, :cond_9

    const-string v0, "getBitmap"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {p0, v0, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    goto :goto_5

    :cond_9
    move-object p0, p1

    :goto_5
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    move-object p0, v0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_6
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    move-object p0, p1

    :cond_a
    check-cast p0, Ljava/lang/reflect/Method;

    if-eqz p0, :cond_b

    .line 77
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    const-class v2, Landroid/graphics/Bitmap;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    move-object p1, p0

    :cond_b
    iput-object p1, v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveFrameGetter:Ljava/lang/reflect/Method;

    return-void
.end method

.method static final describeLive$lambda$0(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;)Ljava/lang/CharSequence;
    .locals 2

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;->getLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;->getSurface()Landroid/view/Surface;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private final engineFields(Ljava/lang/Object;)Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;
    .locals 9

    .line 56
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->engines:Ljava/util/HashMap;

    check-cast v0, Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 172
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_6

    .line 57
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    .line 58
    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string v3, "X.0CVm"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_2

    :sswitch_1
    const-string v3, "X.0CV2"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_2

    :sswitch_2
    const-string v3, "X.0CTX"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 66
    new-instance p1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;

    const-string/jumbo v3, "t"

    const-class v5, Landroid/view/Surface;

    invoke-direct {p0, v4, v3, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-direct {p1, v2, v2, p0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;-><init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V

    goto :goto_0

    .line 58
    :sswitch_3
    const-string v3, "X.0CSm"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_2

    :sswitch_4
    const-string v3, "X.0CJe"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 65
    :cond_0
    new-instance p1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;

    const-string v3, "s"

    const-class v5, Landroid/view/Surface;

    invoke-direct {p0, v4, v3, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object p0

    invoke-direct {p1, v2, v2, p0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;-><init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V

    :goto_0
    move-object v2, p1

    goto :goto_3

    .line 58
    :sswitch_5
    const-string v3, "X.0CIt"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_1
    const/4 v7, 0x4

    const/4 v8, 0x0

    .line 60
    const-string v5, "e"

    const/4 v6, 0x0

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field$default(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;ILjava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 61
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p1

    goto :goto_1

    :cond_2
    move-object p1, v2

    :goto_1
    const-class v5, Landroid/view/Surface;

    const-string v6, "mSurface"

    invoke-direct {v3, p1, v6, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object p1

    if-nez p1, :cond_4

    if-eqz p0, :cond_3

    .line 62
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v2

    :cond_3
    const-string/jumbo p1, "wd"

    invoke-direct {v3, v2, p1, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 63
    :cond_4
    new-instance v2, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;

    const-string/jumbo v6, "u"

    invoke-direct {v3, v4, v6, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-direct {v2, p0, p1, v3}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;-><init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V

    goto :goto_3

    .line 67
    :cond_5
    :goto_2
    new-instance p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;

    invoke-direct {p0, v2, v2, v2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;-><init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V

    move-object v2, p0

    .line 175
    :goto_3
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    :cond_6
    check-cast v2, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;

    return-object v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6736798c -> :sswitch_5
        -0x6736797c -> :sswitch_4
        -0x6736785d -> :sswitch_3
        -0x67367853 -> :sswitch_2
        -0x6736783b -> :sswitch_1
        -0x67367800 -> :sswitch_0
    .end sparse-switch
.end method

.method private final field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 21
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    if-eqz p1, :cond_1

    .line 22
    invoke-virtual {p1, p2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    if-eqz p0, :cond_1

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p1

    if-nez p1, :cond_0

    move-object p0, v0

    :cond_0
    if-eqz p0, :cond_1

    const/4 p1, 0x1

    .line 23
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    goto :goto_0

    :cond_1
    move-object p0, v0

    .line 21
    :goto_0
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 24
    :goto_1
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    move-object v0, p0

    :cond_2
    check-cast v0, Ljava/lang/reflect/Field;

    return-object v0
.end method

.method static synthetic field$default(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;ILjava/lang/Object;)Ljava/lang/reflect/Field;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 21
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->field(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object p0

    return-object p0
.end method

.method private static final liveCandidates$add(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;",
            ">;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 117
    instance-of v0, p1, Landroid/view/Surface;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/view/Surface;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_4

    .line 118
    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-eqz v0, :cond_4

    move-object v0, p0

    check-cast v0, Ljava/lang/Iterable;

    .line 193
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 194
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;

    .line 118
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;->getSurface()Landroid/view/Surface;

    move-result-object v1

    if-ne v1, p1, :cond_2

    return-void

    :cond_3
    new-instance v0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;

    invoke-direct {v0, p1, p2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;-><init>(Landroid/view/Surface;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    return-void
.end method

.method static final liveFrameReader$lambda$0(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Landroid/view/SurfaceView;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 1

    .line 93
    invoke-direct {p0, p1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->matchingLiveClient(Landroid/view/SurfaceView;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->engineField:Ljava/lang/reflect/Field;

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveContext:Ljava/lang/reflect/Field;

    invoke-direct {p0, v0, p2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static final liveFrameReader$lambda$1(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Ljava/lang/reflect/Method;Ljava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 1

    const/4 p0, 0x0

    .line 96
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, p2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Landroid/graphics/Bitmap;

    if-eqz p2, :cond_0

    check-cast p1, Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    move-object p1, p0

    :goto_0
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_1
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    move-object p0, p1

    :cond_1
    check-cast p0, Landroid/graphics/Bitmap;

    return-object p0
.end method

.method private final matchingLiveClient(Landroid/view/SurfaceView;)Ljava/lang/Object;
    .locals 8

    .line 101
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveClients:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveClients:Ljava/util/WeakHashMap;

    invoke-virtual {v1}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    const-string v2, "<get-keys>(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    .line 102
    check-cast v1, Ljava/lang/Iterable;

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 180
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 103
    iget-object v5, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->released:Ljava/lang/reflect/Field;

    invoke-direct {p0, v5, v2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 104
    iget-object v5, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveContext:Ljava/lang/reflect/Field;

    invoke-direct {p0, v5, v2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 105
    iget-object v6, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->weakRender:Ljava/lang/reflect/Field;

    invoke-direct {p0, v6, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 106
    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->weakView:Ljava/lang/reflect/Field;

    invoke-direct {p0, v3, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v5, v3, Ljava/lang/ref/Reference;

    if-eqz v5, :cond_1

    check-cast v3, Ljava/lang/ref/Reference;

    goto :goto_1

    :cond_1
    move-object v3, v4

    :goto_1
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    goto :goto_2

    :cond_2
    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->strongView:Ljava/lang/reflect/Field;

    invoke-direct {p0, v3, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    :cond_3
    :goto_2
    if-ne v4, p1, :cond_0

    .line 180
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 181
    :cond_4
    check-cast v0, Ljava/util/List;

    .line 111
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->singleOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_9

    check-cast v0, Ljava/lang/Iterable;

    .line 184
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v4

    :cond_5
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 111
    iget-object v6, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveSurface:Ljava/lang/reflect/Field;

    invoke-direct {p0, v6, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v7

    invoke-interface {v7}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v7

    if-ne v6, v7, :cond_5

    if-eqz v1, :cond_6

    return-object v4

    :cond_6
    move v1, v3

    move-object v2, v5

    goto :goto_3

    :cond_7
    if-nez v1, :cond_8

    return-object v4

    :cond_8
    return-object v2

    :cond_9
    return-object v1

    :catchall_0
    move-exception p0

    .line 101
    monitor-exit v0

    throw p0
.end method

.method private final read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    .line 25
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_1
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0
.end method

.method private final type(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 20
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->loader:Ljava/lang/ClassLoader;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    :cond_0
    check-cast p0, Ljava/lang/Class;

    return-object p0
.end method


# virtual methods
.method public final contractSummary()Ljava/lang/String;
    .locals 5

    .line 71
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->bindings:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "direct-holder"

    .line 72
    :cond_1
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->pixels:Ljava/lang/reflect/Field;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    iget-object v4, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->contextType:Ljava/lang/Class;

    if-nez v4, :cond_3

    move v2, v3

    :cond_3
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->globalSurfaces:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Surface contracts feed="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " pixels="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " liveContext="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " liveGlobals="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final describeLive(Landroid/view/SurfaceView;)Ljava/lang/String;
    .locals 11

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    invoke-direct {p0, p1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->matchingLiveClient(Landroid/view/SurfaceView;)Ljava/lang/Object;

    move-result-object v0

    .line 139
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->engineField:Ljava/lang/reflect/Field;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveContext:Ljava/lang/reflect/Field;

    invoke-direct {p0, v2, v0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 140
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 141
    :goto_1
    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveCandidates(Landroid/view/SurfaceView;)Ljava/util/List;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Ljava/lang/Iterable;

    new-instance v8, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda0;

    invoke-direct {v8}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda0;-><init>()V

    const/16 v9, 0x1f

    const/4 v10, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "matched="

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " engine="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " candidates="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final liveCandidates(Landroid/view/SurfaceView;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/SurfaceView;",
            ")",
            "Ljava/util/List<",
            "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;",
            ">;"
        }
    .end annotation

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 115
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 120
    invoke-direct {p0, p1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->matchingLiveClient(Landroid/view/SurfaceView;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 121
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveContext:Ljava/lang/reflect/Field;

    invoke-direct {p0, v2, v1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 122
    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->engineField:Ljava/lang/reflect/Field;

    invoke-direct {p0, v3, v2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 124
    invoke-direct {p0, v3}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->engineFields(Ljava/lang/Object;)Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;

    move-result-object v4

    .line 125
    invoke-virtual {v4}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->getCurrent()Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v4}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->getManager()Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-direct {p0, v6, v3}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-direct {p0, v5, v6}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "live-engine-current"

    invoke-static {v0, v5, v6}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveCandidates$add(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    iget-object v5, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->controlsField:Ljava/lang/reflect/Field;

    invoke-direct {p0, v5, v2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v5, v2, Ljava/util/Map;

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    check-cast v2, Ljava/util/Map;

    goto :goto_0

    :cond_0
    move-object v2, v6

    :goto_0
    if-eqz v2, :cond_1

    .line 127
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    :cond_1
    if-eqz v6, :cond_2

    .line 128
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->globalSurfaces:Ljava/util/Map;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Field;

    invoke-direct {p0, v2, v6}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v5, "live-global-producer"

    invoke-static {v0, v2, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveCandidates$add(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    :cond_2
    invoke-virtual {v4}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$EngineFields;->getOwned()Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-direct {p0, v2, v3}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "live-owned-producer"

    invoke-static {v0, v2, v3}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveCandidates$add(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    :cond_3
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveSurface:Ljava/lang/reflect/Field;

    invoke-direct {p0, v2, v1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "live-client-main"

    invoke-static {v0, p0, v1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveCandidates$add(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    :cond_4
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p0

    const-string p1, "live-holder"

    invoke-static {v0, p0, p1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveCandidates$add(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final liveFrameReader(Landroid/view/SurfaceView;)Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;
    .locals 8

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveFrameGetter:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 87
    :cond_0
    invoke-direct {p0, p1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->matchingLiveClient(Landroid/view/SurfaceView;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_1

    return-object v1

    .line 88
    :cond_1
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->engineField:Ljava/lang/reflect/Field;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveContext:Ljava/lang/reflect/Field;

    invoke-direct {p0, v3, v4}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_2

    return-object v1

    .line 90
    :cond_2
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 91
    const-string v2, "X.0CSm"

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "X.0CTX"

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    return-object v1

    .line 92
    :cond_3
    new-instance v6, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0, p1, v4, v5}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;-><init>(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Landroid/view/SurfaceView;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 95
    new-instance v2, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    new-instance v7, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0, v0, v4}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda2;-><init>(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Ljava/lang/reflect/Method;Ljava/lang/Object;)V

    invoke-direct/range {v2 .. v7}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;-><init>(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    return-object v2
.end method

.method public final observeLiveClient(Ljava/lang/Object;)V
    .locals 2

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveClients:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveClients:Ljava/util/WeakHashMap;

    check-cast p0, Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final resolve(Landroid/view/SurfaceView;)Landroid/view/Surface;
    .locals 3

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.bytedance.android.livesdkapi.view.SurfaceRenderView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 146
    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveCandidates(Landroid/view/SurfaceView;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;->getSurface()Landroid/view/Surface;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v1

    .line 148
    :cond_1
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    .line 149
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->bindings:Ljava/lang/reflect/Field;

    invoke-direct {p0, v0, v1}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Ljava/util/Map;

    if-eqz v2, :cond_2

    check-cast v0, Ljava/util/Map;

    goto :goto_0

    :cond_2
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result p0

    if-nez p0, :cond_8

    return-object v1

    .line 150
    :cond_3
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Ljava/lang/ref/Reference;

    if-eqz v2, :cond_4

    check-cast v0, Ljava/lang/ref/Reference;

    goto :goto_1

    :cond_4
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_7

    .line 151
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 153
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->pixels:Ljava/lang/reflect/Field;

    invoke-direct {p0, p1, v0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->read(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Landroid/view/Surface;

    if-eqz p1, :cond_5

    check-cast p0, Landroid/view/Surface;

    goto :goto_2

    :cond_5
    move-object p0, v1

    :goto_2
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/Surface;->isValid()Z

    move-result p1

    if-eqz p1, :cond_6

    return-object p0

    :cond_6
    return-object v1

    .line 151
    :cond_7
    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result p0

    if-eqz p0, :cond_9

    :cond_8
    return-object p1

    :cond_9
    return-object v1
.end method
