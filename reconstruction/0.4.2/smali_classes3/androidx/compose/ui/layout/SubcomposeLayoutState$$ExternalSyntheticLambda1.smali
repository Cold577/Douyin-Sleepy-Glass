.class public final synthetic Landroidx/compose/ui/layout/SubcomposeLayoutState$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/layout/SubcomposeLayoutState;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/layout/SubcomposeLayoutState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/layout/SubcomposeLayoutState$$ExternalSyntheticLambda1;->f$0:Landroidx/compose/ui/layout/SubcomposeLayoutState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Landroidx/compose/ui/layout/SubcomposeLayoutState$$ExternalSyntheticLambda1;->f$0:Landroidx/compose/ui/layout/SubcomposeLayoutState;

    check-cast p1, Landroidx/compose/ui/node/LayoutNode;

    check-cast p2, Landroidx/compose/runtime/CompositionContext;

    invoke-static {p0, p1, p2}, Landroidx/compose/ui/layout/SubcomposeLayoutState;->setCompositionContext$lambda$0(Landroidx/compose/ui/layout/SubcomposeLayoutState;Landroidx/compose/ui/node/LayoutNode;Landroidx/compose/runtime/CompositionContext;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
