.class public final synthetic Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Landroidx/compose/ui/unit/Density;

.field public final synthetic f$2:Landroidx/compose/material3/RangeSliderState;

.field public final synthetic f$3:Landroidx/compose/runtime/State;


# direct methods
.method public synthetic constructor <init>(ZLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/RangeSliderState;Landroidx/compose/runtime/State;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda12;->f$0:Z

    iput-object p2, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda12;->f$1:Landroidx/compose/ui/unit/Density;

    iput-object p3, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda12;->f$2:Landroidx/compose/material3/RangeSliderState;

    iput-object p4, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda12;->f$3:Landroidx/compose/runtime/State;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-boolean v0, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda12;->f$0:Z

    iget-object v1, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda12;->f$1:Landroidx/compose/ui/unit/Density;

    iget-object v2, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda12;->f$2:Landroidx/compose/material3/RangeSliderState;

    iget-object p0, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda12;->f$3:Landroidx/compose/runtime/State;

    check-cast p1, Landroidx/compose/ui/unit/IntSize;

    invoke-static {v0, v1, v2, p0, p1}, Landroidx/compose/material3/SliderKt;->$r8$lambda$qAwWcTgQ3PCc4qjfARU0YprTbiY(ZLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/RangeSliderState;Landroidx/compose/runtime/State;Landroidx/compose/ui/unit/IntSize;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
