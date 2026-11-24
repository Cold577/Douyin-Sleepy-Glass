.class public final Landroidx/compose/material3/RangeSliderState;
.super Ljava/lang/Object;
.source "Slider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/RangeSliderState$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSlider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Slider.kt\nandroidx/compose/material3/RangeSliderState\n+ 2 SnapshotFloatState.kt\nandroidx/compose/runtime/PrimitiveSnapshotStateKt__SnapshotFloatStateKt\n+ 3 SnapshotIntState.kt\nandroidx/compose/runtime/SnapshotIntStateKt__SnapshotIntStateKt\n+ 4 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,3937:1\n80#2:3938\n113#2,2:3939\n80#2:3941\n113#2,2:3942\n80#2:3944\n113#2,2:3945\n80#2:3947\n113#2,2:3948\n80#2:3950\n113#2,2:3951\n80#2:3953\n113#2,2:3954\n80#2:3959\n113#2,2:3960\n80#2:3962\n113#2,2:3963\n80#2:3977\n113#2,2:3978\n80#2:3980\n113#2,2:3981\n78#3:3956\n111#3,2:3957\n85#4:3965\n117#4,2:3966\n85#4:3968\n117#4,2:3969\n85#4:3971\n117#4,2:3972\n85#4:3974\n117#4,2:3975\n*S KotlinDebug\n*F\n+ 1 Slider.kt\nandroidx/compose/material3/RangeSliderState\n*L\n3656#1:3938\n3656#1:3939,2\n3657#1:3941\n3657#1:3942,2\n3691#1:3944\n3691#1:3945,2\n3692#1:3947\n3692#1:3948,2\n3693#1:3950\n3693#1:3951,2\n3694#1:3953\n3694#1:3954,2\n3696#1:3959\n3696#1:3960,2\n3697#1:3962\n3697#1:3963,2\n3704#1:3977\n3704#1:3978,2\n3705#1:3980\n3705#1:3981,2\n3695#1:3956\n3695#1:3957,2\n3698#1:3965\n3698#1:3966,2\n3700#1:3968\n3700#1:3969,2\n3701#1:3971\n3701#1:3972,2\n3702#1:3974\n3702#1:3975,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u001a\n\u0002\u0010\u0014\n\u0002\u0008 \n\u0002\u0010\u000b\n\u0002\u0008\u001c\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0010\u0008\u0007\u0018\u0000 u2\u00020\u0001:\u0001uB7\u0008\u0007\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0003\u0010\u0005\u001a\u00020\u0006\u0012\u000e\u0008\u0002\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ5\u0010`\u001a\u00020a2\u0006\u0010b\u001a\u00020D2\u0006\u0010c\u001a\u00020\u00032\u0016\u0008\u0002\u0010d\u001a\u0010\u0012\u0004\u0012\u00020f\u0012\u0004\u0012\u00020a\u0018\u00010eH\u0000\u00a2\u0006\u0002\u0008gJ \u0010p\u001a\u00020\u00032\u0006\u0010\\\u001a\u00020\u00032\u0006\u0010X\u001a\u00020\u00032\u0006\u0010c\u001a\u00020\u0003H\u0002J \u0010q\u001a\u00020\u00032\u0006\u0010\\\u001a\u00020\u00032\u0006\u0010X\u001a\u00020\u00032\u0006\u0010r\u001a\u00020\u0003H\u0002J\r\u0010s\u001a\u00020aH\u0000\u00a2\u0006\u0002\u0008tR\u0016\u0010\u0005\u001a\u00020\u00068\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0017\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R+\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00038B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0017\u0010\u0018\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016R+\u0010\u0019\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00038B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u001c\u0010\u0018\u001a\u0004\u0008\u001a\u0010\u0014\"\u0004\u0008\u001b\u0010\u0016R$\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001d\u001a\u00020\u00038F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001e\u0010\u0014\"\u0004\u0008\u001f\u0010\u0016R$\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u001d\u001a\u00020\u00038F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008 \u0010\u0014\"\u0004\u0008!\u0010\u0016R\u0014\u0010\"\u001a\u00020#X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010%R+\u0010&\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00038@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008)\u0010\u0018\u001a\u0004\u0008\'\u0010\u0014\"\u0004\u0008(\u0010\u0016R+\u0010*\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00038@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008-\u0010\u0018\u001a\u0004\u0008+\u0010\u0014\"\u0004\u0008,\u0010\u0016R+\u0010.\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00038@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u00081\u0010\u0018\u001a\u0004\u0008/\u0010\u0014\"\u0004\u00080\u0010\u0016R+\u00102\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00038@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u00085\u0010\u0018\u001a\u0004\u00083\u0010\u0014\"\u0004\u00084\u0010\u0016R+\u00106\u001a\u00020\u00062\u0006\u0010\u0011\u001a\u00020\u00068@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008:\u0010;\u001a\u0004\u00087\u0010\u000c\"\u0004\u00088\u00109R+\u0010<\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00038@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008?\u0010\u0018\u001a\u0004\u0008=\u0010\u0014\"\u0004\u0008>\u0010\u0016R+\u0010@\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00038@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008C\u0010\u0018\u001a\u0004\u0008A\u0010\u0014\"\u0004\u0008B\u0010\u0016R+\u0010E\u001a\u00020D2\u0006\u0010\u0011\u001a\u00020D8@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008J\u0010K\u001a\u0004\u0008F\u0010G\"\u0004\u0008H\u0010IR+\u0010L\u001a\u00020D2\u0006\u0010\u0011\u001a\u00020D8@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008O\u0010K\u001a\u0004\u0008M\u0010G\"\u0004\u0008N\u0010IR+\u0010P\u001a\u00020D2\u0006\u0010\u0011\u001a\u00020D8@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008S\u0010K\u001a\u0004\u0008Q\u0010G\"\u0004\u0008R\u0010IR+\u0010T\u001a\u00020D2\u0006\u0010\u0011\u001a\u00020D8@@@X\u0080\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008W\u0010K\u001a\u0004\u0008U\u0010G\"\u0004\u0008V\u0010IR+\u0010X\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00038B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008[\u0010\u0018\u001a\u0004\u0008Y\u0010\u0014\"\u0004\u0008Z\u0010\u0016R+\u0010\\\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00038B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008_\u0010\u0018\u001a\u0004\u0008]\u0010\u0014\"\u0004\u0008^\u0010\u0016R\u0014\u0010h\u001a\u00020\u00038@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008i\u0010\u0014R\u0014\u0010j\u001a\u00020\u00038@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008k\u0010\u0014R\u0014\u0010l\u001a\u00020\u00068@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008m\u0010\u000cR\u0014\u0010n\u001a\u00020\u00068@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008o\u0010\u000c\u00a8\u0006v"
    }
    d2 = {
        "Landroidx/compose/material3/RangeSliderState;",
        "",
        "startValue",
        "",
        "endValue",
        "steps",
        "",
        "trackRange",
        "Lkotlin/ranges/ClosedFloatingPointRange;",
        "<init>",
        "(FFILkotlin/ranges/ClosedFloatingPointRange;)V",
        "getSteps",
        "()I",
        "getTrackRange",
        "()Lkotlin/ranges/ClosedFloatingPointRange;",
        "coercedStart",
        "coercedEnd",
        "<set-?>",
        "startValueState",
        "getStartValueState",
        "()F",
        "setStartValueState",
        "(F)V",
        "startValueState$delegate",
        "Landroidx/compose/runtime/MutableFloatState;",
        "endValueState",
        "getEndValueState",
        "setEndValueState",
        "endValueState$delegate",
        "newVal",
        "getStartValue",
        "setStartValue",
        "getEndValue",
        "setEndValue",
        "tickFractions",
        "",
        "getTickFractions$androidx_compose_material3_material3",
        "()[F",
        "startThumbWidth",
        "getStartThumbWidth$androidx_compose_material3_material3",
        "setStartThumbWidth$androidx_compose_material3_material3",
        "startThumbWidth$delegate",
        "startThumbHeight",
        "getStartThumbHeight$androidx_compose_material3_material3",
        "setStartThumbHeight$androidx_compose_material3_material3",
        "startThumbHeight$delegate",
        "endThumbWidth",
        "getEndThumbWidth$androidx_compose_material3_material3",
        "setEndThumbWidth$androidx_compose_material3_material3",
        "endThumbWidth$delegate",
        "endThumbHeight",
        "getEndThumbHeight$androidx_compose_material3_material3",
        "setEndThumbHeight$androidx_compose_material3_material3",
        "endThumbHeight$delegate",
        "totalWidth",
        "getTotalWidth$androidx_compose_material3_material3",
        "setTotalWidth$androidx_compose_material3_material3",
        "(I)V",
        "totalWidth$delegate",
        "Landroidx/compose/runtime/MutableIntState;",
        "rawOffsetStart",
        "getRawOffsetStart$androidx_compose_material3_material3",
        "setRawOffsetStart$androidx_compose_material3_material3",
        "rawOffsetStart$delegate",
        "rawOffsetEnd",
        "getRawOffsetEnd$androidx_compose_material3_material3",
        "setRawOffsetEnd$androidx_compose_material3_material3",
        "rawOffsetEnd$delegate",
        "",
        "isDragging",
        "isDragging$androidx_compose_material3_material3",
        "()Z",
        "setDragging$androidx_compose_material3_material3",
        "(Z)V",
        "isDragging$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "isRtl",
        "isRtl$androidx_compose_material3_material3",
        "setRtl$androidx_compose_material3_material3",
        "isRtl$delegate",
        "isStartFocused",
        "isStartFocused$androidx_compose_material3_material3",
        "setStartFocused$androidx_compose_material3_material3",
        "isStartFocused$delegate",
        "isEndFocused",
        "isEndFocused$androidx_compose_material3_material3",
        "setEndFocused$androidx_compose_material3_material3",
        "isEndFocused$delegate",
        "maxPx",
        "getMaxPx",
        "setMaxPx",
        "maxPx$delegate",
        "minPx",
        "getMinPx",
        "setMinPx",
        "minPx$delegate",
        "onDrag",
        "",
        "isStart",
        "offset",
        "onValueChange",
        "Lkotlin/Function1;",
        "Landroidx/compose/material3/SliderRange;",
        "onDrag$androidx_compose_material3_material3",
        "coercedStartValueAsFraction",
        "getCoercedStartValueAsFraction$androidx_compose_material3_material3",
        "coercedEndValueAsFraction",
        "getCoercedEndValueAsFraction$androidx_compose_material3_material3",
        "startSteps",
        "getStartSteps$androidx_compose_material3_material3",
        "endSteps",
        "getEndSteps$androidx_compose_material3_material3",
        "scaleToUserValue",
        "scaleToOffset",
        "userValue",
        "updateMinMaxPx",
        "updateMinMaxPx$androidx_compose_material3_material3",
        "Companion",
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


# static fields
.field public static final $stable:I

.field public static final Companion:Landroidx/compose/material3/RangeSliderState$Companion;


# instance fields
.field private final coercedEnd:F

.field private final coercedStart:F

.field private final endThumbHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final endThumbWidth$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final endValueState$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final isDragging$delegate:Landroidx/compose/runtime/MutableState;

.field private final isEndFocused$delegate:Landroidx/compose/runtime/MutableState;

.field private final isRtl$delegate:Landroidx/compose/runtime/MutableState;

.field private final isStartFocused$delegate:Landroidx/compose/runtime/MutableState;

.field private final maxPx$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final minPx$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final rawOffsetEnd$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final rawOffsetStart$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final startThumbHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final startThumbWidth$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final startValueState$delegate:Landroidx/compose/runtime/MutableFloatState;

.field private final steps:I

.field private final tickFractions:[F

.field private final totalWidth$delegate:Landroidx/compose/runtime/MutableIntState;

.field private final trackRange:Lkotlin/ranges/ClosedFloatingPointRange;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/ranges/ClosedFloatingPointRange<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/compose/material3/RangeSliderState$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/material3/RangeSliderState$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/RangeSliderState;->Companion:Landroidx/compose/material3/RangeSliderState$Companion;

    const/16 v0, 0x8

    sput v0, Landroidx/compose/material3/RangeSliderState;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Landroidx/compose/material3/RangeSliderState;-><init>(FFILkotlin/ranges/ClosedFloatingPointRange;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(FFILkotlin/ranges/ClosedFloatingPointRange;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFI",
            "Lkotlin/ranges/ClosedFloatingPointRange<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    .line 3645
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3650
    iput p3, p0, Landroidx/compose/material3/RangeSliderState;->steps:I

    .line 3651
    iput-object p4, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    .line 3654
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    check-cast p1, Ljava/lang/Comparable;

    invoke-static {p1, p4}, Lkotlin/ranges/RangesKt;->coerceIn(Ljava/lang/Comparable;Lkotlin/ranges/ClosedFloatingPointRange;)Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iput p1, p0, Landroidx/compose/material3/RangeSliderState;->coercedStart:F

    .line 3655
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p2, p4}, Lkotlin/ranges/RangesKt;->coerceIn(Ljava/lang/Comparable;Lkotlin/ranges/ClosedFloatingPointRange;)Ljava/lang/Comparable;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    iput p2, p0, Landroidx/compose/material3/RangeSliderState;->coercedEnd:F

    .line 3656
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p4

    invoke-static {p4}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p4

    iput-object p4, p0, Landroidx/compose/material3/RangeSliderState;->startValueState$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3657
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/material3/RangeSliderState;->endValueState$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3689
    invoke-static {p3}, Landroidx/compose/material3/SliderKt;->access$stepsToTickFractions(I)[F

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/material3/RangeSliderState;->tickFractions:[F

    const/4 p1, 0x0

    .line 3691
    invoke-static {p1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/material3/RangeSliderState;->startThumbWidth$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3692
    invoke-static {p1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/material3/RangeSliderState;->startThumbHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3693
    invoke-static {p1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/material3/RangeSliderState;->endThumbWidth$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3694
    invoke-static {p1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/material3/RangeSliderState;->endThumbHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 p2, 0x0

    .line 3698
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    .line 3695
    invoke-static {p2}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/material3/RangeSliderState;->totalWidth$delegate:Landroidx/compose/runtime/MutableIntState;

    .line 3696
    invoke-static {p1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/material3/RangeSliderState;->rawOffsetStart$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3697
    invoke-static {p1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/material3/RangeSliderState;->rawOffsetEnd$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 p2, 0x0

    const/4 p4, 0x2

    .line 3698
    invoke-static {p3, p2, p4, p2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/material3/RangeSliderState;->isDragging$delegate:Landroidx/compose/runtime/MutableState;

    .line 3700
    invoke-static {p3, p2, p4, p2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/material3/RangeSliderState;->isRtl$delegate:Landroidx/compose/runtime/MutableState;

    .line 3701
    invoke-static {p3, p2, p4, p2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/material3/RangeSliderState;->isStartFocused$delegate:Landroidx/compose/runtime/MutableState;

    .line 3702
    invoke-static {p3, p2, p4, p2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/material3/RangeSliderState;->isEndFocused$delegate:Landroidx/compose/runtime/MutableState;

    .line 3704
    invoke-static {p1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/material3/RangeSliderState;->maxPx$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3705
    invoke-static {p1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/material3/RangeSliderState;->minPx$delegate:Landroidx/compose/runtime/MutableFloatState;

    return-void
.end method

.method public synthetic constructor <init>(FFILkotlin/ranges/ClosedFloatingPointRange;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 2

    and-int/lit8 p6, p5, 0x1

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p6, p5, 0x2

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p6, :cond_1

    move p2, v1

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    const/4 p3, 0x0

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    .line 3651
    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->rangeTo(FF)Lkotlin/ranges/ClosedFloatingPointRange;

    move-result-object p4

    .line 3647
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/compose/material3/RangeSliderState;-><init>(FFILkotlin/ranges/ClosedFloatingPointRange;)V

    return-void
.end method

.method private final getEndValueState()F
    .locals 0

    .line 3657
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->endValueState$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 3941
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method private final getMaxPx()F
    .locals 0

    .line 3704
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->maxPx$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 3977
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method private final getMinPx()F
    .locals 0

    .line 3705
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->minPx$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 3980
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method private final getStartValueState()F
    .locals 0

    .line 3656
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->startValueState$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 3938
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method public static synthetic onDrag$androidx_compose_material3_material3$default(Landroidx/compose/material3/RangeSliderState;ZFLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 3707
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Landroidx/compose/material3/RangeSliderState;->onDrag$androidx_compose_material3_material3(ZFLkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private final scaleToOffset(FFF)F
    .locals 1

    .line 3768
    iget-object v0, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v0}, Lkotlin/ranges/ClosedFloatingPointRange;->getStart()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {p0}, Lkotlin/ranges/ClosedFloatingPointRange;->getEndInclusive()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-static {v0, p0, p3, p1, p2}, Landroidx/compose/material3/SliderKt;->access$scale(FFFFF)F

    move-result p0

    return p0
.end method

.method private final scaleToUserValue(FFF)F
    .locals 1

    .line 3764
    iget-object v0, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v0}, Lkotlin/ranges/ClosedFloatingPointRange;->getStart()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {p0}, Lkotlin/ranges/ClosedFloatingPointRange;->getEndInclusive()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-static {p1, p2, p3, v0, p0}, Landroidx/compose/material3/SliderKt;->access$scale(FFFFF)F

    move-result p0

    return p0
.end method

.method private final setEndValueState(F)V
    .locals 0

    .line 3657
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->endValueState$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3942
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method private final setMaxPx(F)V
    .locals 0

    .line 3704
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->maxPx$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3978
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method private final setMinPx(F)V
    .locals 0

    .line 3705
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->minPx$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3981
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method private final setStartValueState(F)V
    .locals 0

    .line 3656
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->startValueState$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3939
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method


# virtual methods
.method public final getCoercedEndValueAsFraction$androidx_compose_material3_material3()F
    .locals 2

    .line 3754
    iget-object v0, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v0}, Lkotlin/ranges/ClosedFloatingPointRange;->getStart()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object v1, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v1}, Lkotlin/ranges/ClosedFloatingPointRange;->getEndInclusive()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getEndValue()F

    move-result p0

    invoke-static {v0, v1, p0}, Landroidx/compose/material3/SliderKt;->access$calcFraction(FFF)F

    move-result p0

    return p0
.end method

.method public final getCoercedStartValueAsFraction$androidx_compose_material3_material3()F
    .locals 2

    .line 3751
    iget-object v0, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v0}, Lkotlin/ranges/ClosedFloatingPointRange;->getStart()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object v1, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v1}, Lkotlin/ranges/ClosedFloatingPointRange;->getEndInclusive()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getStartValue()F

    move-result p0

    invoke-static {v0, v1, p0}, Landroidx/compose/material3/SliderKt;->access$calcFraction(FFF)F

    move-result p0

    return p0
.end method

.method public final getEndSteps$androidx_compose_material3_material3()I
    .locals 2

    .line 3760
    iget v0, p0, Landroidx/compose/material3/RangeSliderState;->steps:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getCoercedStartValueAsFraction$androidx_compose_material3_material3()F

    move-result p0

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float p0, v0

    float-to-int p0, p0

    return p0
.end method

.method public final getEndThumbHeight$androidx_compose_material3_material3()F
    .locals 0

    .line 3694
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->endThumbHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 3953
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method public final getEndThumbWidth$androidx_compose_material3_material3()F
    .locals 0

    .line 3693
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->endThumbWidth$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 3950
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method public final getEndValue()F
    .locals 0

    .line 3687
    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getEndValueState()F

    move-result p0

    return p0
.end method

.method public final getRawOffsetEnd$androidx_compose_material3_material3()F
    .locals 0

    .line 3697
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->rawOffsetEnd$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 3962
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method public final getRawOffsetStart$androidx_compose_material3_material3()F
    .locals 0

    .line 3696
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->rawOffsetStart$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 3959
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method public final getStartSteps$androidx_compose_material3_material3()I
    .locals 2

    .line 3757
    iget v0, p0, Landroidx/compose/material3/RangeSliderState;->steps:I

    int-to-float v0, v0

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getCoercedEndValueAsFraction$androidx_compose_material3_material3()F

    move-result p0

    mul-float/2addr v0, p0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float p0, v0

    float-to-int p0, p0

    return p0
.end method

.method public final getStartThumbHeight$androidx_compose_material3_material3()F
    .locals 0

    .line 3692
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->startThumbHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 3947
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method public final getStartThumbWidth$androidx_compose_material3_material3()F
    .locals 0

    .line 3691
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->startThumbWidth$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 3944
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method public final getStartValue()F
    .locals 0

    .line 3672
    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getStartValueState()F

    move-result p0

    return p0
.end method

.method public final getSteps()I
    .locals 0

    .line 3650
    iget p0, p0, Landroidx/compose/material3/RangeSliderState;->steps:I

    return p0
.end method

.method public final getTickFractions$androidx_compose_material3_material3()[F
    .locals 0

    .line 3689
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->tickFractions:[F

    return-object p0
.end method

.method public final getTotalWidth$androidx_compose_material3_material3()I
    .locals 0

    .line 3695
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->totalWidth$delegate:Landroidx/compose/runtime/MutableIntState;

    check-cast p0, Landroidx/compose/runtime/IntState;

    .line 3956
    invoke-interface {p0}, Landroidx/compose/runtime/IntState;->getIntValue()I

    move-result p0

    return p0
.end method

.method public final getTrackRange()Lkotlin/ranges/ClosedFloatingPointRange;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/ranges/ClosedFloatingPointRange<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 3651
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    return-object p0
.end method

.method public final isDragging$androidx_compose_material3_material3()Z
    .locals 0

    .line 3698
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->isDragging$delegate:Landroidx/compose/runtime/MutableState;

    check-cast p0, Landroidx/compose/runtime/State;

    .line 3965
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final isEndFocused$androidx_compose_material3_material3()Z
    .locals 0

    .line 3702
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->isEndFocused$delegate:Landroidx/compose/runtime/MutableState;

    check-cast p0, Landroidx/compose/runtime/State;

    .line 3974
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final isRtl$androidx_compose_material3_material3()Z
    .locals 0

    .line 3700
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->isRtl$delegate:Landroidx/compose/runtime/MutableState;

    check-cast p0, Landroidx/compose/runtime/State;

    .line 3968
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final isStartFocused$androidx_compose_material3_material3()Z
    .locals 0

    .line 3701
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->isStartFocused$delegate:Landroidx/compose/runtime/MutableState;

    check-cast p0, Landroidx/compose/runtime/State;

    .line 3971
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final onDrag$androidx_compose_material3_material3(ZFLkotlin/jvm/functions/Function1;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZF",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/material3/SliderRange;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 3714
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetStart$androidx_compose_material3_material3()F

    move-result p1

    add-float/2addr p1, p2

    invoke-virtual {p0, p1}, Landroidx/compose/material3/RangeSliderState;->setRawOffsetStart$androidx_compose_material3_material3(F)V

    .line 3715
    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMinPx()F

    move-result p1

    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMaxPx()F

    move-result p2

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getEndValue()F

    move-result v0

    invoke-direct {p0, p1, p2, v0}, Landroidx/compose/material3/RangeSliderState;->scaleToOffset(FFF)F

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/material3/RangeSliderState;->setRawOffsetEnd$androidx_compose_material3_material3(F)V

    .line 3716
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetEnd$androidx_compose_material3_material3()F

    move-result p1

    .line 3717
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetStart$androidx_compose_material3_material3()F

    move-result p2

    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMinPx()F

    move-result v0

    invoke-static {p2, v0, p1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    .line 3720
    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMinPx()F

    move-result p2

    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMaxPx()F

    move-result v0

    invoke-direct {p0, p2, v0, p1}, Landroidx/compose/material3/RangeSliderState;->scaleToUserValue(FFF)F

    move-result p1

    .line 3721
    iget-object p2, p0, Landroidx/compose/material3/RangeSliderState;->tickFractions:[F

    .line 3722
    iget-object v0, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v0}, Lkotlin/ranges/ClosedFloatingPointRange;->getStart()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 3723
    iget-object v1, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v1}, Lkotlin/ranges/ClosedFloatingPointRange;->getEndInclusive()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 3719
    invoke-static {p1, p2, v0, v1}, Landroidx/compose/material3/SliderKt;->access$snapValueToTick(F[FFF)F

    move-result p1

    .line 3725
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getEndValue()F

    move-result p2

    invoke-static {p1, p2}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result p1

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getEndValue()F

    move-result p2

    invoke-static {p1, p2}, Landroidx/compose/material3/SliderKt;->SliderRange(FF)J

    move-result-wide p1

    goto :goto_0

    .line 3727
    :cond_0
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetEnd$androidx_compose_material3_material3()F

    move-result p1

    add-float/2addr p1, p2

    invoke-virtual {p0, p1}, Landroidx/compose/material3/RangeSliderState;->setRawOffsetEnd$androidx_compose_material3_material3(F)V

    .line 3728
    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMinPx()F

    move-result p1

    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMaxPx()F

    move-result p2

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getStartValue()F

    move-result v0

    invoke-direct {p0, p1, p2, v0}, Landroidx/compose/material3/RangeSliderState;->scaleToOffset(FFF)F

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/material3/RangeSliderState;->setRawOffsetStart$androidx_compose_material3_material3(F)V

    .line 3729
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetStart$androidx_compose_material3_material3()F

    move-result p1

    .line 3730
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetEnd$androidx_compose_material3_material3()F

    move-result p2

    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMaxPx()F

    move-result v0

    invoke-static {p2, p1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    .line 3733
    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMinPx()F

    move-result p2

    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMaxPx()F

    move-result v0

    invoke-direct {p0, p2, v0, p1}, Landroidx/compose/material3/RangeSliderState;->scaleToUserValue(FFF)F

    move-result p1

    .line 3734
    iget-object p2, p0, Landroidx/compose/material3/RangeSliderState;->tickFractions:[F

    .line 3735
    iget-object v0, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v0}, Lkotlin/ranges/ClosedFloatingPointRange;->getStart()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 3736
    iget-object v1, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v1}, Lkotlin/ranges/ClosedFloatingPointRange;->getEndInclusive()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 3732
    invoke-static {p1, p2, v0, v1}, Landroidx/compose/material3/SliderKt;->access$snapValueToTick(F[FFF)F

    move-result p1

    .line 3738
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getStartValue()F

    move-result p2

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getStartValue()F

    move-result v0

    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result p1

    invoke-static {p2, p1}, Landroidx/compose/material3/SliderKt;->SliderRange(FF)J

    move-result-wide p1

    .line 3740
    :goto_0
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getStartValue()F

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getEndValue()F

    move-result v1

    invoke-static {v0, v1}, Landroidx/compose/material3/SliderKt;->SliderRange(FF)J

    move-result-wide v0

    invoke-static {p1, p2, v0, v1}, Landroidx/compose/material3/SliderRange;->equals-impl0(JJ)Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p3, :cond_1

    .line 3742
    invoke-static {p1, p2}, Landroidx/compose/material3/SliderRange;->box-impl(J)Landroidx/compose/material3/SliderRange;

    move-result-object p0

    invoke-interface {p3, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 3744
    :cond_1
    invoke-static {p1, p2}, Landroidx/compose/material3/SliderRange;->getStart-impl(J)F

    move-result p3

    invoke-virtual {p0, p3}, Landroidx/compose/material3/RangeSliderState;->setStartValue(F)V

    .line 3745
    invoke-static {p1, p2}, Landroidx/compose/material3/SliderRange;->getEndInclusive-impl(J)F

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/material3/RangeSliderState;->setEndValue(F)V

    :cond_2
    return-void
.end method

.method public final setDragging$androidx_compose_material3_material3(Z)V
    .locals 0

    .line 3698
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->isDragging$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 3966
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final setEndFocused$androidx_compose_material3_material3(Z)V
    .locals 0

    .line 3702
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->isEndFocused$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 3975
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final setEndThumbHeight$androidx_compose_material3_material3(F)V
    .locals 0

    .line 3694
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->endThumbHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3954
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method public final setEndThumbWidth$androidx_compose_material3_material3(F)V
    .locals 0

    .line 3693
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->endThumbWidth$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3951
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method public final setEndValue(F)V
    .locals 3

    .line 3677
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getStartValue()F

    move-result v0

    iget-object v1, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v1}, Lkotlin/ranges/ClosedFloatingPointRange;->getEndInclusive()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    .line 3681
    iget-object v0, p0, Landroidx/compose/material3/RangeSliderState;->tickFractions:[F

    .line 3682
    iget-object v1, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v1}, Lkotlin/ranges/ClosedFloatingPointRange;->getStart()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 3683
    iget-object v2, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v2}, Lkotlin/ranges/ClosedFloatingPointRange;->getEndInclusive()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    .line 3679
    invoke-static {p1, v0, v1, v2}, Landroidx/compose/material3/SliderKt;->access$snapValueToTick(F[FFF)F

    move-result p1

    .line 3685
    invoke-direct {p0, p1}, Landroidx/compose/material3/RangeSliderState;->setEndValueState(F)V

    return-void
.end method

.method public final setRawOffsetEnd$androidx_compose_material3_material3(F)V
    .locals 0

    .line 3697
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->rawOffsetEnd$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3963
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method public final setRawOffsetStart$androidx_compose_material3_material3(F)V
    .locals 0

    .line 3696
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->rawOffsetStart$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3960
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method public final setRtl$androidx_compose_material3_material3(Z)V
    .locals 0

    .line 3700
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->isRtl$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 3969
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final setStartFocused$androidx_compose_material3_material3(Z)V
    .locals 0

    .line 3701
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->isStartFocused$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 3972
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final setStartThumbHeight$androidx_compose_material3_material3(F)V
    .locals 0

    .line 3692
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->startThumbHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3948
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method public final setStartThumbWidth$androidx_compose_material3_material3(F)V
    .locals 0

    .line 3691
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->startThumbWidth$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 3945
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method public final setStartValue(F)V
    .locals 3

    .line 3662
    iget-object v0, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v0}, Lkotlin/ranges/ClosedFloatingPointRange;->getStart()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getEndValue()F

    move-result v1

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    .line 3666
    iget-object v0, p0, Landroidx/compose/material3/RangeSliderState;->tickFractions:[F

    .line 3667
    iget-object v1, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v1}, Lkotlin/ranges/ClosedFloatingPointRange;->getStart()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 3668
    iget-object v2, p0, Landroidx/compose/material3/RangeSliderState;->trackRange:Lkotlin/ranges/ClosedFloatingPointRange;

    invoke-interface {v2}, Lkotlin/ranges/ClosedFloatingPointRange;->getEndInclusive()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    .line 3664
    invoke-static {p1, v0, v1, v2}, Landroidx/compose/material3/SliderKt;->access$snapValueToTick(F[FFF)F

    move-result p1

    .line 3670
    invoke-direct {p0, p1}, Landroidx/compose/material3/RangeSliderState;->setStartValueState(F)V

    return-void
.end method

.method public final setTotalWidth$androidx_compose_material3_material3(I)V
    .locals 0

    .line 3695
    iget-object p0, p0, Landroidx/compose/material3/RangeSliderState;->totalWidth$delegate:Landroidx/compose/runtime/MutableIntState;

    .line 3957
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    return-void
.end method

.method public final updateMinMaxPx$androidx_compose_material3_material3()V
    .locals 3

    .line 3771
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getTotalWidth$androidx_compose_material3_material3()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getEndThumbWidth$androidx_compose_material3_material3()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 3772
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getStartThumbWidth$androidx_compose_material3_material3()F

    move-result v1

    div-float/2addr v1, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 3773
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->isDragging$androidx_compose_material3_material3()Z

    move-result v2

    if-nez v2, :cond_0

    .line 3774
    invoke-direct {p0, v1}, Landroidx/compose/material3/RangeSliderState;->setMinPx(F)V

    .line 3775
    invoke-direct {p0, v0}, Landroidx/compose/material3/RangeSliderState;->setMaxPx(F)V

    .line 3776
    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMinPx()F

    move-result v0

    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMaxPx()F

    move-result v1

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getStartValue()F

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Landroidx/compose/material3/RangeSliderState;->scaleToOffset(FFF)F

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/RangeSliderState;->setRawOffsetStart$androidx_compose_material3_material3(F)V

    .line 3777
    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMinPx()F

    move-result v0

    invoke-direct {p0}, Landroidx/compose/material3/RangeSliderState;->getMaxPx()F

    move-result v1

    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->getEndValue()F

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Landroidx/compose/material3/RangeSliderState;->scaleToOffset(FFF)F

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/RangeSliderState;->setRawOffsetEnd$androidx_compose_material3_material3(F)V

    :cond_0
    return-void
.end method
