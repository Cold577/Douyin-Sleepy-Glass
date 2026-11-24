.class public final synthetic Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/material3/SearchBarState;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$10:Lkotlin/jvm/functions/Function3;

.field public final synthetic f$11:I

.field public final synthetic f$12:I

.field public final synthetic f$2:Landroidx/compose/ui/Modifier;

.field public final synthetic f$3:Landroidx/compose/ui/graphics/Shape;

.field public final synthetic f$4:Landroidx/compose/ui/graphics/Shape;

.field public final synthetic f$5:Landroidx/compose/ui/unit/Dp;

.field public final synthetic f$6:J

.field public final synthetic f$7:J

.field public final synthetic f$8:F

.field public final synthetic f$9:F


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/material3/SearchBarState;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/unit/Dp;JJFFLkotlin/jvm/functions/Function3;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$0:Landroidx/compose/material3/SearchBarState;

    iput-object p2, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$1:Lkotlin/jvm/functions/Function2;

    iput-object p3, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$2:Landroidx/compose/ui/Modifier;

    iput-object p4, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$3:Landroidx/compose/ui/graphics/Shape;

    iput-object p5, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$4:Landroidx/compose/ui/graphics/Shape;

    iput-object p6, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$5:Landroidx/compose/ui/unit/Dp;

    iput-wide p7, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$6:J

    iput-wide p9, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$7:J

    iput p11, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$8:F

    iput p12, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$9:F

    iput-object p13, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$10:Lkotlin/jvm/functions/Function3;

    iput p14, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$11:I

    iput p15, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$12:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    .line 0
    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$0:Landroidx/compose/material3/SearchBarState;

    iget-object v2, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$1:Lkotlin/jvm/functions/Function2;

    iget-object v3, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$2:Landroidx/compose/ui/Modifier;

    iget-object v4, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$3:Landroidx/compose/ui/graphics/Shape;

    iget-object v5, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$4:Landroidx/compose/ui/graphics/Shape;

    iget-object v6, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$5:Landroidx/compose/ui/unit/Dp;

    iget-wide v7, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$6:J

    iget-wide v9, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$7:J

    iget v11, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$8:F

    iget v12, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$9:F

    iget-object v13, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$10:Lkotlin/jvm/functions/Function3;

    iget v14, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$11:I

    iget v15, v0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda89;->f$12:I

    move-object/from16 v16, p1

    check-cast v16, Landroidx/compose/runtime/Composer;

    move-object/from16 v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v17

    invoke-static/range {v1 .. v17}, Landroidx/compose/material3/SearchBarKt;->DockedSearchBarLayout_Ocv72GU$lambda$2(Landroidx/compose/material3/SearchBarState;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/unit/Dp;JJFFLkotlin/jvm/functions/Function3;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
