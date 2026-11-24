.class public final synthetic Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

.field public final synthetic f$2:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda3;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda3;->f$2:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda3;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda3;->f$2:Ljava/util/Map;

    check-cast p1, Lcom/kyant/backdrop/BackdropEffectScope;

    invoke-static {v0, v1, p0, p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->$r8$lambda$ywR3T8833Dw0XpmclxuDc47LsyQ(Landroid/content/Context;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Ljava/util/Map;Lcom/kyant/backdrop/BackdropEffectScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
