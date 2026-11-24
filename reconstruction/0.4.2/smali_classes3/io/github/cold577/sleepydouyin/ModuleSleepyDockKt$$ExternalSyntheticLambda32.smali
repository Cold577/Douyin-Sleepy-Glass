.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda32;->f$0:Lkotlin/jvm/functions/Function1;

    iput p2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda32;->f$1:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda32;->f$0:Lkotlin/jvm/functions/Function1;

    iget p0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$$ExternalSyntheticLambda32;->f$1:I

    invoke-static {v0, p0}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt;->$r8$lambda$IFS1TUpkuuAsHS13kLD6V9HRCJU(Lkotlin/jvm/functions/Function1;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
