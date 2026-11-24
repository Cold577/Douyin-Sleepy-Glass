.class public final synthetic Lio/github/cold577/sleepydouyin/ModulePressMotionKt$rememberGlassPressMotion$2$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/MotionDurationScale;

.field public final synthetic f$1:Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/MotionDurationScale;Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModulePressMotionKt$rememberGlassPressMotion$2$1$$ExternalSyntheticLambda1;->f$0:Landroidx/compose/ui/MotionDurationScale;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModulePressMotionKt$rememberGlassPressMotion$2$1$$ExternalSyntheticLambda1;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModulePressMotionKt$rememberGlassPressMotion$2$1$$ExternalSyntheticLambda1;->f$0:Landroidx/compose/ui/MotionDurationScale;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModulePressMotionKt$rememberGlassPressMotion$2$1$$ExternalSyntheticLambda1;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v0, p0, v1, v2}, Lio/github/cold577/sleepydouyin/ModulePressMotionKt$rememberGlassPressMotion$2$1;->invokeSuspend$lambda$1(Landroidx/compose/ui/MotionDurationScale;Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;D)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
