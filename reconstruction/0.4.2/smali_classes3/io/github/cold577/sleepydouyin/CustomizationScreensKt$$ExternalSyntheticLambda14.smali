.class public final synthetic Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/ModuleAppState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda14;->f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda14;->f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {p0, p1, p2, p3}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->InteractionSettings$lambda$0(Lio/github/cold577/sleepydouyin/ModuleAppState;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
