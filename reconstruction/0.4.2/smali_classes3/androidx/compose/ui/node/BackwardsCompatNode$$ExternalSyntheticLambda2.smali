.class public final synthetic Landroidx/compose/ui/node/BackwardsCompatNode$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/Modifier$Element;

.field public final synthetic f$1:Landroidx/compose/ui/node/BackwardsCompatNode;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/Modifier$Element;Landroidx/compose/ui/node/BackwardsCompatNode;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/node/BackwardsCompatNode$$ExternalSyntheticLambda2;->f$0:Landroidx/compose/ui/Modifier$Element;

    iput-object p2, p0, Landroidx/compose/ui/node/BackwardsCompatNode$$ExternalSyntheticLambda2;->f$1:Landroidx/compose/ui/node/BackwardsCompatNode;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/compose/ui/node/BackwardsCompatNode$$ExternalSyntheticLambda2;->f$0:Landroidx/compose/ui/Modifier$Element;

    iget-object p0, p0, Landroidx/compose/ui/node/BackwardsCompatNode$$ExternalSyntheticLambda2;->f$1:Landroidx/compose/ui/node/BackwardsCompatNode;

    invoke-static {v0, p0}, Landroidx/compose/ui/node/BackwardsCompatNode;->updateDrawCache$lambda$0(Landroidx/compose/ui/Modifier$Element;Landroidx/compose/ui/node/BackwardsCompatNode;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
