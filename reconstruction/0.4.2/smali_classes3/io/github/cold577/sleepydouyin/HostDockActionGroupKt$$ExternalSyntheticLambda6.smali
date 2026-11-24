.class public final synthetic Lio/github/cold577/sleepydouyin/HostDockActionGroupKt$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:F

.field public final synthetic f$2:Lcom/kyant/backdrop/Backdrop;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;FLcom/kyant/backdrop/Backdrop;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/HostDockActionGroupKt$$ExternalSyntheticLambda6;->f$0:Ljava/util/List;

    iput p2, p0, Lio/github/cold577/sleepydouyin/HostDockActionGroupKt$$ExternalSyntheticLambda6;->f$1:F

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/HostDockActionGroupKt$$ExternalSyntheticLambda6;->f$2:Lcom/kyant/backdrop/Backdrop;

    iput p4, p0, Lio/github/cold577/sleepydouyin/HostDockActionGroupKt$$ExternalSyntheticLambda6;->f$3:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/HostDockActionGroupKt$$ExternalSyntheticLambda6;->f$0:Ljava/util/List;

    iget v1, p0, Lio/github/cold577/sleepydouyin/HostDockActionGroupKt$$ExternalSyntheticLambda6;->f$1:F

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/HostDockActionGroupKt$$ExternalSyntheticLambda6;->f$2:Lcom/kyant/backdrop/Backdrop;

    iget v3, p0, Lio/github/cold577/sleepydouyin/HostDockActionGroupKt$$ExternalSyntheticLambda6;->f$3:I

    move-object v4, p1

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lio/github/cold577/sleepydouyin/HostDockActionGroupKt;->HostDockActionGroup$lambda$4(Ljava/util/List;FLcom/kyant/backdrop/Backdrop;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
