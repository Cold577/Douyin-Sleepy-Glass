.class public final synthetic Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:Landroidx/compose/material3/SheetState;

.field public final synthetic f$2:F


# direct methods
.method public synthetic constructor <init>(FLandroidx/compose/material3/SheetState;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda14;->f$0:F

    iput-object p2, p0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda14;->f$1:Landroidx/compose/material3/SheetState;

    iput p3, p0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda14;->f$2:F

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget v0, p0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda14;->f$0:F

    iget-object v1, p0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda14;->f$1:Landroidx/compose/material3/SheetState;

    iget p0, p0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda14;->f$2:F

    check-cast p1, Landroidx/compose/foundation/gestures/DraggableAnchorsConfig;

    invoke-static {v0, v1, p0, p1}, Landroidx/compose/material3/BottomSheetKt;->$r8$lambda$Qmdoku11okhh_31Dh0qUPAzakTk(FLandroidx/compose/material3/SheetState;FLandroidx/compose/foundation/gestures/DraggableAnchorsConfig;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
