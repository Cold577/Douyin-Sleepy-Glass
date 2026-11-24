.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

.field public final synthetic f$1:Landroidx/compose/ui/MotionDurationScale;


# direct methods
.method public synthetic constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/ui/MotionDurationScale;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1$$ExternalSyntheticLambda0;->f$0:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/ui/MotionDurationScale;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1$$ExternalSyntheticLambda0;->f$0:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/ui/MotionDurationScale;

    invoke-static {v0, p0}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->invokeSuspend$lambda$0(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/ui/MotionDurationScale;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
