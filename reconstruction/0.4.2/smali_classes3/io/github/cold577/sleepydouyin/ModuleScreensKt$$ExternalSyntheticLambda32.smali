.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/animation/core/Animatable;

.field public final synthetic f$1:Z

.field public final synthetic f$10:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$2:Landroidx/compose/material3/ColorScheme;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Landroidx/compose/foundation/ScrollState;

.field public final synthetic f$5:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$6:Z

.field public final synthetic f$7:Lkotlin/Triple;

.field public final synthetic f$8:Lio/github/cold577/sleepydouyin/ModuleAppState;

.field public final synthetic f$9:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/animation/core/Animatable;ZLandroidx/compose/material3/ColorScheme;ZLandroidx/compose/foundation/ScrollState;Landroidx/compose/runtime/MutableState;ZLkotlin/Triple;Lio/github/cold577/sleepydouyin/ModuleAppState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$0:Landroidx/compose/animation/core/Animatable;

    iput-boolean p2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$1:Z

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$2:Landroidx/compose/material3/ColorScheme;

    iput-boolean p4, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$3:Z

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$4:Landroidx/compose/foundation/ScrollState;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$5:Landroidx/compose/runtime/MutableState;

    iput-boolean p7, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$6:Z

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$7:Lkotlin/Triple;

    iput-object p9, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$8:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iput-object p10, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$9:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$10:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$0:Landroidx/compose/animation/core/Animatable;

    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$1:Z

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$2:Landroidx/compose/material3/ColorScheme;

    iget-boolean v3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$3:Z

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$4:Landroidx/compose/foundation/ScrollState;

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$5:Landroidx/compose/runtime/MutableState;

    iget-boolean v6, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$6:Z

    iget-object v7, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$7:Lkotlin/Triple;

    iget-object v8, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$8:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iget-object v9, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$9:Landroidx/compose/runtime/MutableState;

    iget-object v10, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda32;->f$10:Landroidx/compose/runtime/MutableState;

    move-object v11, p1

    check-cast v11, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-static/range {v0 .. v12}, Lio/github/cold577/sleepydouyin/ModuleScreensKt;->$r8$lambda$t-RBCxrf67hOYiiw8fi6bvaGSbw(Landroidx/compose/animation/core/Animatable;ZLandroidx/compose/material3/ColorScheme;ZLandroidx/compose/foundation/ScrollState;Landroidx/compose/runtime/MutableState;ZLkotlin/Triple;Lio/github/cold577/sleepydouyin/ModuleAppState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
