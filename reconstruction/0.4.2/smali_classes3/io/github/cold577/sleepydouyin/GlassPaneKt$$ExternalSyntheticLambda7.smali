.class public final synthetic Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lcom/kyant/backdrop/Backdrop;

.field public final synthetic f$2:Ljava/util/Map;

.field public final synthetic f$3:Z

.field public final synthetic f$4:J

.field public final synthetic f$5:Landroid/content/Context;

.field public final synthetic f$6:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

.field public final synthetic f$7:Landroidx/compose/runtime/State;

.field public final synthetic f$8:Landroidx/compose/material3/ColorScheme;


# direct methods
.method public synthetic constructor <init>(ZLcom/kyant/backdrop/Backdrop;Ljava/util/Map;ZJLandroid/content/Context;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Landroidx/compose/runtime/State;Landroidx/compose/material3/ColorScheme;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$0:Z

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$1:Lcom/kyant/backdrop/Backdrop;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$2:Ljava/util/Map;

    iput-boolean p4, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$3:Z

    iput-wide p5, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$4:J

    iput-object p7, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$5:Landroid/content/Context;

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$6:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    iput-object p9, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$7:Landroidx/compose/runtime/State;

    iput-object p10, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$8:Landroidx/compose/material3/ColorScheme;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 0
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$0:Z

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$1:Lcom/kyant/backdrop/Backdrop;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$2:Ljava/util/Map;

    iget-boolean v3, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$3:Z

    iget-wide v4, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$4:J

    iget-object v6, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$5:Landroid/content/Context;

    iget-object v7, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$6:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    iget-object v8, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$7:Landroidx/compose/runtime/State;

    iget-object v9, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda7;->f$8:Landroidx/compose/material3/ColorScheme;

    move-object v10, p1

    check-cast v10, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-static/range {v0 .. v11}, Lio/github/cold577/sleepydouyin/GlassPaneKt;->$r8$lambda$0DG6x-1PFf2X0vnzxk5FVtlwWq4(ZLcom/kyant/backdrop/Backdrop;Ljava/util/Map;ZJLandroid/content/Context;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Landroidx/compose/runtime/State;Landroidx/compose/material3/ColorScheme;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
