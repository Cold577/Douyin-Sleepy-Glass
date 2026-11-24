.class public final synthetic Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:J

.field public final synthetic f$2:I

.field public final synthetic f$3:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(FJILkotlin/jvm/functions/Function2;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;->f$0:F

    iput-wide p2, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;->f$1:J

    iput p4, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;->f$2:I

    iput-object p5, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;->f$3:Lkotlin/jvm/functions/Function2;

    iput p6, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;->f$4:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 0
    iget v0, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;->f$0:F

    iget-wide v1, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;->f$1:J

    iget v3, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;->f$2:I

    iget-object v4, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;->f$3:Lkotlin/jvm/functions/Function2;

    iget v5, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda37;->f$4:I

    move-object v6, p1

    check-cast v6, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static/range {v0 .. v7}, Landroidx/compose/material3/ListItemKt;->TrailingDecorator_Yv3_QuU$lambda$1(FJILkotlin/jvm/functions/Function2;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
