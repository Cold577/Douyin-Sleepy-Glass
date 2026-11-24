.class public final Landroidx/compose/foundation/style/MutableStateFlagSet;
.super Ljava/lang/Object;
.source "StyleState.kt"

# interfaces
.implements Landroidx/compose/runtime/snapshots/StateObject;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStyleState.kt\nKotlin\n*S Kotlin\n*F\n+ 1 StyleState.kt\nandroidx/compose/foundation/style/MutableStateFlagSet\n+ 2 Snapshot.kt\nandroidx/compose/runtime/snapshots/SnapshotKt\n+ 3 Synchronization.android.kt\nandroidx/compose/runtime/platform/Synchronization_androidKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,735:1\n2539#2:736\n2425#2,2:737\n1941#2:739\n2427#2,4:741\n33#3:740\n1#4:745\n*S KotlinDebug\n*F\n+ 1 StyleState.kt\nandroidx/compose/foundation/style/MutableStateFlagSet\n*L\n714#1:736\n718#1:737,2\n718#1:739\n718#1:741,4\n718#1:740\n718#1:745\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0006\u0008\u0001\u0018\u00002\u00020\u0001:\u0001\u0017B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\tH\u0016J\u000e\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0003J\u0016\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u0012J\u0016\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u0003R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u00020\t8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u0018"
    }
    d2 = {
        "Landroidx/compose/foundation/style/MutableStateFlagSet;",
        "Landroidx/compose/runtime/snapshots/StateObject;",
        "flags",
        "",
        "<init>",
        "(I)V",
        "next",
        "Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;",
        "firstStateRecord",
        "Landroidx/compose/runtime/snapshots/StateRecord;",
        "getFirstStateRecord",
        "()Landroidx/compose/runtime/snapshots/StateRecord;",
        "prependStateRecord",
        "",
        "value",
        "getFlags",
        "()I",
        "getFlag",
        "",
        "mask",
        "updateFlag",
        "updateFlags",
        "values",
        "FlagStateStateRecord",
        "foundation"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private next:Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3

    .line 686
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 687
    new-instance v0, Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    sget-object v1, Landroidx/compose/runtime/snapshots/Snapshot;->Companion:Landroidx/compose/runtime/snapshots/Snapshot$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/snapshots/Snapshot$Companion;->getCurrent()Landroidx/compose/runtime/snapshots/Snapshot;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/runtime/snapshots/Snapshot;->getSnapshotId()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, p1}, Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;-><init>(JI)V

    iput-object v0, p0, Landroidx/compose/foundation/style/MutableStateFlagSet;->next:Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    return-void
.end method


# virtual methods
.method public getFirstStateRecord()Landroidx/compose/runtime/snapshots/StateRecord;
    .locals 0

    .line 690
    iget-object p0, p0, Landroidx/compose/foundation/style/MutableStateFlagSet;->next:Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    check-cast p0, Landroidx/compose/runtime/snapshots/StateRecord;

    return-object p0
.end method

.method public final getFlag(I)Z
    .locals 0

    .line 709
    invoke-virtual {p0}, Landroidx/compose/foundation/style/MutableStateFlagSet;->getFlags()I

    move-result p0

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final getFlags()I
    .locals 1

    .line 697
    iget-object v0, p0, Landroidx/compose/foundation/style/MutableStateFlagSet;->next:Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    check-cast v0, Landroidx/compose/runtime/snapshots/StateRecord;

    check-cast p0, Landroidx/compose/runtime/snapshots/StateObject;

    invoke-static {v0, p0}, Landroidx/compose/runtime/snapshots/SnapshotKt;->readable(Landroidx/compose/runtime/snapshots/StateRecord;Landroidx/compose/runtime/snapshots/StateObject;)Landroidx/compose/runtime/snapshots/StateRecord;

    move-result-object p0

    check-cast p0, Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    invoke-virtual {p0}, Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;->getValue()I

    move-result p0

    return p0
.end method

.method public prependStateRecord(Landroidx/compose/runtime/snapshots/StateRecord;)V
    .locals 1

    .line 693
    const-string v0, "null cannot be cast to non-null type androidx.compose.foundation.style.MutableStateFlagSet.FlagStateStateRecord"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    iput-object p1, p0, Landroidx/compose/foundation/style/MutableStateFlagSet;->next:Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    return-void
.end method

.method public final updateFlag(IZ)V
    .locals 0

    if-eqz p2, :cond_0

    move p2, p1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 711
    :goto_0
    invoke-virtual {p0, p1, p2}, Landroidx/compose/foundation/style/MutableStateFlagSet;->updateFlags(II)V

    return-void
.end method

.method public final updateFlags(II)V
    .locals 2

    .line 714
    iget-object v0, p0, Landroidx/compose/foundation/style/MutableStateFlagSet;->next:Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    check-cast v0, Landroidx/compose/runtime/snapshots/StateRecord;

    .line 736
    invoke-static {v0}, Landroidx/compose/runtime/snapshots/SnapshotKt;->current(Landroidx/compose/runtime/snapshots/StateRecord;)Landroidx/compose/runtime/snapshots/StateRecord;

    move-result-object v0

    check-cast v0, Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    .line 715
    invoke-virtual {v0}, Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;->getValue()I

    move-result v0

    not-int p1, p1

    and-int/2addr p1, v0

    or-int/2addr p1, p2

    if-eq v0, p1, :cond_0

    .line 718
    iget-object p2, p0, Landroidx/compose/foundation/style/MutableStateFlagSet;->next:Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    check-cast p2, Landroidx/compose/runtime/snapshots/StateRecord;

    check-cast p0, Landroidx/compose/runtime/snapshots/StateObject;

    .line 739
    invoke-static {}, Landroidx/compose/runtime/snapshots/SnapshotKt;->getLock()Ljava/lang/Object;

    move-result-object v0

    .line 740
    monitor-enter v0

    .line 741
    :try_start_0
    sget-object v1, Landroidx/compose/runtime/snapshots/Snapshot;->Companion:Landroidx/compose/runtime/snapshots/Snapshot$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/snapshots/Snapshot$Companion;->getCurrent()Landroidx/compose/runtime/snapshots/Snapshot;

    move-result-object v1

    .line 742
    invoke-static {p2, p0, v1}, Landroidx/compose/runtime/snapshots/SnapshotKt;->writableRecord(Landroidx/compose/runtime/snapshots/StateRecord;Landroidx/compose/runtime/snapshots/StateObject;Landroidx/compose/runtime/snapshots/Snapshot;)Landroidx/compose/runtime/snapshots/StateRecord;

    move-result-object p2

    check-cast p2, Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;

    .line 718
    invoke-virtual {p2, p1}, Landroidx/compose/foundation/style/MutableStateFlagSet$FlagStateStateRecord;->setValue(I)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 740
    monitor-exit v0

    .line 744
    invoke-static {v1, p0}, Landroidx/compose/runtime/snapshots/SnapshotKt;->notifyWrite(Landroidx/compose/runtime/snapshots/Snapshot;Landroidx/compose/runtime/snapshots/StateObject;)V

    return-void

    :catchall_0
    move-exception p0

    .line 740
    monitor-exit v0

    throw p0

    :cond_0
    return-void
.end method
