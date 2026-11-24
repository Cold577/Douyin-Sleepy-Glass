.class public final synthetic Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/foundation/layout/WindowInsets;

.field public final synthetic f$1:F

.field public final synthetic f$2:I

.field public final synthetic f$3:Lkotlin/jvm/functions/Function2;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/foundation/layout/WindowInsets;FILkotlin/jvm/functions/Function2;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;->f$0:Landroidx/compose/foundation/layout/WindowInsets;

    iput p2, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;->f$1:F

    iput p3, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;->f$2:I

    iput-object p4, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;->f$3:Lkotlin/jvm/functions/Function2;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;->f$0:Landroidx/compose/foundation/layout/WindowInsets;

    iget v1, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;->f$1:F

    iget v2, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;->f$2:I

    iget-object v3, p0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;->f$3:Lkotlin/jvm/functions/Function2;

    move-object v4, p1

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Landroidx/compose/material3/ShortNavigationBarKt;->ShortNavigationBarImpl_aKuEkFw$lambda$0(Landroidx/compose/foundation/layout/WindowInsets;FILkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
