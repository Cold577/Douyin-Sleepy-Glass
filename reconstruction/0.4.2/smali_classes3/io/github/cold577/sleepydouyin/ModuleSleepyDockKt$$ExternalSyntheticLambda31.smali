.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;

.field public final synthetic f$10:I

.field public final synthetic f$2:J

.field public final synthetic f$3:I

.field public final synthetic f$4:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$5:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$6:Lio/github/cold577/sleepydouyin/DockForeground;

.field public final synthetic f$7:Z

.field public final synthetic f$8:Landroidx/compose/ui/graphics/Color;

.field public final synthetic f$9:I


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;JILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/DockForeground;ZLandroidx/compose/ui/graphics/Color;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$0:Ljava/util/List;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;

    iput-wide p3, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$2:J

    iput p5, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$3:I

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$4:Lkotlin/jvm/functions/Function1;

    iput-object p7, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$5:Lkotlin/jvm/functions/Function1;

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$6:Lio/github/cold577/sleepydouyin/DockForeground;

    iput-boolean p9, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$7:Z

    iput-object p10, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$8:Landroidx/compose/ui/graphics/Color;

    iput p11, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$9:I

    iput p12, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$10:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$0:Ljava/util/List;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$1:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;

    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$2:J

    iget v4, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$3:I

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$4:Lkotlin/jvm/functions/Function1;

    iget-object v6, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$5:Lkotlin/jvm/functions/Function1;

    iget-object v7, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$6:Lio/github/cold577/sleepydouyin/DockForeground;

    iget-boolean v8, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$7:Z

    iget-object v9, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$8:Landroidx/compose/ui/graphics/Color;

    iget v10, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$9:I

    iget v11, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda31;->f$10:I

    move-object v12, p1

    check-cast v12, Landroidx/compose/runtime/Composer;

    move-object/from16 p0, p2

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-static/range {v0 .. v13}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt;->DestinationsRow_dU4d30Q$lambda$2(Ljava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;JILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/DockForeground;ZLandroidx/compose/ui/graphics/Color;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
