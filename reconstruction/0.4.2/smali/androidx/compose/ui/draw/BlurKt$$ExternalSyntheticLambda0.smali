.class public final synthetic Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:F

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroidx/compose/ui/graphics/Shape;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(FFILandroidx/compose/ui/graphics/Shape;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;->f$0:F

    iput p2, p0, Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;->f$1:F

    iput p3, p0, Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/ui/graphics/Shape;

    iput-boolean p5, p0, Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;->f$4:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget v0, p0, Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;->f$0:F

    iget v1, p0, Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;->f$1:F

    iget v2, p0, Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/ui/graphics/Shape;

    iget-boolean v4, p0, Landroidx/compose/ui/draw/BlurKt$$ExternalSyntheticLambda0;->f$4:Z

    move-object v5, p1

    check-cast v5, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/draw/BlurKt;->blur_1fqS_gw$lambda$0(FFILandroidx/compose/ui/graphics/Shape;ZLandroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
