.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:I

.field public final synthetic f$2:Lio/github/cold577/sleepydouyin/ModuleDockItem;

.field public final synthetic f$3:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(IILio/github/cold577/sleepydouyin/ModuleDockItem;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda11;->f$0:I

    iput p2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda11;->f$1:I

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda11;->f$2:Lio/github/cold577/sleepydouyin/ModuleDockItem;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda11;->f$3:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget v0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda11;->f$0:I

    iget v1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda11;->f$1:I

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda11;->f$2:Lio/github/cold577/sleepydouyin/ModuleDockItem;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda11;->f$3:Lkotlin/jvm/functions/Function1;

    check-cast p1, Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;

    invoke-static {v0, v1, v2, p0, p1}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt;->$r8$lambda$LXHIqcX2ob1jIbhnI1LNSgJeolA(IILio/github/cold577/sleepydouyin/ModuleDockItem;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
