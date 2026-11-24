.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableIntState;


# direct methods
.method public synthetic constructor <init>(ZLcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;Landroidx/compose/runtime/MutableIntState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$$ExternalSyntheticLambda11;->f$0:Z

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$$ExternalSyntheticLambda11;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$$ExternalSyntheticLambda11;->f$2:Landroidx/compose/runtime/MutableIntState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$$ExternalSyntheticLambda11;->f$0:Z

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$$ExternalSyntheticLambda11;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$$ExternalSyntheticLambda11;->f$2:Landroidx/compose/runtime/MutableIntState;

    check-cast p1, Landroidx/compose/ui/unit/Density;

    invoke-static {v0, v1, p0, p1}, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt;->$r8$lambda$94_efO0F0PLIJAmkTCYbNmOK-JI(ZLcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/unit/IntOffset;

    move-result-object p0

    return-object p0
.end method
