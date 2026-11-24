.class public final enum Lmaterial/Variant;
.super Ljava/lang/Enum;
.source "Variant.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lmaterial/Variant;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lmaterial/Variant;

.field public static final enum CONTENT:Lmaterial/Variant;

.field public static final enum EXPRESSIVE:Lmaterial/Variant;

.field public static final enum FIDELITY:Lmaterial/Variant;

.field public static final enum FRUIT_SALAD:Lmaterial/Variant;

.field public static final enum MONOCHROME:Lmaterial/Variant;

.field public static final enum NEUTRAL:Lmaterial/Variant;

.field public static final enum RAINBOW:Lmaterial/Variant;

.field public static final enum TONAL_SPOT:Lmaterial/Variant;

.field public static final enum VIBRANT:Lmaterial/Variant;


# direct methods
.method private static synthetic $values()[Lmaterial/Variant;
    .locals 9

    .line 20
    sget-object v0, Lmaterial/Variant;->MONOCHROME:Lmaterial/Variant;

    sget-object v1, Lmaterial/Variant;->NEUTRAL:Lmaterial/Variant;

    sget-object v2, Lmaterial/Variant;->TONAL_SPOT:Lmaterial/Variant;

    sget-object v3, Lmaterial/Variant;->VIBRANT:Lmaterial/Variant;

    sget-object v4, Lmaterial/Variant;->EXPRESSIVE:Lmaterial/Variant;

    sget-object v5, Lmaterial/Variant;->FIDELITY:Lmaterial/Variant;

    sget-object v6, Lmaterial/Variant;->CONTENT:Lmaterial/Variant;

    sget-object v7, Lmaterial/Variant;->RAINBOW:Lmaterial/Variant;

    sget-object v8, Lmaterial/Variant;->FRUIT_SALAD:Lmaterial/Variant;

    filled-new-array/range {v0 .. v8}, [Lmaterial/Variant;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 21
    new-instance v0, Lmaterial/Variant;

    const-string v1, "MONOCHROME"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lmaterial/Variant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/Variant;->MONOCHROME:Lmaterial/Variant;

    .line 22
    new-instance v0, Lmaterial/Variant;

    const-string v1, "NEUTRAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lmaterial/Variant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/Variant;->NEUTRAL:Lmaterial/Variant;

    .line 23
    new-instance v0, Lmaterial/Variant;

    const-string v1, "TONAL_SPOT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lmaterial/Variant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/Variant;->TONAL_SPOT:Lmaterial/Variant;

    .line 24
    new-instance v0, Lmaterial/Variant;

    const-string v1, "VIBRANT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lmaterial/Variant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/Variant;->VIBRANT:Lmaterial/Variant;

    .line 25
    new-instance v0, Lmaterial/Variant;

    const-string v1, "EXPRESSIVE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lmaterial/Variant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/Variant;->EXPRESSIVE:Lmaterial/Variant;

    .line 26
    new-instance v0, Lmaterial/Variant;

    const-string v1, "FIDELITY"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lmaterial/Variant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/Variant;->FIDELITY:Lmaterial/Variant;

    .line 27
    new-instance v0, Lmaterial/Variant;

    const-string v1, "CONTENT"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lmaterial/Variant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/Variant;->CONTENT:Lmaterial/Variant;

    .line 28
    new-instance v0, Lmaterial/Variant;

    const-string v1, "RAINBOW"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lmaterial/Variant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/Variant;->RAINBOW:Lmaterial/Variant;

    .line 29
    new-instance v0, Lmaterial/Variant;

    const-string v1, "FRUIT_SALAD"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lmaterial/Variant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/Variant;->FRUIT_SALAD:Lmaterial/Variant;

    .line 20
    invoke-static {}, Lmaterial/Variant;->$values()[Lmaterial/Variant;

    move-result-object v0

    sput-object v0, Lmaterial/Variant;->$VALUES:[Lmaterial/Variant;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lmaterial/Variant;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 20
    const-class v0, Lmaterial/Variant;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lmaterial/Variant;

    return-object p0
.end method

.method public static values()[Lmaterial/Variant;
    .locals 1

    .line 20
    sget-object v0, Lmaterial/Variant;->$VALUES:[Lmaterial/Variant;

    invoke-virtual {v0}, [Lmaterial/Variant;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lmaterial/Variant;

    return-object v0
.end method
