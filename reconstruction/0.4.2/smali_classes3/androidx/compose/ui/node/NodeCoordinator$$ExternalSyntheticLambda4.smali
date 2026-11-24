.class public final synthetic Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/node/NodeCoordinator;

.field public final synthetic f$1:Landroidx/compose/ui/Modifier$Node;

.field public final synthetic f$2:Landroidx/compose/ui/node/NodeCoordinator$HitTestSource;

.field public final synthetic f$3:J

.field public final synthetic f$4:Landroidx/compose/ui/node/HitTestResult;

.field public final synthetic f$5:I

.field public final synthetic f$6:Z

.field public final synthetic f$7:F

.field public final synthetic f$8:Z


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/node/NodeCoordinator;Landroidx/compose/ui/Modifier$Node;Landroidx/compose/ui/node/NodeCoordinator$HitTestSource;JLandroidx/compose/ui/node/HitTestResult;IZFZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$0:Landroidx/compose/ui/node/NodeCoordinator;

    iput-object p2, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$1:Landroidx/compose/ui/Modifier$Node;

    iput-object p3, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$2:Landroidx/compose/ui/node/NodeCoordinator$HitTestSource;

    iput-wide p4, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$3:J

    iput-object p6, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$4:Landroidx/compose/ui/node/HitTestResult;

    iput p7, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$5:I

    iput-boolean p8, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$6:Z

    iput p9, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$7:F

    iput-boolean p10, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$8:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 10

    .line 0
    iget-object v0, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$0:Landroidx/compose/ui/node/NodeCoordinator;

    iget-object v1, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$1:Landroidx/compose/ui/Modifier$Node;

    iget-object v2, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$2:Landroidx/compose/ui/node/NodeCoordinator$HitTestSource;

    iget-wide v3, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$3:J

    iget-object v5, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$4:Landroidx/compose/ui/node/HitTestResult;

    iget v6, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$5:I

    iget-boolean v7, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$6:Z

    iget v8, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$7:F

    iget-boolean v9, p0, Landroidx/compose/ui/node/NodeCoordinator$$ExternalSyntheticLambda4;->f$8:Z

    invoke-static/range {v0 .. v9}, Landroidx/compose/ui/node/NodeCoordinator;->outOfBoundsHit_8NAm7pk$lambda$0(Landroidx/compose/ui/node/NodeCoordinator;Landroidx/compose/ui/Modifier$Node;Landroidx/compose/ui/node/NodeCoordinator$HitTestSource;JLandroidx/compose/ui/node/HitTestResult;IZFZ)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
