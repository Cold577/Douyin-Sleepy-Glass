.class public final synthetic Landroidx/compose/ui/focus/FocusOrderModifierKt$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/focus/FocusOrderToProperties;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/focus/FocusOrderToProperties;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/focus/FocusOrderModifierKt$$ExternalSyntheticLambda1;->f$0:Landroidx/compose/ui/focus/FocusOrderToProperties;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Landroidx/compose/ui/focus/FocusOrderModifierKt$$ExternalSyntheticLambda1;->f$0:Landroidx/compose/ui/focus/FocusOrderToProperties;

    check-cast p1, Landroidx/compose/ui/focus/FocusProperties;

    invoke-static {p0, p1}, Landroidx/compose/ui/focus/FocusOrderModifierKt;->focusOrder$lambda$1(Landroidx/compose/ui/focus/FocusOrderToProperties;Landroidx/compose/ui/focus/FocusProperties;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
