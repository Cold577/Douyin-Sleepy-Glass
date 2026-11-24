.class public final Landroidx/compose/ui/text/input/KeyboardType;
.super Ljava/lang/Object;
.source "KeyboardType.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/ui/text/input/KeyboardType$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0087@\u0018\u0000 \u000e2\u00020\u0001:\u0001\u000eB\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000f\u0010\u0006\u001a\u00020\u0007H\u0016\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0014\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\r\u001a\u00020\u0003H\u00d6\u0081\u0004R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u0088\u0001\u0002\u0092\u0001\u00020\u0003\u00a8\u0006\u000f"
    }
    d2 = {
        "Landroidx/compose/ui/text/input/KeyboardType;",
        "",
        "value",
        "",
        "constructor-impl",
        "(I)I",
        "toString",
        "",
        "toString-impl",
        "(I)Ljava/lang/String;",
        "equals",
        "",
        "other",
        "hashCode",
        "Companion",
        "ui-text"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/jvm/JvmInline;
.end annotation


# static fields
.field private static final Ascii:I

.field public static final Companion:Landroidx/compose/ui/text/input/KeyboardType$Companion;

.field private static final Date:I

.field private static final DateTime:I

.field private static final Decimal:I

.field private static final DecimalPassword:I

.field private static final DecimalPasswordSigned:I

.field private static final DecimalSigned:I

.field private static final Email:I

.field private static final EmailSubject:I

.field private static final Filter:I

.field private static final LongMessage:I

.field private static final Number:I

.field private static final NumberPassword:I

.field private static final NumberPasswordSigned:I

.field private static final NumberSigned:I

.field private static final Password:I

.field private static final PasswordVisible:I

.field private static final PersonName:I

.field private static final Phone:I

.field private static final Phonetic:I

.field private static final PostalAddress:I

.field private static final ShortMessage:I

.field private static final Text:I

.field private static final Time:I

.field private static final Unspecified:I

.field private static final Uri:I


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/compose/ui/text/input/KeyboardType$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/ui/text/input/KeyboardType$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/ui/text/input/KeyboardType;->Companion:Landroidx/compose/ui/text/input/KeyboardType$Companion;

    const/4 v0, 0x0

    .line 59
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Unspecified:I

    const/4 v0, 0x1

    .line 62
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Text:I

    const/4 v0, 0x2

    .line 65
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Ascii:I

    const/4 v0, 0x3

    .line 73
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Number:I

    const/4 v0, 0x4

    .line 76
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Phone:I

    const/4 v0, 0x5

    .line 79
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Uri:I

    const/4 v0, 0x6

    .line 82
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Email:I

    const/4 v0, 0x7

    .line 85
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Password:I

    const/16 v0, 0x8

    .line 88
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->NumberPassword:I

    const/16 v0, 0x9

    .line 95
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Decimal:I

    const/16 v0, 0xa

    .line 98
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->PasswordVisible:I

    const/16 v0, 0xb

    .line 101
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->PostalAddress:I

    const/16 v0, 0xc

    .line 104
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->PersonName:I

    const/16 v0, 0xd

    .line 107
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->EmailSubject:I

    const/16 v0, 0xe

    .line 110
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->ShortMessage:I

    const/16 v0, 0xf

    .line 113
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->LongMessage:I

    const/16 v0, 0x10

    .line 116
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Filter:I

    const/16 v0, 0x11

    .line 119
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Phonetic:I

    const/16 v0, 0x12

    .line 122
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->DateTime:I

    const/16 v0, 0x13

    .line 125
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Date:I

    const/16 v0, 0x14

    .line 128
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->Time:I

    const/16 v0, 0x15

    .line 131
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->NumberSigned:I

    const/16 v0, 0x16

    .line 134
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->DecimalSigned:I

    const/16 v0, 0x17

    .line 139
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->DecimalPassword:I

    const/16 v0, 0x18

    .line 145
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->NumberPasswordSigned:I

    const/16 v0, 0x19

    .line 151
    invoke-static {v0}, Landroidx/compose/ui/text/input/KeyboardType;->constructor-impl(I)I

    move-result v0

    sput v0, Landroidx/compose/ui/text/input/KeyboardType;->DecimalPasswordSigned:I

    return-void
.end method

.method private synthetic constructor <init>(I)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/ui/text/input/KeyboardType;->value:I

    return-void
.end method

.method public static final synthetic access$getAscii$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Ascii:I

    return v0
.end method

.method public static final synthetic access$getDate$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Date:I

    return v0
.end method

.method public static final synthetic access$getDateTime$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->DateTime:I

    return v0
.end method

.method public static final synthetic access$getDecimal$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Decimal:I

    return v0
.end method

.method public static final synthetic access$getDecimalPassword$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->DecimalPassword:I

    return v0
.end method

.method public static final synthetic access$getDecimalPasswordSigned$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->DecimalPasswordSigned:I

    return v0
.end method

.method public static final synthetic access$getDecimalSigned$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->DecimalSigned:I

    return v0
.end method

.method public static final synthetic access$getEmail$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Email:I

    return v0
.end method

.method public static final synthetic access$getEmailSubject$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->EmailSubject:I

    return v0
.end method

.method public static final synthetic access$getFilter$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Filter:I

    return v0
.end method

.method public static final synthetic access$getLongMessage$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->LongMessage:I

    return v0
.end method

.method public static final synthetic access$getNumber$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Number:I

    return v0
.end method

.method public static final synthetic access$getNumberPassword$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->NumberPassword:I

    return v0
.end method

.method public static final synthetic access$getNumberPasswordSigned$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->NumberPasswordSigned:I

    return v0
.end method

.method public static final synthetic access$getNumberSigned$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->NumberSigned:I

    return v0
.end method

.method public static final synthetic access$getPassword$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Password:I

    return v0
.end method

.method public static final synthetic access$getPasswordVisible$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->PasswordVisible:I

    return v0
.end method

.method public static final synthetic access$getPersonName$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->PersonName:I

    return v0
.end method

.method public static final synthetic access$getPhone$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Phone:I

    return v0
.end method

.method public static final synthetic access$getPhonetic$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Phonetic:I

    return v0
.end method

.method public static final synthetic access$getPostalAddress$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->PostalAddress:I

    return v0
.end method

.method public static final synthetic access$getShortMessage$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->ShortMessage:I

    return v0
.end method

.method public static final synthetic access$getText$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Text:I

    return v0
.end method

.method public static final synthetic access$getTime$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Time:I

    return v0
.end method

.method public static final synthetic access$getUnspecified$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Unspecified:I

    return v0
.end method

.method public static final synthetic access$getUri$cp()I
    .locals 1

    .line 22
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Uri:I

    return v0
.end method

.method public static final synthetic box-impl(I)Landroidx/compose/ui/text/input/KeyboardType;
    .locals 1

    new-instance v0, Landroidx/compose/ui/text/input/KeyboardType;

    invoke-direct {v0, p0}, Landroidx/compose/ui/text/input/KeyboardType;-><init>(I)V

    return-object v0
.end method

.method private static constructor-impl(I)I
    .locals 0

    return p0
.end method

.method public static equals-impl(ILjava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Landroidx/compose/ui/text/input/KeyboardType;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Landroidx/compose/ui/text/input/KeyboardType;

    invoke-virtual {p1}, Landroidx/compose/ui/text/input/KeyboardType;->unbox-impl()I

    move-result p1

    if-eq p0, p1, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static final equals-impl0(II)Z
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static hashCode-impl(I)I
    .locals 0

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    return p0
.end method

.method public static toString-impl(I)Ljava/lang/String;
    .locals 1

    .line 27
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Unspecified:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Unspecified"

    return-object p0

    .line 28
    :cond_0
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Text:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Text"

    return-object p0

    .line 29
    :cond_1
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Ascii:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Ascii"

    return-object p0

    .line 30
    :cond_2
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Number:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "Number"

    return-object p0

    .line 31
    :cond_3
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Phone:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "Phone"

    return-object p0

    .line 32
    :cond_4
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Uri:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "Uri"

    return-object p0

    .line 33
    :cond_5
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Email:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "Email"

    return-object p0

    .line 34
    :cond_6
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Password:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "Password"

    return-object p0

    .line 35
    :cond_7
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->NumberPassword:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "NumberPassword"

    return-object p0

    .line 36
    :cond_8
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Decimal:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "Decimal"

    return-object p0

    .line 37
    :cond_9
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->PasswordVisible:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string p0, "PasswordVisible"

    return-object p0

    .line 38
    :cond_a
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->PostalAddress:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "PostalAddress"

    return-object p0

    .line 39
    :cond_b
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->PersonName:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string p0, "PersonName"

    return-object p0

    .line 40
    :cond_c
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->EmailSubject:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string p0, "EmailSubject"

    return-object p0

    .line 41
    :cond_d
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->ShortMessage:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p0, "ShortMessage"

    return-object p0

    .line 42
    :cond_e
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->LongMessage:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p0, "LongMessage"

    return-object p0

    .line 43
    :cond_f
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Filter:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p0, "Filter"

    return-object p0

    .line 44
    :cond_10
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Phonetic:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p0, "Phonetic"

    return-object p0

    .line 45
    :cond_11
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->DateTime:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string p0, "DateTime"

    return-object p0

    .line 46
    :cond_12
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Date:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string p0, "Date"

    return-object p0

    .line 47
    :cond_13
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->Time:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "Time"

    return-object p0

    .line 48
    :cond_14
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->NumberSigned:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string p0, "NumberSigned"

    return-object p0

    .line 49
    :cond_15
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->DecimalSigned:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "DecimalSigned"

    return-object p0

    .line 50
    :cond_16
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->DecimalPassword:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string p0, "DecimalPassword"

    return-object p0

    .line 51
    :cond_17
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->NumberPasswordSigned:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string p0, "NumberPasswordSigned"

    return-object p0

    .line 52
    :cond_18
    sget v0, Landroidx/compose/ui/text/input/KeyboardType;->DecimalPasswordSigned:I

    invoke-static {p0, v0}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl0(II)Z

    move-result p0

    if-eqz p0, :cond_19

    const-string p0, "DecimalPasswordSigned"

    return-object p0

    .line 53
    :cond_19
    const-string p0, "Invalid"

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 0

    iget p0, p0, Landroidx/compose/ui/text/input/KeyboardType;->value:I

    invoke-static {p0, p1}, Landroidx/compose/ui/text/input/KeyboardType;->equals-impl(ILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    iget p0, p0, Landroidx/compose/ui/text/input/KeyboardType;->value:I

    invoke-static {p0}, Landroidx/compose/ui/text/input/KeyboardType;->hashCode-impl(I)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 25
    iget p0, p0, Landroidx/compose/ui/text/input/KeyboardType;->value:I

    invoke-static {p0}, Landroidx/compose/ui/text/input/KeyboardType;->toString-impl(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final synthetic unbox-impl()I
    .locals 0

    iget p0, p0, Landroidx/compose/ui/text/input/KeyboardType;->value:I

    return p0
.end method
