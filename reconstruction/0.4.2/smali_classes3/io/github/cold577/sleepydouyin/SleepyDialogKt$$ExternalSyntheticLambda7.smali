.class public final synthetic Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroid/view/Window;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Landroid/view/Window;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda7;->f$0:Landroid/view/Window;

    iput-boolean p2, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda7;->f$1:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda7;->f$0:Landroid/view/Window;

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda7;->f$1:Z

    check-cast p1, Landroidx/compose/runtime/DisposableEffectScope;

    invoke-static {v0, p0, p1}, Lio/github/cold577/sleepydouyin/SleepyDialogKt;->$r8$lambda$bWHfQgX4I0l0XaoMslgAD3JeFHY(Landroid/view/Window;ZLandroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;

    move-result-object p0

    return-object p0
.end method
