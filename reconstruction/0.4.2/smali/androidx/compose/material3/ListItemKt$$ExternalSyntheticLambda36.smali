.class public final synthetic Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:I

.field public final synthetic f$2:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(JILkotlin/jvm/functions/Function2;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda36;->f$0:J

    iput p3, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda36;->f$1:I

    iput-object p4, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda36;->f$2:Lkotlin/jvm/functions/Function2;

    iput p5, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda36;->f$3:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-wide v0, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda36;->f$0:J

    iget v2, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda36;->f$1:I

    iget-object v3, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda36;->f$2:Lkotlin/jvm/functions/Function2;

    iget v4, p0, Landroidx/compose/material3/ListItemKt$$ExternalSyntheticLambda36;->f$3:I

    move-object v5, p1

    check-cast v5, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Landroidx/compose/material3/ListItemKt;->OverlineDecorator_rcwGITA$lambda$1(JILkotlin/jvm/functions/Function2;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
