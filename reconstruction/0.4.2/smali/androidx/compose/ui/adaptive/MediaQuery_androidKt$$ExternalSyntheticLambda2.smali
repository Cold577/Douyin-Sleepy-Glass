.class public final synthetic Landroidx/compose/ui/adaptive/MediaQuery_androidKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroidx/compose/ui/adaptive/UiMediaScopeImpl;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroidx/compose/ui/adaptive/UiMediaScopeImpl;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/adaptive/MediaQuery_androidKt$$ExternalSyntheticLambda2;->f$0:Landroid/content/Context;

    iput-object p2, p0, Landroidx/compose/ui/adaptive/MediaQuery_androidKt$$ExternalSyntheticLambda2;->f$1:Landroidx/compose/ui/adaptive/UiMediaScopeImpl;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/compose/ui/adaptive/MediaQuery_androidKt$$ExternalSyntheticLambda2;->f$0:Landroid/content/Context;

    iget-object p0, p0, Landroidx/compose/ui/adaptive/MediaQuery_androidKt$$ExternalSyntheticLambda2;->f$1:Landroidx/compose/ui/adaptive/UiMediaScopeImpl;

    check-cast p1, Landroidx/compose/runtime/DisposableEffectScope;

    invoke-static {v0, p0, p1}, Landroidx/compose/ui/adaptive/MediaQuery_androidKt;->$r8$lambda$kqB1_BRyZDhPhIpmsC0yj9rmGxU(Landroid/content/Context;Landroidx/compose/ui/adaptive/UiMediaScopeImpl;Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;

    move-result-object p0

    return-object p0
.end method
