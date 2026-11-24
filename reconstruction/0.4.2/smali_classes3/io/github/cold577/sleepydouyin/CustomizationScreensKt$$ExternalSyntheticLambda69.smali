.class public final synthetic Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda69;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/foundation/layout/ColumnScope;

.field public final synthetic f$1:Lio/github/cold577/sleepydouyin/ModuleAppState;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/foundation/layout/ColumnScope;Lio/github/cold577/sleepydouyin/ModuleAppState;Lkotlin/jvm/functions/Function1;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda69;->f$0:Landroidx/compose/foundation/layout/ColumnScope;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda69;->f$1:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda69;->f$2:Lkotlin/jvm/functions/Function1;

    iput p4, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda69;->f$3:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda69;->f$0:Landroidx/compose/foundation/layout/ColumnScope;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda69;->f$1:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda69;->f$2:Lkotlin/jvm/functions/Function1;

    iget v3, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda69;->f$3:I

    move-object v4, p1

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->TopSettings$lambda$3(Landroidx/compose/foundation/layout/ColumnScope;Lio/github/cold577/sleepydouyin/ModuleAppState;Lkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
