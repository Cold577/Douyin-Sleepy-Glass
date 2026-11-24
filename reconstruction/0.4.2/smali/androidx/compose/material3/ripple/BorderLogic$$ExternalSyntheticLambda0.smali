.class public final synthetic Landroidx/compose/material3/ripple/BorderLogic$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/material3/ripple/BorderLogic;

.field public final synthetic f$1:Landroidx/compose/ui/graphics/Outline$Rounded;

.field public final synthetic f$2:Landroidx/compose/ui/graphics/Brush;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/material3/ripple/BorderLogic;Landroidx/compose/ui/graphics/Outline$Rounded;Landroidx/compose/ui/graphics/Brush;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/ripple/BorderLogic$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/material3/ripple/BorderLogic;

    iput-object p2, p0, Landroidx/compose/material3/ripple/BorderLogic$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/ui/graphics/Outline$Rounded;

    iput-object p3, p0, Landroidx/compose/material3/ripple/BorderLogic$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/ui/graphics/Brush;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/ripple/BorderLogic$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/material3/ripple/BorderLogic;

    iget-object v1, p0, Landroidx/compose/material3/ripple/BorderLogic$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/ui/graphics/Outline$Rounded;

    iget-object p0, p0, Landroidx/compose/material3/ripple/BorderLogic$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/ui/graphics/Brush;

    check-cast p1, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static {v0, v1, p0, p1}, Landroidx/compose/material3/ripple/BorderLogic;->createDrawRoundRectBorder$lambda$0(Landroidx/compose/material3/ripple/BorderLogic;Landroidx/compose/ui/graphics/Outline$Rounded;Landroidx/compose/ui/graphics/Brush;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
