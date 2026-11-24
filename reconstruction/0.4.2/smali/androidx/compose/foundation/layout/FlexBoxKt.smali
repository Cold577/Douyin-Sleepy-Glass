.class public final Landroidx/compose/foundation/layout/FlexBoxKt;
.super Ljava/lang/Object;
.source "FlexBox.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFlexBox.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FlexBox.kt\nandroidx/compose/foundation/layout/FlexBoxKt\n+ 2 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 3 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 4 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 5 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,2719:1\n2694#1,12:2769\n81#2,6:2720\n88#2,6:2735\n96#2:2744\n402#3,9:2726\n411#3,3:2741\n1047#4,6:2745\n12637#5,2:2751\n12797#5,3:2753\n1137#5,2:2756\n13472#5,2:2758\n12637#5,2:2760\n12797#5,3:2762\n1137#5,2:2765\n13472#5,2:2767\n*S KotlinDebug\n*F\n+ 1 FlexBox.kt\nandroidx/compose/foundation/layout/FlexBoxKt\n*L\n2716#1:2769,12\n140#1:2720,6\n140#1:2735,6\n140#1:2744\n140#1:2726,9\n140#1:2741,3\n158#1:2745,6\n2554#1:2751,2\n2555#1:2753,3\n2558#1:2756,2\n2562#1:2758,2\n2645#1:2760,2\n2646#1:2762,3\n2649#1:2765,2\n2653#1:2767,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000`\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0011\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u001a@\u0010\u0000\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u001c\u0010\u0006\u001a\u0018\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00010\u0007\u00a2\u0006\u0002\u0008\t\u00a2\u0006\u0002\u0008\nH\u0087\u0008\u00a2\u0006\u0002\u0010\u000b\u001a\u001b\u0010\u000c\u001a\u00020\r2\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u000fH\u0001\u00a2\u0006\u0002\u0010\u0010\u001a\u0018\u0010\u0015\u001a\u00020\u00052\u0006\u0010\u0016\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u0005H\u0007\u001a \u0010\u0015\u001a\u00020\u00052\u0006\u0010\u0016\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u0005H\u0007\u001a!\u0010\u0015\u001a\u00020\u00052\u0012\u0010\u0019\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00050\u001a\"\u00020\u0005H\u0007\u00a2\u0006\u0002\u0010\u001b\u001a\u0018\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u0016\u001a\u00020\u001d2\u0006\u0010\u0017\u001a\u00020\u001dH\u0007\u001a \u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u0016\u001a\u00020\u001d2\u0006\u0010\u0017\u001a\u00020\u001d2\u0006\u0010\u0018\u001a\u00020\u001dH\u0007\u001a!\u0010\u001c\u001a\u00020\u001d2\u0012\u0010\u0019\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u001d0\u001a\"\u00020\u001dH\u0007\u00a2\u0006\u0002\u0010\u001e\u001aR\u0010\u001f\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010 *\u0012\u0012\u0004\u0012\u0002H 0!j\u0008\u0012\u0004\u0012\u0002H `\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020$2\u0012\u0010&\u001a\u000e\u0012\u0004\u0012\u0002H \u0012\u0004\u0012\u00020\u00010\u0007H\u0082\u0008\u0082\u0002\u0008\n\u0006\u0008\u0001\u0012\u0002\u0010\u0003\u001aR\u0010\'\u001a\u00020$\"\u0004\u0008\u0000\u0010 *\u0012\u0012\u0004\u0012\u0002H 0!j\u0008\u0012\u0004\u0012\u0002H `\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020$2\u0012\u0010(\u001a\u000e\u0012\u0004\u0012\u0002H \u0012\u0004\u0012\u00020$0\u0007H\u0082\u0008\u0082\u0002\u0008\n\u0006\u0008\u0001\u0012\u0002\u0010\u0003\"\u0014\u0010\u0011\u001a\u00020\u0012X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006)"
    }
    d2 = {
        "FlexBox",
        "",
        "modifier",
        "Landroidx/compose/ui/Modifier;",
        "config",
        "Landroidx/compose/foundation/layout/FlexBoxConfig;",
        "content",
        "Lkotlin/Function1;",
        "Landroidx/compose/foundation/layout/FlexBoxScope;",
        "Landroidx/compose/runtime/Composable;",
        "Lkotlin/ExtensionFunctionType;",
        "(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/FlexBoxConfig;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V",
        "flexMultiContentMeasurePolicy",
        "Landroidx/compose/ui/layout/MeasurePolicy;",
        "flexBoxConfigState",
        "Landroidx/compose/runtime/State;",
        "(Landroidx/compose/runtime/State;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;",
        "DefaultDensity",
        "Landroidx/compose/ui/unit/Density;",
        "getDefaultDensity",
        "()Landroidx/compose/ui/unit/Density;",
        "FlexBoxConfig",
        "first",
        "second",
        "third",
        "configs",
        "",
        "([Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;",
        "FlexConfig",
        "Landroidx/compose/foundation/layout/FlexConfig;",
        "([Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;",
        "fastForEachUntil",
        "T",
        "Ljava/util/ArrayList;",
        "Lkotlin/collections/ArrayList;",
        "fromIndex",
        "",
        "toIndex",
        "action",
        "fastSumBy",
        "selector",
        "foundation-layout"
    }
    k = 0x2
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final DefaultDensity:Landroidx/compose/ui/unit/Density;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 2492
    new-instance v0, Landroidx/compose/foundation/layout/FlexBoxKt$DefaultDensity$1;

    invoke-direct {v0}, Landroidx/compose/foundation/layout/FlexBoxKt$DefaultDensity$1;-><init>()V

    check-cast v0, Landroidx/compose/ui/unit/Density;

    sput-object v0, Landroidx/compose/foundation/layout/FlexBoxKt;->DefaultDensity:Landroidx/compose/ui/unit/Density;

    return-void
