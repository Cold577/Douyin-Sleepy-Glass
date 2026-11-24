.class public final synthetic Landroidx/compose/ui/adaptive/MediaQuery_androidKt$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/adaptive/UiMediaScopeImpl;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/adaptive/UiMediaScopeImpl;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/adaptive/MediaQuery_androidKt$$ExternalSyntheticLambda3;->f$0:Landroidx/compose/ui/adaptive/UiMediaScopeImpl;

    iput-object p2, p0, Landroidx/compose/ui/adaptive/MediaQuery_androidKt$$ExternalSyntheticLambda3;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/compose/ui/adaptive/MediaQuery_androidKt$$ExternalSyntheticLambda3;->f$0:Landroidx/compose/ui/adaptive/UiMediaScopeImpl;

    iget-object p0, p0, Landroidx/compose/ui/adaptive/MediaQuery_androidKt$$ExternalSyntheticLambda3;->f$1:Landroid/view/View;

    invoke-static {v0, p0}, Landroidx/compose/ui/adaptive/MediaQuery_androidKt;->$r8$lambda$7D_wbfLJZCX4fcKzZPaLGhKYPds(Landroidx/compose/ui/adaptive/UiMediaScopeImpl;Landroid/view/View;)V

    return-void
.end method
