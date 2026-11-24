.class public final synthetic Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

.field public final synthetic f$2:Lcom/kyant/backdrop/Backdrop;

.field public final synthetic f$3:Landroidx/compose/ui/unit/Density;

.field public final synthetic f$4:Landroidx/compose/ui/layout/LayoutCoordinates;


# direct methods
.method public synthetic constructor <init>(JLcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;->f$0:J

    iput-object p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    iput-object p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;->f$2:Lcom/kyant/backdrop/Backdrop;

    iput-object p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;->f$3:Landroidx/compose/ui/unit/Density;

    iput-object p6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;->f$4:Landroidx/compose/ui/layout/LayoutCoordinates;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;->f$0:J

    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;

    iget-object v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;->f$2:Lcom/kyant/backdrop/Backdrop;

    iget-object v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;->f$3:Landroidx/compose/ui/unit/Density;

    iget-object v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode$$ExternalSyntheticLambda1;->f$4:Landroidx/compose/ui/layout/LayoutCoordinates;

    move-object v6, p1

    check-cast v6, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropLumaSamplerNode;->$r8$lambda$v1_-nIwWOId-OExJTtldsXBbn7s(JLcom/lingion/sleepy/ui/component/liquidglass/LumaGeometry;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
