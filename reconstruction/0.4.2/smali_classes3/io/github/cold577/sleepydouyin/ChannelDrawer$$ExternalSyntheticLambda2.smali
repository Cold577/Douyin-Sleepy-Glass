.class public final synthetic Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:Lio/github/cold577/sleepydouyin/ChannelDrawer;


# direct methods
.method public synthetic constructor <init>(IIIILio/github/cold577/sleepydouyin/ChannelDrawer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;->f$0:I

    iput p2, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;->f$1:I

    iput p3, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;->f$2:I

    iput p4, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;->f$3:I

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;->f$4:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 0
    iget v0, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;->f$0:I

    iget v1, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;->f$1:I

    iget v2, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;->f$2:I

    iget v3, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;->f$3:I

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$$ExternalSyntheticLambda2;->f$4:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    move-object v5, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->toggle$lambda$5(IIIILio/github/cold577/sleepydouyin/ChannelDrawer;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method
