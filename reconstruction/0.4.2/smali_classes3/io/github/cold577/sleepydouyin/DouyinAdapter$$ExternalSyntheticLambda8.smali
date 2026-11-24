.class public final synthetic Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:Landroid/view/ViewGroup;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda8;->f$0:Landroid/view/View;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda8;->f$1:Landroid/view/ViewGroup;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda8;->f$0:Landroid/view/View;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda8;->f$1:Landroid/view/ViewGroup;

    check-cast p1, Landroid/view/SurfaceView;

    invoke-static {v0, p0, p1}, Lio/github/cold577/sleepydouyin/DouyinAdapter;->discover$lambda$22(Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/SurfaceView;)Landroid/view/ViewGroup;

    move-result-object p0

    return-object p0
.end method
