.class final Landroidx/compose/material3/DateOutputTransformation;
.super Ljava/lang/Object;
.source "DateInput.kt"

# interfaces
.implements Landroidx/compose/foundation/text/input/OutputTransformation;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000c\u0010\u000b\u001a\u00020\u000c*\u00020\rH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Landroidx/compose/material3/DateOutputTransformation;",
        "Landroidx/compose/foundation/text/input/OutputTransformation;",
        "dateInputFormat",
        "Landroidx/compose/material3/internal/DateInputFormat;",
        "<init>",
        "(Landroidx/compose/material3/internal/DateInputFormat;)V",
        "firstDelimiterOffset",
        "",
        "secondDelimiterOffset",
        "delimiterString",
        "",
        "transformOutput",
        "",
        "Landroidx/compose/foundation/text/input/TextFieldBuffer;",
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


# instance fields
.field private final dateInputFormat:Landroidx/compose/material3/internal/DateInputFormat;

.field private final delimiterString:Ljava/lang/String;

.field private final firstDelimiterOffset:I

.field private final secondDelimiterOffset:I


# direct methods
.method public constructor <init>(Landroidx/compose/material3/internal/DateInputFormat;)V
    .locals 7

    .line 427
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/material3/DateOutputTransformation;->dateInputFormat:Landroidx/compose/material3/internal/DateInputFormat;

    .line 431
    invoke-virtual {p1}, Landroidx/compose/material3/internal/DateInputFormat;->getPatternWithDelimiters()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1}, Landroidx/compose/material3/internal/DateInputFormat;->getDelimiter()C

    move-result v2

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    iput v0, p0, Landroidx/compose/material3/DateOutputTransformation;->firstDelimiterOffset:I

    .line 433
    invoke-virtual {p1}, Landroidx/compose/material3/internal/DateInputFormat;->getPatternWithDelimiters()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1}, Landroidx/compose/material3/internal/DateInputFormat;->getDelimiter()C

    move-result v2

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    iput v0, p0, Landroidx/compose/material3/DateOutputTransformation;->secondDelimiterOffset:I

    .line 434
    invoke-virtual {p1}, Landroidx/compose/material3/internal/DateInputFormat;->getDelimiter()C

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/material3/DateOutputTransformation;->delimiterString:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public transformOutput(Landroidx/compose/foundation/text/input/TextFieldBuffer;)V
    .locals 2

    .line 437
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    iget v1, p0, Landroidx/compose/material3/DateOutputTransformation;->firstDelimiterOffset:I

    if-ltz v1, :cond_0

    if-gt v1, v0, :cond_0

    .line 438
    iget-object v0, p0, Landroidx/compose/material3/DateOutputTransformation;->delimiterString:Ljava/lang/String;

    invoke-static {p1, v1, v0}, Landroidx/compose/foundation/text/input/TextFieldBufferKt;->insert(Landroidx/compose/foundation/text/input/TextFieldBuffer;ILjava/lang/String;)V

    .line 440
    :cond_0
    iget v0, p0, Landroidx/compose/material3/DateOutputTransformation;->secondDelimiterOffset:I

    iget v1, p0, Landroidx/compose/material3/DateOutputTransformation;->firstDelimiterOffset:I

    if-le v0, v1, :cond_1

    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    iget v1, p0, Landroidx/compose/material3/DateOutputTransformation;->secondDelimiterOffset:I

    if-ltz v1, :cond_1

    if-gt v1, v0, :cond_1

    .line 441
    iget-object p0, p0, Landroidx/compose/material3/DateOutputTransformation;->delimiterString:Ljava/lang/String;

    invoke-static {p1, v1, p0}, Landroidx/compose/foundation/text/input/TextFieldBufferKt;->insert(Landroidx/compose/foundation/text/input/TextFieldBuffer;ILjava/lang/String;)V

    :cond_1
    return-void
.end method
