.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(JLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda26;->f$0:J

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda26;->f$1:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda26;->f$2:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-wide v0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda26;->f$0:J

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda26;->f$1:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda26;->f$2:Landroidx/compose/runtime/MutableState;

    check-cast p1, Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;

    invoke-static {v0, v1, v2, p0, p1}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt;->$r8$lambda$gC4m74ekh1XneoLnTPkKj9jlVrs(JLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
