.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

.field public final synthetic f$1:Landroidx/compose/material3/ColorScheme;

.field public final synthetic f$2:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/ModuleAppState;Landroidx/compose/material3/ColorScheme;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;->f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;->f$1:Landroidx/compose/material3/ColorScheme;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;->f$2:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;->f$3:Landroid/content/Context;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;->f$4:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;->f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;->f$1:Landroidx/compose/material3/ColorScheme;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;->f$2:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;->f$3:Landroid/content/Context;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda37;->f$4:Landroidx/compose/runtime/MutableState;

    move-object v5, p1

    check-cast v5, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v6, p2

    check-cast v6, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static/range {v0 .. v7}, Lio/github/cold577/sleepydouyin/ModuleScreensKt;->HomeScreen$lambda$11(Lio/github/cold577/sleepydouyin/ModuleAppState;Landroidx/compose/material3/ColorScheme;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
