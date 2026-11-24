.class final Landroidx/compose/animation/AnimatedContentMeasurePolicy$lookaheadPlacementBlock$1;
.super Lkotlin/jvm/internal/Lambda;
.source "AnimatedContent.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/animation/AnimatedContentMeasurePolicy;-><init>(Landroidx/compose/animation/AnimatedContentTransitionScopeImpl;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/layout/Placeable$PlacementScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAnimatedContent.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AnimatedContent.kt\nandroidx/compose/animation/AnimatedContentMeasurePolicy$lookaheadPlacementBlock$1\n+ 2 IntSize.kt\nandroidx/compose/ui/unit/IntSizeKt\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n*L\n1#1,1438:1\n30#2:1439\n30#2:1441\n80#3:1440\n80#3:1442\n*S KotlinDebug\n*F\n+ 1 AnimatedContent.kt\nandroidx/compose/animation/AnimatedContentMeasurePolicy$lookaheadPlacementBlock$1\n*L\n1275#1:1439\n1276#1:1441\n1275#1:1440\n1276#1:1442\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/layout/Placeable$PlacementScope;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/compose/animation/AnimatedContentMeasurePolicy;


# direct methods
.method constructor <init>(Landroidx/compose/animation/AnimatedContentMeasurePolicy;)V
    .locals 0

    iput-object p1, p0, Landroidx/compose/animation/AnimatedContentMeasurePolicy$lookaheadPlacementBlock$1;->this$0:Landroidx/compose/animation/AnimatedContentMeasurePolicy;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1266
    check-cast p1, Landroidx/compose/ui/layout/Placeable$PlacementScope;

    invoke-virtual {p0, p1}, Landroidx/compose/animation/AnimatedContentMeasurePolicy$lookaheadPlacementBlock$1;->invoke(Landroidx/compose/ui/layout/Placeable$PlacementScope;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/ui/layout/Placeable$PlacementScope;)V
    .locals 18

    move-object/from16 v0, p0

    .line 1267
    iget-object v1, v0, Landroidx/compose/animation/AnimatedContentMeasurePolicy$lookaheadPlacementBlock$1;->this$0:Landroidx/compose/animation/AnimatedContentMeasurePolicy;

    invoke-static {v1}, Landroidx/compose/animation/AnimatedContentMeasurePolicy;->access$getLookaheadPlaceables$p(Landroidx/compose/animation/AnimatedContentMeasurePolicy;)[Landroidx/compose/ui/layout/Placeable;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1268
    iget-object v2, v0, Landroidx/compose/animation/AnimatedContentMeasurePolicy$lookaheadPlacementBlock$1;->this$0:Landroidx/compose/animation/AnimatedContentMeasurePolicy;

    invoke-static {v2}, Landroidx/compose/animation/AnimatedContentMeasurePolicy;->access$getLookaheadMaxWidth$p(Landroidx/compose/animation/AnimatedContentMeasurePolicy;)I

    move-result v2

    .line 1269
    iget-object v3, v0, Landroidx/compose/animation/AnimatedContentMeasurePolicy$lookaheadPlacementBlock$1;->this$0:Landroidx/compose/animation/AnimatedContentMeasurePolicy;

    invoke-static {v3}, Landroidx/compose/animation/AnimatedContentMeasurePolicy;->access$getLookaheadMaxHeight$p(Landroidx/compose/animation/AnimatedContentMeasurePolicy;)I

    move-result v3

    .line 1271
    array-length v4, v1

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v7, v1, v5

    if-eqz v7, :cond_0

    .line 1272
    iget-object v6, v0, Landroidx/compose/animation/AnimatedContentMeasurePolicy$lookaheadPlacementBlock$1;->this$0:Landroidx/compose/animation/AnimatedContentMeasurePolicy;

    .line 1274
    invoke-virtual {v6}, Landroidx/compose/animation/AnimatedContentMeasurePolicy;->getRootScope()Landroidx/compose/animation/AnimatedContentTransitionScopeImpl;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/compose/animation/AnimatedContentTransitionScopeImpl;->getContentAlignment()Landroidx/compose/ui/Alignment;

    move-result-object v8

    .line 1275
    invoke-virtual {v7}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v6

    invoke-virtual {v7}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v9

    int-to-long v10, v6

    const/16 v6, 0x20

    shl-long/2addr v10, v6

    int-to-long v12, v9

    const-wide v14, 0xffffffffL

    and-long/2addr v12, v14

    or-long/2addr v10, v12

    .line 1439
    invoke-static {v10, v11}, Landroidx/compose/ui/unit/IntSize;->constructor-impl(J)J

    move-result-wide v9

    int-to-long v11, v2

    shl-long/2addr v11, v6

    move-wide/from16 v16, v14

    int-to-long v14, v3

    and-long v14, v14, v16

    or-long/2addr v11, v14

    .line 1441
    invoke-static {v11, v12}, Landroidx/compose/ui/unit/IntSize;->constructor-impl(J)J

    move-result-wide v11

    .line 1277
    sget-object v13, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    .line 1274
    invoke-interface/range {v8 .. v13}, Landroidx/compose/ui/Alignment;->align-KFBX0sM(JJLandroidx/compose/ui/unit/LayoutDirection;)J

    move-result-wide v8

    move-wide v9, v8

    .line 1279
    invoke-static {v9, v10}, Landroidx/compose/ui/unit/IntOffset;->getX-impl(J)I

    move-result v8

    invoke-static {v9, v10}, Landroidx/compose/ui/unit/IntOffset;->getY-impl(J)I

    move-result v9

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v10, 0x0

    move-object/from16 v6, p1

    invoke-static/range {v6 .. v12}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->place$default(Landroidx/compose/ui/layout/Placeable$PlacementScope;Landroidx/compose/ui/layout/Placeable;IIFILjava/lang/Object;)V

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
