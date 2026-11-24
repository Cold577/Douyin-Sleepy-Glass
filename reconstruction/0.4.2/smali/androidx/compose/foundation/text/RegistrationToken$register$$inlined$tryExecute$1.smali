.class public final Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;
.super Ljava/lang/Object;
.source "BasicSecureTextField.android.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/foundation/text/RegistrationToken;->register(Landroidx/compose/foundation/text/PasswordVisibilitySetting;Lkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBasicSecureTextField.android.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BasicSecureTextField.android.kt\nandroidx/compose/foundation/text/BasicSecureTextField_androidKt$tryExecute$1\n+ 2 BasicSecureTextField.android.kt\nandroidx/compose/foundation/text/RegistrationToken\n*L\n1#1,241:1\n190#2,17:242\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $onChange$inlined:Lkotlin/jvm/functions/Function0;

.field final synthetic $provider$inlined:Landroidx/compose/foundation/text/PasswordVisibilitySetting;

.field final synthetic this$0:Landroidx/compose/foundation/text/RegistrationToken;


# direct methods
.method public constructor <init>(Landroidx/compose/foundation/text/PasswordVisibilitySetting;Lkotlin/jvm/functions/Function0;Landroidx/compose/foundation/text/RegistrationToken;)V
    .locals 0

    iput-object p1, p0, Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;->$provider$inlined:Landroidx/compose/foundation/text/PasswordVisibilitySetting;

    iput-object p2, p0, Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;->$onChange$inlined:Lkotlin/jvm/functions/Function0;

    iput-object p3, p0, Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;->this$0:Landroidx/compose/foundation/text/RegistrationToken;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 242
    iget-object v0, p0, Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;->$provider$inlined:Landroidx/compose/foundation/text/PasswordVisibilitySetting;

    iget-object v1, p0, Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;->$onChange$inlined:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0, v1}, Landroidx/compose/foundation/text/PasswordVisibilitySetting;->registerObserver(Lkotlin/jvm/functions/Function0;)Ljava/lang/Runnable;

    move-result-object v0

    .line 248
    iget-object v1, p0, Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;->this$0:Landroidx/compose/foundation/text/RegistrationToken;

    monitor-enter v1

    .line 249
    :try_start_0
    iget-object v2, p0, Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;->this$0:Landroidx/compose/foundation/text/RegistrationToken;

    invoke-static {v2}, Landroidx/compose/foundation/text/RegistrationToken;->access$getDisposed$p(Landroidx/compose/foundation/text/RegistrationToken;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    .line 252
    :cond_0
    iget-object p0, p0, Landroidx/compose/foundation/text/RegistrationToken$register$$inlined$tryExecute$1;->this$0:Landroidx/compose/foundation/text/RegistrationToken;

    invoke-static {p0, v0}, Landroidx/compose/foundation/text/RegistrationToken;->access$setUnregister$p(Landroidx/compose/foundation/text/RegistrationToken;Ljava/lang/Runnable;)V

    const/4 p0, 0x0

    .line 254
    :goto_0
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 248
    monitor-exit v1

    if-eqz p0, :cond_1

    .line 256
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    .line 248
    monitor-exit v1

    throw p0
.end method
