.class public final synthetic Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/DouyinAdapter;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda15;->f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;

    iput p2, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda15;->f$1:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda15;->f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;

    iget p0, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda15;->f$1:I

    check-cast p1, Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;

    invoke-static {v0, p0, p1}, Lio/github/cold577/sleepydouyin/DouyinAdapter;->loadSettings$lambda$1(Lio/github/cold577/sleepydouyin/DouyinAdapter;ILio/github/cold577/sleepydouyin/ModuleSettings$Appearance;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
