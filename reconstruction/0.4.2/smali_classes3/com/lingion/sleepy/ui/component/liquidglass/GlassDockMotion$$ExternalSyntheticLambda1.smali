.class public final synthetic Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda1;->f$0:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    iput p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda1;->f$1:F

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda1;->f$0:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion$$ExternalSyntheticLambda1;->f$1:F

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v0, p0, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->advanceFrame$lambda$0(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;FD)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
