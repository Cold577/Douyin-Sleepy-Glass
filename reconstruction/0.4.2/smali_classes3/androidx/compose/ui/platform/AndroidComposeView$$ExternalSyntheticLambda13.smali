.class public final synthetic Landroidx/compose/ui/platform/AndroidComposeView$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/platform/AndroidComposeView;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/platform/AndroidComposeView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/platform/AndroidComposeView$$ExternalSyntheticLambda13;->f$0:Landroidx/compose/ui/platform/AndroidComposeView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Landroidx/compose/ui/platform/AndroidComposeView$$ExternalSyntheticLambda13;->f$0:Landroidx/compose/ui/platform/AndroidComposeView;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, p1}, Landroidx/compose/ui/platform/AndroidComposeView;->textInputSession$lambda$0(Landroidx/compose/ui/platform/AndroidComposeView;Lkotlinx/coroutines/CoroutineScope;)Landroidx/compose/ui/platform/AndroidPlatformTextInputSession;

    move-result-object p0

    return-object p0
.end method
