.class public final synthetic Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroidx/compose/ui/window/PopupPositionProvider;

.field public final synthetic f$3:Landroidx/compose/ui/unit/LayoutDirection;

.field public final synthetic f$4:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function0;JLandroidx/compose/ui/window/PopupPositionProvider;Landroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;->f$0:Lkotlin/jvm/functions/Function0;

    iput-wide p2, p0, Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;->f$1:J

    iput-object p4, p0, Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;->f$2:Landroidx/compose/ui/window/PopupPositionProvider;

    iput-object p5, p0, Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;->f$3:Landroidx/compose/ui/unit/LayoutDirection;

    iput-object p6, p0, Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;->f$4:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;->f$0:Lkotlin/jvm/functions/Function0;

    iget-wide v1, p0, Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;->f$1:J

    iget-object v3, p0, Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;->f$2:Landroidx/compose/ui/window/PopupPositionProvider;

    iget-object v4, p0, Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;->f$3:Landroidx/compose/ui/unit/LayoutDirection;

    iget-object v5, p0, Landroidx/compose/material3/TooltipKt$$ExternalSyntheticLambda7;->f$4:Landroidx/compose/runtime/MutableState;

    move-object v6, p1

    check-cast v6, Landroidx/compose/ui/spatial/RelativeLayoutBounds;

    invoke-static/range {v0 .. v6}, Landroidx/compose/material3/TooltipKt;->layoutCaret_oSjs1mQ$lambda$0(Lkotlin/jvm/functions/Function0;JLandroidx/compose/ui/window/PopupPositionProvider;Landroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/spatial/RelativeLayoutBounds;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
