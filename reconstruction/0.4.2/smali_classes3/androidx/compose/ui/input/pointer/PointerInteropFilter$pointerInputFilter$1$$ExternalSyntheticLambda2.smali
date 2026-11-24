.class public final synthetic Landroidx/compose/ui/input/pointer/PointerInteropFilter$pointerInputFilter$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/input/pointer/PointerInteropFilter;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/input/pointer/PointerInteropFilter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/input/pointer/PointerInteropFilter$pointerInputFilter$1$$ExternalSyntheticLambda2;->f$0:Landroidx/compose/ui/input/pointer/PointerInteropFilter;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Landroidx/compose/ui/input/pointer/PointerInteropFilter$pointerInputFilter$1$$ExternalSyntheticLambda2;->f$0:Landroidx/compose/ui/input/pointer/PointerInteropFilter;

    check-cast p1, Landroid/view/MotionEvent;

    invoke-static {p0, p1}, Landroidx/compose/ui/input/pointer/PointerInteropFilter$pointerInputFilter$1;->stopDispatching$lambda$11(Landroidx/compose/ui/input/pointer/PointerInteropFilter;Landroid/view/MotionEvent;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
