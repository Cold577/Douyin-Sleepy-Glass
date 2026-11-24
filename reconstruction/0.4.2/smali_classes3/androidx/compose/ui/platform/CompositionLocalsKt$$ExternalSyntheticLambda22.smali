.class public final synthetic Landroidx/compose/ui/platform/CompositionLocalsKt$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/node/Owner;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/node/Owner;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/platform/CompositionLocalsKt$$ExternalSyntheticLambda22;->f$0:Landroidx/compose/ui/node/Owner;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Landroidx/compose/ui/platform/CompositionLocalsKt$$ExternalSyntheticLambda22;->f$0:Landroidx/compose/ui/node/Owner;

    check-cast p1, Landroidx/compose/runtime/CompositionLocalAccessorScope;

    invoke-static {p0, p1}, Landroidx/compose/ui/platform/CompositionLocalsKt;->$r8$lambda$oO5LPaQaiZxDKFebTYBhuG7AxL0(Landroidx/compose/ui/node/Owner;Landroidx/compose/runtime/CompositionLocalAccessorScope;)Landroidx/compose/ui/platform/SoftwareKeyboardController;

    move-result-object p0

    return-object p0
.end method
