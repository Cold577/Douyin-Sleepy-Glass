.class public final synthetic Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function3;

.field public final synthetic f$2:Landroidx/compose/foundation/layout/ColumnScope;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lkotlin/jvm/functions/Function3;Landroidx/compose/foundation/layout/ColumnScope;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda11;->f$1:Lkotlin/jvm/functions/Function3;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda11;->f$2:Landroidx/compose/foundation/layout/ColumnScope;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda11;->f$1:Lkotlin/jvm/functions/Function3;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$$ExternalSyntheticLambda11;->f$2:Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, v1, p0, p1, p2}, Lio/github/cold577/sleepydouyin/SleepyDialogKt;->$r8$lambda$7i0owQCA7p6kLUB2xIJZcAoeA64(Ljava/lang/String;Lkotlin/jvm/functions/Function3;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
