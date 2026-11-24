.class public final Lio/github/cold577/sleepydouyin/ModuleResourceFallback;
.super Ljava/lang/Object;
.source "ModuleResourceFallback.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nModuleResourceFallback.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModuleResourceFallback.kt\nio/github/cold577/sleepydouyin/ModuleResourceFallback\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,51:1\n1#2:52\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J$\u0010\r\u001a\u00020\u00082\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u00052\u0012\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007J\u0016\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008\u0017\u0012\u0008\u0008\u0018\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u0016"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/ModuleResourceFallback;",
        "",
        "<init>",
        "()V",
        "apkPath",
        "",
        "logger",
        "Lkotlin/Function1;",
        "",
        "loader",
        "Landroid/content/res/loader/ResourcesLoader;",
        "failureReported",
        "",
        "configure",
        "path",
        "log",
        "resources",
        "Landroid/content/res/Resources;",
        "activity",
        "Landroid/app/Activity;",
        "original",
        "Landroid/content/pm/PackageManager$NameNotFoundException;",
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

.field public static final INSTANCE:Lio/github/cold577/sleepydouyin/ModuleResourceFallback;

.field private static apkPath:Ljava/lang/String;

.field private static failureReported:Z

.field private static loader:Landroid/content/res/loader/ResourcesLoader;

.field private static logger:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;

    invoke-direct {v0}, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;-><init>()V

    sput-object v0, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->INSTANCE:Lio/github/cold577/sleepydouyin/ModuleResourceFallback;

    .line 14
    new-instance v0, Lio/github/cold577/sleepydouyin/ModuleResourceFallback$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lio/github/cold577/sleepydouyin/ModuleResourceFallback$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->logger:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final logger$lambda$0(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final configure(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string p0, "log"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    sput-object p1, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->apkPath:Ljava/lang/String;

    .line 20
    sput-object p2, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->logger:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final declared-synchronized resources(Landroid/app/Activity;Landroid/content/pm/PackageManager$NameNotFoundException;)Landroid/content/res/Resources;
    .locals 5

    const-string v0, "module resource fallback=failed stage="

    monitor-enter p0

    :try_start_0
    const-string v1, "activity"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "original"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    const-string v1, "framework_path"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v2, 0x1

    .line 27
    :try_start_1
    sget-object v3, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->loader:Landroid/content/res/loader/ResourcesLoader;

    if-nez v3, :cond_1

    move-object v3, p0

    check-cast v3, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;

    .line 28
    sget-object v3, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->apkPath:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 29
    const-string v1, "open_apk"

    .line 30
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0x10000000

    invoke-static {p2, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object p2

    check-cast p2, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v3, p2

    check-cast v3, Landroid/os/ParcelFileDescriptor;

    .line 31
    const-string v1, "load_provider"

    .line 32
    invoke-static {v3}, Landroid/content/res/loader/ResourcesProvider;->loadFromApk(Landroid/os/ParcelFileDescriptor;)Landroid/content/res/loader/ResourcesProvider;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v4, 0x0

    .line 30
    :try_start_3
    invoke-static {p2, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const-string/jumbo p2, "use(...)"

    invoke-static {v3, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    const-string v1, "create_loader"

    .line 35
    new-instance p2, Landroid/content/res/loader/ResourcesLoader;

    invoke-direct {p2}, Landroid/content/res/loader/ResourcesLoader;-><init>()V

    invoke-virtual {p2, v3}, Landroid/content/res/loader/ResourcesLoader;->addProvider(Landroid/content/res/loader/ResourcesProvider;)V

    sput-object p2, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->loader:Landroid/content/res/loader/ResourcesLoader;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v3, p2

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 30
    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v3

    :try_start_5
    invoke-static {p2, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3

    .line 28
    :cond_0
    throw p2

    .line 37
    :cond_1
    :goto_0
    const-string v1, "attach_loader"

    .line 38
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Activity;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 39
    new-array p2, v2, [Landroid/content/res/loader/ResourcesLoader;

    const/4 v4, 0x0

    aput-object v3, p2, v4

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->addLoaders([Landroid/content/res/loader/ResourcesLoader;)V

    .line 40
    sget-object p2, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->logger:Lkotlin/jvm/functions/Function1;

    const-string v3, "module resource fallback=loaded"

    invoke-interface {p2, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    monitor-exit p0

    return-object p1

    :catch_0
    move-exception p1

    .line 43
    :try_start_6
    sget-boolean p2, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->failureReported:Z

    if-nez p2, :cond_2

    .line 44
    sput-boolean v2, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->failureReported:Z

    .line 45
    sget-object p2, Lio/github/cold577/sleepydouyin/ModuleResourceFallback;->logger:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    :cond_2
    throw p1

    :goto_1
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p1

    :catchall_2
    move-exception p1

    goto :goto_1
.end method
