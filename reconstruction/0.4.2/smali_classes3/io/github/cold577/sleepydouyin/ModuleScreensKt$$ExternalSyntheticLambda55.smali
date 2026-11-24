.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z

.field public final synthetic f$3:Landroidx/compose/material3/ColorScheme;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/ModuleAppState;ZZLandroidx/compose/material3/ColorScheme;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda55;->f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iput-boolean p2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda55;->f$1:Z

    iput-boolean p3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda55;->f$2:Z

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda55;->f$3:Landroidx/compose/material3/ColorScheme;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda55;->f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda55;->f$1:Z

    iget-boolean v2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda55;->f$2:Z

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda55;->f$3:Landroidx/compose/material3/ColorScheme;

    move-object v4, p1

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lio/github/cold577/sleepydouyin/ModuleScreensKt;->SleepyModuleApp$lambda$1(Lio/github/cold577/sleepydouyin/ModuleAppState;ZZLandroidx/compose/material3/ColorScheme;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
