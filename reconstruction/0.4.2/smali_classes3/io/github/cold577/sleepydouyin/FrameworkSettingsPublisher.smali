.class public final Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;
.super Ljava/lang/Object;
.source "ModuleApplication.kt"

# interfaces
.implements Lio/github/libxposed/service/XposedServiceHelper$OnServiceListener;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nModuleApplication.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModuleApplication.kt\nio/github/cold577/sleepydouyin/FrameworkSettingsPublisher\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,132:1\n1#2:133\n777#3:134\n873#3,2:135\n1745#3:137\n1820#3,3:138\n*S KotlinDebug\n*F\n+ 1 ModuleApplication.kt\nio/github/cold577/sleepydouyin/FrameworkSettingsPublisher\n*L\n101#1:134\n101#1:135,2\n102#1:137\n102#1:138,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\nJ\u0006\u0010\u001b\u001a\u00020\u0019J\u0006\u0010\u001c\u001a\u00020\u001dJ\u0010\u0010\u001e\u001a\u00020\u00192\u0006\u0010\u000b\u001a\u00020\u000cH\u0016J\u0010\u0010\u001f\u001a\u00020\u00192\u0006\u0010\u000b\u001a\u00020\u000cH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n \u0008*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\r\u001a\u00020\u000e@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008!\u0012\u0008\u0008\"\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006 "
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;",
        "Lio/github/libxposed/service/XposedServiceHelper$OnServiceListener;",
        "<init>",
        "()V",
        "main",
        "Landroid/os/Handler;",
        "worker",
        "Ljava/util/concurrent/ExecutorService;",
        "kotlin.jvm.PlatformType",
        "app",
        "Landroid/app/Application;",
        "service",
        "Lio/github/libxposed/service/XposedService;",
        "value",
        "",
        "status",
        "getStatus",
        "()Ljava/lang/String;",
        "lastService",
        "lastPacket",
        "publish",
        "Ljava/lang/Runnable;",
        "changes",
        "Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;",
        "start",
        "",
        "application",
        "refresh",
        "diagnostics",
        "Lorg/json/JSONObject;",
        "onServiceBind",
        "onServiceDied",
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

.field public static final INSTANCE:Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;

.field private static app:Landroid/app/Application;

.field private static final changes:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private static lastPacket:Ljava/lang/String;

.field private static lastService:Lio/github/libxposed/service/XposedService;

.field private static final main:Landroid/os/Handler;

.field private static final publish:Ljava/lang/Runnable;

.field private static volatile service:Lio/github/libxposed/service/XposedService;

