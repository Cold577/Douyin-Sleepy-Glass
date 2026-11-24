.class public final synthetic Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/DouyinAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda7;->f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda7;->f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;

    check-cast p1, Landroid/view/SurfaceView;

    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/DouyinAdapter;->discover$lambda$21(Lio/github/cold577/sleepydouyin/DouyinAdapter;Landroid/view/SurfaceView;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
