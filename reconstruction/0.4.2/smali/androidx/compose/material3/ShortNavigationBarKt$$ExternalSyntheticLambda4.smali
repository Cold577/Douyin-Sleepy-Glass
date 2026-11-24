.class public final synthetic Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/Modifier;

.field public final synthetic f$1:J

.field public final synthetic f$2:J

.field public final synthetic f$3:Landroidx/compose/foundation/layout/WindowInsets;

.field public final synthetic f$4:I

.field public final synthetic f$5:F

.field public final synthetic f$6:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$7:I

.field public final synthetic f$8:I


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;IFLkotlin/jvm/functions/Function2;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$0:Landroidx/compose/ui/Modifier;

    iput-wide p2, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$1:J

    iput-wide p4, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$2:J

    iput-object p6, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$3:Landroidx/compose/foundation/layout/WindowInsets;

    iput p7, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$4:I

    iput p8, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$5:F

    iput-object p9, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$6:Lkotlin/jvm/functions/Function2;

    iput p10, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$7:I

    iput p11, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$8:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$0:Landroidx/compose/ui/Modifier;

    iget-wide v1, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$1:J

    iget-wide v3, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$2:J

    iget-object v5, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$3:Landroidx/compose/foundation/layout/WindowInsets;

    iget v6, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$4:I

    iget v7, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$5:F

    iget-object v8, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$6:Lkotlin/jvm/functions/Function2;

    iget v9, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$7:I

    iget v10, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;->f$8:I

    move-object v11, p1

    check-cast v11, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-static/range {v0 .. v12}, Landroidx/compose/material3/ShortNavigationBarKt;->ShortNavigationBarImpl_aKuEkFw$lambda$1(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;IFLkotlin/jvm/functions/Function2;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
