.class public final Landroidx/compose/material3/TimePickerShapes;
.super Ljava/lang/Object;
.source "TimePicker.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u001e\u0010\n\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003J\u0013\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u0001H\u0096\u0002J\u0008\u0010\u000e\u001a\u00020\u000fH\u0016R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008\u00a8\u0006\u0010"
    }
    d2 = {
        "Landroidx/compose/material3/TimePickerShapes;",
        "",
        "timeFieldShape",
        "Landroidx/compose/ui/graphics/Shape;",
        "periodSelectorShape",
        "<init>",
        "(Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/Shape;)V",
        "getTimeFieldShape",
        "()Landroidx/compose/ui/graphics/Shape;",
        "getPeriodSelectorShape",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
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


# instance fields
.field private final periodSelectorShape:Landroidx/compose/ui/graphics/Shape;

.field private final timeFieldShape:Landroidx/compose/ui/graphics/Shape;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/Shape;)V
    .locals 0

    .line 937
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 940
    iput-object p1, p0, Landroidx/compose/material3/TimePickerShapes;->timeFieldShape:Landroidx/compose/ui/graphics/Shape;

    .line 942
    iput-object p2, p0, Landroidx/compose/material3/TimePickerShapes;->periodSelectorShape:Landroidx/compose/ui/graphics/Shape;

    return-void
.end method

.method public static synthetic copy$default(Landroidx/compose/material3/TimePickerShapes;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/material3/TimePickerShapes;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    .line 954
    iget-object p1, p0, Landroidx/compose/material3/TimePickerShapes;->timeFieldShape:Landroidx/compose/ui/graphics/Shape;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    .line 955
    iget-object p2, p0, Landroidx/compose/material3/TimePickerShapes;->periodSelectorShape:Landroidx/compose/ui/graphics/Shape;

    .line 953
    :cond_1
    invoke-virtual {p0, p1, p2}, Landroidx/compose/material3/TimePickerShapes;->copy(Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/material3/TimePickerShapes;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final copy(Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/material3/TimePickerShapes;
    .locals 1

    .line 957
    new-instance v0, Landroidx/compose/material3/TimePickerShapes;

    if-nez p1, :cond_0

    .line 958
    iget-object p1, p0, Landroidx/compose/material3/TimePickerShapes;->timeFieldShape:Landroidx/compose/ui/graphics/Shape;

    :cond_0
    if-nez p2, :cond_1

    .line 959
    iget-object p2, p0, Landroidx/compose/material3/TimePickerShapes;->periodSelectorShape:Landroidx/compose/ui/graphics/Shape;

    .line 957
    :cond_1
    invoke-direct {v0, p1, p2}, Landroidx/compose/material3/TimePickerShapes;-><init>(Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/Shape;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 964
    instance-of v2, p1, Landroidx/compose/material3/TimePickerShapes;

    if-eqz v2, :cond_3

    .line 965
    iget-object v2, p0, Landroidx/compose/material3/TimePickerShapes;->timeFieldShape:Landroidx/compose/ui/graphics/Shape;

    check-cast p1, Landroidx/compose/material3/TimePickerShapes;

    iget-object v3, p1, Landroidx/compose/material3/TimePickerShapes;->timeFieldShape:Landroidx/compose/ui/graphics/Shape;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    .line 966
    :cond_1
    iget-object p0, p0, Landroidx/compose/material3/TimePickerShapes;->periodSelectorShape:Landroidx/compose/ui/graphics/Shape;

    iget-object p1, p1, Landroidx/compose/material3/TimePickerShapes;->periodSelectorShape:Landroidx/compose/ui/graphics/Shape;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v1

    :cond_2
    return v0

    :cond_3
    return v1
.end method

.method public final getPeriodSelectorShape()Landroidx/compose/ui/graphics/Shape;
    .locals 0

    .line 942
    iget-object p0, p0, Landroidx/compose/material3/TimePickerShapes;->periodSelectorShape:Landroidx/compose/ui/graphics/Shape;

    return-object p0
.end method

.method public final getTimeFieldShape()Landroidx/compose/ui/graphics/Shape;
    .locals 0

    .line 940
    iget-object p0, p0, Landroidx/compose/material3/TimePickerShapes;->timeFieldShape:Landroidx/compose/ui/graphics/Shape;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 971
    iget-object v0, p0, Landroidx/compose/material3/TimePickerShapes;->timeFieldShape:Landroidx/compose/ui/graphics/Shape;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 972
    iget-object p0, p0, Landroidx/compose/material3/TimePickerShapes;->periodSelectorShape:Landroidx/compose/ui/graphics/Shape;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
