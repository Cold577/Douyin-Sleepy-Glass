.class public final synthetic Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

.field public final synthetic f$2:Landroidx/compose/ui/unit/Density;

.field public final synthetic f$3:Landroidx/compose/ui/unit/LayoutDirection;

.field public final synthetic f$4:Landroidx/compose/ui/unit/Density;

.field public final synthetic f$5:Landroidx/compose/ui/unit/LayoutDirection;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    iput-object p3, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/ui/unit/Density;

    iput-object p4, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/ui/unit/LayoutDirection;

    iput-object p5, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$4:Landroidx/compose/ui/unit/Density;

    iput-object p6, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$5:Landroidx/compose/ui/unit/LayoutDirection;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    iget-object v2, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/ui/unit/Density;

    iget-object v3, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/ui/unit/LayoutDirection;

    iget-object v4, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$4:Landroidx/compose/ui/unit/Density;

    iget-object v5, p0, Landroidx/compose/ui/draw/CacheDrawScope$$ExternalSyntheticLambda0;->f$5:Landroidx/compose/ui/unit/LayoutDirection;

    move-object v6, p1

    check-cast v6, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static/range {v0 .. v6}, Landroidx/compose/ui/draw/CacheDrawScope;->$r8$lambda$oVDW9CrNxjHt6dVeAFR2TENdyvA(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
