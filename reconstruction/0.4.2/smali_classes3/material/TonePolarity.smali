.class public final enum Lmaterial/TonePolarity;
.super Ljava/lang/Enum;
.source "TonePolarity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lmaterial/TonePolarity;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lmaterial/TonePolarity;

.field public static final enum DARKER:Lmaterial/TonePolarity;

.field public static final enum FARTHER:Lmaterial/TonePolarity;

.field public static final enum LIGHTER:Lmaterial/TonePolarity;

.field public static final enum NEARER:Lmaterial/TonePolarity;


# direct methods
.method private static synthetic $values()[Lmaterial/TonePolarity;
    .locals 4

    .line 28
    sget-object v0, Lmaterial/TonePolarity;->DARKER:Lmaterial/TonePolarity;

    sget-object v1, Lmaterial/TonePolarity;->LIGHTER:Lmaterial/TonePolarity;

    sget-object v2, Lmaterial/TonePolarity;->NEARER:Lmaterial/TonePolarity;

    sget-object v3, Lmaterial/TonePolarity;->FARTHER:Lmaterial/TonePolarity;

    filled-new-array {v0, v1, v2, v3}, [Lmaterial/TonePolarity;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 29
    new-instance v0, Lmaterial/TonePolarity;

    const-string v1, "DARKER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lmaterial/TonePolarity;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/TonePolarity;->DARKER:Lmaterial/TonePolarity;

    .line 30
    new-instance v0, Lmaterial/TonePolarity;

    const-string v1, "LIGHTER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lmaterial/TonePolarity;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/TonePolarity;->LIGHTER:Lmaterial/TonePolarity;

    .line 31
    new-instance v0, Lmaterial/TonePolarity;

    const-string v1, "NEARER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lmaterial/TonePolarity;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/TonePolarity;->NEARER:Lmaterial/TonePolarity;

    .line 32
    new-instance v0, Lmaterial/TonePolarity;

    const-string v1, "FARTHER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lmaterial/TonePolarity;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmaterial/TonePolarity;->FARTHER:Lmaterial/TonePolarity;

    .line 28
    invoke-static {}, Lmaterial/TonePolarity;->$values()[Lmaterial/TonePolarity;

    move-result-object v0

    sput-object v0, Lmaterial/TonePolarity;->$VALUES:[Lmaterial/TonePolarity;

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

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lmaterial/TonePolarity;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 28
    const-class v0, Lmaterial/TonePolarity;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lmaterial/TonePolarity;

    return-object p0
.end method

.method public static values()[Lmaterial/TonePolarity;
    .locals 1

    .line 28
    sget-object v0, Lmaterial/TonePolarity;->$VALUES:[Lmaterial/TonePolarity;

    invoke-virtual {v0}, [Lmaterial/TonePolarity;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lmaterial/TonePolarity;

    return-object v0
.end method
