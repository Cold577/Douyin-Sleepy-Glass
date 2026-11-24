.class public final synthetic Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:Landroidx/compose/foundation/layout/PaddingValues;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$3:F

.field public final synthetic f$4:F

.field public final synthetic f$5:Lkotlin/jvm/functions/Function3;


# direct methods
.method public synthetic constructor <init>(FLandroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;FFLkotlin/jvm/functions/Function3;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$0:F

    iput-object p2, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$1:Landroidx/compose/foundation/layout/PaddingValues;

    iput-object p3, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$2:Lkotlin/jvm/functions/Function2;

    iput p4, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$3:F

    iput p5, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$4:F

    iput-object p6, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$5:Lkotlin/jvm/functions/Function3;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 0
    iget v0, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$0:F

    iget-object v1, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$1:Landroidx/compose/foundation/layout/PaddingValues;

    iget-object v2, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$2:Lkotlin/jvm/functions/Function2;

    iget v3, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$3:F

    iget v4, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$4:F

    iget-object v5, p0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;->f$5:Lkotlin/jvm/functions/Function3;

    move-object v6, p1

    check-cast v6, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static/range {v0 .. v7}, Landroidx/compose/material3/ToggleButtonKt;->$r8$lambda$5YTveFE9yOv1NJTyjw5JXOq-Gug(FLandroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;FFLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
