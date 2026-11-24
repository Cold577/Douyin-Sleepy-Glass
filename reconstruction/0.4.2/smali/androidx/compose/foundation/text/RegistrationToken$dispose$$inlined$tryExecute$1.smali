.class public final Landroidx/compose/foundation/text/RegistrationToken$dispose$$inlined$tryExecute$1;
.super Ljava/lang/Object;
.source "BasicSecureTextField.android.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/foundation/text/RegistrationToken;->dispose()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBasicSecureTextField.android.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BasicSecureTextField.android.kt\nandroidx/compose/foundation/text/BasicSecureTextField_androidKt$tryExecute$1\n+ 2 BasicSecureTextField.android.kt\nandroidx/compose/foundation/text/RegistrationToken\n*L\n1#1,241:1\n215#2,11:242\n*E\n"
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
.field final synthetic this$0:Landroidx/compose/foundation/text/RegistrationToken;


# direct methods
.method public constructor <init>(Landroidx/compose/foundation/text/RegistrationToken;)V
    .locals 0

    iput-object p1, p0, Landroidx/compose/foundation/text/RegistrationToken$dispose$$inlined$tryExecute$1;->this$0:Landroidx/compose/foundation/text/RegistrationToken;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 246
    iget-object v0, p0, Landroidx/compose/foundation/text/RegistrationToken$dispose$$inlined$tryExecute$1;->this$0:Landroidx/compose/foundation/text/RegistrationToken;

    monitor-enter v0

    .line 247
    :try_start_0
    iget-object v1, p0, Landroidx/compose/foundation/text/RegistrationToken$dispose$$inlined$tryExecute$1;->this$0:Landroidx/compose/foundation/text/RegistrationToken;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/compose/foundation/text/RegistrationToken;->access$setDisposed$p(Landroidx/compose/foundation/text/RegistrationToken;Z)V

    .line 248
    iget-object v1, p0, Landroidx/compose/foundation/text/RegistrationToken$dispose$$inlined$tryExecute$1;->this$0:Landroidx/compose/foundation/text/RegistrationToken;

    invoke-static {v1}, Landroidx/compose/foundation/text/RegistrationToken;->access$getUnregister$p(Landroidx/compose/foundation/text/RegistrationToken;)Ljava/lang/Runnable;

    move-result-object v1

    .line 249
    iget-object p0, p0, Landroidx/compose/foundation/text/RegistrationToken$dispose$$inlined$tryExecute$1;->this$0:Landroidx/compose/foundation/text/RegistrationToken;

    const/4 v2, 0x0

    invoke-static {p0, v2}, Landroidx/compose/foundation/text/RegistrationToken;->access$setUnregister$p(Landroidx/compose/foundation/text/RegistrationToken;Ljava/lang/Runnable;)V

    .line 250
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 246
    monitor-exit v0

    if-eqz v1, :cond_0

    .line 251
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void

    :catchall_0
    move-exception p0

    .line 246
    monitor-exit v0

    throw p0
.end method
