.class public final Lio/github/cold577/sleepydouyin/ModulePressMotionKt;
.super Ljava/lang/Object;
.source "ModulePressMotion.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nModulePressMotion.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModulePressMotion.kt\nio/github/cold577/sleepydouyin/ModulePressMotionKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,31:1\n1047#2,6:32\n1047#2,6:38\n1047#2,6:44\n85#3:50\n*S KotlinDebug\n*F\n+ 1 ModulePressMotion.kt\nio/github/cold577/sleepydouyin/ModulePressMotionKt\n*L\n18#1:32,6\n19#1:38,6\n22#1:44,6\n17#1:50\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a#\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u0001b\u0002\u0008\u0007\u00a2\u0006\u0002\u0010\u0006\u00a8\u0006\u0008\u00b2\u0006\n\u0010\t\u001a\u00020\u0005X\u008a\u0084\u0002"
    }
    d2 = {
        "rememberGlassPressMotion",
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;",
        "interaction",
        "Landroidx/compose/foundation/interaction/InteractionSource;",
        "enabled",
        "",
        "(Landroidx/compose/foundation/interaction/InteractionSource;ZLandroidx/compose/runtime/Composer;II)Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;",
        "Landroidx/compose/runtime/Composable;",
        "douyin-module",
        "pressed"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final synthetic access$rememberGlassPressMotion$lambda$0(Landroidx/compose/runtime/State;)Z
    .locals 0

    .line 1
    invoke-static {p0}, Lio/github/cold577/sleepydouyin/ModulePressMotionKt;->rememberGlassPressMotion$lambda$0(Landroidx/compose/runtime/State;)Z

    move-result p0

    return p0
.end method

.method public static final rememberGlassPressMotion(Landroidx/compose/foundation/interaction/InteractionSource;ZLandroidx/compose/runtime/Composer;II)Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;
    .locals 9

    const-string v0, "interaction"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "C(rememberGlassPressMotion)N(interaction,enabled)16@841L25,17@884L31,18@953L99,18@920L132,21@1080L274,21@1057L297:ModulePressMotion.kt#6eox3q"

    const v1, -0x497943db

    .line 16
    invoke-static {p2, v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 p4, p4, 0x2

    const/4 v0, 0x1

    if-eqz p4, :cond_0

    move p1, v0

    :cond_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p4

    if-eqz p4, :cond_1

    const/4 p4, -0x1

    const-string v2, "io.github.cold577.sleepydouyin.rememberGlassPressMotion (ModulePressMotion.kt:15)"

    invoke-static {v1, p3, p4, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_1
    and-int/lit8 p4, p3, 0xe

    .line 17
    invoke-static {p0, p2, p4}, Landroidx/compose/foundation/interaction/PressInteractionKt;->collectIsPressedAsState(Landroidx/compose/foundation/interaction/InteractionSource;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/State;

    move-result-object p0

    const p4, 0x2fc85d84

    .line 18
    const-string v1, "CC(remember):ModulePressMotion.kt#9igjgp"

    invoke-static {p2, p4, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 32
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p4

    .line 33
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-ne p4, v2, :cond_2

    .line 18
    new-instance p4, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;

    invoke-direct {p4, v3, v0, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;-><init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 35
    invoke-interface {p2, p4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 18
    :cond_2
    check-cast p4, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 19
    invoke-static {p0}, Lio/github/cold577/sleepydouyin/ModulePressMotionKt;->rememberGlassPressMotion$lambda$0(Landroidx/compose/runtime/State;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const v6, 0x2fc86668

    invoke-static {p2, v6, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 v6, p3, 0x70

    xor-int/lit8 v7, v6, 0x30

    const/16 v8, 0x20

    if-le v7, v8, :cond_3

    invoke-interface {p2, p1}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v7

    if-nez v7, :cond_4

    :cond_3
    and-int/lit8 p3, p3, 0x30

    if-eq p3, v8, :cond_4

    move v0, v3

    :cond_4
    invoke-interface {p2, p4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p3

    or-int/2addr v0, p3

    invoke-interface {p2, p0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result p3

    or-int/2addr v0, p3

    .line 38
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p3

    if-nez v0, :cond_5

    .line 39
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne p3, v0, :cond_6

    .line 19
    :cond_5
    new-instance p3, Lio/github/cold577/sleepydouyin/ModulePressMotionKt$rememberGlassPressMotion$1$1;

    invoke-direct {p3, p1, p4, p0, v4}, Lio/github/cold577/sleepydouyin/ModulePressMotionKt$rememberGlassPressMotion$1$1;-><init>(ZLcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast p3, Lkotlin/jvm/functions/Function2;

    .line 41
    invoke-interface {p2, p3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 19
    :cond_6
    check-cast p3, Lkotlin/jvm/functions/Function2;

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {v2, v5, p3, p2, v6}, Landroidx/compose/runtime/EffectsKt;->LaunchedEffect(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    const p0, 0x2fc876f7

    .line 22
    invoke-static {p2, p0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p2, p4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p0

    .line 44
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p1

    if-nez p0, :cond_7

    .line 45
    sget-object p0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p0

    if-ne p1, p0, :cond_8

    .line 22
    :cond_7
    new-instance p0, Lio/github/cold577/sleepydouyin/ModulePressMotionKt$rememberGlassPressMotion$2$1;

    invoke-direct {p0, p4, v4}, Lio/github/cold577/sleepydouyin/ModulePressMotionKt$rememberGlassPressMotion$2$1;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;Lkotlin/coroutines/Continuation;)V

    move-object p1, p0

    check-cast p1, Lkotlin/jvm/functions/Function2;

    .line 47
    invoke-interface {p2, p1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 22
    :cond_8
    check-cast p1, Lkotlin/jvm/functions/Function2;

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    sget p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->$stable:I

    invoke-static {p4, p1, p2, p0}, Landroidx/compose/runtime/EffectsKt;->LaunchedEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 16
    :cond_9
    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-object p4
.end method

.method private static final rememberGlassPressMotion$lambda$0(Landroidx/compose/runtime/State;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 50
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
