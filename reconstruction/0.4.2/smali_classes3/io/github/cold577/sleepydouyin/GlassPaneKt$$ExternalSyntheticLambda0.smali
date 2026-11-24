.class public final synthetic Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/PaneDockSpec;

.field public final synthetic f$1:Landroidx/compose/runtime/State;

.field public final synthetic f$2:Landroidx/compose/runtime/State;

.field public final synthetic f$3:Landroidx/compose/material3/ColorScheme;

.field public final synthetic f$4:Z

.field public final synthetic f$5:Lcom/kyant/backdrop/Backdrop;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/PaneDockSpec;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/material3/ColorScheme;ZLcom/kyant/backdrop/Backdrop;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$0:Lio/github/cold577/sleepydouyin/PaneDockSpec;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/material3/ColorScheme;

    iput-boolean p5, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$4:Z

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$5:Lcom/kyant/backdrop/Backdrop;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$0:Lio/github/cold577/sleepydouyin/PaneDockSpec;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/runtime/State;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/runtime/State;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/material3/ColorScheme;

    iget-boolean v4, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$4:Z

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda0;->f$5:Lcom/kyant/backdrop/Backdrop;

    move-object v6, p1

    check-cast v6, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static/range {v0 .. v7}, Lio/github/cold577/sleepydouyin/GlassPaneKt;->$r8$lambda$q9c9dPwcTv9Z5wjqX668l2jalQM(Lio/github/cold577/sleepydouyin/PaneDockSpec;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/material3/ColorScheme;ZLcom/kyant/backdrop/Backdrop;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
