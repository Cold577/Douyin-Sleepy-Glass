.class public final synthetic Landroidx/compose/material3/RangeSliderState$Companion$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Lkotlin/ranges/ClosedFloatingPointRange;


# direct methods
.method public synthetic constructor <init>(ILkotlin/ranges/ClosedFloatingPointRange;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/material3/RangeSliderState$Companion$$ExternalSyntheticLambda1;->f$0:I

    iput-object p2, p0, Landroidx/compose/material3/RangeSliderState$Companion$$ExternalSyntheticLambda1;->f$1:Lkotlin/ranges/ClosedFloatingPointRange;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget v0, p0, Landroidx/compose/material3/RangeSliderState$Companion$$ExternalSyntheticLambda1;->f$0:I

    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState$Companion$$ExternalSyntheticLambda1;->f$1:Lkotlin/ranges/ClosedFloatingPointRange;

    check-cast p1, Ljava/util/List;

    invoke-static {v0, p0, p1}, Landroidx/compose/material3/RangeSliderState$Companion;->Saver$lambda$1(ILkotlin/ranges/ClosedFloatingPointRange;Ljava/util/List;)Landroidx/compose/material3/RangeSliderState;

    move-result-object p0

    return-object p0
.end method
