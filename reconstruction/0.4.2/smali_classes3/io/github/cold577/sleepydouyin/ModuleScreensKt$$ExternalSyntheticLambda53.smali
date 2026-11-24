.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda53;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/runtime/MutableIntState;

.field public final synthetic f$1:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda53;->f$0:Landroidx/compose/runtime/MutableIntState;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda53;->f$1:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda53;->f$2:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda53;->f$0:Landroidx/compose/runtime/MutableIntState;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda53;->f$1:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda53;->f$2:Landroidx/compose/runtime/MutableState;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, v1, p0, p1}, Lio/github/cold577/sleepydouyin/ModuleScreensKt;->$r8$lambda$w9hcxgbNJcapJA3LMzhGN6iphXg(Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
