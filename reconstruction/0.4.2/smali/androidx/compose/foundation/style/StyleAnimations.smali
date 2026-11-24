.class public final Landroidx/compose/foundation/style/StyleAnimations;
.super Ljava/lang/Object;
.source "StyleAnimations.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/foundation/style/StyleAnimations$Entry;,
        Landroidx/compose/foundation/style/StyleAnimations$EntryState;,
        Landroidx/compose/foundation/style/StyleAnimations$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStyleAnimations.kt\nKotlin\n*S Kotlin\n*F\n+ 1 StyleAnimations.kt\nandroidx/compose/foundation/style/StyleAnimations\n+ 2 Synchronization.android.kt\nandroidx/compose/foundation/platform/Synchronization_androidKt\n+ 3 IntObjectMap.kt\nandroidx/collection/IntObjectMap\n+ 4 ScatterMap.kt\nandroidx/collection/ScatterMapKt\n+ 5 StyleProperties.kt\nandroidx/compose/foundation/style/StylePropertiesKt\n+ 6 StyleAnimations.kt\nandroidx/compose/foundation/style/StyleAnimationsKt\n+ 7 IntObjectMap.kt\nandroidx/collection/MutableIntObjectMap\n*L\n1#1,249:1\n26#2,4:250\n32#2:282\n32#2:283\n32#2:284\n32#2:310\n32#2:370\n32#2:396\n382#3,4:254\n354#3,6:258\n364#3,3:265\n367#3,2:269\n370#3,6:275\n386#3:281\n382#3,4:285\n354#3,6:289\n364#3,3:296\n367#3,9:300\n386#3:309\n382#3,4:320\n354#3,6:324\n364#3,3:331\n367#3,9:335\n386#3:344\n382#3,4:345\n354#3,6:349\n364#3,3:356\n367#3,9:360\n386#3:369\n382#3,4:371\n354#3,6:375\n364#3,3:382\n367#3,9:386\n386#3:395\n354#3,6:398\n364#3,3:405\n367#3,2:409\n370#3,6:415\n1399#4:264\n1270#4:268\n1399#4:295\n1270#4:299\n1399#4:330\n1270#4:334\n1399#4:355\n1270#4:359\n1399#4:381\n1270#4:385\n1399#4:404\n1270#4:408\n1838#5:271\n1828#5:272\n1843#5:273\n1830#5:274\n227#6,4:311\n236#6:315\n238#6:316\n231#6,3:317\n747#7:397\n749#7,4:411\n753#7:421\n*S KotlinDebug\n*F\n+ 1 StyleAnimations.kt\nandroidx/compose/foundation/style/StyleAnimations\n*L\n41#1:250,4\n96#1:282\n101#1:283\n107#1:284\n141#1:310\n205#1:370\n216#1:396\n89#1:254,4\n89#1:258,6\n89#1:265,3\n89#1:269,2\n89#1:275,6\n89#1:281\n110#1:285,4\n110#1:289,6\n110#1:296,3\n110#1:300,9\n110#1:309\n178#1:320,4\n178#1:324,6\n178#1:331,3\n178#1:335,9\n178#1:344\n188#1:345,4\n188#1:349,6\n188#1:356,3\n188#1:360,9\n188#1:369\n206#1:371,4\n206#1:375,6\n206#1:382,3\n206#1:386,9\n206#1:395\n217#1:398,6\n217#1:405,3\n217#1:409,2\n217#1:415,6\n89#1:264\n89#1:268\n110#1:295\n110#1:299\n178#1:330\n178#1:334\n188#1:355\n188#1:359\n206#1:381\n206#1:385\n217#1:404\n217#1:408\n90#1:271\n90#1:272\n91#1:273\n91#1:274\n145#1:311,4\n151#1:315\n152#1:316\n145#1:317,3\n217#1:397\n217#1:411,4\n217#1:421\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0005\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0006\u0008\u0001\u0018\u00002\u00020\u0001:\u0002\'(B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\n\u001a\u00020\u000bJ\u0006\u0010\u000c\u001a\u00020\rJ\u0011\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0086\u0008J\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000bJ\u0006\u0010\u0012\u001a\u00020\u0013J`\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u00132\u0014\u0010\u0017\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000f0\u0019\u0018\u00010\u00182\u0014\u0010\u001a\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000f0\u0019\u0018\u00010\u00182\u0014\u0010\u001b\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000f0\u0019\u0018\u00010\u00182\u0006\u0010\u001c\u001a\u00020\u001dJ&\u0010\u001e\u001a\u00020\r2\u0006\u0010\u001f\u001a\u00020\u000b2\u0006\u0010 \u001a\u00020\r2\u000c\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u0019H\u0002J\u0006\u0010\"\u001a\u00020#J\u000e\u0010$\u001a\u00020#2\u0006\u0010\u001c\u001a\u00020\u001dJ\u0006\u0010%\u001a\u00020#J\u0008\u0010&\u001a\u00020#H\u0002R\u0014\u0010\u0004\u001a\u00060\u0001j\u0002`\u0005X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0006R\u0018\u0010\u0007\u001a\u000c\u0012\u0008\u0012\u00060\tR\u00020\u00000\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006)"
    }
    d2 = {
        "Landroidx/compose/foundation/style/StyleAnimations;",
        "",
        "<init>",
        "()V",
        "lock",
        "Landroidx/compose/foundation/platform/SynchronizedObject;",
        "Ljava/lang/Object;",
        "entries",
        "Landroidx/collection/MutableIntObjectMap;",
        "Landroidx/compose/foundation/style/StyleAnimations$Entry;",
        "phaseFlags",
        "",
        "isEmpty",
        "",
        "timeOf",
        "",
        "propertyId",
        "",
        "inFlight",
        "",
        "recordAnimations",
        "animating",
        "changes",
        "toSpecs",
        "Landroidx/collection/IntObjectMap;",
        "Landroidx/compose/animation/core/AnimationSpec;",
        "fromSpecs",
        "previousFromSpecs",
        "node",
        "Landroidx/compose/foundation/style/StyleOuterNode;",
        "recordLocked",
        "id",
        "changed",
        "spec",
        "preRecordLocked",
        "",
        "postRecordLocked",
        "close",
        "cleanupAnimations",
        "EntryState",
        "Entry",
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
.field private entries:Landroidx/collection/MutableIntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableIntObjectMap<",
            "Landroidx/compose/foundation/style/StyleAnimations$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final lock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 250
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object v0, p0, Landroidx/compose/foundation/style/StyleAnimations;->lock:Ljava/lang/Object;

    .line 84
    invoke-static {}, Landroidx/collection/IntObjectMapKt;->mutableIntObjectMapOf()Landroidx/collection/MutableIntObjectMap;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    return-void
.end method

.method public static final synthetic access$cleanupAnimations(Landroidx/compose/foundation/style/StyleAnimations;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Landroidx/compose/foundation/style/StyleAnimations;->cleanupAnimations()V

    return-void
.end method

.method public static final synthetic access$getLock$p(Landroidx/compose/foundation/style/StyleAnimations;)Ljava/lang/Object;
    .locals 0

    .line 39
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleAnimations;->lock:Ljava/lang/Object;

    return-object p0
.end method

.method private final cleanupAnimations()V
    .locals 14

    .line 216
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleAnimations;->lock:Ljava/lang/Object;

    .line 396
    monitor-enter v0

    .line 217
    :try_start_0
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    .line 397
    move-object v1, p0

    check-cast v1, Landroidx/collection/IntObjectMap;

    .line 398
    iget-object v1, v1, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 399
    array-length v2, v1

    add-int/lit8 v2, v2, -0x2

    if-ltz v2, :cond_3

    const/4 v3, 0x0

    move v4, v3

    .line 402
    :goto_0
    aget-wide v5, v1, v4

    not-long v7, v5

    const/4 v9, 0x7

    shl-long/2addr v7, v9

    and-long/2addr v7, v5

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v7, v9

    cmp-long v7, v7, v9

    if-eqz v7, :cond_2

    sub-int v7, v4, v2

    not-int v7, v7

    ushr-int/lit8 v7, v7, 0x1f

    const/16 v8, 0x8

    rsub-int/lit8 v7, v7, 0x8

    move v9, v3

    :goto_1
    if-ge v9, v7, :cond_1

    const-wide/16 v10, 0xff

    and-long/2addr v10, v5

    const-wide/16 v12, 0x80

    cmp-long v10, v10, v12

    if-gez v10, :cond_0

    shl-int/lit8 v10, v4, 0x3

    add-int/2addr v10, v9

    .line 411
    iget-object v11, p0, Landroidx/collection/MutableIntObjectMap;->keys:[I

    aget v11, v11, v10

    iget-object v11, p0, Landroidx/collection/MutableIntObjectMap;->values:[Ljava/lang/Object;

    aget-object v11, v11, v10

    check-cast v11, Landroidx/compose/foundation/style/StyleAnimations$Entry;

    .line 218
    invoke-virtual {v11}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->getState()Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    move-result-object v12

    sget-object v13, Landroidx/compose/foundation/style/StyleAnimations$EntryState;->Interrupted:Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    if-eq v12, v13, :cond_0

    invoke-virtual {v11}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->getAnimation()Landroidx/compose/animation/core/Animatable;

    move-result-object v11

    invoke-virtual {v11}, Landroidx/compose/animation/core/Animatable;->isRunning()Z

    move-result v11

    if-nez v11, :cond_0

    .line 412
    invoke-virtual {p0, v10}, Landroidx/collection/MutableIntObjectMap;->removeValueAt(I)Ljava/lang/Object;

    :cond_0
    shr-long/2addr v5, v8

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    if-ne v7, v8, :cond_3

    :cond_2
    if-eq v4, v2, :cond_3

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 220
    :cond_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 396
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private final recordLocked(IZLandroidx/compose/animation/core/AnimationSpec;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ",
            "Landroidx/compose/animation/core/AnimationSpec<",
            "Ljava/lang/Float;",
            ">;)Z"
        }
    .end annotation

    .line 161
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    invoke-virtual {v0, p1}, Landroidx/collection/MutableIntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/compose/foundation/style/StyleAnimations$Entry;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-nez p2, :cond_0

    .line 163
    invoke-virtual {v0}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->getSpec()Landroidx/compose/animation/core/AnimationSpec;

    move-result-object p0

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 168
    sget-object p0, Landroidx/compose/foundation/style/StyleAnimations$EntryState;->Unchanged:Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    invoke-virtual {v0, p0}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->setState(Landroidx/compose/foundation/style/StyleAnimations$EntryState;)V

    const/4 p0, 0x0

    return p0

    .line 164
    :cond_0
    invoke-virtual {v0, p3}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->setSpec(Landroidx/compose/animation/core/AnimationSpec;)V

    .line 165
    sget-object p0, Landroidx/compose/foundation/style/StyleAnimations$EntryState;->Changed:Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    invoke-virtual {v0, p0}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->setState(Landroidx/compose/foundation/style/StyleAnimations$EntryState;)V

    return v1

    :cond_1
    if-eqz p2, :cond_2

    .line 172
    iget-object p2, p0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    new-instance v0, Landroidx/compose/foundation/style/StyleAnimations$Entry;

    invoke-direct {v0, p0, p3}, Landroidx/compose/foundation/style/StyleAnimations$Entry;-><init>(Landroidx/compose/foundation/style/StyleAnimations;Landroidx/compose/animation/core/AnimationSpec;)V

    invoke-virtual {p2, p1, v0}, Landroidx/collection/MutableIntObjectMap;->set(ILjava/lang/Object;)V

    :cond_2
    return v1
.end method


# virtual methods
.method public final close()V
    .locals 17

    move-object/from16 v0, p0

    .line 205
    iget-object v1, v0, Landroidx/compose/foundation/style/StyleAnimations;->lock:Ljava/lang/Object;

    .line 370
    monitor-enter v1

    .line 206
    :try_start_0
    iget-object v2, v0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    check-cast v2, Landroidx/collection/IntObjectMap;

    .line 371
    iget-object v3, v2, Landroidx/collection/IntObjectMap;->keys:[I

    .line 372
    iget-object v4, v2, Landroidx/collection/IntObjectMap;->values:[Ljava/lang/Object;

    .line 375
    iget-object v2, v2, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 376
    array-length v5, v2

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_3

    const/4 v6, 0x0

    move v7, v6

    .line 379
    :goto_0
    aget-wide v8, v2, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_2

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    move v12, v6

    :goto_1
    if-ge v12, v10, :cond_1

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_0

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    .line 374
    aget v14, v3, v13

    aget-object v13, v4, v13

    check-cast v13, Landroidx/compose/foundation/style/StyleAnimations$Entry;

    .line 206
    invoke-virtual {v13}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->close()V

    :cond_0
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_1
    if-ne v10, v11, :cond_3

    :cond_2
    if-eq v7, v5, :cond_3

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 207
    :cond_3
    iget-object v0, v0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    invoke-virtual {v0}, Landroidx/collection/MutableIntObjectMap;->clear()V

    .line 208
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 370
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final inFlight()J
    .locals 19

    move-object/from16 v0, p0

    .line 107
    iget-object v1, v0, Landroidx/compose/foundation/style/StyleAnimations;->lock:Ljava/lang/Object;

    .line 284
    monitor-enter v1

    .line 110
    :try_start_0
    iget-object v0, v0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    check-cast v0, Landroidx/collection/IntObjectMap;

    .line 285
    iget-object v2, v0, Landroidx/collection/IntObjectMap;->keys:[I

    .line 286
    iget-object v3, v0, Landroidx/collection/IntObjectMap;->values:[Ljava/lang/Object;

    .line 289
    iget-object v0, v0, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 290
    array-length v4, v0

    add-int/lit8 v4, v4, -0x2

    const-wide/16 v5, 0x0

    if-ltz v4, :cond_5

    const/4 v8, 0x0

    .line 293
    :goto_0
    aget-wide v9, v0, v8

    not-long v11, v9

    const/4 v13, 0x7

    shl-long/2addr v11, v13

    and-long/2addr v11, v9

    const-wide v13, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v11, v13

    cmp-long v11, v11, v13

    if-eqz v11, :cond_4

    sub-int v11, v8, v4

    not-int v11, v11

    ushr-int/lit8 v11, v11, 0x1f

    const/16 v12, 0x8

    rsub-int/lit8 v11, v11, 0x8

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v11, :cond_3

    const-wide/16 v14, 0xff

    and-long/2addr v14, v9

    const-wide/16 v16, 0x80

    cmp-long v14, v14, v16

    if-gez v14, :cond_1

    shl-int/lit8 v14, v8, 0x3

    add-int/2addr v14, v13

    .line 288
    aget v15, v2, v14

    aget-object v14, v3, v14

    check-cast v14, Landroidx/compose/foundation/style/StyleAnimations$Entry;

    .line 111
    invoke-virtual {v14}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->getState()Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    move-result-object v7

    move/from16 v16, v12

    sget-object v12, Landroidx/compose/foundation/style/StyleAnimations$EntryState;->Interrupted:Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    if-eq v7, v12, :cond_0

    invoke-virtual {v14}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->getAnimation()Landroidx/compose/animation/core/Animatable;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/compose/animation/core/Animatable;->isRunning()Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v7, :cond_2

    :cond_0
    const-wide/16 v17, 0x1

    shl-long v17, v17, v15

    or-long v5, v5, v17

    goto :goto_2

    :cond_1
    move/from16 v16, v12

    :cond_2
    :goto_2
    shr-long v9, v9, v16

    add-int/lit8 v13, v13, 0x1

    move/from16 v12, v16

    goto :goto_1

    :cond_3
    move v7, v12

    if-ne v11, v7, :cond_5

    :cond_4
    if-eq v8, v4, :cond_5

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 284
    :cond_5
    monitor-exit v1

    return-wide v5

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final isEmpty()Z
    .locals 1

    .line 96
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleAnimations;->lock:Ljava/lang/Object;

    .line 282
    monitor-enter v0

    .line 96
    :try_start_0
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    invoke-virtual {p0}, Landroidx/collection/MutableIntObjectMap;->isEmpty()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 282
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final phaseFlags()I
    .locals 18

    move-object/from16 v0, p0

    .line 89
    iget-object v0, v0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    check-cast v0, Landroidx/collection/IntObjectMap;

    .line 254
    iget-object v1, v0, Landroidx/collection/IntObjectMap;->keys:[I

    .line 255
    iget-object v2, v0, Landroidx/collection/IntObjectMap;->values:[Ljava/lang/Object;

    .line 258
    iget-object v0, v0, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 259
    array-length v3, v0

    add-int/lit8 v3, v3, -0x2

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    if-ltz v3, :cond_5

    move v7, v6

    move v8, v7

    .line 262
    :goto_0
    aget-wide v9, v0, v7

    not-long v11, v9

    const/4 v13, 0x7

    shl-long/2addr v11, v13

    and-long/2addr v11, v9

    const-wide v13, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v11, v13

    cmp-long v11, v11, v13

    if-eqz v11, :cond_3

    sub-int v11, v7, v3

    not-int v11, v11

    ushr-int/lit8 v11, v11, 0x1f

    const/16 v12, 0x8

    rsub-int/lit8 v11, v11, 0x8

    move v13, v6

    :goto_1
    if-ge v13, v11, :cond_2

    const-wide/16 v14, 0xff

    and-long/2addr v14, v9

    const-wide/16 v16, 0x80

    cmp-long v14, v14, v16

    if-gez v14, :cond_1

    shl-int/lit8 v14, v7, 0x3

    add-int/2addr v14, v13

    .line 257
    aget v15, v1, v14

    aget-object v14, v2, v14

    check-cast v14, Landroidx/compose/foundation/style/StyleAnimations$Entry;

    const/16 v14, 0x32

    if-ge v15, v14, :cond_0

    int-to-byte v14, v15

    const-wide/16 v15, 0x1

    shl-long/2addr v15, v14

    or-long/2addr v4, v15

    goto :goto_2

    :cond_0
    add-int/lit8 v15, v15, -0x32

    const/4 v14, 0x1

    shl-int/2addr v14, v15

    or-int/2addr v8, v14

    :cond_1
    :goto_2
    shr-long/2addr v9, v12

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_2
    if-ne v11, v12, :cond_6

    :cond_3
    if-eq v7, v3, :cond_4

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_4
    move v6, v8

    :cond_5
    move v8, v6

    .line 93
    :cond_6
    invoke-static {v8}, Landroidx/compose/foundation/style/StylePropertiesKt;->objectPhaseFlagsOf(I)I

    move-result v0

    invoke-static {v4, v5}, Landroidx/compose/foundation/style/StylePropertiesKt;->primitivePhaseFlagsOf(J)I

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method public final postRecordLocked(Landroidx/compose/foundation/style/StyleOuterNode;)V
    .locals 14

    .line 188
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    check-cast p0, Landroidx/collection/IntObjectMap;

    .line 345
    iget-object v0, p0, Landroidx/collection/IntObjectMap;->keys:[I

    .line 346
    iget-object v1, p0, Landroidx/collection/IntObjectMap;->values:[Ljava/lang/Object;

    .line 349
    iget-object p0, p0, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 350
    array-length v2, p0

    add-int/lit8 v2, v2, -0x2

    if-ltz v2, :cond_5

    const/4 v3, 0x0

    move v4, v3

    .line 353
    :goto_0
    aget-wide v5, p0, v4

    not-long v7, v5

    const/4 v9, 0x7

    shl-long/2addr v7, v9

    and-long/2addr v7, v5

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v7, v9

    cmp-long v7, v7, v9

    if-eqz v7, :cond_4

    sub-int v7, v4, v2

    not-int v7, v7

    ushr-int/lit8 v7, v7, 0x1f

    const/16 v8, 0x8

    rsub-int/lit8 v7, v7, 0x8

    move v9, v3

    :goto_1
    if-ge v9, v7, :cond_3

    const-wide/16 v10, 0xff

    and-long/2addr v10, v5

    const-wide/16 v12, 0x80

    cmp-long v10, v10, v12

    if-gez v10, :cond_2

    shl-int/lit8 v10, v4, 0x3

    add-int/2addr v10, v9

    .line 348
    aget v11, v0, v10

    aget-object v10, v1, v10

    check-cast v10, Landroidx/compose/foundation/style/StyleAnimations$Entry;

    .line 189
    invoke-virtual {v10}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->getState()Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    move-result-object v11

    sget-object v12, Landroidx/compose/foundation/style/StyleAnimations$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v11}, Landroidx/compose/foundation/style/StyleAnimations$EntryState;->ordinal()I

    move-result v11

    aget v11, v12, v11

    const/4 v12, 0x1

    if-eq v11, v12, :cond_1

    const/4 v12, 0x3

    if-eq v11, v12, :cond_0

    const/4 v12, 0x4

    if-ne v11, v12, :cond_2

    .line 194
    sget-object v11, Landroidx/compose/foundation/style/StyleAnimations$EntryState;->Removing:Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    invoke-virtual {v10, v11}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->setState(Landroidx/compose/foundation/style/StyleAnimations$EntryState;)V

    goto :goto_2

    .line 197
    :cond_0
    sget-object v11, Landroidx/compose/foundation/style/StyleAnimations$EntryState;->Interrupted:Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    invoke-virtual {v10, v11}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->setState(Landroidx/compose/foundation/style/StyleAnimations$EntryState;)V

    .line 198
    invoke-virtual {p1}, Landroidx/compose/foundation/style/StyleOuterNode;->getAnimationScope$foundation()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->interrupted(Lkotlinx/coroutines/CoroutineScope;)V

    goto :goto_2

    .line 191
    :cond_1
    invoke-virtual {p1}, Landroidx/compose/foundation/style/StyleOuterNode;->getAnimationScope$foundation()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->animate(Lkotlinx/coroutines/CoroutineScope;)V

    :cond_2
    :goto_2
    shr-long/2addr v5, v8

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_3
    if-ne v7, v8, :cond_5

    :cond_4
    if-eq v4, v2, :cond_5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public final preRecordLocked()V
    .locals 15

    .line 178
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    check-cast p0, Landroidx/collection/IntObjectMap;

    .line 320
    iget-object v0, p0, Landroidx/collection/IntObjectMap;->keys:[I

    .line 321
    iget-object v1, p0, Landroidx/collection/IntObjectMap;->values:[Ljava/lang/Object;

    .line 324
    iget-object p0, p0, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 325
    array-length v2, p0

    const/4 v3, 0x2

    sub-int/2addr v2, v3

    if-ltz v2, :cond_4

    const/4 v4, 0x0

    move v5, v4

    .line 328
    :goto_0
    aget-wide v6, p0, v5

    not-long v8, v6

    const/4 v10, 0x7

    shl-long/2addr v8, v10

    and-long/2addr v8, v6

    const-wide v10, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v8, v10

    cmp-long v8, v8, v10

    if-eqz v8, :cond_3

    sub-int v8, v5, v2

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    const/16 v9, 0x8

    rsub-int/lit8 v8, v8, 0x8

    move v10, v4

    :goto_1
    if-ge v10, v8, :cond_2

    const-wide/16 v11, 0xff

    and-long/2addr v11, v6

    const-wide/16 v13, 0x80

    cmp-long v11, v11, v13

    if-gez v11, :cond_1

    shl-int/lit8 v11, v5, 0x3

    add-int/2addr v11, v10

    .line 323
    aget v12, v0, v11

    aget-object v11, v1, v11

    check-cast v11, Landroidx/compose/foundation/style/StyleAnimations$Entry;

    .line 179
    invoke-virtual {v11}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->getState()Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    move-result-object v12

    sget-object v13, Landroidx/compose/foundation/style/StyleAnimations$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v12}, Landroidx/compose/foundation/style/StyleAnimations$EntryState;->ordinal()I

    move-result v12

    aget v12, v13, v12

    const/4 v13, 0x1

    if-eq v12, v13, :cond_0

    if-eq v12, v3, :cond_0

    const/4 v13, 0x3

    if-ne v12, v13, :cond_1

    .line 182
    :cond_0
    sget-object v12, Landroidx/compose/foundation/style/StyleAnimations$EntryState;->Untouched:Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    invoke-virtual {v11, v12}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->setState(Landroidx/compose/foundation/style/StyleAnimations$EntryState;)V

    :cond_1
    shr-long/2addr v6, v9

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    if-ne v8, v9, :cond_4

    :cond_3
    if-eq v5, v2, :cond_4

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public final recordAnimations(JJLandroidx/collection/IntObjectMap;Landroidx/collection/IntObjectMap;Landroidx/collection/IntObjectMap;Landroidx/compose/foundation/style/StyleOuterNode;)J
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Landroidx/collection/IntObjectMap<",
            "Landroidx/compose/animation/core/AnimationSpec<",
            "Ljava/lang/Float;",
            ">;>;",
            "Landroidx/collection/IntObjectMap<",
            "Landroidx/compose/animation/core/AnimationSpec<",
            "Ljava/lang/Float;",
            ">;>;",
            "Landroidx/collection/IntObjectMap<",
            "Landroidx/compose/animation/core/AnimationSpec<",
            "Ljava/lang/Float;",
            ">;>;",
            "Landroidx/compose/foundation/style/StyleOuterNode;",
            ")J"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    move-object/from16 v3, p7

    .line 141
    iget-object v4, v0, Landroidx/compose/foundation/style/StyleAnimations;->lock:Ljava/lang/Object;

    .line 310
    monitor-enter v4

    .line 142
    :try_start_0
    invoke-virtual {v0}, Landroidx/compose/foundation/style/StyleAnimations;->preRecordLocked()V

    const-wide/16 v5, 0x0

    cmp-long v7, p1, v5

    if-eqz v7, :cond_8

    move-wide/from16 v7, p1

    move-wide v9, v5

    :goto_0
    cmp-long v11, v7, v5

    if-eqz v11, :cond_7

    .line 313
    invoke-static {v7, v8}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v11

    if-eqz v1, :cond_0

    .line 147
    invoke-virtual {v1, v11}, Landroidx/collection/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/compose/animation/core/AnimationSpec;

    if-nez v12, :cond_4

    :cond_0
    const/4 v12, 0x0

    if-eqz v3, :cond_1

    .line 148
    invoke-virtual {v3, v11}, Landroidx/collection/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/compose/animation/core/AnimationSpec;

    goto :goto_1

    :cond_1
    move-object v13, v12

    :goto_1
    if-nez v13, :cond_3

    if-eqz v2, :cond_2

    .line 149
    invoke-virtual {v2, v11}, Landroidx/collection/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/compose/animation/core/AnimationSpec;

    :cond_2
    if-nez v12, :cond_4

    .line 150
    invoke-static {}, Landroidx/compose/foundation/style/ResolvedStyleKt;->getDefaultSpringSpec()Landroidx/compose/animation/core/SpringSpec;

    move-result-object v12

    check-cast v12, Landroidx/compose/animation/core/AnimationSpec;

    goto :goto_2

    :cond_3
    move-object v12, v13

    :cond_4
    :goto_2
    const-wide/16 v13, 0x1

    shl-long/2addr v13, v11

    and-long v15, p3, v13

    cmp-long v15, v15, v5

    if-eqz v15, :cond_5

    const/4 v15, 0x1

    goto :goto_3

    :cond_5
    const/4 v15, 0x0

    .line 152
    :goto_3
    invoke-direct {v0, v11, v15, v12}, Landroidx/compose/foundation/style/StyleAnimations;->recordLocked(IZLandroidx/compose/animation/core/AnimationSpec;)Z

    move-result v11

    if-eqz v11, :cond_6

    or-long/2addr v9, v13

    :cond_6
    xor-long/2addr v7, v13

    goto :goto_0

    :cond_7
    move-wide v5, v9

    :cond_8
    move-object/from16 v1, p8

    .line 155
    invoke-virtual {v0, v1}, Landroidx/compose/foundation/style/StyleAnimations;->postRecordLocked(Landroidx/compose/foundation/style/StyleOuterNode;)V

    .line 156
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 310
    monitor-exit v4

    return-wide v5

    :catchall_0
    move-exception v0

    monitor-exit v4

    throw v0
.end method

.method public final timeOf(B)F
    .locals 0

    .line 98
    invoke-virtual {p0, p1}, Landroidx/compose/foundation/style/StyleAnimations;->timeOf(I)F

    move-result p0

    return p0
.end method

.method public final timeOf(I)F
    .locals 3

    .line 101
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleAnimations;->lock:Ljava/lang/Object;

    .line 283
    monitor-enter v0

    .line 102
    :try_start_0
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleAnimations;->entries:Landroidx/collection/MutableIntObjectMap;

    invoke-virtual {p0, p1}, Landroidx/collection/MutableIntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/foundation/style/StyleAnimations$Entry;

    const/4 p1, 0x0

    if-eqz p0, :cond_0

    .line 103
    invoke-virtual {p0}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->getState()Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    move-result-object v1

    sget-object v2, Landroidx/compose/foundation/style/StyleAnimations$EntryState;->Interrupted:Landroidx/compose/foundation/style/StyleAnimations$EntryState;

    if-eq v1, v2, :cond_0

    invoke-virtual {p0}, Landroidx/compose/foundation/style/StyleAnimations$Entry;->getAnimation()Landroidx/compose/animation/core/Animatable;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 283
    :cond_0
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
