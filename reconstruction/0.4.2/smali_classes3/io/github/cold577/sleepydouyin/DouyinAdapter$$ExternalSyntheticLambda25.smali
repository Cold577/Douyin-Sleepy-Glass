.class public final synthetic Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/DouyinAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda25;->f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .locals 0

    .line 0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$$ExternalSyntheticLambda25;->f$0:Lio/github/cold577/sleepydouyin/DouyinAdapter;

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/DouyinAdapter;->drawListener$lambda$0(Lio/github/cold577/sleepydouyin/DouyinAdapter;)Z

    move-result p0

    return p0
.end method
