.class public final synthetic Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/collection/IntList;

.field public final synthetic f$1:Z

.field public final synthetic f$10:Landroidx/compose/ui/focus/FocusRequester;

.field public final synthetic f$2:Landroidx/compose/material3/AnalogTimePickerState;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Landroidx/compose/ui/focus/FocusRequester;

.field public final synthetic f$5:Landroidx/compose/ui/focus/FocusRequester;

.field public final synthetic f$6:Z

.field public final synthetic f$7:Landroidx/compose/ui/focus/FocusManager;

.field public final synthetic f$8:Z

.field public final synthetic f$9:Landroidx/compose/ui/focus/FocusRequester;


# direct methods
.method public synthetic constructor <init>(Landroidx/collection/IntList;ZLandroidx/compose/material3/AnalogTimePickerState;ZLandroidx/compose/ui/focus/FocusRequester;Landroidx/compose/ui/focus/FocusRequester;ZLandroidx/compose/ui/focus/FocusManager;ZLandroidx/compose/ui/focus/FocusRequester;Landroidx/compose/ui/focus/FocusRequester;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$0:Landroidx/collection/IntList;

    iput-boolean p2, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$1:Z

    iput-object p3, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$2:Landroidx/compose/material3/AnalogTimePickerState;

    iput-boolean p4, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$3:Z

    iput-object p5, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$4:Landroidx/compose/ui/focus/FocusRequester;

    iput-object p6, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$5:Landroidx/compose/ui/focus/FocusRequester;

    iput-boolean p7, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$6:Z

    iput-object p8, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$7:Landroidx/compose/ui/focus/FocusManager;

    iput-boolean p9, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$8:Z

    iput-object p10, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$9:Landroidx/compose/ui/focus/FocusRequester;

    iput-object p11, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$10:Landroidx/compose/ui/focus/FocusRequester;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$0:Landroidx/collection/IntList;

    iget-boolean v1, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$1:Z

    iget-object v2, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$2:Landroidx/compose/material3/AnalogTimePickerState;

    iget-boolean v3, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$3:Z

    iget-object v4, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$4:Landroidx/compose/ui/focus/FocusRequester;

    iget-object v5, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$5:Landroidx/compose/ui/focus/FocusRequester;

    iget-boolean v6, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$6:Z

    iget-object v7, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$7:Landroidx/compose/ui/focus/FocusManager;

    iget-boolean v8, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$8:Z

    iget-object v9, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$9:Landroidx/compose/ui/focus/FocusRequester;

    iget-object v10, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda10;->f$10:Landroidx/compose/ui/focus/FocusRequester;

    move-object v11, p1

    check-cast v11, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-static/range {v0 .. v12}, Landroidx/compose/material3/TimePickerKt;->$r8$lambda$5Ub39_kbnYKS-CzKylArSUO8_pI(Landroidx/collection/IntList;ZLandroidx/compose/material3/AnalogTimePickerState;ZLandroidx/compose/ui/focus/FocusRequester;Landroidx/compose/ui/focus/FocusRequester;ZLandroidx/compose/ui/focus/FocusManager;ZLandroidx/compose/ui/focus/FocusRequester;Landroidx/compose/ui/focus/FocusRequester;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
