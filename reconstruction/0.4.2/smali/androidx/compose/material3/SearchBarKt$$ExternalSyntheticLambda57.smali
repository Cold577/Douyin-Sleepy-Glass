.class public final synthetic Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/foundation/layout/PaddingValues;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$10:F

.field public final synthetic f$11:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$12:J

.field public final synthetic f$2:Landroidx/compose/material3/SearchBarState;

.field public final synthetic f$3:Lkotlin/jvm/functions/Function3;

.field public final synthetic f$4:J

.field public final synthetic f$5:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$6:Landroidx/compose/ui/graphics/Shape;

.field public final synthetic f$7:J

.field public final synthetic f$8:Z

.field public final synthetic f$9:F


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;Landroidx/compose/material3/SearchBarState;Lkotlin/jvm/functions/Function3;JLkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JZFFLandroidx/compose/runtime/MutableState;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$0:Landroidx/compose/foundation/layout/PaddingValues;

    iput-object p2, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$1:Lkotlin/jvm/functions/Function2;

    iput-object p3, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$2:Landroidx/compose/material3/SearchBarState;

    iput-object p4, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$3:Lkotlin/jvm/functions/Function3;

    iput-wide p5, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$4:J

    iput-object p7, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$5:Lkotlin/jvm/functions/Function2;

    iput-object p8, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$6:Landroidx/compose/ui/graphics/Shape;

    iput-wide p9, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$7:J

    iput-boolean p11, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$8:Z

    iput p12, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$9:F

    iput p13, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$10:F

    iput-object p14, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$11:Landroidx/compose/runtime/MutableState;

    move-wide p1, p15

    iput-wide p1, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$12:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    .line 0
    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$0:Landroidx/compose/foundation/layout/PaddingValues;

    iget-object v2, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$1:Lkotlin/jvm/functions/Function2;

    iget-object v3, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$2:Landroidx/compose/material3/SearchBarState;

    iget-object v4, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$3:Lkotlin/jvm/functions/Function3;

    iget-wide v5, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$4:J

    iget-object v7, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$5:Lkotlin/jvm/functions/Function2;

    iget-object v8, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$6:Landroidx/compose/ui/graphics/Shape;

    iget-wide v9, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$7:J

    iget-boolean v11, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$8:Z

    iget v12, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$9:F

    iget v13, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$10:F

    iget-object v14, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$11:Landroidx/compose/runtime/MutableState;

    move-object v15, v1

    iget-wide v0, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda57;->f$12:J

    move-object/from16 v17, p1

    check-cast v17, Landroidx/compose/runtime/Composer;

    move-object/from16 v16, p2

    check-cast v16, Ljava/lang/Integer;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v18

    move-wide/from16 v19, v0

    move-object v1, v15

    move-wide/from16 v15, v19

    invoke-static/range {v1 .. v18}, Landroidx/compose/material3/SearchBarKt;->AppBarWithSearchImpl_n_KVOzs$lambda$7(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;Landroidx/compose/material3/SearchBarState;Lkotlin/jvm/functions/Function3;JLkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JZFFLandroidx/compose/runtime/MutableState;JLandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