.field private static volatile status:Ljava/lang/String;

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$GRqvAfRpFCNE8YtH03OAwk3QFMU()V
    .locals 0

    invoke-static {}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->publish$lambda$0$0()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;

    invoke-direct {v0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;-><init>()V

    sput-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->INSTANCE:Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->main:Landroid/os/Handler;

    .line 51
    new-instance v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->worker:Ljava/util/concurrent/ExecutorService;

    .line 54
    const-string/jumbo v0, "waiting_for_service"

    sput-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->status:Ljava/lang/String;

    .line 59
    new-instance v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->publish:Ljava/lang/Runnable;

    .line 75
    new-instance v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda3;-><init>()V

    sput-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->changes:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final changes$lambda$0(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 76
    sget-object p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPacket;->INSTANCE:Lio/github/cold577/sleepydouyin/FrameworkSettingsPacket;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPacket;->getPreferenceKeys()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->INSTANCE:Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->refresh()V

    return-void
.end method

.method static final diagnostics$lambda$0(Lio/github/libxposed/service/XposedService;)Lorg/json/JSONObject;
    .locals 9

    .line 95
    const-string v0, "com.ss.android.ugc.aweme"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "service"

    const-string v3, "connected"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "api"

    invoke-virtual {p0}, Lio/github/libxposed/service/XposedService;->getApiVersion()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 96
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p0}, Lio/github/libxposed/service/XposedService;->getScope()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 97
    :goto_0
    invoke-static {v2}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const-string v4, "douyinInScope"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 98
    :cond_0
    invoke-static {v2}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "scopeError"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 99
    :cond_1
    invoke-virtual {p0}, Lio/github/libxposed/service/XposedService;->getApiVersion()I

    move-result v2

    const/16 v3, 0x66

    const-string/jumbo v4, "targetsError"

    if-lt v2, v3, :cond_7

    .line 100
    :try_start_1
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 101
    invoke-virtual {p0}, Lio/github/libxposed/service/XposedService;->getRunningTargets()Ljava/util/List;

    move-result-object p0

    const-string v2, "getRunningTargets(...)"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Iterable;

    .line 134
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 135
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v5, "getProcessName(...)"

    if-eqz v3, :cond_3

    :try_start_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lio/github/libxposed/service/HookedTarget;

    .line 101
    invoke-virtual {v6}, Lio/github/libxposed/service/HookedTarget;->getProcessName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v5, 0x3a

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static {v6, v5, v8, v7, v8}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 135
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 136
    :cond_3
    check-cast v2, Ljava/util/List;

    .line 102
    check-cast v2, Ljava/lang/Iterable;

    .line 137
    new-instance p0, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p0, Ljava/util/Collection;

    .line 138
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 139
    check-cast v2, Lio/github/libxposed/service/HookedTarget;

    .line 102
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "process"

    invoke-virtual {v2}, Lio/github/libxposed/service/HookedTarget;->getProcessName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v8, 0xa0

    invoke-static {v7, v8}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 103
    const-string v6, "pid"

    invoke-virtual {v2}, Lio/github/libxposed/service/HookedTarget;->getPid()I

    move-result v7

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string/jumbo v6, "state"

    invoke-virtual {v2}, Lio/github/libxposed/service/HookedTarget;->getState()Lio/github/libxposed/service/HookedTarget$State;

    move-result-object v7

    invoke-virtual {v7}, Lio/github/libxposed/service/HookedTarget$State;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 104
    const-string v6, "loadedVersionCode"

    invoke-virtual {v2}, Lio/github/libxposed/service/HookedTarget;->getLoadedVersionCode()J

    move-result-wide v7

    invoke-virtual {v3, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    .line 139
    invoke-interface {p0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 140
    :cond_4
    check-cast p0, Ljava/util/List;

    .line 137
    check-cast p0, Ljava/util/Collection;

    .line 102
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    .line 100
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 105
    :goto_3
    invoke-static {p0}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    move-object v0, p0

    check-cast v0, Lorg/json/JSONArray;

    const-string v2, "douyinTargets"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 106
    :cond_5
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_6
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    goto :goto_4

    .line 107
    :cond_7
    const-string/jumbo p0, "unsupported_api"

    invoke-virtual {v1, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_4
    return-object v1
.end method

.method static final onServiceBind$lambda$0(Lio/github/libxposed/service/XposedService;)V
    .locals 1

    .line 117
    const-string v0, "connected"

    sput-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->status:Ljava/lang/String;

    .line 118
    sput-object p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->service:Lio/github/libxposed/service/XposedService;

    .line 119
    sget-object p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->INSTANCE:Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->refresh()V

    return-void
.end method

.method static final onServiceDied$lambda$0(Lio/github/libxposed/service/XposedService;)V
    .locals 1

    .line 125
    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->service:Lio/github/libxposed/service/XposedService;

    if-ne v0, p0, :cond_0

    const/4 p0, 0x0

    .line 126
    sput-object p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->service:Lio/github/libxposed/service/XposedService;

    .line 127
    const-string p0, "disconnected"

    sput-object p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->status:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method static final publish$lambda$0()V
    .locals 2

    .line 60
    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final publish$lambda$0$0()V
    .locals 4

    .line 61
    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->service:Lio/github/libxposed/service/XposedService;

    if-eqz v0, :cond_5

    .line 62
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 63
    sget-object v1, Lio/github/cold577/sleepydouyin/FrameworkSettingsPacket;->INSTANCE:Lio/github/cold577/sleepydouyin/FrameworkSettingsPacket;

    sget-object v2, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->app:Landroid/app/Application;

    if-nez v2, :cond_0

    const-string v2, "app"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_0
    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPacket;->encode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 64
    sget-object v2, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->lastService:Lio/github/libxposed/service/XposedService;

    if-ne v0, v2, :cond_1

    sget-object v2, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->lastPacket:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 65
    :cond_1
    const-string v2, "sleepy-host-appearance"

    invoke-virtual {v0, v2}, Lio/github/libxposed/service/XposedService;->getRemotePreferences(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 66
    const-string v3, "settings-v1"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 67
    sput-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->lastService:Lio/github/libxposed/service/XposedService;

    .line 68
    sput-object v1, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->lastPacket:Ljava/lang/String;

    .line 70
    :cond_2
    const-string v1, "published"

    .line 62
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    .line 66
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Check failed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v1

    .line 62
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 71
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    :cond_4
    check-cast v1, Ljava/lang/String;

    .line 72
    sget-object v2, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->service:Lio/github/libxposed/service/XposedService;

    if-ne v0, v2, :cond_5

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sput-object v1, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->status:Ljava/lang/String;

    :cond_5
    return-void
.end method

.method static final worker$lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 51
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "sleepy-framework-settings"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method


# virtual methods
.method public final diagnostics()Lorg/json/JSONObject;
    .locals 6

    .line 93
    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->service:Lio/github/libxposed/service/XposedService;

    const-string v1, "service"

    if-nez v0, :cond_0

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v0, "unavailable"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "put(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 94
    :cond_0
    new-instance v2, Ljava/util/concurrent/FutureTask;

    new-instance v3, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda4;

    invoke-direct {v3, v0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda4;-><init>(Lio/github/libxposed/service/XposedService;)V

    invoke-direct {v2, v3}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 110
    new-instance v0, Ljava/lang/Thread;

    move-object v3, v2

    check-cast v3, Ljava/lang/Runnable;

    const-string v4, "sleepy-framework-diagnostic"

    invoke-direct {v0, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 111
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;

    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x3

    invoke-virtual {v2, v4, v5, p0}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 112
    :goto_0
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v2, v3}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "query_failed"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "error"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    :cond_1
    const-string v0, "getOrElse(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lorg/json/JSONObject;

    return-object p0
.end method

.method public final getStatus()Ljava/lang/String;
    .locals 0

    .line 54
    sget-object p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->status:Ljava/lang/String;

    return-object p0
.end method

.method public onServiceBind(Lio/github/libxposed/service/XposedService;)V
    .locals 1

    const-string p0, "service"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    sget-object p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->main:Landroid/os/Handler;

    new-instance v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda5;-><init>(Lio/github/libxposed/service/XposedService;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServiceDied(Lio/github/libxposed/service/XposedService;)V
    .locals 1

    const-string p0, "service"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 124
    sget-object p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->main:Landroid/os/Handler;

    new-instance v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda0;-><init>(Lio/github/libxposed/service/XposedService;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final refresh()V
    .locals 3

    .line 87
    sget-object p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->main:Landroid/os/Handler;

    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->publish:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x78

    .line 88
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final start(Landroid/app/Application;)V
    .locals 1

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->app:Landroid/app/Application;

    if-eqz v0, :cond_0

    return-void

    .line 81
    :cond_0
    sput-object p1, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->app:Landroid/app/Application;

    .line 82
    sget-object p1, Lio/github/cold577/sleepydouyin/ModuleSettings;->INSTANCE:Lio/github/cold577/sleepydouyin/ModuleSettings;

    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->app:Landroid/app/Application;

    if-nez v0, :cond_1

    const-string v0, "app"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    check-cast v0, Landroid/content/Context;

    invoke-virtual {p1, v0}, Lio/github/cold577/sleepydouyin/ModuleSettings;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    sget-object v0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->changes:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 83
    check-cast p0, Lio/github/libxposed/service/XposedServiceHelper$OnServiceListener;

    invoke-static {p0}, Lio/github/libxposed/service/XposedServiceHelper;->registerListener(Lio/github/libxposed/service/XposedServiceHelper$OnServiceListener;)V

    return-void
.end method
