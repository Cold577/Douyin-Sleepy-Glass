.class public final synthetic Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda49;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Landroidx/compose/material3/AnalogTimePickerState;

.field public final synthetic f$2:Landroidx/compose/ui/input/InputModeManager;


# direct methods
.method public synthetic constructor <init>(ZLandroidx/compose/material3/AnalogTimePickerState;Landroidx/compose/ui/input/InputModeManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda49;->f$0:Z

    iput-object p2, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda49;->f$1:Landroidx/compose/material3/AnalogTimePickerState;

    iput-object p3, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda49;->f$2:Landroidx/compose/ui/input/InputModeManager;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-boolean v0, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda49;->f$0:Z

    iget-object v1, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda49;->f$1:Landroidx/compose/material3/AnalogTimePickerState;

    iget-object p0, p0, Landroidx/compose/material3/TimePickerKt$$ExternalSyntheticLambda49;->f$2:Landroidx/compose/ui/input/InputModeManager;

    check-cast p1, Landroidx/compose/ui/focus/FocusProperties;

    invoke-static {v0, v1, p0, p1}, Landroidx/compose/material3/TimePickerKt;->$r8$lambda$xi54dhSb2H-q5dbn8l2Mb5pK3jQ(ZLandroidx/compose/material3/AnalogTimePickerState;Landroidx/compose/ui/input/InputModeManager;Landroidx/compose/ui/focus/FocusProperties;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
