.class public final synthetic Landroidx/compose/ui/graphics/vector/VectorPainterKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function4;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function4;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/graphics/vector/VectorPainterKt$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function4;

    iput-wide p2, p0, Landroidx/compose/ui/graphics/vector/VectorPainterKt$$ExternalSyntheticLambda0;->f$1:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Landroidx/compose/ui/graphics/vector/VectorPainterKt$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function4;

    iget-wide v1, p0, Landroidx/compose/ui/graphics/vector/VectorPainterKt$$ExternalSyntheticLambda0;->f$1:J

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {v0, v1, v2, p1, p0}, Landroidx/compose/ui/graphics/vector/VectorPainterKt;->$r8$lambda$2wv4Cy7Kalrkuha4Uy5n-F0n2aw(Lkotlin/jvm/functions/Function4;JLandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
