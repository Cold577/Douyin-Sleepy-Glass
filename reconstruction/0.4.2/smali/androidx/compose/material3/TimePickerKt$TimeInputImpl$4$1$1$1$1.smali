.class final Landroidx/compose/material3/TimePickerKt$TimeInputImpl$4$1$1$1$1;
.super Ljava/lang/Object;
.source "TimePicker.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/material3/TimePickerKt;->TimeInputImpl(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/TimeInputColors;Landroidx/compose/material3/TimePickerState;Landroidx/compose/material3/TimePickerShapes;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/input/key/KeyEvent;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x530
.end annotation


# instance fields
.field final synthetic $hourState:Landroidx/compose/foundation/text/input/TextFieldState;

.field final synthetic $timePickerState:Landroidx/compose/material3/TimePickerState;


# direct methods
.method constructor <init>(Landroidx/compose/foundation/text/input/TextFieldState;Landroidx/compose/material3/TimePickerState;)V
    .locals 0

    iput-object p1, p0, Landroidx/compose/material3/TimePickerKt$TimeInputImpl$4$1$1$1$1;->$hourState:Landroidx/compose/foundation/text/input/TextFieldState;

    iput-object p2, p0, Landroidx/compose/material3/TimePickerKt$TimeInputImpl$4$1$1$1$1;->$timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2136
    check-cast p1, Landroidx/compose/ui/input/key/KeyEvent;

    invoke-virtual {p1}, Landroidx/compose/ui/input/key/KeyEvent;->unbox-impl()Landroid/view/KeyEvent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/compose/material3/TimePickerKt$TimeInputImpl$4$1$1$1$1;->invoke-ZmokQxo(Landroid/view/KeyEvent;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public final invoke-ZmokQxo(Landroid/view/KeyEvent;)Ljava/lang/Boolean;
    .locals 2

    .line 2138
    iget-object v0, p0, Landroidx/compose/material3/TimePickerKt$TimeInputImpl$4$1$1$1$1;->$hourState:Landroidx/compose/foundation/text/input/TextFieldState;

    iget-object v1, p0, Landroidx/compose/material3/TimePickerKt$TimeInputImpl$4$1$1$1$1;->$timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-static {p1, v0, v1}, Landroidx/compose/material3/TimePickerKt;->access$shouldSwitchFocusToMinute-mqHlkV4(Landroid/view/KeyEvent;Landroidx/compose/foundation/text/input/TextFieldState;Landroidx/compose/material3/TimePickerState;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2140
    iget-object p1, p0, Landroidx/compose/material3/TimePickerKt$TimeInputImpl$4$1$1$1$1;->$timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-static {p1}, Landroidx/compose/material3/TimePickerKt;->isHourInputValid(Landroidx/compose/material3/TimePickerState;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2141
    iget-object p0, p0, Landroidx/compose/material3/TimePickerKt$TimeInputImpl$4$1$1$1$1;->$timePickerState:Landroidx/compose/material3/TimePickerState;

    sget-object p1, Landroidx/compose/material3/TimePickerSelectionMode;->Companion:Landroidx/compose/material3/TimePickerSelectionMode$Companion;

    invoke-virtual {p1}, Landroidx/compose/material3/TimePickerSelectionMode$Companion;->getMinute-yecRtBI()I

    move-result p1

    invoke-interface {p0, p1}, Landroidx/compose/material3/TimePickerState;->setSelection-6_8s6DQ(I)V

    :cond_0
    const/4 p0, 0x0

    .line 2144
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
