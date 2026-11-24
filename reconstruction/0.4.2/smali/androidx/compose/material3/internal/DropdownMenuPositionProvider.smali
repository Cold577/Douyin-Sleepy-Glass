.class public final Landroidx/compose/material3/internal/DropdownMenuPositionProvider;
.super Ljava/lang/Object;
.source "MenuPosition.kt"

# interfaces
.implements Landroidx/compose/material3/DropdownMenuPopupPositionProvider;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMenuPosition.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MenuPosition.kt\nandroidx/compose/material3/internal/DropdownMenuPositionProvider\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 4 IntList.kt\nandroidx/collection/IntList\n+ 5 IntSize.kt\nandroidx/compose/ui/unit/IntSize\n+ 6 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 7 IntOffset.kt\nandroidx/compose/ui/unit/IntOffsetKt\n*L\n1#1,394:1\n1#2:395\n85#3:396\n117#3,2:397\n74#4:399\n70#4:402\n74#4:411\n70#4:414\n54#5:400\n54#5:403\n54#5:405\n54#5:407\n54#5:409\n59#5:412\n59#5:415\n59#5:417\n59#5:419\n59#5:421\n85#6:401\n85#6:404\n85#6:406\n85#6:408\n85#6:410\n90#6:413\n90#6:416\n90#6:418\n90#6:420\n90#6:422\n80#6:424\n32#7:423\n*S KotlinDebug\n*F\n+ 1 MenuPosition.kt\nandroidx/compose/material3/internal/DropdownMenuPositionProvider\n*L\n288#1:396\n288#1:397,2\n333#1:399\n342#1:402\n361#1:411\n370#1:414\n337#1:400\n344#1:403\n346#1:405\n347#1:407\n353#1:409\n365#1:412\n372#1:415\n374#1:417\n375#1:419\n380#1:421\n337#1:401\n344#1:404\n346#1:406\n347#1:408\n353#1:410\n365#1:413\n372#1:416\n374#1:418\n375#1:420\n380#1:422\n387#1:424\n387#1:423\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000t\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0008\u0081\u0008\u0018\u00002\u00020\u0001Bm\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\t\u00128\u0008\u0002\u0010\u000b\u001a2\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0010\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0011\u0012\u0004\u0012\u00020\u00120\u000c\u00a2\u0006\u0004\u0008\u0013\u0010\u0014J/\u0010)\u001a\u00020*2\u0006\u0010\u0010\u001a\u00020\r2\u0006\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020.2\u0006\u0010/\u001a\u00020,H\u0016\u00a2\u0006\u0004\u00080\u00101J?\u00102\u001a\u00020*2\u0006\u00103\u001a\u0002042\u0006\u00105\u001a\u0002042\u0006\u0010\u0010\u001a\u00020\r2\u0006\u0010+\u001a\u00020,2\u0006\u0010/\u001a\u00020,2\u0006\u0010-\u001a\u00020.H\u0002\u00a2\u0006\u0004\u00086\u00107J\u0010\u00108\u001a\u00020\u0003H\u00c6\u0003\u00a2\u0006\u0004\u00089\u0010\u0016J\t\u0010:\u001a\u00020\u0005H\u00c6\u0003J\t\u0010;\u001a\u00020\u0007H\u00c6\u0003J\t\u0010<\u001a\u00020\tH\u00c6\u0003J\t\u0010=\u001a\u00020\tH\u00c6\u0003J9\u0010>\u001a2\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0010\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0011\u0012\u0004\u0012\u00020\u00120\u000cH\u00c6\u0003J|\u0010?\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\t28\u0008\u0002\u0010\u000b\u001a2\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0010\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0011\u0012\u0004\u0012\u00020\u00120\u000cH\u00c6\u0001\u00a2\u0006\u0004\u0008@\u0010AJ\u0014\u0010B\u001a\u00020C2\u0008\u0010D\u001a\u0004\u0018\u00010EH\u00d6\u0083\u0004J\n\u0010F\u001a\u00020\tH\u00d6\u0081\u0004J\n\u0010G\u001a\u00020HH\u00d6\u0081\u0004R\u0013\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\u0017\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001dRA\u0010\u000b\u001a2\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0010\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0011\u0012\u0004\u0012\u00020\u00120\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010 R+\u0010#\u001a\u00020\"2\u0006\u0010!\u001a\u00020\"8V@RX\u0096\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\'\u0010(\u001a\u0004\u0008$\u0010\u0016\"\u0004\u0008%\u0010&\u00a8\u0006I"
    }
    d2 = {
        "Landroidx/compose/material3/internal/DropdownMenuPositionProvider;",
        "Landroidx/compose/material3/DropdownMenuPopupPositionProvider;",
        "contentOffset",
        "Landroidx/compose/ui/unit/DpOffset;",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "dropdownMenuAnchorPosition",
        "Landroidx/compose/material3/MenuAnchorPosition;",
        "verticalMargin",
        "",
        "horizontalMargin",
        "onPositionCalculated",
        "Lkotlin/Function2;",
        "Landroidx/compose/ui/unit/IntRect;",
        "Lkotlin/ParameterName;",
        "name",
        "anchorBounds",
        "menuBounds",
        "",
        "<init>",
        "(JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getContentOffset-RKDOV3M",
        "()J",
        "J",
        "getDensity",
        "()Landroidx/compose/ui/unit/Density;",
        "getDropdownMenuAnchorPosition",
        "()Landroidx/compose/material3/MenuAnchorPosition;",
        "getVerticalMargin",
        "()I",
        "getHorizontalMargin",
        "getOnPositionCalculated",
        "()Lkotlin/jvm/functions/Function2;",
        "<set-?>",
        "Landroidx/compose/ui/graphics/TransformOrigin;",
        "transformOrigin",
        "getTransformOrigin-SzJe1aQ",
        "setTransformOrigin-__ExYCQ",
        "(J)V",
        "transformOrigin$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "calculatePosition",
        "Landroidx/compose/ui/unit/IntOffset;",
        "windowSize",
        "Landroidx/compose/ui/unit/IntSize;",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "popupContentSize",
        "calculatePosition-llwVHH4",
        "(Landroidx/compose/ui/unit/IntRect;JLandroidx/compose/ui/unit/LayoutDirection;J)J",
        "positioningLogic",
        "xCandidates",
        "Landroidx/collection/IntList;",
        "yCandidates",
        "positioningLogic-o7ZNdak",
        "(Landroidx/collection/IntList;Landroidx/collection/IntList;Landroidx/compose/ui/unit/IntRect;JJLandroidx/compose/ui/unit/LayoutDirection;)J",
        "component1",
        "component1-RKDOV3M",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "copy-zYud4tw",
        "(JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;)Landroidx/compose/material3/internal/DropdownMenuPositionProvider;",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "toString",
        "",
        "androidx.compose.material3:material3"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final contentOffset:J

.field private final density:Landroidx/compose/ui/unit/Density;

.field private final dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

.field private final horizontalMargin:I

.field private final onPositionCalculated:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/ui/unit/IntRect;",
            "Landroidx/compose/ui/unit/IntRect;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final transformOrigin$delegate:Landroidx/compose/runtime/MutableState;

.field private final verticalMargin:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Landroidx/compose/ui/unit/Density;",
            "Landroidx/compose/material3/MenuAnchorPosition;",
            "II",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/ui/unit/IntRect;",
            "-",
            "Landroidx/compose/ui/unit/IntRect;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 278
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 281
    iput-wide p1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->contentOffset:J

    .line 282
    iput-object p3, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->density:Landroidx/compose/ui/unit/Density;

    .line 283
    iput-object p4, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

    .line 284
    iput p5, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->verticalMargin:I

    .line 285
    iput p6, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->horizontalMargin:I

    .line 286
    iput-object p7, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->onPositionCalculated:Lkotlin/jvm/functions/Function2;

    .line 288
    sget-object p1, Landroidx/compose/ui/graphics/TransformOrigin;->Companion:Landroidx/compose/ui/graphics/TransformOrigin$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/graphics/TransformOrigin$Companion;->getCenter-SzJe1aQ()J

    move-result-wide p1

    invoke-static {p1, p2}, Landroidx/compose/ui/graphics/TransformOrigin;->box-impl(J)Landroidx/compose/ui/graphics/TransformOrigin;

    move-result-object p1

    const/4 p2, 0x0

    const/4 p3, 0x2

    invoke-static {p1, p2, p3, p2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->transformOrigin$delegate:Landroidx/compose/runtime/MutableState;

    return-void
.end method

.method public synthetic constructor <init>(JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 9

    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_0

    .line 284
    invoke-static {}, Landroidx/compose/material3/MenuKt;->getMenuVerticalMargin()F

    move-result p5

    invoke-interface {p3, p5}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result p5

    :cond_0
    move v5, p5

    and-int/lit8 p5, p8, 0x10

    if-eqz p5, :cond_1

    .line 285
    invoke-static {}, Landroidx/compose/material3/MenuKt;->getMenuHorizontalMargin()F

    move-result p5

    invoke-interface {p3, p5}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result p6

    :cond_1
    move v6, p6

    and-int/lit8 p5, p8, 0x20

    if-eqz p5, :cond_2

    .line 286
    new-instance p5, Landroidx/compose/material3/internal/DropdownMenuPositionProvider$$ExternalSyntheticLambda0;

    invoke-direct {p5}, Landroidx/compose/material3/internal/DropdownMenuPositionProvider$$ExternalSyntheticLambda0;-><init>()V

    move-object v7, p5

    goto :goto_0

    :cond_2
    move-object/from16 v7, p7

    :goto_0
    const/4 v8, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    move-object v4, p4

    .line 280
    invoke-direct/range {v0 .. v8}, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;-><init>(JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public synthetic constructor <init>(JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;-><init>(JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method static final _init_$lambda$2(Landroidx/compose/ui/unit/IntRect;Landroidx/compose/ui/unit/IntRect;)Lkotlin/Unit;
    .locals 0

    .line 286
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static synthetic copy-zYud4tw$default(Landroidx/compose/material3/internal/DropdownMenuPositionProvider;JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;ILjava/lang/Object;)Landroidx/compose/material3/internal/DropdownMenuPositionProvider;
    .locals 8

    and-int/lit8 v0, p8, 0x1

    if-eqz v0, :cond_0

    iget-wide p1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->contentOffset:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p8, 0x2

    if-eqz p1, :cond_1

    iget-object p3, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->density:Landroidx/compose/ui/unit/Density;

    :cond_1
    move-object v3, p3

    and-int/lit8 p1, p8, 0x4

    if-eqz p1, :cond_2

    iget-object p4, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

    :cond_2
    move-object v4, p4

    and-int/lit8 p1, p8, 0x8

    if-eqz p1, :cond_3

    iget p5, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->verticalMargin:I

    :cond_3
    move v5, p5

    and-int/lit8 p1, p8, 0x10

    if-eqz p1, :cond_4

    iget p6, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->horizontalMargin:I

    :cond_4
    move v6, p6

    and-int/lit8 p1, p8, 0x20

    if-eqz p1, :cond_5

    iget-object p7, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->onPositionCalculated:Lkotlin/jvm/functions/Function2;

    :cond_5
    move-object v0, p0

    move-object v7, p7

    invoke-virtual/range {v0 .. v7}, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->copy-zYud4tw(JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;)Landroidx/compose/material3/internal/DropdownMenuPositionProvider;

    move-result-object p0

    return-object p0
.end method

.method private final positioningLogic-o7ZNdak(Landroidx/collection/IntList;Landroidx/collection/IntList;Landroidx/compose/ui/unit/IntRect;JJLandroidx/compose/ui/unit/LayoutDirection;)J
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-wide/from16 v4, p6

    move-object/from16 v6, p8

    .line 326
    iget-object v7, v0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->density:Landroidx/compose/ui/unit/Density;

    .line 327
    iget-wide v8, v0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->contentOffset:J

    invoke-static {v8, v9}, Landroidx/compose/ui/unit/DpOffset;->getX-D9Ej5fM(J)F

    move-result v8

    invoke-interface {v7, v8}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v7

    .line 328
    sget-object v8, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-ne v6, v8, :cond_0

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/4 v8, -0x1

    :goto_0
    mul-int/2addr v7, v8

    .line 330
    iget-object v8, v0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->density:Landroidx/compose/ui/unit/Density;

    iget-wide v10, v0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->contentOffset:J

    invoke-static {v10, v11}, Landroidx/compose/ui/unit/DpOffset;->getY-D9Ej5fM(J)F

    move-result v10

    invoke-interface {v8, v10}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v8

    .line 399
    iget v10, v1, Landroidx/collection/IntList;->_size:I

    const/4 v11, 0x0

    invoke-static {v11, v10}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v10

    .line 333
    invoke-virtual {v10}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v12

    invoke-virtual {v10}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v10

    const/16 v13, 0x20

    if-gt v12, v10, :cond_5

    .line 334
    :goto_1
    invoke-virtual {v1, v12}, Landroidx/collection/IntList;->get(I)I

    move-result v14

    add-int/2addr v14, v7

    .line 336
    iget v15, v0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->horizontalMargin:I

    move/from16 v17, v10

    if-lt v14, v15, :cond_1

    const/16 v16, 0x1

    shr-long v9, v4, v13

    long-to-int v9, v9

    add-int/2addr v9, v14

    move v10, v13

    move/from16 v18, v14

    shr-long v13, p4, v10

    long-to-int v13, v13

    sub-int/2addr v13, v15

    if-gt v9, v13, :cond_2

    move/from16 v14, v18

    goto :goto_3

    :cond_1
    move v10, v13

    move/from16 v18, v14

    const/16 v16, 0x1

    .line 402
    :cond_2
    iget v9, v1, Landroidx/collection/IntList;->_size:I

    add-int/lit8 v9, v9, -0x1

    if-ne v12, v9, :cond_4

    shr-long v12, v4, v10

    long-to-int v1, v12

    shr-long v12, p4, v10

    long-to-int v7, v12

    .line 344
    iget v9, v0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->horizontalMargin:I

    shl-int/lit8 v12, v9, 0x1

    sub-int v12, v7, v12

    if-lt v1, v12, :cond_3

    .line 345
    sget-object v9, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/Alignment$Companion;->getCenterHorizontally()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v9

    invoke-interface {v9, v1, v7, v6}, Landroidx/compose/ui/Alignment$Horizontal;->align(IILandroidx/compose/ui/unit/LayoutDirection;)I

    move-result v1

    goto :goto_2

    :cond_3
    sub-int/2addr v7, v9

    sub-int/2addr v7, v1

    move/from16 v14, v18

    .line 351
    invoke-static {v14, v9, v7}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    :goto_2
    move v14, v1

    goto :goto_3

    :cond_4
    move/from16 v9, v17

    if-eq v12, v9, :cond_6

    add-int/lit8 v12, v12, 0x1

    move v13, v10

    move v10, v9

    goto :goto_1

    :cond_5
    move v10, v13

    const/16 v16, 0x1

    :cond_6
    move v14, v11

    .line 411
    :goto_3
    iget v1, v2, Landroidx/collection/IntList;->_size:I

    invoke-static {v11, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    .line 361
    invoke-virtual {v1}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v6

    invoke-virtual {v1}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v1

    const-wide v12, 0xffffffffL

    if-gt v6, v1, :cond_b

    .line 362
    :goto_4
    invoke-virtual {v2, v6}, Landroidx/collection/IntList;->get(I)I

    move-result v7

    add-int/2addr v7, v8

    .line 364
    iget v9, v0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->verticalMargin:I

    move/from16 v17, v10

    if-lt v7, v9, :cond_7

    and-long v10, v4, v12

    long-to-int v10, v10

    add-int/2addr v10, v7

    move-wide/from16 v18, v12

    and-long v12, p4, v18

    long-to-int v11, v12

    sub-int/2addr v11, v9

    if-gt v10, v11, :cond_8

    move v11, v7

    goto :goto_6

    :cond_7
    move-wide/from16 v18, v12

    .line 414
    :cond_8
    iget v9, v2, Landroidx/collection/IntList;->_size:I

    add-int/lit8 v9, v9, -0x1

    if-ne v6, v9, :cond_a

    and-long v1, v4, v18

    long-to-int v1, v1

    and-long v8, p4, v18

    long-to-int v2, v8

    .line 372
    iget v6, v0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->verticalMargin:I

    shl-int/lit8 v8, v6, 0x1

    sub-int v8, v2, v8

    if-lt v1, v8, :cond_9

    .line 373
    sget-object v6, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v6

    invoke-interface {v6, v1, v2}, Landroidx/compose/ui/Alignment$Vertical;->align(II)I

    move-result v1

    goto :goto_5

    :cond_9
    sub-int/2addr v2, v6

    sub-int/2addr v2, v1

    .line 378
    invoke-static {v7, v6, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    :goto_5
    move v11, v1

    goto :goto_6

    :cond_a
    if-eq v6, v1, :cond_c

    add-int/lit8 v6, v6, 0x1

    move/from16 v10, v17

    move-wide/from16 v12, v18

    goto :goto_4

    :cond_b
    move/from16 v17, v10

    move-wide/from16 v18, v12

    :cond_c
    const/4 v11, 0x0

    :goto_6
    int-to-long v1, v14

    shl-long v1, v1, v17

    int-to-long v6, v11

    and-long v6, v6, v18

    or-long/2addr v1, v6

    .line 423
    invoke-static {v1, v2}, Landroidx/compose/ui/unit/IntOffset;->constructor-impl(J)J

    move-result-wide v1

    .line 389
    invoke-static {v1, v2, v4, v5}, Landroidx/compose/ui/unit/IntRectKt;->IntRect-VbeCjmY(JJ)Landroidx/compose/ui/unit/IntRect;

    move-result-object v6

    invoke-static {v3, v6}, Landroidx/compose/material3/MenuKt;->calculateTransformOrigin(Landroidx/compose/ui/unit/IntRect;Landroidx/compose/ui/unit/IntRect;)J

    move-result-wide v6

    .line 388
    invoke-direct {v0, v6, v7}, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->setTransformOrigin-__ExYCQ(J)V

    .line 390
    iget-object v0, v0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->onPositionCalculated:Lkotlin/jvm/functions/Function2;

    invoke-static {v1, v2, v4, v5}, Landroidx/compose/ui/unit/IntRectKt;->IntRect-VbeCjmY(JJ)Landroidx/compose/ui/unit/IntRect;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-wide v1
.end method

.method private setTransformOrigin-__ExYCQ(J)V
    .locals 0

    .line 288
    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->transformOrigin$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, p2}, Landroidx/compose/ui/graphics/TransformOrigin;->box-impl(J)Landroidx/compose/ui/graphics/TransformOrigin;

    move-result-object p1

    .line 397
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public calculatePosition-llwVHH4(Landroidx/compose/ui/unit/IntRect;JLandroidx/compose/ui/unit/LayoutDirection;J)J
    .locals 9

    .line 298
    new-instance v1, Landroidx/compose/material3/MenuPositionScopeImpl;

    const/4 v8, 0x0

    move-object v2, p1

    move-wide v3, p2

    move-object v7, p4

    move-wide v5, p5

    invoke-direct/range {v1 .. v8}, Landroidx/compose/material3/MenuPositionScopeImpl;-><init>(Landroidx/compose/ui/unit/IntRect;JJLandroidx/compose/ui/unit/LayoutDirection;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 304
    iget-object v2, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

    invoke-virtual {v2}, Landroidx/compose/material3/MenuAnchorPosition;->getXCandidates$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function1;

    move-result-object v2

    invoke-interface {v2, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/collection/IntList;

    .line 305
    iget-object v3, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

    invoke-virtual {v3}, Landroidx/compose/material3/MenuAnchorPosition;->getYCandidates$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function1;

    move-result-object v3

    invoke-interface {v3, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/collection/IntList;

    move-object v0, v2

    move-object v2, v1

    move-object v1, v0

    move-object v0, p0

    move-object v3, p1

    move-wide v4, p2

    move-object v8, p4

    move-wide v6, p5

    .line 307
    invoke-direct/range {v0 .. v8}, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->positioningLogic-o7ZNdak(Landroidx/collection/IntList;Landroidx/collection/IntList;Landroidx/compose/ui/unit/IntRect;JJLandroidx/compose/ui/unit/LayoutDirection;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final component1-RKDOV3M()J
    .locals 2

    iget-wide v0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->contentOffset:J

    return-wide v0
.end method

.method public final component2()Landroidx/compose/ui/unit/Density;
    .locals 0

    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->density:Landroidx/compose/ui/unit/Density;

    return-object p0
.end method

.method public final component3()Landroidx/compose/material3/MenuAnchorPosition;
    .locals 0

    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

    return-object p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->verticalMargin:I

    return p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->horizontalMargin:I

    return p0
.end method

.method public final component6()Lkotlin/jvm/functions/Function2;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/ui/unit/IntRect;",
            "Landroidx/compose/ui/unit/IntRect;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->onPositionCalculated:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public final copy-zYud4tw(JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;)Landroidx/compose/material3/internal/DropdownMenuPositionProvider;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Landroidx/compose/ui/unit/Density;",
            "Landroidx/compose/material3/MenuAnchorPosition;",
            "II",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/ui/unit/IntRect;",
            "-",
            "Landroidx/compose/ui/unit/IntRect;",
            "Lkotlin/Unit;",
            ">;)",
            "Landroidx/compose/material3/internal/DropdownMenuPositionProvider;"
        }
    .end annotation

    new-instance v0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;

    const/4 v8, 0x0

    move-wide v1, p1

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;-><init>(JLandroidx/compose/ui/unit/Density;Landroidx/compose/material3/MenuAnchorPosition;IILkotlin/jvm/functions/Function2;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;

    iget-wide v3, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->contentOffset:J

    iget-wide v5, p1, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->contentOffset:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/unit/DpOffset;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->density:Landroidx/compose/ui/unit/Density;

    iget-object v3, p1, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->density:Landroidx/compose/ui/unit/Density;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

    iget-object v3, p1, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->verticalMargin:I

    iget v3, p1, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->verticalMargin:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->horizontalMargin:I

    iget v3, p1, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->horizontalMargin:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->onPositionCalculated:Lkotlin/jvm/functions/Function2;

    iget-object p1, p1, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->onPositionCalculated:Lkotlin/jvm/functions/Function2;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getContentOffset-RKDOV3M()J
    .locals 2

    .line 281
    iget-wide v0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->contentOffset:J

    return-wide v0
.end method

.method public final getDensity()Landroidx/compose/ui/unit/Density;
    .locals 0

    .line 282
    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->density:Landroidx/compose/ui/unit/Density;

    return-object p0
.end method

.method public final getDropdownMenuAnchorPosition()Landroidx/compose/material3/MenuAnchorPosition;
    .locals 0

    .line 283
    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

    return-object p0
.end method

.method public final getHorizontalMargin()I
    .locals 0

    .line 285
    iget p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->horizontalMargin:I

    return p0
.end method

.method public final getOnPositionCalculated()Lkotlin/jvm/functions/Function2;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/ui/unit/IntRect;",
            "Landroidx/compose/ui/unit/IntRect;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 286
    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->onPositionCalculated:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public getTransformOrigin-SzJe1aQ()J
    .locals 2

    .line 288
    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->transformOrigin$delegate:Landroidx/compose/runtime/MutableState;

    check-cast p0, Landroidx/compose/runtime/State;

    .line 396
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/graphics/TransformOrigin;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/TransformOrigin;->unbox-impl()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getVerticalMargin()I
    .locals 0

    .line 284
    iget p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->verticalMargin:I

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->contentOffset:J

    invoke-static {v0, v1}, Landroidx/compose/ui/unit/DpOffset;->hashCode-impl(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->density:Landroidx/compose/ui/unit/Density;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

    invoke-virtual {v1}, Landroidx/compose/material3/MenuAnchorPosition;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->verticalMargin:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->horizontalMargin:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->onPositionCalculated:Lkotlin/jvm/functions/Function2;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-wide v0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->contentOffset:J

    invoke-static {v0, v1}, Landroidx/compose/ui/unit/DpOffset;->toString-impl(J)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->density:Landroidx/compose/ui/unit/Density;

    iget-object v2, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->dropdownMenuAnchorPosition:Landroidx/compose/material3/MenuAnchorPosition;

    iget v3, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->verticalMargin:I

    iget v4, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->horizontalMargin:I

    iget-object p0, p0, Landroidx/compose/material3/internal/DropdownMenuPositionProvider;->onPositionCalculated:Lkotlin/jvm/functions/Function2;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "DropdownMenuPositionProvider(contentOffset="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", density="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dropdownMenuAnchorPosition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", verticalMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", horizontalMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", onPositionCalculated="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
