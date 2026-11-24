.class public final synthetic Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Landroidx/compose/material3/ColorScheme;

.field public final synthetic f$1:Lio/github/cold577/sleepydouyin/ModuleAppState;

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/material3/ColorScheme;Lio/github/cold577/sleepydouyin/ModuleAppState;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda38;->f$0:Landroidx/compose/material3/ColorScheme;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda38;->f$1:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda38;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda38;->f$0:Landroidx/compose/material3/ColorScheme;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda38;->f$1:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$$ExternalSyntheticLambda38;->f$2:Landroid/content/Context;

    move-object v3, p1

    check-cast v3, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v4, p2

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lio/github/cold577/sleepydouyin/ModuleScreensKt;->HomeScreen$lambda$12(Landroidx/compose/material3/ColorScheme;Lio/github/cold577/sleepydouyin/ModuleAppState;Landroid/content/Context;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
