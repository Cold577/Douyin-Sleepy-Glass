.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/lifecycle/LifecycleEventObserver;


# instance fields
.field public final synthetic f$0:Landroidx/compose/runtime/MutableIntState;

.field public final synthetic f$1:Landroidx/compose/runtime/MutableIntState;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda2;->f$0:Landroidx/compose/runtime/MutableIntState;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda2;->f$1:Landroidx/compose/runtime/MutableIntState;

    return-void
.end method


# virtual methods
.method public final onStateChanged(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda2;->f$0:Landroidx/compose/runtime/MutableIntState;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleAppStateKt$$ExternalSyntheticLambda2;->f$1:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v0, p0, p1, p2}, Lio/github/cold577/sleepydouyin/ModuleAppStateKt;->$r8$lambda$arLlbKopMi7-YGv-84bjeTQqG2M(Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method
