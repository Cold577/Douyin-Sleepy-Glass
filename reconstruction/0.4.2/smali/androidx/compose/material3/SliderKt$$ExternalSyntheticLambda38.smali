.class public final synthetic Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/material3/SliderState;

.field public final synthetic f$1:Landroidx/compose/ui/Modifier;

.field public final synthetic f$10:I

.field public final synthetic f$11:I

.field public final synthetic f$2:Z

.field public final synthetic f$3:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$4:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$5:Z

.field public final synthetic f$6:Landroidx/compose/material3/SliderColors;

.field public final synthetic f$7:Landroidx/compose/foundation/interaction/MutableInteractionSource;

.field public final synthetic f$8:Lkotlin/jvm/functions/Function3;

.field public final synthetic f$9:Lkotlin/jvm/functions/Function3;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/material3/SliderState;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;ZLandroidx/compose/material3/SliderColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function3;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$0:Landroidx/compose/material3/SliderState;

    iput-object p2, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$1:Landroidx/compose/ui/Modifier;

    iput-boolean p3, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$2:Z

    iput-object p4, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$3:Lkotlin/jvm/functions/Function1;

    iput-object p5, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$4:Lkotlin/jvm/functions/Function0;

    iput-boolean p6, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$5:Z

    iput-object p7, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$6:Landroidx/compose/material3/SliderColors;

    iput-object p8, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$7:Landroidx/compose/foundation/interaction/MutableInteractionSource;

    iput-object p9, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$8:Lkotlin/jvm/functions/Function3;

    iput-object p10, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$9:Lkotlin/jvm/functions/Function3;

    iput p11, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$10:I

    iput p12, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$11:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$0:Landroidx/compose/material3/SliderState;

    iget-object v1, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$1:Landroidx/compose/ui/Modifier;

    iget-boolean v2, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$2:Z

    iget-object v3, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$3:Lkotlin/jvm/functions/Function1;

    iget-object v4, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$4:Lkotlin/jvm/functions/Function0;

    iget-boolean v5, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$5:Z

    iget-object v6, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$6:Landroidx/compose/material3/SliderColors;

    iget-object v7, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$7:Landroidx/compose/foundation/interaction/MutableInteractionSource;

    iget-object v8, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$8:Lkotlin/jvm/functions/Function3;

    iget-object v9, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$9:Lkotlin/jvm/functions/Function3;

    iget v10, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$10:I

    iget v11, p0, Landroidx/compose/material3/SliderKt$$ExternalSyntheticLambda38;->f$11:I

    move-object v12, p1

    check-cast v12, Landroidx/compose/runtime/Composer;

    move-object/from16 p0, p2

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-static/range {v0 .. v13}, Landroidx/compose/material3/SliderKt;->VerticalSlider$lambda$9(Landroidx/compose/material3/SliderState;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;ZLandroidx/compose/material3/SliderColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function3;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
