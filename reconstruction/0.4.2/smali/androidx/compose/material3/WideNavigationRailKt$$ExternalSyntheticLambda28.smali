.class public final synthetic Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/Modifier;

.field public final synthetic f$1:Z

.field public final synthetic f$10:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$11:I

.field public final synthetic f$12:I

.field public final synthetic f$2:Z

.field public final synthetic f$3:J

.field public final synthetic f$4:J

.field public final synthetic f$5:Landroidx/compose/ui/graphics/Shape;

.field public final synthetic f$6:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$7:Landroidx/compose/foundation/layout/WindowInsets;

.field public final synthetic f$8:Landroidx/compose/foundation/layout/Arrangement$Vertical;

.field public final synthetic f$9:Landroidx/compose/foundation/layout/PaddingValues;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/Modifier;ZZJJLandroidx/compose/ui/graphics/Shape;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$0:Landroidx/compose/ui/Modifier;

    iput-boolean p2, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$1:Z

    iput-boolean p3, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$2:Z

    iput-wide p4, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$3:J

    iput-wide p6, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$4:J

    iput-object p8, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$5:Landroidx/compose/ui/graphics/Shape;

    iput-object p9, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$6:Lkotlin/jvm/functions/Function2;

    iput-object p10, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$7:Landroidx/compose/foundation/layout/WindowInsets;

    iput-object p11, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$8:Landroidx/compose/foundation/layout/Arrangement$Vertical;

    iput-object p12, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$9:Landroidx/compose/foundation/layout/PaddingValues;

    iput-object p13, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$10:Lkotlin/jvm/functions/Function2;

    iput p14, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$11:I

    iput p15, p0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$12:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    .line 0
    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$0:Landroidx/compose/ui/Modifier;

    iget-boolean v2, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$1:Z

    iget-boolean v3, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$2:Z

    iget-wide v4, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$3:J

    iget-wide v6, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$4:J

    iget-object v8, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$5:Landroidx/compose/ui/graphics/Shape;

    iget-object v9, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$6:Lkotlin/jvm/functions/Function2;

    iget-object v10, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$7:Landroidx/compose/foundation/layout/WindowInsets;

    iget-object v11, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$8:Landroidx/compose/foundation/layout/Arrangement$Vertical;

    iget-object v12, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$9:Landroidx/compose/foundation/layout/PaddingValues;

    iget-object v13, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$10:Lkotlin/jvm/functions/Function2;

    iget v14, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$11:I

    iget v15, v0, Landroidx/compose/material3/WideNavigationRailKt$$ExternalSyntheticLambda28;->f$12:I

    move-object/from16 v16, p1

    check-cast v16, Landroidx/compose/runtime/Composer;

    move-object/from16 v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v17

    invoke-static/range {v1 .. v17}, Landroidx/compose/material3/WideNavigationRailKt;->WideNavigationRailLayout_1g27N7E$lambda$11(Landroidx/compose/ui/Modifier;ZZJJLandroidx/compose/ui/graphics/Shape;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
