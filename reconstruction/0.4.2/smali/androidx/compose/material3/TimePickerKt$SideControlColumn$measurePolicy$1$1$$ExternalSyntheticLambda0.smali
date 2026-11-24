.class public final synthetic Landroidx/compose/material3/TimePickerKt$SideControlColumn$measurePolicy$1$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:J


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;IIJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/TimePickerKt$SideControlColumn$measurePolicy$1$1$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    iput p2, p0, Landroidx/compose/material3/TimePickerKt$SideControlColumn$measurePolicy$1$1$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Landroidx/compose/material3/TimePickerKt$SideControlColumn$measurePolicy$1$1$$ExternalSyntheticLambda0;->f$2:I

    iput-wide p4, p0, Landroidx/compose/material3/TimePickerKt$SideControlColumn$measurePolicy$1$1$$ExternalSyntheticLambda0;->f$3:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/TimePickerKt$SideControlColumn$measurePolicy$1$1$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    iget v1, p0, Landroidx/compose/material3/TimePickerKt$SideControlColumn$measurePolicy$1$1$$ExternalSyntheticLambda0;->f$1:I

    iget v2, p0, Landroidx/compose/material3/TimePickerKt$SideControlColumn$measurePolicy$1$1$$ExternalSyntheticLambda0;->f$2:I

    iget-wide v3, p0, Landroidx/compose/material3/TimePickerKt$SideControlColumn$measurePolicy$1$1$$ExternalSyntheticLambda0;->f$3:J

    move-object v5, p1

    check-cast v5, Landroidx/compose/ui/layout/Placeable$PlacementScope;

    invoke-static/range {v0 .. v5}, Landroidx/compose/material3/TimePickerKt$SideControlColumn$measurePolicy$1$1;->measure_3p2s80s$lambda$2(Ljava/util/List;IIJLandroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
