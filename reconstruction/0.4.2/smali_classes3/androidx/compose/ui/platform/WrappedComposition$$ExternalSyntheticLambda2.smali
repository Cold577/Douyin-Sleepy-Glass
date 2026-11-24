.class public final synthetic Landroidx/compose/ui/platform/WrappedComposition$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/platform/WrappedComposition;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function2;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/platform/WrappedComposition;Lkotlin/jvm/functions/Function2;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/platform/WrappedComposition$$ExternalSyntheticLambda2;->f$0:Landroidx/compose/ui/platform/WrappedComposition;

    iput-object p2, p0, Landroidx/compose/ui/platform/WrappedComposition$$ExternalSyntheticLambda2;->f$1:Lkotlin/jvm/functions/Function2;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/compose/ui/platform/WrappedComposition$$ExternalSyntheticLambda2;->f$0:Landroidx/compose/ui/platform/WrappedComposition;

    iget-object p0, p0, Landroidx/compose/ui/platform/WrappedComposition$$ExternalSyntheticLambda2;->f$1:Lkotlin/jvm/functions/Function2;

    check-cast p1, Landroidx/compose/ui/platform/ComposeViewContext;

    invoke-static {v0, p0, p1}, Landroidx/compose/ui/platform/WrappedComposition;->setContent$lambda$0(Landroidx/compose/ui/platform/WrappedComposition;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/platform/ComposeViewContext;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
