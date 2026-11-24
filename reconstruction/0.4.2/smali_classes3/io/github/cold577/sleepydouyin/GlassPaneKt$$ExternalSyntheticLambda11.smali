.class public final synthetic Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:J

.field public final synthetic f$2:Lcom/kyant/backdrop/Backdrop;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

.field public final synthetic f$5:Ljava/util/Map;

.field public final synthetic f$6:Landroidx/compose/runtime/State;

.field public final synthetic f$7:Landroidx/compose/material3/ColorScheme;

.field public final synthetic f$8:Z


# direct methods
.method public synthetic constructor <init>(ZJLcom/kyant/backdrop/Backdrop;Landroid/content/Context;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Ljava/util/Map;Landroidx/compose/runtime/State;Landroidx/compose/material3/ColorScheme;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$0:Z

    iput-wide p2, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$1:J

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$2:Lcom/kyant/backdrop/Backdrop;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$3:Landroid/content/Context;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$4:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    iput-object p7, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$5:Ljava/util/Map;

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$6:Landroidx/compose/runtime/State;

    iput-object p9, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$7:Landroidx/compose/material3/ColorScheme;

    iput-boolean p10, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$8:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 0
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$0:Z

    iget-wide v1, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$1:J

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$2:Lcom/kyant/backdrop/Backdrop;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$3:Landroid/content/Context;

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$4:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    iget-object v6, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$5:Ljava/util/Map;

    iget-object v7, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$6:Landroidx/compose/runtime/State;

    iget-object v8, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$7:Landroidx/compose/material3/ColorScheme;

    iget-boolean v9, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda11;->f$8:Z

    move-object v10, p1

    check-cast v10, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-static/range {v0 .. v11}, Lio/github/cold577/sleepydouyin/GlassPaneKt;->$r8$lambda$Uy-yvCvkcl3v34Yd1rPW9Yizuzs(ZJLcom/kyant/backdrop/Backdrop;Landroid/content/Context;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Ljava/util/Map;Landroidx/compose/runtime/State;Landroidx/compose/material3/ColorScheme;ZLandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
