.class public final Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;
.super Ljava/lang/Object;
.source "BasicSecureTextField.android.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBasicSecureTextField.android.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BasicSecureTextField.android.kt\nandroidx/compose/foundation/text/BasicSecureTextField_androidKt\n+ 2 CompositionLocal.kt\nandroidx/compose/runtime/CompositionLocal\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 4 Effects.kt\nandroidx/compose/runtime/DisposableEffectScope\n+ 5 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,241:1\n75#2:242\n75#2:243\n1047#3,6:244\n1047#3,6:250\n1047#3,6:256\n1047#3,6:262\n202#4,5:268\n85#5:273\n117#5,2:274\n*S KotlinDebug\n*F\n+ 1 BasicSecureTextField.android.kt\nandroidx/compose/foundation/text/BasicSecureTextField_androidKt\n*L\n153#1:242\n154#1:243\n155#1:244,6\n157#1:250,6\n168#1:256,6\n170#1:262,6\n178#1:268,5\n157#1:273\n157#1:274,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u0008\u0010\u0011\u001a\u00020\u0012H\u0001\u001a\r\u0010\u0013\u001a\u00020\u0014H\u0001\u00a2\u0006\u0002\u0010\u0015\u001a\u001d\u0010\u0016\u001a\u00020\u0012*\u00020\u00042\u000e\u0008\u0004\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u0018H\u0082\u0008\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u0019\u0010\u0002\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"0\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\n0\u00088\u0000@\u0000X\u0081\u000e\u00a2\u0006\u0014\n\u0000\u0012\u0004\u0008\u000b\u0010\u000c\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u0019\u00b2\u0006\n\u0010\u001a\u001a\u00020\u0014X\u008a\u008e\u0002"
    }
    d2 = {
        "TAG",
        "",
        "LocalTextFieldContentObserverRegistrationExecutor",
        "Landroidx/compose/runtime/ProvidableCompositionLocal;",
        "Ljava/util/concurrent/Executor;",
        "getLocalTextFieldContentObserverRegistrationExecutor",
        "()Landroidx/compose/runtime/ProvidableCompositionLocal;",
        "passwordVisibilitySettingFactory",
        "Lkotlin/Function1;",
        "Landroid/content/Context;",
        "Landroidx/compose/foundation/text/PasswordVisibilitySetting;",
        "getPasswordVisibilitySettingFactory$annotations",
        "()V",
        "getPasswordVisibilitySettingFactory",
        "()Lkotlin/jvm/functions/Function1;",
        "setPasswordVisibilitySettingFactory",
        "(Lkotlin/jvm/functions/Function1;)V",
        "resetPasswordVisibilitySettingFactory",
        "",
        "rememberPlatformPasswordVisibilitySettingsState",
        "Landroidx/compose/foundation/text/SplitVisibilitySettings;",
        "(Landroidx/compose/runtime/Composer;I)I",
        "tryExecute",
        "block",
        "Lkotlin/Function0;",
        "foundation",
        "splitSettings"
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
.field private static final LocalTextFieldContentObserverRegistrationExecutor:Landroidx/compose/runtime/ProvidableCompositionLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/ProvidableCompositionLocal<",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "BasicSecureTextField"

.field private static passwordVisibilitySettingFactory:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/content/Context;",
            "+",
            "Landroidx/compose/foundation/text/PasswordVisibilitySetting;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$RCgcq3h0tvrVWzsftwECdpCdSko(Landroidx/compose/foundation/text/PasswordVisibilitySetting;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->rememberPlatformPasswordVisibilitySettingsState$lambda$5$0$0(Landroidx/compose/foundation/text/PasswordVisibilitySetting;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fh3-KW6RpjceWU6lrmkhteLL1Z8(Landroidx/compose/foundation/text/RegistrationToken;Landroidx/compose/foundation/text/PasswordVisibilitySetting;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->rememberPlatformPasswordVisibilitySettingsState$lambda$5$0(Landroidx/compose/foundation/text/RegistrationToken;Landroidx/compose/foundation/text/PasswordVisibilitySetting;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 54
    new-instance v0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Landroidx/compose/runtime/CompositionLocalKt;->staticCompositionLocalOf(Lkotlin/jvm/functions/Function0;)Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    sput-object v0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->LocalTextFieldContentObserverRegistrationExecutor:Landroidx/compose/runtime/ProvidableCompositionLocal;

    .line 128
    new-instance v0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->passwordVisibilitySettingFactory:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method static final LocalTextFieldContentObserverRegistrationExecutor$lambda$0()Ljava/util/concurrent/Executor;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static final getLocalTextFieldContentObserverRegistrationExecutor()Landroidx/compose/runtime/ProvidableCompositionLocal;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/runtime/ProvidableCompositionLocal<",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation

    .line 54
    sget-object v0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->LocalTextFieldContentObserverRegistrationExecutor:Landroidx/compose/runtime/ProvidableCompositionLocal;

    return-object v0
.end method

.method public static final getPasswordVisibilitySettingFactory()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Landroid/content/Context;",
            "Landroidx/compose/foundation/text/PasswordVisibilitySetting;",
            ">;"
        }
    .end annotation

    .line 128
    sget-object v0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->passwordVisibilitySettingFactory:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public static synthetic getPasswordVisibilitySettingFactory$annotations()V
    .locals 0

    return-void
