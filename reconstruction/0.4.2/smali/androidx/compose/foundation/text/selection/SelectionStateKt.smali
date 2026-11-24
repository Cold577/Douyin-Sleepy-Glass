.class public final Landroidx/compose/foundation/text/selection/SelectionStateKt;
.super Ljava/lang/Object;
.source "SelectionState.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSelectionState.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SelectionState.kt\nandroidx/compose/foundation/text/selection/SelectionStateKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,229:1\n1047#2,6:230\n*S KotlinDebug\n*F\n+ 1 SelectionState.kt\nandroidx/compose/foundation/text/selection/SelectionStateKt\n*L\n227#1:230,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\r\u0010\u0000\u001a\u00020\u0001H\u0007\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0003"
    }
    d2 = {
        "rememberSelectionState",
        "Landroidx/compose/foundation/text/selection/SelectionState;",
        "(Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/text/selection/SelectionState;",
        "foundation"
    }
    k = 0x2
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic $r8$lambda$9w5FGvITFDdQ4zPDTvh1PTBeItA()Landroidx/compose/foundation/text/selection/SelectionState;
    .locals 1

    invoke-static {}, Landroidx/compose/foundation/text/selection/SelectionStateKt;->rememberSelectionState$lambda$0$0()Landroidx/compose/foundation/text/selection/SelectionState;

    move-result-object v0

    return-object v0
.end method

.method public static final rememberSelectionState(Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/text/selection/SelectionState;
    .locals 3

    const-string v0, "C(rememberSelectionState)226@9917L20,226@9870L67:SelectionState.kt#eksfi3"

    const v1, 0x1c6bbf41

    .line 226
    invoke-static {p0, v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    const-string v2, "androidx.compose.foundation.text.selection.rememberSelectionState (SelectionState.kt:225)"

    invoke-static {v1, p1, v0, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    .line 227
    sget-object v0, Landroidx/compose/foundation/text/selection/SelectionState;->Companion:Landroidx/compose/foundation/text/selection/SelectionState$Companion;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/selection/SelectionState$Companion;->getSaver()Landroidx/compose/runtime/saveable/Saver;

    move-result-object v0

    const v1, -0x4f86ffcb

    const-string v2, "CC(remember):SelectionState.kt#9igjgp"

    invoke-static {p0, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 230
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    .line 231
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_1

    .line 232
    new-instance v1, Landroidx/compose/foundation/text/selection/SelectionStateKt$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroidx/compose/foundation/text/selection/SelectionStateKt$$ExternalSyntheticLambda0;-><init>()V

    .line 233
    invoke-interface {p0, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 227
    :cond_1
    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/16 v2, 0x180

    invoke-static {p1, v0, v1, p0, v2}, Landroidx/compose/runtime/saveable/RememberSaveableKt;->rememberSaveable([Ljava/lang/Object;Landroidx/compose/runtime/saveable/Saver;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/compose/foundation/text/selection/SelectionState;

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 226
    :cond_2
    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-object p1
.end method

.method private static final rememberSelectionState$lambda$0$0()Landroidx/compose/foundation/text/selection/SelectionState;
    .locals 1

    .line 227
    new-instance v0, Landroidx/compose/foundation/text/selection/SelectionState;

    invoke-direct {v0}, Landroidx/compose/foundation/text/selection/SelectionState;-><init>()V

    return-object v0
.end method
