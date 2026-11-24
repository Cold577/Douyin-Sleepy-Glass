.class public final synthetic Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/Ref$LongRef;

.field public final synthetic f$1:Landroidx/compose/ui/window/PopupLayout;

.field public final synthetic f$2:Landroidx/compose/ui/unit/IntRect;

.field public final synthetic f$3:J

.field public final synthetic f$4:J


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/Ref$LongRef;Landroidx/compose/ui/window/PopupLayout;Landroidx/compose/ui/unit/IntRect;JJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/internal/Ref$LongRef;

    iput-object p2, p0, Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;->f$1:Landroidx/compose/ui/window/PopupLayout;

    iput-object p3, p0, Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;->f$2:Landroidx/compose/ui/unit/IntRect;

    iput-wide p4, p0, Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;->f$3:J

    iput-wide p6, p0, Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;->f$4:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v1, p0, Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;->f$1:Landroidx/compose/ui/window/PopupLayout;

    iget-object v2, p0, Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;->f$2:Landroidx/compose/ui/unit/IntRect;

    iget-wide v3, p0, Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;->f$3:J

    iget-wide v5, p0, Landroidx/compose/ui/window/PopupLayout$$ExternalSyntheticLambda1;->f$4:J

    invoke-static/range {v0 .. v6}, Landroidx/compose/ui/window/PopupLayout;->updatePosition$lambda$1(Lkotlin/jvm/internal/Ref$LongRef;Landroidx/compose/ui/window/PopupLayout;Landroidx/compose/ui/unit/IntRect;JJ)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
