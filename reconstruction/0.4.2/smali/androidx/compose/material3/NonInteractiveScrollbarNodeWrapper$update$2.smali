.class final Landroidx/compose/material3/NonInteractiveScrollbarNodeWrapper$update$2;
.super Ljava/lang/Object;
.source "Scrollbar.kt"

# interfaces
.implements Landroidx/compose/ui/graphics/ColorProducer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/material3/NonInteractiveScrollbarNodeWrapper;->update-npJfm28(Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;JJFFFZIIFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x530
.end annotation


# instance fields
.field final synthetic $trackColor:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    iput-wide p1, p0, Landroidx/compose/material3/NonInteractiveScrollbarNodeWrapper$update$2;->$trackColor:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke-0d7_KjU()J
    .locals 2

    .line 317
    iget-wide v0, p0, Landroidx/compose/material3/NonInteractiveScrollbarNodeWrapper$update$2;->$trackColor:J

    return-wide v0
.end method
