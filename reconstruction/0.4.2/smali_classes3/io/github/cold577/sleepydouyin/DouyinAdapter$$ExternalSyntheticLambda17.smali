.class public final synthetic Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/DouyinAdapter;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda17;->f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;

    iput-boolean p2, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda17;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda17;->f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda17;->f$1:Z

    invoke-static {v0, p0}, Lio/github/cold577/sleepydouyin/DouyinAdapter;->pulse$lambda$0(Lio/github/cold577/sleepydouyin/DouyinAdapter;Z)V

    return-void
.end method
