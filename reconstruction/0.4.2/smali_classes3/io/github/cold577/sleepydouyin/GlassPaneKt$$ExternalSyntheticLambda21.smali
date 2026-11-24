.class public final synthetic Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Landroidx/compose/runtime/State;

.field public final synthetic f$1:Landroidx/compose/runtime/State;

.field public final synthetic f$2:Lio/github/cold577/sleepydouyin/PaneDockSpec;

.field public final synthetic f$3:Lcom/kyant/backdrop/Backdrop;

.field public final synthetic f$4:Landroidx/compose/material3/ColorScheme;

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lio/github/cold577/sleepydouyin/PaneDockSpec;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/material3/ColorScheme;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$0:Landroidx/compose/runtime/State;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$1:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$2:Lio/github/cold577/sleepydouyin/PaneDockSpec;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$3:Lcom/kyant/backdrop/Backdrop;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$4:Landroidx/compose/material3/ColorScheme;

    iput-boolean p6, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$5:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$0:Landroidx/compose/runtime/State;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$1:Landroidx/compose/runtime/State;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$2:Lio/github/cold577/sleepydouyin/PaneDockSpec;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$3:Lcom/kyant/backdrop/Backdrop;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$4:Landroidx/compose/material3/ColorScheme;

    iget-boolean v5, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda21;->f$5:Z

    move-object v6, p1

    check-cast v6, Landroidx/compose/foundation/layout/BoxWithConstraintsScope;

    move-object v7, p2

    check-cast v7, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static/range {v0 .. v8}, Lio/github/cold577/sleepydouyin/GlassPaneKt;->$r8$lambda$sYxbZdObJ0J6OhICEEkW9KmBlgE(Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lio/github/cold577/sleepydouyin/PaneDockSpec;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/material3/ColorScheme;ZLandroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
