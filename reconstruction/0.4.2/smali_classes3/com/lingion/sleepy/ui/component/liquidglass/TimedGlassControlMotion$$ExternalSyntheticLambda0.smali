.class public final synthetic Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;


# direct methods
.method public synthetic constructor <init>(FLcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda0;->f$0:F

    iput-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda0;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda0;->f$0:F

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda0;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v0, p0, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->advanceFrame$lambda$0(FLcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;D)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
