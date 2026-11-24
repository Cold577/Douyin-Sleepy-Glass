.class final Landroidx/compose/material3/TimeInputTransformation;
.super Ljava/lang/Object;
.source "TimePicker.kt"

# interfaces
.implements Landroidx/compose/foundation/text/input/InputTransformation;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTimePicker.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TimePicker.kt\nandroidx/compose/material3/TimeInputTransformation\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,4146:1\n1069#2,2:4147\n*S KotlinDebug\n*F\n+ 1 TimePicker.kt\nandroidx/compose/material3/TimeInputTransformation\n*L\n3680#1:4147,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u0006\u0010\t\u001a\u00020\u0008\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u000c\u0010\u000f\u001a\u00020\u0010*\u00020\u0011H\u0016R\u0010\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000eR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Landroidx/compose/material3/TimeInputTransformation;",
        "Landroidx/compose/foundation/text/input/InputTransformation;",
        "timePickerSelection",
        "Landroidx/compose/material3/TimePickerSelectionMode;",
        "timePickerState",
        "Landroidx/compose/material3/TimePickerState;",
        "userOverride",
        "Landroidx/compose/ui/node/Ref;",
        "",
        "a11yServicesEnabled",
        "errorHandler",
        "Landroidx/compose/material3/TimeInputErrorHandler;",
        "<init>",
        "(ILandroidx/compose/material3/TimePickerState;Landroidx/compose/ui/node/Ref;ZLandroidx/compose/material3/TimeInputErrorHandler;Lkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "I",
        "transformInput",
        "",
        "Landroidx/compose/foundation/text/input/TextFieldBuffer;",
        "androidx.compose.material3:material3"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final a11yServicesEnabled:Z

.field private final errorHandler:Landroidx/compose/material3/TimeInputErrorHandler;

.field private final timePickerSelection:I

.field private final timePickerState:Landroidx/compose/material3/TimePickerState;

.field private final userOverride:Landroidx/compose/ui/node/Ref;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/ui/node/Ref<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(ILandroidx/compose/material3/TimePickerState;Landroidx/compose/ui/node/Ref;ZLandroidx/compose/material3/TimeInputErrorHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/material3/TimePickerState;",
            "Landroidx/compose/ui/node/Ref<",
            "Ljava/lang/Boolean;",
            ">;Z",
            "Landroidx/compose/material3/TimeInputErrorHandler;",
            ")V"
        }
    .end annotation

    .line 3655
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3656
    iput p1, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerSelection:I

    .line 3657
    iput-object p2, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    .line 3658
    iput-object p3, p0, Landroidx/compose/material3/TimeInputTransformation;->userOverride:Landroidx/compose/ui/node/Ref;

    .line 3659
    iput-boolean p4, p0, Landroidx/compose/material3/TimeInputTransformation;->a11yServicesEnabled:Z

    .line 3660
    iput-object p5, p0, Landroidx/compose/material3/TimeInputTransformation;->errorHandler:Landroidx/compose/material3/TimeInputErrorHandler;

    return-void
.end method

