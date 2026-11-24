.class public final synthetic Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/animation/core/Animatable;

.field public final synthetic f$1:Landroidx/compose/material3/RailPredictiveBackState;

.field public final synthetic f$10:Landroidx/compose/foundation/layout/PaddingValues;

.field public final synthetic f$11:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:J

.field public final synthetic f$5:J

.field public final synthetic f$6:Landroidx/compose/ui/graphics/Shape;

.field public final synthetic f$7:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$8:Landroidx/compose/foundation/layout/WindowInsets;

.field public final synthetic f$9:Landroidx/compose/foundation/layout/Arrangement$Vertical;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/animation/core/Animatable;Landroidx/compose/material3/RailPredictiveBackState;ZZJJLandroidx/compose/ui/graphics/Shape;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$0:Landroidx/compose/animation/core/Animatable;

    iput-object p2, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$1:Landroidx/compose/material3/RailPredictiveBackState;

    iput-boolean p3, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$2:Z

    iput-boolean p4, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$3:Z

    iput-wide p5, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$4:J

    iput-wide p7, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$5:J

    iput-object p9, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$6:Landroidx/compose/ui/graphics/Shape;

    iput-object p10, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$7:Lkotlin/jvm/functions/Function2;

    iput-object p11, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$8:Landroidx/compose/foundation/layout/WindowInsets;

    iput-object p12, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$9:Landroidx/compose/foundation/layout/Arrangement$Vertical;

    iput-object p13, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$10:Landroidx/compose/foundation/layout/PaddingValues;

    iput-object p14, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$11:Lkotlin/jvm/functions/Function2;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    .line 0
    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$0:Landroidx/compose/animation/core/Animatable;

    iget-object v2, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$1:Landroidx/compose/material3/RailPredictiveBackState;

    iget-boolean v3, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$2:Z

    iget-boolean v4, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$3:Z

    iget-wide v5, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$4:J

    iget-wide v7, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$5:J

    iget-object v9, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$6:Landroidx/compose/ui/graphics/Shape;

    iget-object v10, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$7:Lkotlin/jvm/functions/Function2;

    iget-object v11, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$8:Landroidx/compose/foundation/layout/WindowInsets;

    iget-object v12, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$9:Landroidx/compose/foundation/layout/Arrangement$Vertical;

    iget-object v13, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$10:Landroidx/compose/foundation/layout/PaddingValues;

    iget-object v14, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda24;->f$11:Lkotlin/jvm/functions/Function2;

    move-object/from16 v15, p1

    check-cast v15, Landroidx/compose/runtime/Composer;

    move-object/from16 v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v16

    invoke-static/range {v1 .. v16}, Landroidx/compose/material3/WideNavigationRailKt;->ModalWideNavigationRailContent_8UuHu_0$lambda$5(Landroidx/compose/animation/core/Animatable;Landroidx/compose/material3/RailPredictiveBackState;ZZJJLandroidx/compose/ui/graphics/Shape;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
