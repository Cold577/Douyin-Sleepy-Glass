.class public final synthetic Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(ZF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda4;->f$0:Z

    iput p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda4;->f$1:F

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda4;->f$0:Z

    iget p0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$$ExternalSyntheticLambda4;->f$1:F

    invoke-static {v0, p0}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->$r8$lambda$mJz8_cBYewaruDSs_XUs4cE0XBY(ZF)Lcom/kyant/backdrop/shadow/Shadow;

    move-result-object p0

    return-object p0
.end method