.end method

.method static final passwordVisibilitySettingFactory$lambda$0(Landroid/content/Context;)Landroidx/compose/foundation/text/PasswordVisibilitySetting;
    .locals 2

    .line 129
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x25

    if-lt v0, v1, :cond_0

    .line 130
    new-instance v0, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingApi37;

    invoke-direct {v0, p0}, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingApi37;-><init>(Landroid/content/Context;)V

    check-cast v0, Landroidx/compose/foundation/text/PasswordVisibilitySetting;

    return-object v0

    .line 132
    :cond_0
    new-instance v0, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;

    invoke-direct {v0, p0}, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;-><init>(Landroid/content/Context;)V

    check-cast v0, Landroidx/compose/foundation/text/PasswordVisibilitySetting;

    return-object v0
.end method

.method public static final rememberPlatformPasswordVisibilitySettingsState(Landroidx/compose/runtime/Composer;I)I
    .locals 5

    const-string v0, "C(rememberPlatformPasswordVisibilitySettingsState)152@6024L7,153@6101L7,154@6128L63,156@6225L259,167@6697L50,169@6789L329,169@6753L365:BasicSecureTextField.android.kt#423gt5"

    const v1, 0x7e685bb0

    .line 152
    invoke-static {p0, v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    const-string v2, "androidx.compose.foundation.text.rememberPlatformPasswordVisibilitySettingsState (BasicSecureTextField.android.kt:151)"

    invoke-static {v1, p1, v0, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 153
    :cond_0
    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object p1

    check-cast p1, Landroidx/compose/runtime/CompositionLocal;

    const v0, 0x789c5f52

    .line 242
    const-string v1, "CC(<get-current>):CompositionLocal.kt#9igjgp"

    invoke-static {p0, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p0, p1}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 153
    check-cast p1, Landroid/content/Context;

    .line 154
    sget-object v2, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->LocalTextFieldContentObserverRegistrationExecutor:Landroidx/compose/runtime/ProvidableCompositionLocal;

    check-cast v2, Landroidx/compose/runtime/CompositionLocal;

    .line 243
    invoke-static {p0, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p0, v2}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 154
    check-cast v0, Ljava/util/concurrent/Executor;

    const v1, -0x7a3fb511

    .line 155
    const-string v2, "CC(remember):BasicSecureTextField.android.kt#9igjgp"

    invoke-static {p0, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p0, p1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    .line 244
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v1, :cond_1

    .line 245
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v3, v1, :cond_2

    .line 155
    :cond_1
    sget-object v1, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->passwordVisibilitySettingFactory:Lkotlin/jvm/functions/Function1;

    invoke-interface {v1, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Landroidx/compose/foundation/text/PasswordVisibilitySetting;

    .line 247
    invoke-interface {p0, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 155
    :cond_2
    check-cast v3, Landroidx/compose/foundation/text/PasswordVisibilitySetting;

    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const p1, -0x7a3fa82d

    .line 157
    invoke-static {p0, p1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p0, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result p1

    .line 250
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    if-nez p1, :cond_3

    .line 251
    sget-object p1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p1

    if-ne v1, p1, :cond_4

    .line 160
    :cond_3
    invoke-interface {v3}, Landroidx/compose/foundation/text/PasswordVisibilitySetting;->shouldShowTouchInput()Z

    move-result p1

    .line 161
    invoke-interface {v3}, Landroidx/compose/foundation/text/PasswordVisibilitySetting;->shouldShowPhysicalInput()Z

    move-result v1

    .line 159
    invoke-static {p1, v1}, Landroidx/compose/foundation/text/SplitVisibilitySettings;->constructor-impl(ZZ)I

    move-result p1

    invoke-static {p1}, Landroidx/compose/foundation/text/SplitVisibilitySettings;->box-impl(I)Landroidx/compose/foundation/text/SplitVisibilitySettings;

    move-result-object p1

    const/4 v1, 0x2

    const/4 v4, 0x0

    .line 158
    invoke-static {p1, v4, v1, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v1

    .line 253
    invoke-interface {p0, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 157
    :cond_4
    check-cast v1, Landroidx/compose/runtime/MutableState;

    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const p1, -0x7a3f6dfe

    .line 168
    invoke-static {p0, p1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p0, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result p1

    .line 256
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    if-nez p1, :cond_5

    .line 257
    sget-object p1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p1

    if-ne v4, p1, :cond_6

    .line 168
    :cond_5
    new-instance v4, Landroidx/compose/foundation/text/RegistrationToken;

    invoke-direct {v4, v0}, Landroidx/compose/foundation/text/RegistrationToken;-><init>(Ljava/util/concurrent/Executor;)V

    .line 259
    invoke-interface {p0, v4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 168
    :cond_6
    check-cast v4, Landroidx/compose/foundation/text/RegistrationToken;

    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const p1, -0x7a3f6167

    .line 170
    invoke-static {p0, p1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p0, v4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p1

    invoke-interface {p0, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr p1, v0

    invoke-interface {p0, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr p1, v0

    .line 262
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    if-nez p1, :cond_7

    .line 263
    sget-object p1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p1

    if-ne v0, p1, :cond_8

    .line 170
    :cond_7
    new-instance v0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$$ExternalSyntheticLambda0;

    invoke-direct {v0, v4, v3, v1}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/foundation/text/RegistrationToken;Landroidx/compose/foundation/text/PasswordVisibilitySetting;Landroidx/compose/runtime/MutableState;)V

    .line 265
    invoke-interface {p0, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 170
    :cond_8
    check-cast v0, Lkotlin/jvm/functions/Function1;

    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/4 p1, 0x0

    invoke-static {v4, v0, p0, p1}, Landroidx/compose/runtime/EffectsKt;->DisposableEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    .line 180
    invoke-static {v1}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->rememberPlatformPasswordVisibilitySettingsState$lambda$2(Landroidx/compose/runtime/MutableState;)I

    move-result p1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 152
    :cond_9
    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return p1
.end method

.method private static final rememberPlatformPasswordVisibilitySettingsState$lambda$2(Landroidx/compose/runtime/MutableState;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/foundation/text/SplitVisibilitySettings;",
            ">;)I"
        }
    .end annotation

    .line 157
    check-cast p0, Landroidx/compose/runtime/State;

    .line 273
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/foundation/text/SplitVisibilitySettings;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/SplitVisibilitySettings;->unbox-impl()I

    move-result p0

    return p0
.end method

.method private static final rememberPlatformPasswordVisibilitySettingsState$lambda$3(Landroidx/compose/runtime/MutableState;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/foundation/text/SplitVisibilitySettings;",
            ">;I)V"
        }
    .end annotation

    .line 157
    invoke-static {p1}, Landroidx/compose/foundation/text/SplitVisibilitySettings;->box-impl(I)Landroidx/compose/foundation/text/SplitVisibilitySettings;

    move-result-object p1

    .line 274
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private static final rememberPlatformPasswordVisibilitySettingsState$lambda$5$0(Landroidx/compose/foundation/text/RegistrationToken;Landroidx/compose/foundation/text/PasswordVisibilitySetting;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;
    .locals 0

    .line 171
    new-instance p3, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$$ExternalSyntheticLambda3;

    invoke-direct {p3, p1, p2}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$$ExternalSyntheticLambda3;-><init>(Landroidx/compose/foundation/text/PasswordVisibilitySetting;Landroidx/compose/runtime/MutableState;)V

    invoke-virtual {p0, p1, p3}, Landroidx/compose/foundation/text/RegistrationToken;->register(Landroidx/compose/foundation/text/PasswordVisibilitySetting;Lkotlin/jvm/functions/Function0;)V

    .line 268
    new-instance p1, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$rememberPlatformPasswordVisibilitySettingsState$lambda$5$0$$inlined$onDispose$1;

    invoke-direct {p1, p0}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$rememberPlatformPasswordVisibilitySettingsState$lambda$5$0$$inlined$onDispose$1;-><init>(Landroidx/compose/foundation/text/RegistrationToken;)V

    check-cast p1, Landroidx/compose/runtime/DisposableEffectResult;

    return-object p1
.end method

.method private static final rememberPlatformPasswordVisibilitySettingsState$lambda$5$0$0(Landroidx/compose/foundation/text/PasswordVisibilitySetting;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1

    .line 174
    invoke-interface {p0}, Landroidx/compose/foundation/text/PasswordVisibilitySetting;->shouldShowTouchInput()Z

    move-result v0

    .line 175
    invoke-interface {p0}, Landroidx/compose/foundation/text/PasswordVisibilitySetting;->shouldShowPhysicalInput()Z

    move-result p0

    .line 173
    invoke-static {v0, p0}, Landroidx/compose/foundation/text/SplitVisibilitySettings;->constructor-impl(ZZ)I

    move-result p0

    .line 172
    invoke-static {p1, p0}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->rememberPlatformPasswordVisibilitySettingsState$lambda$3(Landroidx/compose/runtime/MutableState;I)V

    .line 177
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final resetPasswordVisibilitySettingFactory()V
    .locals 1

    .line 142
    new-instance v0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$$ExternalSyntheticLambda4;-><init>()V

    sput-object v0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->passwordVisibilitySettingFactory:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method static final resetPasswordVisibilitySettingFactory$lambda$0(Landroid/content/Context;)Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;
    .locals 2

    .line 143
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x25

    if-lt v0, v1, :cond_0

    .line 144
    new-instance v0, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingApi37;

    invoke-direct {v0, p0}, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingApi37;-><init>(Landroid/content/Context;)V

    check-cast v0, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;

    return-object v0

    .line 146
    :cond_0
    new-instance v0, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;

    invoke-direct {v0, p0}, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public static final setPasswordVisibilitySettingFactory(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/content/Context;",
            "+",
            "Landroidx/compose/foundation/text/PasswordVisibilitySetting;",
            ">;)V"
        }
    .end annotation

    .line 128
    sput-object p0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt;->passwordVisibilitySettingFactory:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method private static final tryExecute(Ljava/util/concurrent/Executor;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 236
    :try_start_0
    new-instance v0, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$tryExecute$1;

    invoke-direct {v0, p1}, Landroidx/compose/foundation/text/BasicSecureTextField_androidKt$tryExecute$1;-><init>(Lkotlin/jvm/functions/Function0;)V

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 238
    :catch_0
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method
