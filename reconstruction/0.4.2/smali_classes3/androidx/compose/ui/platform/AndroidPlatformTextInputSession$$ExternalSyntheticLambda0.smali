.class public final synthetic Landroidx/compose/ui/platform/AndroidPlatformTextInputSession$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/platform/PlatformTextInputMethodRequest;

.field public final synthetic f$1:Landroidx/compose/ui/platform/AndroidPlatformTextInputSession;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/platform/PlatformTextInputMethodRequest;Landroidx/compose/ui/platform/AndroidPlatformTextInputSession;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/platform/AndroidPlatformTextInputSession$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/ui/platform/PlatformTextInputMethodRequest;

    iput-object p2, p0, Landroidx/compose/ui/platform/AndroidPlatformTextInputSession$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/ui/platform/AndroidPlatformTextInputSession;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/compose/ui/platform/AndroidPlatformTextInputSession$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/ui/platform/PlatformTextInputMethodRequest;

    iget-object p0, p0, Landroidx/compose/ui/platform/AndroidPlatformTextInputSession$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/ui/platform/AndroidPlatformTextInputSession;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0, p0, p1}, Landroidx/compose/ui/platform/AndroidPlatformTextInputSession;->startInputMethod$lambda$0(Landroidx/compose/ui/platform/PlatformTextInputMethodRequest;Landroidx/compose/ui/platform/AndroidPlatformTextInputSession;Lkotlinx/coroutines/CoroutineScope;)Landroidx/compose/ui/platform/InputMethodSession;

    move-result-object p0

    return-object p0
.end method
