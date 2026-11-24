.class public final synthetic Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;

.field public final synthetic f$1:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;

.field public final synthetic f$2:Landroidx/compose/ui/unit/Density;

.field public final synthetic f$3:Landroidx/compose/ui/layout/LayoutCoordinates;

.field public final synthetic f$4:Landroidx/compose/ui/graphics/layer/GraphicsLayer;


# direct methods
.method public synthetic constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;->f$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;

    iput-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;

    iput-object p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/ui/unit/Density;

    iput-object p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/ui/layout/LayoutCoordinates;

    iput-object p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;->f$4:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;->f$0:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;

    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/ui/unit/Density;

    iget-object v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/ui/layout/LayoutCoordinates;

    iget-object v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode$$ExternalSyntheticLambda0;->f$4:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    move-object v5, p1

    check-cast v5, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->$r8$lambda$wXBXHQGAk9FeFDscOR25UQHoiBk(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/layer/GraphicsLayer;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
