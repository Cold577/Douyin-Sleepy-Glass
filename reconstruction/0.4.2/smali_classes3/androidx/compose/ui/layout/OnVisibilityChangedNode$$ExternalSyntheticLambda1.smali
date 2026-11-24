.class public final synthetic Landroidx/compose/ui/layout/OnVisibilityChangedNode$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/layout/OnVisibilityChangedNode;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/layout/OnVisibilityChangedNode;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/layout/OnVisibilityChangedNode$$ExternalSyntheticLambda1;->f$0:Landroidx/compose/ui/layout/OnVisibilityChangedNode;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Landroidx/compose/ui/layout/OnVisibilityChangedNode$$ExternalSyntheticLambda1;->f$0:Landroidx/compose/ui/layout/OnVisibilityChangedNode;

    check-cast p1, Landroidx/compose/ui/spatial/RelativeLayoutBounds;

    invoke-static {p0, p1}, Landroidx/compose/ui/layout/OnVisibilityChangedNode;->rectChanged$lambda$0(Landroidx/compose/ui/layout/OnVisibilityChangedNode;Landroidx/compose/ui/spatial/RelativeLayoutBounds;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
