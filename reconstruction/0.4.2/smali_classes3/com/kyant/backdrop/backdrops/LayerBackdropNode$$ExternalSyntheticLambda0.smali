.class public final synthetic Lcom/kyant/backdrop/backdrops/LayerBackdropNode$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/kyant/backdrop/backdrops/LayerBackdropNode;

.field public final synthetic f$1:Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;


# direct methods
.method public synthetic constructor <init>(Lcom/kyant/backdrop/backdrops/LayerBackdropNode;Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropNode$$ExternalSyntheticLambda0;->f$0:Lcom/kyant/backdrop/backdrops/LayerBackdropNode;

    iput-object p2, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropNode$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropNode$$ExternalSyntheticLambda0;->f$0:Lcom/kyant/backdrop/backdrops/LayerBackdropNode;

    iget-object p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropNode$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    check-cast p1, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static {v0, p0, p1}, Lcom/kyant/backdrop/backdrops/LayerBackdropNode;->draw$lambda$0(Lcom/kyant/backdrop/backdrops/LayerBackdropNode;Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
