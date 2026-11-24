.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Landroidx/lifecycle/LifecycleOwner;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableIntState;

.field public final synthetic f$3:Landroidx/compose/runtime/MutableIntState;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Landroidx/lifecycle/LifecycleOwner;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda0;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda0;->f$1:Landroidx/lifecycle/LifecycleOwner;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/runtime/MutableIntState;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/runtime/MutableIntState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda0;->f$0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda0;->f$1:Landroidx/lifecycle/LifecycleOwner;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/runtime/MutableIntState;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/runtime/MutableIntState;

    check-cast p1, Landroidx/compose/runtime/DisposableEffectScope;

    invoke-static {v0, v1, v2, p0, p1}, Lio/github/cold577/sleepydouyin/ModuleAppStateKt;->$r8$lambda$-FOuDorxitIQyebgNH9X-2P9rJ4(Landroid/content/SharedPreferences;Landroidx/lifecycle/LifecycleOwner;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;

    move-result-object p0

    return-object p0
.end method
