.class public final synthetic Landroidx/compose/ui/viewinterop/BringIntoViewNode$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/viewinterop/BringIntoViewNode;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/viewinterop/BringIntoViewNode;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/viewinterop/BringIntoViewNode$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/ui/viewinterop/BringIntoViewNode;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Landroidx/compose/ui/viewinterop/BringIntoViewNode$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/ui/viewinterop/BringIntoViewNode;

    check-cast p1, Landroidx/compose/ui/geometry/Rect;

    invoke-static {p0, p1}, Landroidx/compose/ui/viewinterop/BringIntoViewNode;->requester$lambda$0(Landroidx/compose/ui/viewinterop/BringIntoViewNode;Landroidx/compose/ui/geometry/Rect;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
