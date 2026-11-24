.class public final synthetic Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/graphics/Shape;

.field public final synthetic f$1:Landroidx/compose/material3/SearchBarState;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$3:Landroidx/compose/ui/Modifier;

.field public final synthetic f$4:J

.field public final synthetic f$5:F

.field public final synthetic f$6:F

.field public final synthetic f$7:Z

.field public final synthetic f$8:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$9:I


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/SearchBarState;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;JFFZLkotlin/jvm/functions/Function2;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$0:Landroidx/compose/ui/graphics/Shape;

    iput-object p2, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$1:Landroidx/compose/material3/SearchBarState;

    iput-object p3, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$2:Lkotlin/jvm/functions/Function2;

    iput-object p4, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$3:Landroidx/compose/ui/Modifier;

    iput-wide p5, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$4:J

    iput p7, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$5:F

    iput p8, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$6:F

    iput-boolean p9, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$7:Z

    iput-object p10, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$8:Lkotlin/jvm/functions/Function2;

    iput p11, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$9:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$0:Landroidx/compose/ui/graphics/Shape;

    iget-object v1, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$1:Landroidx/compose/material3/SearchBarState;

    iget-object v2, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$2:Lkotlin/jvm/functions/Function2;

    iget-object v3, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$3:Landroidx/compose/ui/Modifier;

    iget-wide v4, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$4:J

    iget v6, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$5:F

    iget v7, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$6:F

    iget-boolean v8, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$7:Z

    iget-object v9, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$8:Lkotlin/jvm/functions/Function2;

    iget v10, p0, Landroidx/compose/material3/SearchBarKt$$ExternalSyntheticLambda35;->f$9:I

    move-object v11, p1

    check-cast v11, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-static/range {v0 .. v12}, Landroidx/compose/material3/SearchBarKt;->DockedSearchBarLayoutImpl_lTlbC8c$lambda$2(Landroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/SearchBarState;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;JFFZLkotlin/jvm/functions/Function2;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
