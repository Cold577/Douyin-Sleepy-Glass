.class public final synthetic Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda1;->f$0:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iput p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda1;->f$1:F

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda1;->f$0:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda1;->f$1:F

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;

    invoke-static {v0, p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->advanceFrame$lambda$1(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;FLcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