.method public synthetic constructor <init>(ILandroidx/compose/material3/TimePickerState;Landroidx/compose/ui/node/Ref;ZLandroidx/compose/material3/TimeInputErrorHandler;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Landroidx/compose/material3/TimeInputTransformation;-><init>(ILandroidx/compose/material3/TimePickerState;Landroidx/compose/ui/node/Ref;ZLandroidx/compose/material3/TimeInputErrorHandler;)V

    return-void
.end method


# virtual methods
.method public transformInput(Landroidx/compose/foundation/text/input/TextFieldBuffer;)V
    .locals 10

    .line 3664
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    const/16 v1, 0xc

    const/4 v2, 0x0

    .line 3673
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    if-nez v0, :cond_5

    .line 3665
    iget p1, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerSelection:I

    sget-object v0, Landroidx/compose/material3/TimePickerSelectionMode;->Companion:Landroidx/compose/material3/TimePickerSelectionMode$Companion;

    invoke-virtual {v0}, Landroidx/compose/material3/TimePickerSelectionMode$Companion;->getHour-yecRtBI()I

    move-result v0

    invoke-static {p1, v0}, Landroidx/compose/material3/TimePickerSelectionMode;->equals-impl0(II)Z

    move-result p1

    .line 3672
    iget-object v0, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    if-eqz p1, :cond_3

    .line 3666
    invoke-static {v0}, Landroidx/compose/material3/TimePickerKt;->isPm(Landroidx/compose/material3/TimePickerState;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-interface {p1}, Landroidx/compose/material3/TimePickerState;->is24hour()Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    move v1, v2

    .line 3667
    :cond_1
    iget-object p1, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-interface {p1}, Landroidx/compose/material3/TimePickerState;->getHour()I

    move-result p1

    if-eq p1, v1, :cond_2

    .line 3668
    iget-object p1, p0, Landroidx/compose/material3/TimeInputTransformation;->userOverride:Landroidx/compose/ui/node/Ref;

    invoke-virtual {p1, v3}, Landroidx/compose/ui/node/Ref;->setValue(Ljava/lang/Object;)V

    .line 3670
    :cond_2
    iget-object p0, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-interface {p0, v1}, Landroidx/compose/material3/TimePickerState;->setHourInput(I)V

    return-void

    .line 3672
    :cond_3
    invoke-interface {v0}, Landroidx/compose/material3/TimePickerState;->getMinute()I

    move-result p1

    if-eqz p1, :cond_4

    .line 3673
    iget-object p1, p0, Landroidx/compose/material3/TimeInputTransformation;->userOverride:Landroidx/compose/ui/node/Ref;

    invoke-virtual {p1, v3}, Landroidx/compose/ui/node/Ref;->setValue(Ljava/lang/Object;)V

    .line 3675
    :cond_4
    iget-object p0, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-interface {p0, v2}, Landroidx/compose/material3/TimePickerState;->setMinuteInput(I)V

    return-void

    .line 3680
    :cond_5
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->asCharSequence()Ljava/lang/CharSequence;

    move-result-object v0

    move v4, v2

    .line 4147
    :goto_0
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ge v4, v5, :cond_7

    invoke-interface {v0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    .line 3680
    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v5

    if-nez v5, :cond_6

    .line 3681
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->revertAllChanges()V

    return-void

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 3685
    :cond_7
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getOriginalText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getOriginalSelection-d9O1mEE()J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/compose/ui/text/TextRange;->getLength-impl(J)I

    move-result v5

    sub-int/2addr v4, v5

    sub-int/2addr v0, v4

    const/4 v4, 0x1

    if-lez v0, :cond_8

    move v0, v4

    goto :goto_1

    :cond_8
    move v0, v2

    .line 3687
    :goto_1
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getOriginalSelection-d9O1mEE()J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/compose/ui/text/TextRange;->getCollapsed-impl(J)Z

    move-result v5

    const/4 v6, 0x2

    if-eqz v5, :cond_b

    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getOriginalText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ne v5, v6, :cond_b

    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v5

    const/4 v7, 0x3

    if-ne v5, v7, :cond_b

    .line 3689
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getSelection-d9O1mEE()J

    move-result-wide v8

    invoke-static {v8, v9}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v5

    if-ne v5, v4, :cond_9

    .line 3690
    invoke-static {p1, v4, v7}, Landroidx/compose/foundation/text/input/TextFieldBufferKt;->delete(Landroidx/compose/foundation/text/input/TextFieldBuffer;II)V

    goto :goto_2

    .line 3691
    :cond_9
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getSelection-d9O1mEE()J

    move-result-wide v8

    invoke-static {v8, v9}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v5

    if-ne v5, v7, :cond_a

    .line 3692
    invoke-static {p1, v2, v6}, Landroidx/compose/foundation/text/input/TextFieldBufferKt;->delete(Landroidx/compose/foundation/text/input/TextFieldBuffer;II)V

    goto :goto_2

    .line 3693
    :cond_a
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getSelection-d9O1mEE()J

    move-result-wide v8

    invoke-static {v8, v9}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v5

    if-ne v5, v6, :cond_b

    .line 3694
    invoke-static {p1, v6, v7}, Landroidx/compose/foundation/text/input/TextFieldBufferKt;->delete(Landroidx/compose/foundation/text/input/TextFieldBuffer;II)V

    .line 3695
    invoke-static {p1, v2, v4}, Landroidx/compose/foundation/text/input/TextFieldBufferKt;->delete(Landroidx/compose/foundation/text/input/TextFieldBuffer;II)V

    .line 3698
    :cond_b
    :goto_2
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v5

    if-le v5, v6, :cond_c

    .line 3699
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->revertAllChanges()V

    .line 3700
    iget-object p0, p0, Landroidx/compose/material3/TimeInputTransformation;->errorHandler:Landroidx/compose/material3/TimeInputErrorHandler;

    invoke-interface {p0}, Landroidx/compose/material3/TimeInputErrorHandler;->onError()V

    return-void

    .line 3704
    :cond_c
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->asCharSequence()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 3705
    invoke-static {v5}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_18

    .line 3706
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/16 v8, 0x63

    if-gt v7, v8, :cond_18

    .line 3712
    iget v7, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerSelection:I

    sget-object v8, Landroidx/compose/material3/TimePickerSelectionMode;->Companion:Landroidx/compose/material3/TimePickerSelectionMode$Companion;

    invoke-virtual {v8}, Landroidx/compose/material3/TimePickerSelectionMode$Companion;->getHour-yecRtBI()I

    move-result v8

    invoke-static {v7, v8}, Landroidx/compose/material3/TimePickerSelectionMode;->equals-impl0(II)Z

    move-result v7

    if-eqz v7, :cond_16

    .line 3715
    iget-object v7, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-interface {v7}, Landroidx/compose/material3/TimePickerState;->is24hour()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_3

    .line 3716
    :cond_d
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 3717
    iget-object v8, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    if-ne v7, v1, :cond_e

    .line 3716
    invoke-static {v8}, Landroidx/compose/material3/TimePickerKt;->isPm(Landroidx/compose/material3/TimePickerState;)Z

    move-result v7

    if-nez v7, :cond_10

    move v1, v2

    goto :goto_3

    .line 3717
    :cond_e
    invoke-static {v8}, Landroidx/compose/material3/TimePickerKt;->isPm(Landroidx/compose/material3/TimePickerState;)Z

    move-result v7

    if-eqz v7, :cond_f

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/2addr v1, v7

    goto :goto_3

    .line 3718
    :cond_f
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 3720
    :cond_10
    :goto_3
    iget-object v7, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-static {v7, v1}, Landroidx/compose/material3/TimePickerKt;->access$isValidHour(Landroidx/compose/material3/TimePickerState;I)Z

    move-result v7

    if-eqz v7, :cond_11

    iget-object v7, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-interface {v7}, Landroidx/compose/material3/TimePickerState;->getHour()I

    move-result v7

    if-eq v7, v1, :cond_11

    .line 3721
    iget-object v7, p0, Landroidx/compose/material3/TimeInputTransformation;->userOverride:Landroidx/compose/ui/node/Ref;

    invoke-virtual {v7, v3}, Landroidx/compose/ui/node/Ref;->setValue(Ljava/lang/Object;)V

    .line 3723
    :cond_11
    iget-object v3, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-interface {v3, v1}, Landroidx/compose/material3/TimePickerState;->setHourInput(I)V

    .line 3724
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result p1

    if-ne p1, v6, :cond_12

    move p1, v4

    goto :goto_4

    :cond_12
    move p1, v2

    .line 3726
    :goto_4
    iget-object v1, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-interface {v1}, Landroidx/compose/material3/TimePickerState;->is24hour()Z

    move-result v1

    if-nez v1, :cond_13

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gt v6, v1, :cond_13

    const/16 v3, 0xa

    if-ge v1, v3, :cond_13

    move v2, v4

    :cond_13
    if-nez p1, :cond_14

    if-eqz v0, :cond_15

    if-eqz v2, :cond_15

    .line 3730
    :cond_14
    iget-boolean p1, p0, Landroidx/compose/material3/TimeInputTransformation;->a11yServicesEnabled:Z

    if-nez p1, :cond_15

    .line 3731
    iget-object p1, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-static {p1}, Landroidx/compose/material3/TimePickerKt;->isHourInputValid(Landroidx/compose/material3/TimePickerState;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 3734
    iget-object p0, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    sget-object p1, Landroidx/compose/material3/TimePickerSelectionMode;->Companion:Landroidx/compose/material3/TimePickerSelectionMode$Companion;

    invoke-virtual {p1}, Landroidx/compose/material3/TimePickerSelectionMode$Companion;->getMinute-yecRtBI()I

    move-result p1

    invoke-interface {p0, p1}, Landroidx/compose/material3/TimePickerState;->setSelection-6_8s6DQ(I)V

    :cond_15
    return-void

    .line 3737
    :cond_16
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ltz p1, :cond_17

    const/16 v0, 0x3c

    if-ge p1, v0, :cond_17

    iget-object p1, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-interface {p1}, Landroidx/compose/material3/TimePickerState;->getMinute()I

    move-result p1

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq p1, v0, :cond_17

    .line 3738
    iget-object p1, p0, Landroidx/compose/material3/TimeInputTransformation;->userOverride:Landroidx/compose/ui/node/Ref;

    invoke-virtual {p1, v3}, Landroidx/compose/ui/node/Ref;->setValue(Ljava/lang/Object;)V

    .line 3740
    :cond_17
    iget-object p0, p0, Landroidx/compose/material3/TimeInputTransformation;->timePickerState:Landroidx/compose/material3/TimePickerState;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {p0, p1}, Landroidx/compose/material3/TimePickerState;->setMinuteInput(I)V

    return-void

    .line 3707
    :cond_18
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->revertAllChanges()V

    .line 3708
    iget-object p0, p0, Landroidx/compose/material3/TimeInputTransformation;->errorHandler:Landroidx/compose/material3/TimeInputErrorHandler;

    invoke-interface {p0}, Landroidx/compose/material3/TimeInputErrorHandler;->onError()V

    return-void
.end method
