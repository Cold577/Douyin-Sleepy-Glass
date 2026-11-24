.class public final synthetic Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;

.field public final synthetic f$1:Landroidx/compose/material3/ripple/RippleNode;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;Landroidx/compose/material3/ripple/RippleNode;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda2;->f$0:Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;

    iput-object p2, p0, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda2;->f$1:Landroidx/compose/material3/ripple/RippleNode;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda2;->f$0:Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;

    iget-object p0, p0, Landroidx/compose/material3/ripple/RippleNode$$ExternalSyntheticLambda2;->f$1:Landroidx/compose/material3/ripple/RippleNode;

    invoke-static {v0, p0}, Landroidx/compose/material3/ripple/RippleNode;->drawStateLayers$lambda$5(Landroidx/compose/material3/ripple/RippleNodeConfiguration$FocusConfiguration$InsetRing;Landroidx/compose/material3/ripple/RippleNode;)Landroidx/compose/ui/unit/Dp;

    move-result-object p0

    return-object p0
.end method
