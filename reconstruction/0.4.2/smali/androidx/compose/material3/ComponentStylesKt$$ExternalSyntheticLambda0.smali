.class public final synthetic Landroidx/compose/material3/ComponentStylesKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Landroidx/compose/material3/ComponentStyle;

.field public final synthetic f$1:Landroidx/compose/material3/StyleResolver;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/material3/ComponentStyle;Landroidx/compose/material3/StyleResolver;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/ComponentStylesKt$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/material3/ComponentStyle;

    iput-object p2, p0, Landroidx/compose/material3/ComponentStylesKt$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/material3/StyleResolver;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/compose/material3/ComponentStylesKt$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/material3/ComponentStyle;

    iget-object p0, p0, Landroidx/compose/material3/ComponentStylesKt$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/material3/StyleResolver;

    invoke-static {v0, p0}, Landroidx/compose/material3/ComponentStylesKt;->resolve$lambda$0(Landroidx/compose/material3/ComponentStyle;Landroidx/compose/material3/StyleResolver;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
