.class public final synthetic Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/PaneDockSpec;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/PaneDockSpec;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda16;->f$0:Lio/github/cold577/sleepydouyin/PaneDockSpec;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda16;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda16;->f$0:Lio/github/cold577/sleepydouyin/PaneDockSpec;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/GlassPaneKt$$ExternalSyntheticLambda16;->f$1:Ljava/util/List;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p0, p1}, Lio/github/cold577/sleepydouyin/GlassPaneKt;->$r8$lambda$N15BlLu3u9bj6RRbkyBp1VcQAmM(Lio/github/cold577/sleepydouyin/PaneDockSpec;Ljava/util/List;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
