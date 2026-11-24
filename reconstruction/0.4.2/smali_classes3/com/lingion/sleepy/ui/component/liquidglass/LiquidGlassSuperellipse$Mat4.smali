.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;
.super Ljava/lang/Object;
.source "LiquidGlassSuperellipse.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Mat4"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u0000 \u000c2\u00020\u0001:\u0001\u000cB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0011\u0010\u0008\u001a\u00020\u00002\u0006\u0010\t\u001a\u00020\u0000H\u0086\u0002J\u0011\u0010\u0008\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\nH\u0086\u0002R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00ca\u0001\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;",
        "",
        "m",
        "",
        "<init>",
        "([F)V",
        "getM",
        "()[F",
        "times",
        "other",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;",
        "v",
        "Companion",
        "SleepyDYYT:runtime",
        "Landroidx/compose/runtime/internal/StabilityInferred;",
        "parameters"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;

.field private static final kFlip:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;


# instance fields
.field private final m:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->$stable:I

    .line 355
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    const/16 v1, 0x10

    .line 360
    new-array v1, v1, [F

    fill-array-data v1, :array_0

    .line 355
    invoke-direct {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;-><init>([F)V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->kFlip:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>([F)V
    .locals 1

    const-string v0, "m"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 298
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->m:[F

    return-void
.end method

.method public static final synthetic access$getKFlip$cp()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;
    .locals 1

    .line 298
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->kFlip:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    return-object v0
.end method


# virtual methods
.method public final getM()[F
    .locals 0

    .line 298
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->m:[F

    return-object p0
.end method

.method public final times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;
    .locals 50

    move-object/from16 v0, p1

    const-string v1, "other"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v1, p0

    .line 300
    iget-object v1, v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->m:[F

    .line 301
    iget-object v0, v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->m:[F

    .line 302
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    const/4 v3, 0x0

    .line 304
    aget v4, v1, v3

    aget v5, v0, v3

    mul-float v6, v4, v5

    const/4 v7, 0x4

    aget v8, v1, v7

    const/4 v9, 0x1

    aget v10, v0, v9

    mul-float v11, v8, v10

    add-float/2addr v6, v11

    const/16 v11, 0x8

    aget v12, v1, v11

    const/4 v13, 0x2

    aget v14, v0, v13

    mul-float v15, v12, v14

    add-float/2addr v6, v15

    const/16 v15, 0xc

    aget v16, v1, v15

    const/16 v17, 0x3

    aget v18, v0, v17

    mul-float v19, v16, v18

    add-float v6, v6, v19

    .line 305
    aget v19, v1, v9

    mul-float v20, v19, v5

    const/16 v21, 0x5

    aget v22, v1, v21

    mul-float v23, v22, v10

    add-float v20, v20, v23

    const/16 v23, 0x9

    aget v24, v1, v23

    mul-float v25, v24, v14

    add-float v20, v20, v25

    const/16 v25, 0xd

    aget v26, v1, v25

    mul-float v27, v26, v18

    add-float v20, v20, v27

    .line 306
    aget v27, v1, v13

    mul-float v28, v27, v5

    const/16 v29, 0x6

    aget v30, v1, v29

    mul-float v31, v30, v10

    add-float v28, v28, v31

    const/16 v31, 0xa

    aget v32, v1, v31

    mul-float v33, v32, v14

    add-float v28, v28, v33

    const/16 v33, 0xe

    aget v34, v1, v33

    mul-float v35, v34, v18

    add-float v28, v28, v35

    .line 307
    aget v35, v1, v17

    mul-float v5, v5, v35

    const/16 v36, 0x7

    aget v37, v1, v36

    mul-float v10, v10, v37

    add-float/2addr v5, v10

    const/16 v10, 0xb

    aget v38, v1, v10

    mul-float v14, v14, v38

    add-float/2addr v5, v14

    const/16 v14, 0xf

    aget v1, v1, v14

    mul-float v18, v18, v1

    add-float v5, v5, v18

    .line 308
    aget v18, v0, v7

    mul-float v39, v4, v18

    aget v40, v0, v21

    mul-float v41, v8, v40

    add-float v39, v39, v41

    aget v41, v0, v29

    mul-float v42, v12, v41

    add-float v39, v39, v42

    aget v42, v0, v36

    mul-float v43, v16, v42

    add-float v39, v39, v43

    mul-float v43, v19, v18

    mul-float v44, v22, v40

    add-float v43, v43, v44

    mul-float v44, v24, v41

    add-float v43, v43, v44

    mul-float v44, v26, v42

    add-float v43, v43, v44

    mul-float v44, v27, v18

    mul-float v45, v30, v40

    add-float v44, v44, v45

    mul-float v45, v32, v41

    add-float v44, v44, v45

    mul-float v45, v34, v42

    add-float v44, v44, v45

    mul-float v18, v18, v35

    mul-float v40, v40, v37

    add-float v18, v18, v40

    mul-float v41, v41, v38

    add-float v18, v18, v41

    mul-float v42, v42, v1

    add-float v18, v18, v42

    .line 312
    aget v40, v0, v11

    mul-float v41, v4, v40

    aget v42, v0, v23

    mul-float v45, v8, v42

    add-float v41, v41, v45

    aget v45, v0, v31

    mul-float v46, v12, v45

    add-float v41, v41, v46

    aget v46, v0, v10

    mul-float v47, v16, v46

    add-float v41, v41, v47

    mul-float v47, v19, v40

    mul-float v48, v22, v42

    add-float v47, v47, v48

    mul-float v48, v24, v45

    add-float v47, v47, v48

    mul-float v48, v26, v46

    add-float v47, v47, v48

    mul-float v48, v27, v40

    mul-float v49, v30, v42

    add-float v48, v48, v49

    mul-float v49, v32, v45

    add-float v48, v48, v49

    mul-float v49, v34, v46

    add-float v48, v48, v49

    mul-float v40, v40, v35

    mul-float v42, v42, v37

    add-float v40, v40, v42

    mul-float v45, v45, v38

    add-float v40, v40, v45

    mul-float v46, v46, v1

    add-float v40, v40, v46

    .line 316
    aget v42, v0, v15

    mul-float v4, v4, v42

    aget v45, v0, v25

    mul-float v8, v8, v45

    add-float/2addr v4, v8

    aget v8, v0, v33

    mul-float/2addr v12, v8

    add-float/2addr v4, v12

    aget v0, v0, v14

    mul-float v16, v16, v0

    add-float v4, v4, v16

    mul-float v19, v19, v42

    mul-float v22, v22, v45

    add-float v19, v19, v22

    mul-float v24, v24, v8

    add-float v19, v19, v24

    mul-float v26, v26, v0

    add-float v19, v19, v26

    mul-float v27, v27, v42

    mul-float v30, v30, v45

    add-float v27, v27, v30

    mul-float v32, v32, v8

    add-float v27, v27, v32

    mul-float v34, v34, v0

    add-float v27, v27, v34

    mul-float v35, v35, v42

    mul-float v37, v37, v45

    add-float v35, v35, v37

    mul-float v38, v38, v8

    add-float v35, v35, v38

    mul-float/2addr v1, v0

    add-float v35, v35, v1

    const/16 v0, 0x10

    .line 319
    new-array v0, v0, [F

    aput v6, v0, v3

    aput v20, v0, v9

    aput v28, v0, v13

    aput v5, v0, v17

    aput v39, v0, v7

    aput v43, v0, v21

    aput v44, v0, v29

    aput v18, v0, v36

    aput v41, v0, v11

    aput v47, v0, v23

    aput v48, v0, v31

    aput v40, v0, v10

    aput v4, v0, v15

    aput v19, v0, v25

    aput v27, v0, v33

    aput v35, v0, v14

    .line 302
    invoke-direct {v2, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;-><init>([F)V

    return-object v2
.end method

.method public final times(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;
    .locals 6

    const-string/jumbo v0, "v"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 326
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->m:[F

    const/4 v2, 0x3

    aget v1, v1, v2

    mul-float/2addr v0, v1

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v1

    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->m:[F

    const/4 v3, 0x7

    aget v3, v2, v3

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    const/16 v1, 0xf

    aget v1, v2, v1

    add-float/2addr v0, v1

    .line 327
    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v2

    iget-object v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->m:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    mul-float/2addr v2, v3

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->m:[F

    const/4 v5, 0x4

    aget v5, v4, v5

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    const/16 v3, 0xc

    aget v3, v4, v3

    add-float/2addr v2, v3

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->m:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    mul-float/2addr v3, v4

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p1

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->m:[F

    const/4 v4, 0x5

    aget v4, p0, v4

    mul-float/2addr p1, v4

    add-float/2addr v3, p1

    const/16 p1, 0xd

    aget p0, p0, p1

    add-float/2addr v3, p0

    invoke-direct {v1, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;-><init>(FF)V

    const/4 p0, 0x0

    cmpg-float p0, v0, p0

    if-eqz p0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    div-float v0, p0, v0

    .line 332
    :cond_0
    invoke-virtual {v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;

    move-result-object p0

    return-object p0
.end method
