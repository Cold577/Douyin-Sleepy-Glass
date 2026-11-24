.class public final synthetic Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/material3/TimePickerShapes;

.field public final synthetic f$1:F

.field public final synthetic f$2:Landroidx/compose/material3/TimePickerState;

.field public final synthetic f$3:Landroidx/compose/material3/TimePickerColors;

.field public final synthetic f$4:Lkotlin/jvm/functions/Function0;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/material3/TimePickerShapes;FLandroidx/compose/material3/TimePickerState;Landroidx/compose/material3/TimePickerColors;Lkotlin/jvm/functions/Function0;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;->f$0:Landroidx/compose/material3/TimePickerShapes;

    iput p2, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;->f$1:F

    iput-object p3, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;->f$2:Landroidx/compose/material3/TimePickerState;

    iput-object p4, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;->f$3:Landroidx/compose/material3/TimePickerColors;

    iput-object p5, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;->f$4:Lkotlin/jvm/functions/Function0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;->f$0:Landroidx/compose/material3/TimePickerShapes;

    iget v1, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;->f$1:F

    iget-object v2, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;->f$2:Landroidx/compose/material3/TimePickerState;

    iget-object v3, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;->f$3:Landroidx/compose/material3/TimePickerColors;

    iget-object v4, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda8;->f$4:Lkotlin/jvm/functions/Function0;

    move-object v5, p1

    check-cast v5, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Landroidx/compose/material3/TimePickerKt;->ClockDisplayNumbers$lambda$1(Landroidx/compose/material3/TimePickerShapes;FLandroidx/compose/material3/TimePickerState;Landroidx/compose/material3/TimePickerColors;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