.end method

.method public static final FlexBox(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/FlexBoxConfig;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier;",
            "Landroidx/compose/foundation/layout/FlexBoxConfig;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroidx/compose/foundation/layout/FlexBoxScope;",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "II)V"
        }
    .end annotation

    const v0, -0x79de3c0f

    const-string v1, "CC(FlexBox)N(modifier,config,content)138@7604L28,142@7752L65,139@7637L187:FlexBox.kt#2w3rfo"

    .line 138
    invoke-static {p3, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 v0, p5, 0x1

    if-eqz v0, :cond_0

    .line 135
    sget-object p0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast p0, Landroidx/compose/ui/Modifier;

    :cond_0
    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_1

    .line 136
    sget-object p1, Landroidx/compose/foundation/layout/FlexBoxConfig;->Companion:Landroidx/compose/foundation/layout/FlexBoxConfig$Companion;

    check-cast p1, Landroidx/compose/foundation/layout/FlexBoxConfig;

    :cond_1
    shr-int/lit8 p4, p4, 0x3

    and-int/lit8 p5, p4, 0xe

    .line 139
    invoke-static {p1, p3, p5}, Landroidx/compose/runtime/SnapshotStateKt;->rememberUpdatedState(Ljava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/State;

    move-result-object p1

    const/4 p5, 0x0

    .line 143
    invoke-static {p1, p3, p5}, Landroidx/compose/foundation/layout/FlexBoxKt;->flexMultiContentMeasurePolicy(Landroidx/compose/runtime/State;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object p1

    const v0, -0x451e1427

    .line 140
    const-string v1, "CC(Layout)N(content,modifier,measurePolicy)81@3355L27,84@3521L415:Layout.kt#80mrfh"

    .line 2720
    invoke-static {p3, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 2721
    invoke-static {p3, p5}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHashCode(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result p5

    .line 2722
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v0

    .line 2723
    invoke-static {p3, p0}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    .line 2725
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v1

    const v2, -0x20f7d59c

    .line 2724
    const-string v3, "CC(ReusableComposeNode)N(factory,update,content)410@16216L9:Composables.kt#9igjgp"

    .line 2726
    invoke-static {p3, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 2727
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v2

    instance-of v2, v2, Landroidx/compose/runtime/Applier;

    if-nez v2, :cond_2

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 2728
    :cond_2
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 2729
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2730
    invoke-interface {p3, v1}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_0

    .line 2732
    :cond_3
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 2734
    :goto_0
    invoke-static {p3}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v1

    .line 2735
    sget-object v2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    invoke-static {v1, p1, v2}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 2736
    sget-object p1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object p1

    invoke-static {v1, v0, p1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 2737
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object p5, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p5}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object p5

    invoke-static {v1, p1, p5}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 2738
    sget-object p1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getApplyOnDeactivatedNodeAssertion()Lkotlin/jvm/functions/Function1;

    move-result-object p1

    invoke-static {v1, p1}, Landroidx/compose/runtime/Updater;->reconcile-impl(Landroidx/compose/runtime/Composer;Lkotlin/jvm/functions/Function1;)V

    .line 2739
    sget-object p1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object p1

    invoke-static {v1, p0, p1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    const p0, -0x6b7163b5    # -1.4399983E-26f

    .line 2741
    const-string p1, "C141@7715L9:FlexBox.kt#2w3rfo"

    .line 142
    invoke-static {p3, p0, p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object p0, Landroidx/compose/foundation/layout/FlexBoxScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/FlexBoxScopeInstance;

    and-int/lit8 p4, p4, 0x70

    or-int/lit8 p4, p4, 0x6

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p0, p3, p1}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 2742
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 2726
    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 2720
    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 138
    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-void
.end method

.method public static final FlexBoxConfig(Landroidx/compose/foundation/layout/FlexBoxConfig;Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;
    .locals 0

    .line 2512
    invoke-interface {p0, p1}, Landroidx/compose/foundation/layout/FlexBoxConfig;->then(Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0
.end method

.method public static final FlexBoxConfig(Landroidx/compose/foundation/layout/FlexBoxConfig;Landroidx/compose/foundation/layout/FlexBoxConfig;Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;
    .locals 4

    .line 2525
    sget-object v0, Landroidx/compose/foundation/layout/FlexBoxConfig;->Companion:Landroidx/compose/foundation/layout/FlexBoxConfig$Companion;

    if-ne p0, v0, :cond_0

    invoke-static {p1, p2}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexBoxConfig(Landroidx/compose/foundation/layout/FlexBoxConfig;Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0

    .line 2526
    :cond_0
    sget-object v0, Landroidx/compose/foundation/layout/FlexBoxConfig;->Companion:Landroidx/compose/foundation/layout/FlexBoxConfig$Companion;

    if-ne p1, v0, :cond_1

    invoke-static {p0, p2}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexBoxConfig(Landroidx/compose/foundation/layout/FlexBoxConfig;Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0

    .line 2527
    :cond_1
    sget-object v0, Landroidx/compose/foundation/layout/FlexBoxConfig;->Companion:Landroidx/compose/foundation/layout/FlexBoxConfig$Companion;

    if-ne p2, v0, :cond_2

    invoke-static {p0, p1}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexBoxConfig(Landroidx/compose/foundation/layout/FlexBoxConfig;Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0

    .line 2528
    :cond_2
    instance-of v0, p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    const/4 v1, 0x3

    if-eqz v0, :cond_3

    .line 2529
    instance-of v2, p1, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    if-eqz v2, :cond_3

    .line 2530
    instance-of v2, p2, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    if-eqz v2, :cond_3

    .line 2531
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    check-cast p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    check-cast p1, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    check-cast p2, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p2}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexBoxConfig([Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0

    :cond_3
    if-eqz v0, :cond_5

    .line 2532
    instance-of v2, p1, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    if-eqz v2, :cond_4

    .line 2533
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    check-cast p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    check-cast p1, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0, p2}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexBoxConfig([Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0

    .line 2534
    :cond_4
    instance-of v2, p2, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    if-eqz v2, :cond_5

    .line 2535
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    check-cast p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    check-cast p2, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p2}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexBoxConfig([Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0

    .line 2536
    :cond_5
    instance-of v2, p1, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    if-eqz v2, :cond_6

    instance-of v3, p2, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    if-eqz v3, :cond_6

    .line 2537
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    check-cast p1, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    check-cast p2, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p2}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexBoxConfig([Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0

    :cond_6
    if-eqz v0, :cond_7

    .line 2538
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    check-cast p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    invoke-virtual {v0, p2}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexBoxConfig([Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0

    :cond_7
    if-eqz v2, :cond_8

    .line 2539
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    check-cast p1, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0, p2}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexBoxConfig([Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0

    .line 2540
    :cond_8
    instance-of v0, p2, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    if-eqz v0, :cond_9

    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    check-cast p2, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-virtual {p2}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexBoxConfig([Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;

    move-result-object p0

    return-object p0

    .line 2541
    :cond_9
    new-instance v0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    new-array v1, v1, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 p0, 0x1

    aput-object p1, v1, p0

    const/4 p0, 0x2

    aput-object p2, v1, p0

    invoke-direct {v0, v1}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;-><init>([Landroidx/compose/foundation/layout/FlexBoxConfig;)V

    check-cast v0, Landroidx/compose/foundation/layout/FlexBoxConfig;

    return-object v0
.end method

.method public static final varargs FlexBoxConfig([Landroidx/compose/foundation/layout/FlexBoxConfig;)Landroidx/compose/foundation/layout/FlexBoxConfig;
    .locals 7

    .line 2552
    array-length v0, p0

    if-nez v0, :cond_0

    .line 2553
    sget-object p0, Landroidx/compose/foundation/layout/FlexBoxConfig;->Companion:Landroidx/compose/foundation/layout/FlexBoxConfig$Companion;

    check-cast p0, Landroidx/compose/foundation/layout/FlexBoxConfig;

    return-object p0

    .line 2751
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_a

    aget-object v3, p0, v2

    .line 2554
    sget-object v4, Landroidx/compose/foundation/layout/FlexBoxConfig;->Companion:Landroidx/compose/foundation/layout/FlexBoxConfig$Companion;

    if-ne v3, v4, :cond_9

    .line 2754
    array-length v0, p0

    move v2, v1

    move v3, v2

    :goto_1
    if-ge v2, v0, :cond_2

    aget-object v4, p0, v2

    .line 2555
    sget-object v5, Landroidx/compose/foundation/layout/FlexBoxConfig;->Companion:Landroidx/compose/foundation/layout/FlexBoxConfig$Companion;

    if-eq v4, v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    if-eqz v3, :cond_8

    const/4 v0, 0x1

    if-eq v3, v0, :cond_5

    .line 2560
    new-array v0, v3, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    .line 2758
    array-length v2, p0

    move v4, v1

    :goto_2
    if-ge v1, v2, :cond_4

    aget-object v5, p0, v1

    .line 2563
    sget-object v6, Landroidx/compose/foundation/layout/FlexBoxConfig;->Companion:Landroidx/compose/foundation/layout/FlexBoxConfig$Companion;

    if-eq v5, v6, :cond_3

    add-int/lit8 v6, v4, 0x1

    .line 2564
    aput-object v5, v0, v4

    move v4, v6

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 2568
    :cond_4
    new-instance p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-direct {p0, v0}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;-><init>([Landroidx/compose/foundation/layout/FlexBoxConfig;)V

    check-cast p0, Landroidx/compose/foundation/layout/FlexBoxConfig;

    return-object p0

    .line 2756
    :cond_5
    array-length v0, p0

    :goto_3
    if-ge v1, v0, :cond_7

    aget-object v2, p0, v1

    .line 2558
    sget-object v3, Landroidx/compose/foundation/layout/FlexBoxConfig;->Companion:Landroidx/compose/foundation/layout/FlexBoxConfig$Companion;

    if-eq v2, v3, :cond_6

    return-object v2

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 2757
    :cond_7
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string v0, "Array contains no element matching the predicate."

    invoke-direct {p0, v0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2557
    :cond_8
    sget-object p0, Landroidx/compose/foundation/layout/FlexBoxConfig;->Companion:Landroidx/compose/foundation/layout/FlexBoxConfig$Companion;

    check-cast p0, Landroidx/compose/foundation/layout/FlexBoxConfig;

    return-object p0

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2572
    :cond_a
    new-instance v0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    array-length v1, p0

    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-direct {v0, p0}, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;-><init>([Landroidx/compose/foundation/layout/FlexBoxConfig;)V

    check-cast v0, Landroidx/compose/foundation/layout/FlexBoxConfig;

    return-object v0
.end method

.method public static final FlexConfig(Landroidx/compose/foundation/layout/FlexConfig;Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;
    .locals 0

    .line 2607
    invoke-interface {p0, p1}, Landroidx/compose/foundation/layout/FlexConfig;->then(Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0
.end method

.method public static final FlexConfig(Landroidx/compose/foundation/layout/FlexConfig;Landroidx/compose/foundation/layout/FlexConfig;Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;
    .locals 4

    .line 2616
    sget-object v0, Landroidx/compose/foundation/layout/FlexConfig;->Companion:Landroidx/compose/foundation/layout/FlexConfig$Companion;

    if-ne p0, v0, :cond_0

    invoke-static {p1, p2}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexConfig(Landroidx/compose/foundation/layout/FlexConfig;Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0

    .line 2617
    :cond_0
    sget-object v0, Landroidx/compose/foundation/layout/FlexConfig;->Companion:Landroidx/compose/foundation/layout/FlexConfig$Companion;

    if-ne p1, v0, :cond_1

    invoke-static {p0, p2}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexConfig(Landroidx/compose/foundation/layout/FlexConfig;Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0

    .line 2618
    :cond_1
    sget-object v0, Landroidx/compose/foundation/layout/FlexConfig;->Companion:Landroidx/compose/foundation/layout/FlexConfig$Companion;

    if-ne p2, v0, :cond_2

    invoke-static {p0, p1}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexConfig(Landroidx/compose/foundation/layout/FlexConfig;Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0

    .line 2619
    :cond_2
    instance-of v0, p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    const/4 v1, 0x3

    if-eqz v0, :cond_3

    .line 2620
    instance-of v2, p1, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    if-eqz v2, :cond_3

    .line 2621
    instance-of v2, p2, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    if-eqz v2, :cond_3

    .line 2622
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    check-cast p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    check-cast p1, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    check-cast p2, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p2}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexConfig([Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0

    :cond_3
    if-eqz v0, :cond_5

    .line 2623
    instance-of v2, p1, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    if-eqz v2, :cond_4

    .line 2624
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    check-cast p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    check-cast p1, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0, p2}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexConfig([Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0

    .line 2625
    :cond_4
    instance-of v2, p2, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    if-eqz v2, :cond_5

    .line 2626
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    check-cast p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    check-cast p2, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p2}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexConfig([Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0

    .line 2627
    :cond_5
    instance-of v2, p1, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    if-eqz v2, :cond_6

    instance-of v3, p2, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    if-eqz v3, :cond_6

    .line 2628
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    check-cast p1, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    check-cast p2, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p2}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexConfig([Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0

    :cond_6
    if-eqz v0, :cond_7

    .line 2629
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    check-cast p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    invoke-virtual {v0, p2}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexConfig([Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0

    :cond_7
    if-eqz v2, :cond_8

    .line 2630
    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    check-cast p1, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0, p2}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexConfig([Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0

    .line 2631
    :cond_8
    instance-of v0, p2, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    if-eqz v0, :cond_9

    new-instance v0, Lkotlin/jvm/internal/SpreadBuilder;

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/SpreadBuilder;-><init>(I)V

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lkotlin/jvm/internal/SpreadBuilder;->add(Ljava/lang/Object;)V

    check-cast p2, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-virtual {p2}, Landroidx/compose/foundation/layout/CombinedFlexConfig;->getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lkotlin/jvm/internal/SpreadBuilder;->size()I

    move-result p0

    new-array p0, p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-virtual {v0, p0}, Lkotlin/jvm/internal/SpreadBuilder;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-static {p0}, Landroidx/compose/foundation/layout/FlexBoxKt;->FlexConfig([Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;

    move-result-object p0

    return-object p0

    .line 2632
    :cond_9
    new-instance v0, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    new-array v1, v1, [Landroidx/compose/foundation/layout/FlexConfig;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 p0, 0x1

    aput-object p1, v1, p0

    const/4 p0, 0x2

    aput-object p2, v1, p0

    invoke-direct {v0, v1}, Landroidx/compose/foundation/layout/CombinedFlexConfig;-><init>([Landroidx/compose/foundation/layout/FlexConfig;)V

    check-cast v0, Landroidx/compose/foundation/layout/FlexConfig;

    return-object v0
.end method

.method public static final varargs FlexConfig([Landroidx/compose/foundation/layout/FlexConfig;)Landroidx/compose/foundation/layout/FlexConfig;
    .locals 7

    .line 2643
    array-length v0, p0

    if-nez v0, :cond_0

    .line 2644
    sget-object p0, Landroidx/compose/foundation/layout/FlexConfig;->Companion:Landroidx/compose/foundation/layout/FlexConfig$Companion;

    check-cast p0, Landroidx/compose/foundation/layout/FlexConfig;

    return-object p0

    .line 2760
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_a

    aget-object v3, p0, v2

    .line 2645
    sget-object v4, Landroidx/compose/foundation/layout/FlexConfig;->Companion:Landroidx/compose/foundation/layout/FlexConfig$Companion;

    if-ne v3, v4, :cond_9

    .line 2763
    array-length v0, p0

    move v2, v1

    move v3, v2

    :goto_1
    if-ge v2, v0, :cond_2

    aget-object v4, p0, v2

    .line 2646
    sget-object v5, Landroidx/compose/foundation/layout/FlexConfig;->Companion:Landroidx/compose/foundation/layout/FlexConfig$Companion;

    if-eq v4, v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    if-eqz v3, :cond_8

    const/4 v0, 0x1

    if-eq v3, v0, :cond_5

    .line 2651
    new-array v0, v3, [Landroidx/compose/foundation/layout/FlexConfig;

    .line 2767
    array-length v2, p0

    move v4, v1

    :goto_2
    if-ge v1, v2, :cond_4

    aget-object v5, p0, v1

    .line 2654
    sget-object v6, Landroidx/compose/foundation/layout/FlexConfig;->Companion:Landroidx/compose/foundation/layout/FlexConfig$Companion;

    if-eq v5, v6, :cond_3

    add-int/lit8 v6, v4, 0x1

    .line 2655
    aput-object v5, v0, v4

    move v4, v6

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 2658
    :cond_4
    new-instance p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-direct {p0, v0}, Landroidx/compose/foundation/layout/CombinedFlexConfig;-><init>([Landroidx/compose/foundation/layout/FlexConfig;)V

    check-cast p0, Landroidx/compose/foundation/layout/FlexConfig;

    return-object p0

    .line 2765
    :cond_5
    array-length v0, p0

    :goto_3
    if-ge v1, v0, :cond_7

    aget-object v2, p0, v1

    .line 2649
    sget-object v3, Landroidx/compose/foundation/layout/FlexConfig;->Companion:Landroidx/compose/foundation/layout/FlexConfig$Companion;

    if-eq v2, v3, :cond_6

    return-object v2

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 2766
    :cond_7
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string v0, "Array contains no element matching the predicate."

    invoke-direct {p0, v0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2648
    :cond_8
    sget-object p0, Landroidx/compose/foundation/layout/FlexConfig;->Companion:Landroidx/compose/foundation/layout/FlexConfig$Companion;

    check-cast p0, Landroidx/compose/foundation/layout/FlexConfig;

    return-object p0

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2662
    :cond_a
    new-instance v0, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    array-length v1, p0

    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroidx/compose/foundation/layout/FlexConfig;

    invoke-direct {v0, p0}, Landroidx/compose/foundation/layout/CombinedFlexConfig;-><init>([Landroidx/compose/foundation/layout/FlexConfig;)V

    check-cast v0, Landroidx/compose/foundation/layout/FlexConfig;

    return-object v0
.end method

.method private static final fastForEachUntil(Ljava/util/ArrayList;IILkotlin/jvm/functions/Function1;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/ArrayList<",
            "TT;>;II",
            "Lkotlin/jvm/functions/Function1<",
            "-TT;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 2694
    const-string v0, "]"

    const-string v1, ") is out of bounds [0, "

    if-ltz p1, :cond_2

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-gt p1, v2, :cond_2

    if-ltz p2, :cond_1

    .line 2697
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-gt p2, v2, :cond_1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2702
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p3, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void

    .line 2698
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "toIndex ("

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2695
    :cond_2
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "fromIndex ("

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static final fastSumBy(Ljava/util/ArrayList;IILkotlin/jvm/functions/Function1;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/ArrayList<",
            "TT;>;II",
            "Lkotlin/jvm/functions/Function1<",
            "-TT;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 2769
    const-string v0, "]"

    const-string v1, ") is out of bounds [0, "

    if-ltz p1, :cond_2

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-gt p1, v2, :cond_2

    if-ltz p2, :cond_1

    .line 2772
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-gt p2, v2, :cond_1

    const/4 v0, 0x0

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2777
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 2716
    invoke-interface {p3, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return v0

    .line 2773
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "toIndex ("

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2770
    :cond_2
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "fromIndex ("

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static final flexMultiContentMeasurePolicy(Landroidx/compose/runtime/State;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "+",
            "Landroidx/compose/foundation/layout/FlexBoxConfig;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "I)",
            "Landroidx/compose/ui/layout/MeasurePolicy;"
        }
    .end annotation

    const-string v0, "C(flexMultiContentMeasurePolicy)N(flexBoxConfigState)157@8149L106:FlexBox.kt#2w3rfo"

    const v1, 0x39239202

    .line 157
    invoke-static {p1, v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    const-string v2, "androidx.compose.foundation.layout.flexMultiContentMeasurePolicy (FlexBox.kt:156)"

    invoke-static {v1, p2, v0, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    const v0, 0x7e8727ac

    const-string v1, "CC(remember):FlexBox.kt#9igjgp"

    .line 158
    invoke-static {p1, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 v0, p2, 0xe

    xor-int/lit8 v0, v0, 0x6

    const/4 v1, 0x4

    if-le v0, v1, :cond_1

    invoke-interface {p1, p0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    and-int/lit8 p2, p2, 0x6

    if-ne p2, v1, :cond_3

    :cond_2
    const/4 p2, 0x1

    goto :goto_0

    :cond_3
    const/4 p2, 0x0

    .line 2745
    :goto_0
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    if-nez p2, :cond_4

    .line 2746
    sget-object p2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p2

    if-ne v0, p2, :cond_5

    .line 159
    :cond_4
    new-instance v0, Landroidx/compose/foundation/layout/FlexBoxMeasurePolicy;

    invoke-direct {v0, p0}, Landroidx/compose/foundation/layout/FlexBoxMeasurePolicy;-><init>(Landroidx/compose/runtime/State;)V

    .line 2748
    invoke-interface {p1, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 158
    :cond_5
    check-cast v0, Landroidx/compose/foundation/layout/FlexBoxMeasurePolicy;

    invoke-static {p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 157
    :cond_6
    invoke-static {p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    check-cast v0, Landroidx/compose/ui/layout/MeasurePolicy;

    return-object v0
.end method

.method public static final getDefaultDensity()Landroidx/compose/ui/unit/Density;
    .locals 1

    .line 2491
    sget-object v0, Landroidx/compose/foundation/layout/FlexBoxKt;->DefaultDensity:Landroidx/compose/ui/unit/Density;

    return-object v0
.end method
