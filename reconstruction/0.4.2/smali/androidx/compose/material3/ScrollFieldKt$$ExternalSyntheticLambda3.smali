.class public final synthetic Landroidx/compose/material3/ScrollFieldKt$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$2:Landroidx/compose/material3/ScrollFieldState;

.field public final synthetic f$3:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/material3/ScrollFieldState;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/ScrollFieldKt$$ExternalSyntheticLambda3;->f$0:Ljava/lang/String;

    iput-object p2, p0, Landroidx/compose/material3/ScrollFieldKt$$ExternalSyntheticLambda3;->f$1:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Landroidx/compose/material3/ScrollFieldKt$$ExternalSyntheticLambda3;->f$2:Landroidx/compose/material3/ScrollFieldState;

    iput-object p4, p0, Landroidx/compose/material3/ScrollFieldKt$$ExternalSyntheticLambda3;->f$3:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/ScrollFieldKt$$ExternalSyntheticLambda3;->f$0:Ljava/lang/String;

    iget-object v1, p0, Landroidx/compose/material3/ScrollFieldKt$$ExternalSyntheticLambda3;->f$1:Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Landroidx/compose/material3/ScrollFieldKt$$ExternalSyntheticLambda3;->f$2:Landroidx/compose/material3/ScrollFieldState;

    iget-object p0, p0, Landroidx/compose/material3/ScrollFieldKt$$ExternalSyntheticLambda3;->f$3:Lkotlinx/coroutines/CoroutineScope;

    check-cast p1, Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;

    invoke-static {v0, v1, v2, p0, p1}, Landroidx/compose/material3/ScrollFieldKt;->$r8$lambda$NLAYF_U1b6xJYN4h7jqxhjN3jAk(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/material3/ScrollFieldState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
