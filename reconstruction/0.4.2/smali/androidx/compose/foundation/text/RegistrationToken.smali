.class final Landroidx/compose/foundation/text/RegistrationToken;
.super Ljava/lang/Object;
.source "BasicSecureTextField.android.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBasicSecureTextField.android.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BasicSecureTextField.android.kt\nandroidx/compose/foundation/text/RegistrationToken\n+ 2 BasicSecureTextField.android.kt\nandroidx/compose/foundation/text/BasicSecureTextField_androidKt\n*L\n1#1,241:1\n235#2,6:242\n235#2,6:248\n*S KotlinDebug\n*F\n+ 1 BasicSecureTextField.android.kt\nandroidx/compose/foundation/text/RegistrationToken\n*L\n189#1:242,6\n214#1:248,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0011\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u001c\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\u000fJ\u0006\u0010\u0010\u001a\u00020\u000bR\u0010\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Landroidx/compose/foundation/text/RegistrationToken;",
        "",
        "executor",
        "Ljava/util/concurrent/Executor;",
        "<init>",
        "(Ljava/util/concurrent/Executor;)V",
        "unregister",
        "Ljava/lang/Runnable;",
        "disposed",
        "",
        "register",
        "",
        "provider",
        "Landroidx/compose/foundation/text/PasswordVisibilitySetting;",
        "onChange",
        "Lkotlin/Function0;",
        "dispose",
        "foundation"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private disposed:Z

.field private final executor:Ljava/util/concurrent/Executor;

.field private unregister:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;)V
    .locals 0

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/foundation/text/RegistrationToken;->executor:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public static final synthetic access$getDisposed$p(Landroidx/compose/foundation/text/RegistrationToken;)Z
    .locals 0

    .line 183
    iget-boolean p0, p0, Landroidx/compose/foundation/text/RegistrationToken;->disposed:Z

    return p0
.end method

.method public static final synthetic access$getUnregister$p(Landroidx/compose/foundation/text/RegistrationToken;)Ljava/lang/Runnable;
    .locals 0

    .line 183
    iget-object p0, p0, Landroidx/compose/foundation/text/RegistrationToken;->unregister:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static final synthetic access$setDisposed$p(Landroidx/compose/foundation/text/RegistrationToken;Z)V
    .locals 0

    .line 183
    iput-boolean p1, p0, Landroidx/compose/foundation/text/RegistrationToken;->disposed:Z

    return-void
.end method

.method public static final synthetic access$setUnregister$p(Landroidx/compose/foundation/text/RegistrationToken;Ljava/lang/Runnable;)V
    .locals 0

    .line 183
    iput-object p1, p0, Landroidx/compose/foundation/text/RegistrationToken;->unregister:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final dispose()V
    .locals 4

    .line 213
    iget-object v0, p0, Landroidx/compose/foundation/text/RegistrationToken;->executor:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 249
    :try_start_0
    new-instance v3, Landroidx/compose/foundation/text/RegistrationToken$dispose$$inlined$tryExecute$1;

    invoke-direct {v3, p0}, Landroidx/compose/foundation/text/RegistrationToken$dispose$$inlined$tryExecute$1;-><init>(Landroidx/compose/foundation/text/RegistrationToken;)V

    check-cast v3, Ljava/lang/Runnable;

    invoke-interface {v0, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 219
    :catch_0
    monitor-enter p0

    .line 220
    :try_start_1
    invoke-static {p0, v2}, Landroidx/compose/foundation/text/RegistrationToken;->access$setDisposed$p(Landroidx/compose/foundation/text/RegistrationToken;Z)V

    .line 221
    invoke-static {p0}, Landroidx/compose/foundation/text/RegistrationToken;->access$getUnregister$p(Landroidx/compose/foundation/text/RegistrationToken;)Ljava/lang/Runnable;

    move-result-object v0

    .line 222
    invoke-static {p0, v1}, Landroidx/compose/foundation/text/RegistrationToken;->access$setUnregister$p(Landroidx/compose/foundation/text/RegistrationToken;Ljava/lang/Runnable;)V

    .line 223
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 219
    monitor-exit p0

    .line 224
    move-object p0, v0

    check-cast p0, Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    .line 219
    monitor-exit p0

    throw v0

    .line 227
    :cond_1
    iput-boolean v2, p0, Landroidx/compose/foundation/text/RegistrationToken;->disposed:Z

    .line 228
    iget-object v0, p0, Landroidx/compose/foundation/text/RegistrationToken;->unregister:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 229
    :cond_2
    iput-object v1, p0, Landroidx/compose/foundation/text/RegistrationToken;->unregister:Ljava/lang/Runnable;

    return-void
.end method

.method public final register(Landroidx/compose/foundation/text/PasswordVisibilitySetting;Lkotlin/jvm/functions/Function0;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/PasswordVisibilitySetting;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 188
    iget-object v0, p0, Landroidx/compose/foundation/text/RegistrationToken;->executor:Ljava/util/concurrent/Executor;

    if-eqz v0, :cond_2

    .line 243
    :try_start_0
    new-instance v1, Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;

    invoke-direct {v1, p1, p2, p0}, Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;-><init>(Landroidx/compose/foundation/text/PasswordVisibilitySetting;Lkotlin/jvm/functions/Function0;Landroidx/compose/foundation/text/RegistrationToken;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 190
    :catch_0
    invoke-interface {p1, p2}, Landroidx/compose/foundation/text/PasswordVisibilitySetting;->registerObserver(Lkotlin/jvm/functions/Function0;)Ljava/lang/Runnable;

    move-result-object p1

    .line 196
    monitor-enter p0

    .line 197
    :try_start_1
    invoke-static {p0}, Landroidx/compose/foundation/text/RegistrationToken;->access$getDisposed$p(Landroidx/compose/foundation/text/RegistrationToken;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    .line 200
    :cond_0
    invoke-static {p0, p1}, Landroidx/compose/foundation/text/RegistrationToken;->access$setUnregister$p(Landroidx/compose/foundation/text/RegistrationToken;Ljava/lang/Runnable;)V

    const/4 p2, 0x0

    .line 202
    :goto_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 196
    monitor-exit p0

    if-eqz p2, :cond_1

    .line 204
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    :goto_1
    return-void

    :catchall_0
    move-exception p1

    .line 196
    monitor-exit p0

    throw p1

    .line 208
    :cond_2
    invoke-interface {p1, p2}, Landroidx/compose/foundation/text/PasswordVisibilitySetting;->registerObserver(Lkotlin/jvm/functions/Function0;)Ljava/lang/Runnable;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/foundation/text/RegistrationToken;->unregister:Ljava/lang/Runnable;

    return-void
.end method
