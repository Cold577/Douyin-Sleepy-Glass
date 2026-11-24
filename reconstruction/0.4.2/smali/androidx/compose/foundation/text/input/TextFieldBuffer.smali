.class public final Landroidx/compose/foundation/text/input/TextFieldBuffer;
.super Ljava/lang/Object;
.source "TextFieldBuffer.kt"

# interfaces
.implements Ljava/lang/Appendable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/foundation/text/input/TextFieldBuffer$ChangeList;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTextFieldBuffer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TextFieldBuffer.kt\nandroidx/compose/foundation/text/input/TextFieldBuffer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 MutableVector.kt\nandroidx/compose/runtime/collection/MutableVectorKt\n+ 4 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n+ 5 InlineClassHelper.kt\nandroidx/compose/foundation/internal/InlineClassHelperKt\n+ 6 TextFieldBuffer.kt\nandroidx/compose/foundation/text/input/TextFieldBufferKt\n+ 7 TextStyleBuffer.kt\nandroidx/compose/foundation/text/input/internal/TextStyleBuffer\n+ 8 IntIntervalTree.kt\nandroidx/compose/foundation/text/input/internal/IntIntervalTree\n+ 9 IntList.kt\nandroidx/collection/IntList\n*L\n1#1,1232:1\n571#1,8:1334\n571#1,8:1363\n571#1,8:1392\n571#1,8:1421\n1#2:1233\n1102#3,2:1234\n1107#3:1236\n1085#3,2:1237\n35#4,5:1239\n97#5,4:1244\n97#5,4:1248\n97#5,4:1297\n97#5,4:1301\n97#5,4:1305\n51#5,4:1309\n97#5,4:1614\n1177#6,45:1252\n97#7,21:1313\n97#7,21:1342\n97#7,21:1371\n97#7,21:1400\n97#7,21:1429\n142#7,5:1450\n148#7:1517\n142#7,5:1532\n148#7:1599\n268#7:1618\n268#7:1622\n425#8,2:1455\n650#8:1457\n671#8,20:1458\n651#8,3:1478\n427#8,4:1481\n655#8:1485\n694#8,21:1486\n656#8:1507\n431#8,4:1508\n435#8,4:1513\n440#8,2:1518\n433#8,12:1520\n425#8,2:1537\n650#8:1539\n671#8,20:1540\n651#8,3:1560\n427#8,4:1563\n655#8:1567\n694#8,21:1568\n656#8:1589\n431#8,4:1590\n435#8,4:1595\n440#8,2:1600\n433#8,12:1602\n966#8,3:1619\n966#8,3:1623\n65#9:1512\n65#9:1594\n*S KotlinDebug\n*F\n+ 1 TextFieldBuffer.kt\nandroidx/compose/foundation/text/input/TextFieldBuffer\n*L\n612#1:1334,8\n646#1:1363,8\n681#1:1392,8\n715#1:1421,8\n191#1:1234,2\n243#1:1236\n243#1:1237,2\n245#1:1239,5\n335#1:1244,4\n336#1:1248,4\n531#1:1297,4\n536#1:1301,4\n541#1:1305,4\n552#1:1309,4\n891#1:1614,4\n362#1:1252,45\n576#1:1313,21\n612#1:1342,21\n646#1:1371,21\n681#1:1400,21\n715#1:1429,21\n769#1:1450,5\n769#1:1517\n818#1:1532,5\n818#1:1599\n919#1:1618\n945#1:1622\n769#1:1455,2\n769#1:1457\n769#1:1458,20\n769#1:1478,3\n769#1:1481,4\n769#1:1485\n769#1:1486,21\n769#1:1507\n769#1:1508,4\n769#1:1513,4\n769#1:1518,2\n769#1:1520,12\n818#1:1537,2\n818#1:1539\n818#1:1540,20\n818#1:1560,3\n818#1:1563,4\n818#1:1567\n818#1:1568,21\n818#1:1589\n818#1:1590,4\n818#1:1595,4\n818#1:1600,2\n818#1:1602,12\n919#1:1619,3\n945#1:1623,3\n769#1:1512\n818#1:1594\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00be\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\r\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0010\u000c\n\u0002\u0008\u0007\n\u0002\u0010\u000e\n\u0002\u0008\u0015\n\u0002\u0010!\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u001f\u0008\u0007\u0018\u00002\u00060\u0001j\u0002`\u0002:\u0002\u00b7\u0001B3\u0008\u0000\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0004\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\r\u0010E\u001a\u00020\u0018H\u0000\u00a2\u0006\u0002\u0008FJ\r\u0010G\u001a\u00020HH\u0000\u00a2\u0006\u0002\u0008IJ9\u0010J\u001a\u00020H2\u0006\u0010K\u001a\u00020\"2\u0006\u0010L\u001a\u00020\"2\u001a\u0008\u0002\u0010M\u001a\u0014\u0012\u000e\u0012\u000c\u0012\u0004\u0012\u00020\u00120Aj\u0002`O\u0018\u00010NH\u0000\u00a2\u0006\u0002\u0008PJ\'\u0010V\u001a\u00020H2\u0006\u0010W\u001a\u00020R2\u0006\u0010K\u001a\u00020\"2\u0006\u0010L\u001a\u00020\"H\u0000\u00a2\u0006\u0004\u0008X\u0010YJ\r\u0010Z\u001a\u00020HH\u0000\u00a2\u0006\u0002\u0008[J\u001e\u0010\\\u001a\u00020H2\u0006\u0010K\u001a\u00020\"2\u0006\u0010L\u001a\u00020\"2\u0006\u0010]\u001a\u00020&JC\u0010\\\u001a\u00020H2\u0006\u0010K\u001a\u00020\"2\u0006\u0010L\u001a\u00020\"2\u0006\u0010]\u001a\u00020&2\u0008\u0008\u0002\u0010^\u001a\u00020\"2\u0008\u0008\u0002\u0010_\u001a\u00020\"2\u0008\u0008\u0002\u0010`\u001a\u00020\u0018H\u0000\u00a2\u0006\u0002\u0008aJ\u0015\u0010b\u001a\u00020H2\u0006\u0010c\u001a\u00020&H\u0000\u00a2\u0006\u0002\u0008dJ\u0016\u0010e\u001a\u00060\u0001j\u0002`\u00022\u0008\u0010]\u001a\u0004\u0018\u00010&H\u0016J&\u0010e\u001a\u00060\u0001j\u0002`\u00022\u0008\u0010]\u001a\u0004\u0018\u00010&2\u0006\u0010K\u001a\u00020\"2\u0006\u0010L\u001a\u00020\"H\u0016J\u0014\u0010e\u001a\u00060\u0001j\u0002`\u00022\u0006\u0010f\u001a\u00020gH\u0016J*\u0010h\u001a\u00020H2\u0006\u0010i\u001a\u00020\"2\u0006\u0010j\u001a\u00020\"2\u0006\u0010k\u001a\u00020\"2\u0008\u0008\u0002\u0010`\u001a\u00020\u0018H\u0002J\u000e\u0010l\u001a\u00020g2\u0006\u0010m\u001a\u00020\"J\u0008\u0010n\u001a\u00020oH\u0016J\u0006\u0010p\u001a\u00020&J\u0008\u0010q\u001a\u00020HH\u0002J\u0006\u0010r\u001a\u00020HJ\u000e\u0010s\u001a\u00020H2\u0006\u0010m\u001a\u00020\"J\u000e\u0010t\u001a\u00020H2\u0006\u0010m\u001a\u00020\"J]\u0010u\u001a\u00020\u00042\u0008\u0008\u0002\u00107\u001a\u00020*2\n\u0008\u0002\u0010;\u001a\u0004\u0018\u00010*2\u001a\u0008\u0002\u0010B\u001a\u0014\u0012\u000e\u0012\u000c\u0012\u0004\u0012\u00020\u00120Aj\u0002`O\u0018\u00010N2\u001a\u0008\u0002\u0010v\u001a\u0014\u0012\u000e\u0012\u000c\u0012\u0004\u0012\u00020\u00120Aj\u0002`O\u0018\u00010NH\u0000\u00a2\u0006\u0004\u0008w\u0010xJ \u0010y\u001a\u00020H2\u0006\u0010m\u001a\u00020\"2\u0006\u0010z\u001a\u00020\u00182\u0006\u0010{\u001a\u00020\u0018H\u0002J\u0017\u0010|\u001a\u00020H2\u0006\u0010}\u001a\u00020*H\u0002\u00a2\u0006\u0004\u0008~\u0010:J\u0018\u0010\u007f\u001a\u00020H2\u0006\u0010}\u001a\u00020*H\u0002\u00a2\u0006\u0005\u0008\u0080\u0001\u0010:J(\u0010\u008a\u0001\u001a\u00020H2\u0007\u0010\u008b\u0001\u001a\u00020\u00122\u0006\u0010K\u001a\u00020\"2\u0006\u0010L\u001a\u00020\"H\u0000\u00a2\u0006\u0003\u0008\u008c\u0001J\u000f\u0010\u008d\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u0011H\u0002JD\u0010\u008e\u0001\u001a\n\u0012\u0005\u0012\u0003H\u0090\u00010\u008f\u0001\"\u000b\u0008\u0000\u0010\u0090\u0001\u0018\u0001*\u00020\u00122\u0008\u0010\u008b\u0001\u001a\u0003H\u0090\u00012\u0006\u0010}\u001a\u00020*2\u0008\u0010\u0091\u0001\u001a\u00030\u0092\u0001H\u0080\u0008\u00a2\u0006\u0006\u0008\u0093\u0001\u0010\u0094\u0001J!\u0010\u0095\u0001\u001a\u00020H2\u0008\u0010\u0096\u0001\u001a\u00030\u0097\u00012\u0006\u0010K\u001a\u00020\"2\u0006\u0010L\u001a\u00020\"J!\u0010\u0095\u0001\u001a\u00020H2\u0008\u0010\u0098\u0001\u001a\u00030\u0099\u00012\u0006\u0010K\u001a\u00020\"2\u0006\u0010L\u001a\u00020\"J4\u0010\u0095\u0001\u001a\n\u0012\u0005\u0012\u00030\u0097\u00010\u008f\u00012\u0008\u0010\u0096\u0001\u001a\u00030\u0097\u00012\u0006\u0010}\u001a\u00020*2\u0008\u0010\u0091\u0001\u001a\u00030\u0092\u0001\u00a2\u0006\u0006\u0008\u009a\u0001\u0010\u009b\u0001J4\u0010\u0095\u0001\u001a\n\u0012\u0005\u0012\u00030\u0099\u00010\u008f\u00012\u0008\u0010\u0098\u0001\u001a\u00030\u0099\u00012\u0006\u0010}\u001a\u00020*2\u0008\u0010\u0091\u0001\u001a\u00030\u0092\u0001\u00a2\u0006\u0006\u0008\u009a\u0001\u0010\u009c\u0001J&\u0010\u009d\u0001\u001a\u0010\u0012\u000c\u0012\n\u0012\u0005\u0012\u00030\u0097\u00010\u008f\u00010N2\u0006\u0010}\u001a\u00020*\u00a2\u0006\u0006\u0008\u009e\u0001\u0010\u009f\u0001J&\u0010\u00a0\u0001\u001a\u0010\u0012\u000c\u0012\n\u0012\u0005\u0012\u00030\u0099\u00010\u008f\u00010N2\u0006\u0010}\u001a\u00020*\u00a2\u0006\u0006\u0008\u00a1\u0001\u0010\u009f\u0001J\u0015\u0010\u00a2\u0001\u001a\u00020\u00182\u000c\u0010\u00a3\u0001\u001a\u0007\u0012\u0002\u0008\u00030\u008f\u0001R\u0014\u0010\u0007\u001a\u00020\u0004X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\"\u0010\u0010\u001a\n\u0012\u0004\u0012\u00020\u0012\u0018\u00010\u0011X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016R\u001a\u0010\u0017\u001a\u00020\u0018X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u001a\"\u0004\u0008\u001b\u0010\u001cR\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001e\u001a\u00020\u00068@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001f\u0010 R\u0011\u0010!\u001a\u00020\"8F\u00a2\u0006\u0006\u001a\u0004\u0008#\u0010$R\u0011\u0010%\u001a\u00020&8F\u00a2\u0006\u0006\u001a\u0004\u0008\'\u0010(R\u0011\u0010)\u001a\u00020*8F\u00a2\u0006\u0006\u001a\u0004\u0008+\u0010,R\u001a\u0010-\u001a\u00020.8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008/\u00100\u001a\u0004\u00081\u00102R\u0011\u00103\u001a\u00020\u00188G\u00a2\u0006\u0006\u001a\u0004\u00083\u0010\u001aR\u0010\u00104\u001a\u00020*X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u00105R$\u00107\u001a\u00020*2\u0006\u00106\u001a\u00020*8F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u00088\u0010,\"\u0004\u00089\u0010:R(\u0010;\u001a\u0004\u0018\u00010*2\u0008\u00106\u001a\u0004\u0018\u00010*@BX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008<\u0010=\"\u0004\u0008>\u0010?R:\u0010B\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00120A\u0018\u00010@2\u0014\u00106\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00120A\u0018\u00010@@BX\u0080\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008C\u0010DR:\u0010S\u001a\u0010\u0012\u0004\u0012\u00020R\u0012\u0004\u0012\u00020*\u0018\u00010Q2\u0014\u00106\u001a\u0010\u0012\u0004\u0012\u00020R\u0012\u0004\u0012\u00020*\u0018\u00010Q@BX\u0080\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008T\u0010UR\u001d\u0010\u0081\u0001\u001a\u00020\u0018X\u0080\u000e\u00a2\u0006\u0010\n\u0000\u001a\u0005\u0008\u0082\u0001\u0010\u001a\"\u0005\u0008\u0083\u0001\u0010\u001cR2\u0010\u0084\u0001\u001a\u0015\u0012\u000e\u0012\u000c\u0012\u0004\u0012\u00020\u00120Aj\u0002`O\u0018\u00010\u0085\u0001X\u0080\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u0086\u0001\u0010\u0087\u0001\"\u0006\u0008\u0088\u0001\u0010\u0089\u0001R\u001d\u0010\u00a4\u0001\u001a\u00020\u0018*\u0007\u0012\u0002\u0008\u00030\u008f\u00018F\u00a2\u0006\u0008\u001a\u0006\u0008\u00a4\u0001\u0010\u00a5\u0001R2\u0010\u00a6\u0001\u001a\u00020**\u0007\u0012\u0002\u0008\u00030\u008f\u00012\u0006\u00106\u001a\u00020*8F@FX\u0086\u000e\u00a2\u0006\u0010\u001a\u0006\u0008\u00a7\u0001\u0010\u00a8\u0001\"\u0006\u0008\u00a9\u0001\u0010\u00aa\u0001R7\u0010\u0096\u0001\u001a\u00030\u0097\u0001*\n\u0012\u0005\u0012\u00030\u0097\u00010\u008f\u00012\u0007\u00106\u001a\u00030\u0097\u00018F@FX\u0086\u000e\u00a2\u0006\u0010\u001a\u0006\u0008\u00ab\u0001\u0010\u00ac\u0001\"\u0006\u0008\u00ad\u0001\u0010\u00ae\u0001R7\u0010\u0098\u0001\u001a\u00030\u0099\u0001*\n\u0012\u0005\u0012\u00030\u0099\u00010\u008f\u00012\u0007\u00106\u001a\u00030\u0099\u00018F@FX\u0086\u000e\u00a2\u0006\u0010\u001a\u0006\u0008\u00af\u0001\u0010\u00b0\u0001\"\u0006\u0008\u00b1\u0001\u0010\u00b2\u0001R4\u0010\u0091\u0001\u001a\u00030\u0092\u0001*\u0007\u0012\u0002\u0008\u00030\u008f\u00012\u0007\u00106\u001a\u00030\u0092\u00018F@FX\u0086\u000e\u00a2\u0006\u0010\u001a\u0006\u0008\u00b3\u0001\u0010\u00b4\u0001\"\u0006\u0008\u00b5\u0001\u0010\u00b6\u0001\u00a8\u0006\u00b8\u0001"
    }
    d2 = {
        "Landroidx/compose/foundation/text/input/TextFieldBuffer;",
        "Ljava/lang/Appendable;",
        "Lkotlin/text/Appendable;",
        "initialValue",
        "Landroidx/compose/foundation/text/input/TextFieldCharSequence;",
        "initialChanges",
        "Landroidx/compose/foundation/text/input/internal/ChangeTracker;",
        "originalValue",
        "offsetMappingCalculator",
        "Landroidx/compose/foundation/text/input/internal/OffsetMappingCalculator;",
        "<init>",
        "(Landroidx/compose/foundation/text/input/TextFieldCharSequence;Landroidx/compose/foundation/text/input/internal/ChangeTracker;Landroidx/compose/foundation/text/input/TextFieldCharSequence;Landroidx/compose/foundation/text/input/internal/OffsetMappingCalculator;)V",
        "getOriginalValue$foundation",
        "()Landroidx/compose/foundation/text/input/TextFieldCharSequence;",
        "buffer",
        "Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;",
        "textStyleBuffer",
        "Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;",
        "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
        "getTextStyleBuffer$foundation",
        "()Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;",
        "setTextStyleBuffer$foundation",
        "(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)V",
        "suggestionSelected",
        "",
        "getSuggestionSelected$foundation",
        "()Z",
        "setSuggestionSelected$foundation",
        "(Z)V",
        "backingChangeTracker",
        "changeTracker",
        "getChangeTracker$foundation",
        "()Landroidx/compose/foundation/text/input/internal/ChangeTracker;",
        "length",
        "",
        "getLength",
        "()I",
        "originalText",
        "",
        "getOriginalText",
        "()Ljava/lang/CharSequence;",
        "originalSelection",
        "Landroidx/compose/ui/text/TextRange;",
        "getOriginalSelection-d9O1mEE",
        "()J",
        "changes",
        "Landroidx/compose/foundation/text/input/TextFieldBuffer$ChangeList;",
        "getChanges$annotations",
        "()V",
        "getChanges",
        "()Landroidx/compose/foundation/text/input/TextFieldBuffer$ChangeList;",
        "hasSelection",
        "selectionInChars",
        "J",
        "value",
        "selection",
        "getSelection-d9O1mEE",
        "setSelection-5zc-tL8",
        "(J)V",
        "composition",
        "getComposition-MzsxiRA$foundation",
        "()Landroidx/compose/ui/text/TextRange;",
        "setComposition-OEnZFl4",
        "(Landroidx/compose/ui/text/TextRange;)V",
        "Landroidx/compose/runtime/collection/MutableVector;",
        "Landroidx/compose/ui/text/AnnotatedString$Range;",
        "composingAnnotations",
        "getComposingAnnotations$foundation",
        "()Landroidx/compose/runtime/collection/MutableVector;",
        "hasComposition",
        "hasComposition$foundation",
        "commitComposition",
        "",
        "commitComposition$foundation",
        "setComposition",
        "start",
        "end",
        "annotations",
        "",
        "Landroidx/compose/foundation/text/input/PlacedAnnotation;",
        "setComposition$foundation",
        "Lkotlin/Pair;",
        "Landroidx/compose/foundation/text/input/TextHighlightType;",
        "highlight",
        "getHighlight$foundation",
        "()Lkotlin/Pair;",
        "setHighlight",
        "type",
        "setHighlight-K7f2yys$foundation",
        "(III)V",
        "clearHighlight",
        "clearHighlight$foundation",
        "replace",
        "text",
        "textStart",
        "textEnd",
        "isFromHardwareSource",
        "replace$foundation",
        "setTextIfChanged",
        "newText",
        "setTextIfChanged$foundation",
        "append",
        "char",
        "",
        "onTextWillChange",
        "replaceStart",
        "replaceEnd",
        "newLength",
        "charAt",
        "index",
        "toString",
        "",
        "asCharSequence",
        "clearChangeList",
        "revertAllChanges",
        "placeCursorBeforeCharAt",
        "placeCursorAfterCharAt",
        "toTextFieldCharSequence",
        "outputAnnotations",
        "toTextFieldCharSequence-wFTz33Y$foundation",
        "(JLandroidx/compose/ui/text/TextRange;Ljava/util/List;Ljava/util/List;)Landroidx/compose/foundation/text/input/TextFieldCharSequence;",
        "requireValidIndex",
        "startExclusive",
        "endExclusive",
        "requireValidRange",
        "range",
        "requireValidRange-5zc-tL8",
        "requireValidStyleRange",
        "requireValidStyleRange-5zc-tL8",
        "canCallAddStyle",
        "getCanCallAddStyle$foundation",
        "setCanCallAddStyle$foundation",
        "outputTransformationAnnotations",
        "",
        "getOutputTransformationAnnotations$foundation",
        "()Ljava/util/List;",
        "setOutputTransformationAnnotations$foundation",
        "(Ljava/util/List;)V",
        "addAnnotation",
        "annotation",
        "addAnnotation$foundation",
        "requireTextFieldBuffer",
        "addAnnotationToBuffer",
        "Landroidx/compose/foundation/text/input/TrackedRange;",
        "T",
        "expandPolicy",
        "Landroidx/compose/foundation/text/input/ExpandPolicy;",
        "addAnnotationToBuffer-Ym7hk7s$foundation",
        "(Landroidx/compose/ui/text/AnnotatedString$Annotation;JI)Landroidx/compose/foundation/text/input/TrackedRange;",
        "addStyle",
        "spanStyle",
        "Landroidx/compose/ui/text/SpanStyle;",
        "paragraphStyle",
        "Landroidx/compose/ui/text/ParagraphStyle;",
        "addStyle-Ym7hk7s",
        "(Landroidx/compose/ui/text/SpanStyle;JI)Landroidx/compose/foundation/text/input/TrackedRange;",
        "(Landroidx/compose/ui/text/ParagraphStyle;JI)Landroidx/compose/foundation/text/input/TrackedRange;",
        "getSpanStyles",
        "getSpanStyles-5zc-tL8",
        "(J)Ljava/util/List;",
        "getParagraphStyles",
        "getParagraphStyles-5zc-tL8",
        "removeStyle",
        "trackedRange",
        "isValid",
        "(Landroidx/compose/foundation/text/input/TrackedRange;)Z",
        "textRange",
        "getTextRange--jx7JFs",
        "(Landroidx/compose/foundation/text/input/TrackedRange;)J",
        "setTextRange-FDrldGo",
        "(Landroidx/compose/foundation/text/input/TrackedRange;J)V",
        "getSpanStyle",
        "(Landroidx/compose/foundation/text/input/TrackedRange;)Landroidx/compose/ui/text/SpanStyle;",
        "setSpanStyle",
        "(Landroidx/compose/foundation/text/input/TrackedRange;Landroidx/compose/ui/text/SpanStyle;)V",
        "getParagraphStyle",
        "(Landroidx/compose/foundation/text/input/TrackedRange;)Landroidx/compose/ui/text/ParagraphStyle;",
        "setParagraphStyle",
        "(Landroidx/compose/foundation/text/input/TrackedRange;Landroidx/compose/ui/text/ParagraphStyle;)V",
        "getExpandPolicy-DIMv-cw",
        "(Landroidx/compose/foundation/text/input/TrackedRange;)I",
        "setExpandPolicy-JFYQ5Ro",
        "(Landroidx/compose/foundation/text/input/TrackedRange;I)V",
        "ChangeList",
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
.field private backingChangeTracker:Landroidx/compose/foundation/text/input/internal/ChangeTracker;

.field private final buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

.field private canCallAddStyle:Z

.field private composingAnnotations:Landroidx/compose/runtime/collection/MutableVector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/collection/MutableVector<",
            "Landroidx/compose/ui/text/AnnotatedString$Range<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;>;"
        }
    .end annotation
.end field

.field private composition:Landroidx/compose/ui/text/TextRange;

.field private highlight:Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Pair<",
            "Landroidx/compose/foundation/text/input/TextHighlightType;",
            "Landroidx/compose/ui/text/TextRange;",
            ">;"
        }
    .end annotation
.end field

.field private final offsetMappingCalculator:Landroidx/compose/foundation/text/input/internal/OffsetMappingCalculator;

.field private final originalValue:Landroidx/compose/foundation/text/input/TextFieldCharSequence;

.field private outputTransformationAnnotations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/ui/text/AnnotatedString$Range<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;>;"
        }
    .end annotation
.end field

.field private selectionInChars:J

.field private suggestionSelected:Z

.field private textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/foundation/text/input/internal/TextStyleBuffer<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/compose/foundation/text/input/TextFieldCharSequence;Landroidx/compose/foundation/text/input/internal/ChangeTracker;Landroidx/compose/foundation/text/input/TextFieldCharSequence;Landroidx/compose/foundation/text/input/internal/OffsetMappingCalculator;)V
    .locals 3

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p3, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->originalValue:Landroidx/compose/foundation/text/input/TextFieldCharSequence;

    .line 63
    iput-object p4, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->offsetMappingCalculator:Landroidx/compose/foundation/text/input/internal/OffsetMappingCalculator;

    .line 66
    new-instance p3, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    move-object p4, p1

    check-cast p4, Ljava/lang/CharSequence;

    invoke-direct {p3, p4}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;-><init>(Ljava/lang/CharSequence;)V

    iput-object p3, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    .line 69
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getTextFieldTextStyles()Landroidx/compose/foundation/text/input/TextFieldTextStylesImpl;

    move-result-object p3

    const/4 p4, 0x0

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    .line 70
    new-instance p3, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getTextFieldTextStyles()Landroidx/compose/foundation/text/input/TextFieldTextStylesImpl;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/TextFieldTextStylesImpl;->getTextStyleBuffer$foundation()Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    move-result-object v1

    const/4 v2, 0x2

    invoke-direct {p3, v1, p4, v2, v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;-><init>(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_0

    :cond_0
    move-object p3, v0

    .line 69
    :goto_0
    iput-object p3, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    if-eqz p2, :cond_1

    .line 87
    new-instance p3, Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    invoke-direct {p3, p2}, Landroidx/compose/foundation/text/input/internal/ChangeTracker;-><init>(Landroidx/compose/foundation/text/input/internal/ChangeTracker;)V

    goto :goto_1

    :cond_1
    move-object p3, v0

    :goto_1
    iput-object p3, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->backingChangeTracker:Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    .line 139
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getSelection-d9O1mEE()J

    move-result-wide p2

    iput-wide p2, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->selectionInChars:J

    .line 172
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getComposition-MzsxiRA()Landroidx/compose/ui/text/TextRange;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composition:Landroidx/compose/ui/text/TextRange;

    .line 190
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getComposingAnnotations()Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/util/Collection;

    if-eqz p2, :cond_3

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3

    .line 191
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getComposingAnnotations()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    new-instance p3, Landroidx/compose/foundation/text/input/TextFieldBuffer$$ExternalSyntheticLambda0;

    invoke-direct {p3, p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/foundation/text/input/TextFieldCharSequence;)V

    .line 1234
    new-array p1, p2, [Landroidx/compose/ui/text/AnnotatedString$Range;

    move v0, p4

    :goto_2
    if-ge v0, p2, :cond_2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1235
    :cond_2
    new-instance v0, Landroidx/compose/runtime/collection/MutableVector;

    invoke-direct {v0, p1, p2}, Landroidx/compose/runtime/collection/MutableVector;-><init>([Ljava/lang/Object;I)V

    .line 190
    :cond_3
    iput-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composingAnnotations:Landroidx/compose/runtime/collection/MutableVector;

    .line 547
    iget-object p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->offsetMappingCalculator:Landroidx/compose/foundation/text/input/internal/OffsetMappingCalculator;

    if-eqz p1, :cond_4

    const/4 p4, 0x1

    :cond_4
    iput-boolean p4, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->canCallAddStyle:Z

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/foundation/text/input/TextFieldCharSequence;Landroidx/compose/foundation/text/input/internal/ChangeTracker;Landroidx/compose/foundation/text/input/TextFieldCharSequence;Landroidx/compose/foundation/text/input/internal/OffsetMappingCalculator;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p6, p5, 0x2

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    move-object p3, p1

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    move-object p4, v0

    .line 59
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/compose/foundation/text/input/TextFieldBuffer;-><init>(Landroidx/compose/foundation/text/input/TextFieldCharSequence;Landroidx/compose/foundation/text/input/internal/ChangeTracker;Landroidx/compose/foundation/text/input/TextFieldCharSequence;Landroidx/compose/foundation/text/input/internal/OffsetMappingCalculator;)V

    return-void
.end method

.method public static final synthetic access$requireTextFieldBuffer(Landroidx/compose/foundation/text/input/TextFieldBuffer;)Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;
    .locals 0

    .line 58
    invoke-direct {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireTextFieldBuffer()Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    move-result-object p0

    return-object p0
.end method

.method private final clearChangeList()V
    .locals 0

    .line 434
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getChangeTracker$foundation()Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/ChangeTracker;->clearChanges()V

    return-void
.end method

.method static final composingAnnotations$lambda$0(Landroidx/compose/foundation/text/input/TextFieldCharSequence;I)Landroidx/compose/ui/text/AnnotatedString$Range;
    .locals 0

    .line 192
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getComposingAnnotations()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/text/AnnotatedString$Range;

    return-object p0
.end method

.method public static synthetic getChanges$annotations()V
    .locals 0

    return-void
.end method

.method private final onTextWillChange(IIIZ)V
    .locals 2

    .line 409
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getChangeTracker$foundation()Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Landroidx/compose/foundation/text/input/internal/ChangeTracker;->trackChange(IIIZ)V

    .line 410
    iget-object p4, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->offsetMappingCalculator:Landroidx/compose/foundation/text/input/internal/OffsetMappingCalculator;

    if-eqz p4, :cond_0

    invoke-virtual {p4, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/OffsetMappingCalculator;->recordEditOperation(III)V

    .line 416
    :cond_0
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getSelection-d9O1mEE()J

    move-result-wide v0

    invoke-static {v0, v1, p1, p2, p3}, Landroidx/compose/foundation/text/input/TextFieldBufferKt;->adjustTextRange-vJH6DeI(JIII)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->selectionInChars:J

    .line 417
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->replaceText(III)Z

    :cond_1
    return-void
.end method

.method static synthetic onTextWillChange$default(Landroidx/compose/foundation/text/input/TextFieldBuffer;IIIZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 400
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->onTextWillChange(IIIZ)V

    return-void
.end method

.method public static synthetic replace$foundation$default(Landroidx/compose/foundation/text/input/TextFieldBuffer;IILjava/lang/CharSequence;IIZILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p8, p7, 0x8

    const/4 v0, 0x0

    if-eqz p8, :cond_0

    move p4, v0

    :cond_0
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_1

    .line 327
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p5

    :cond_1
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_2

    move p6, v0

    .line 322
    :cond_2
    invoke-virtual/range {p0 .. p6}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->replace$foundation(IILjava/lang/CharSequence;IIZ)V

    return-void
.end method

.method private final requireTextFieldBuffer()Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/foundation/text/input/internal/TextStyleBuffer<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;"
        }
    .end annotation

    .line 562
    iget-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    if-nez v0, :cond_0

    .line 563
    new-instance v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2, v3}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;-><init>(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    :cond_0
    return-object v0
.end method

.method private final requireValidIndex(IZZ)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    const/4 p2, -0x1

    :goto_0
    const/4 v1, 0x1

    .line 529
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result p0

    if-nez p3, :cond_1

    add-int/2addr p0, v1

    :cond_1
    if-gt p2, p1, :cond_2

    if-ge p1, p0, :cond_2

    move v0, v1

    :cond_2
    if-nez v0, :cond_3

    .line 531
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Expected "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " to be in ["

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1298
    invoke-static {p0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method private final requireValidRange-5zc-tL8(J)V
    .locals 2

    const/4 v0, 0x0

    .line 535
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result p0

    invoke-static {v0, p0}, Landroidx/compose/ui/text/TextRangeKt;->TextRange(II)J

    move-result-wide v0

    .line 536
    invoke-static {v0, v1, p1, p2}, Landroidx/compose/ui/text/TextRange;->contains-5zc-tL8(JJ)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->toString-impl(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1}, Landroidx/compose/ui/text/TextRange;->toString-impl(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Expected "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " to be in "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1302
    invoke-static {p0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private final requireValidStyleRange-5zc-tL8(J)V
    .locals 0

    .line 540
    invoke-direct {p0, p1, p2}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireValidRange-5zc-tL8(J)V

    .line 541
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getReversed-impl(J)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->toString-impl(J)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " to not be reversed."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1306
    invoke-static {p0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static synthetic setComposition$foundation$default(Landroidx/compose/foundation/text/input/TextFieldBuffer;IILjava/util/List;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 223
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->setComposition$foundation(IILjava/util/List;)V

    return-void
.end method

.method private final setComposition-OEnZFl4(Landroidx/compose/ui/text/TextRange;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 175
    invoke-virtual {p1}, Landroidx/compose/ui/text/TextRange;->unbox-impl()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/ui/text/TextRange;->getCollapsed-impl(J)Z

    move-result v0

    if-nez v0, :cond_0

    .line 180
    iput-object p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composition:Landroidx/compose/ui/text/TextRange;

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 176
    iput-object p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composition:Landroidx/compose/ui/text/TextRange;

    .line 178
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composingAnnotations:Landroidx/compose/runtime/collection/MutableVector;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/compose/runtime/collection/MutableVector;->clear()V

    :cond_1
    return-void
.end method

.method public static synthetic toTextFieldCharSequence-wFTz33Y$foundation$default(Landroidx/compose/foundation/text/input/TextFieldBuffer;JLandroidx/compose/ui/text/TextRange;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)Landroidx/compose/foundation/text/input/TextFieldCharSequence;
    .locals 6

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    .line 507
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getSelection-d9O1mEE()J

    move-result-wide p1

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p6, 0x2

    if-eqz p1, :cond_1

    .line 508
    iget-object p3, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composition:Landroidx/compose/ui/text/TextRange;

    :cond_1
    move-object v3, p3

    and-int/lit8 p1, p6, 0x4

    const/4 p2, 0x0

    if-eqz p1, :cond_3

    .line 510
    iget-object p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composingAnnotations:Landroidx/compose/runtime/collection/MutableVector;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroidx/compose/runtime/collection/MutableVector;->asMutableList()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    move-object p3, p1

    check-cast p3, Ljava/util/Collection;

    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_2

    move-object p4, p1

    goto :goto_0

    :cond_2
    move-object p4, p2

    :cond_3
    :goto_0
    move-object v4, p4

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_4

    move-object v5, p2

    goto :goto_1

    :cond_4
    move-object v5, p5

    :goto_1
    move-object v0, p0

    .line 506
    invoke-virtual/range {v0 .. v5}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->toTextFieldCharSequence-wFTz33Y$foundation(JLandroidx/compose/ui/text/TextRange;Ljava/util/List;Ljava/util/List;)Landroidx/compose/foundation/text/input/TextFieldCharSequence;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final addAnnotation$foundation(Landroidx/compose/ui/text/AnnotatedString$Annotation;II)V
    .locals 1

    .line 552
    iget-boolean v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->canCallAddStyle:Z

    if-nez v0, :cond_0

    .line 553
    const-string v0, "You can add styling to a [TextFieldBuffer] only from an [OutputTransformation]."

    .line 1310
    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 555
    :cond_0
    iget-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->outputTransformationAnnotations:Ljava/util/List;

    if-nez v0, :cond_1

    .line 556
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->outputTransformationAnnotations:Ljava/util/List;

    :cond_1
    if-eqz v0, :cond_2

    .line 558
    new-instance p0, Landroidx/compose/ui/text/AnnotatedString$Range;

    invoke-direct {p0, p1, p2, p3}, Landroidx/compose/ui/text/AnnotatedString$Range;-><init>(Ljava/lang/Object;II)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method public final synthetic addAnnotationToBuffer-Ym7hk7s$foundation(Landroidx/compose/ui/text/AnnotatedString$Annotation;JI)Landroidx/compose/foundation/text/input/TrackedRange;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">(TT;JI)",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "TT;>;"
        }
    .end annotation

    .line 571
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v0

    .line 572
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result p2

    .line 574
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getChangeTracker$foundation()Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    move-result-object p3

    sub-int v1, p2, v0

    const/4 v2, 0x0

    invoke-virtual {p3, v0, p2, v1, v2}, Landroidx/compose/foundation/text/input/internal/ChangeTracker;->trackChange(IIIZ)V

    .line 575
    invoke-static {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->access$requireTextFieldBuffer(Landroidx/compose/foundation/text/input/TextFieldBuffer;)Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    move-result-object p0

    .line 578
    invoke-static {p4}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getStartExpands-impl$foundation(I)Z

    move-result p3

    invoke-static {p4}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getEndExpands-impl$foundation(I)Z

    move-result p4

    invoke-static {v0, p2, p3, p4}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 1313
    invoke-static {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$getMutable$p(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)Z

    move-result p4

    if-nez p4, :cond_0

    .line 1314
    const-string p4, "This TextStyleBuffer is immutable"

    invoke-static {p4}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 1319
    :cond_0
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result p4

    const/4 v0, 0x1

    .line 1321
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v1

    .line 1318
    invoke-static {p0, p4, v0, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result p4

    .line 1325
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v0

    .line 1327
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v1

    .line 1324
    invoke-static {p0, v0, v2, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result v0

    .line 1331
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v1

    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result p2

    invoke-static {p4, v0, v1, p2}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 1332
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object p4

    invoke-virtual {p4, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->addInterval-ZYjWoSQ(Ljava/lang/Object;J)J

    move-result-wide p1

    .line 1333
    new-instance p3, Landroidx/compose/foundation/text/input/TrackedRange;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getId$foundation()Ljava/lang/Object;

    move-result-object p0

    const/4 p4, 0x0

    invoke-direct {p3, p0, p1, p2, p4}, Landroidx/compose/foundation/text/input/TrackedRange;-><init>(Ljava/lang/Object;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p3
.end method

.method public final addStyle(Landroidx/compose/ui/text/ParagraphStyle;II)V
    .locals 4

    .line 643
    sget-boolean v0, Landroidx/compose/foundation/ComposeFoundationFlags;->isBasicTextFieldStyledTextEnabled:Z

    if-eqz v0, :cond_1

    .line 644
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRangeKt;->TextRange(II)J

    move-result-wide p2

    .line 645
    invoke-direct {p0, p2, p3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireValidStyleRange-5zc-tL8(J)V

    .line 646
    check-cast p1, Landroidx/compose/ui/text/AnnotatedString$Annotation;

    sget-object v0, Landroidx/compose/foundation/text/input/ExpandPolicy;->Companion:Landroidx/compose/foundation/text/input/ExpandPolicy$Companion;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/ExpandPolicy$Companion;->getAtEnd-RfBwNNI()I

    move-result v0

    .line 1363
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v1

    .line 1364
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result p2

    .line 1366
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getChangeTracker$foundation()Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    move-result-object p3

    sub-int v2, p2, v1

    const/4 v3, 0x0

    invoke-virtual {p3, v1, p2, v2, v3}, Landroidx/compose/foundation/text/input/internal/ChangeTracker;->trackChange(IIIZ)V

    .line 1367
    invoke-static {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->access$requireTextFieldBuffer(Landroidx/compose/foundation/text/input/TextFieldBuffer;)Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    move-result-object p0

    .line 1370
    invoke-static {v0}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getStartExpands-impl$foundation(I)Z

    move-result p3

    invoke-static {v0}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getEndExpands-impl$foundation(I)Z

    move-result v0

    invoke-static {v1, p2, p3, v0}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 1371
    invoke-static {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$getMutable$p(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1372
    const-string v0, "This TextStyleBuffer is immutable"

    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 1377
    :cond_0
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v0

    const/4 v1, 0x1

    .line 1379
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v2

    .line 1376
    invoke-static {p0, v0, v1, v2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result v0

    .line 1383
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v1

    .line 1385
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v2

    .line 1382
    invoke-static {p0, v1, v3, v2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result v1

    .line 1389
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v2

    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result p2

    invoke-static {v0, v1, v2, p2}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 1390
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->addInterval-ZYjWoSQ(Ljava/lang/Object;J)J

    move-result-wide p1

    .line 1391
    new-instance p3, Landroidx/compose/foundation/text/input/TrackedRange;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getId$foundation()Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    invoke-direct {p3, p0, p1, p2, v0}, Landroidx/compose/foundation/text/input/TrackedRange;-><init>(Ljava/lang/Object;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void

    .line 648
    :cond_1
    check-cast p1, Landroidx/compose/ui/text/AnnotatedString$Annotation;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->addAnnotation$foundation(Landroidx/compose/ui/text/AnnotatedString$Annotation;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-void
.end method

.method public final addStyle(Landroidx/compose/ui/text/SpanStyle;II)V
    .locals 4

    .line 609
    sget-boolean v0, Landroidx/compose/foundation/ComposeFoundationFlags;->isBasicTextFieldStyledTextEnabled:Z

    if-eqz v0, :cond_1

    .line 610
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRangeKt;->TextRange(II)J

    move-result-wide p2

    .line 611
    invoke-direct {p0, p2, p3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireValidStyleRange-5zc-tL8(J)V

    .line 612
    check-cast p1, Landroidx/compose/ui/text/AnnotatedString$Annotation;

    sget-object v0, Landroidx/compose/foundation/text/input/ExpandPolicy;->Companion:Landroidx/compose/foundation/text/input/ExpandPolicy$Companion;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/ExpandPolicy$Companion;->getAtEnd-RfBwNNI()I

    move-result v0

    .line 1334
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v1

    .line 1335
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result p2

    .line 1337
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getChangeTracker$foundation()Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    move-result-object p3

    sub-int v2, p2, v1

    const/4 v3, 0x0

    invoke-virtual {p3, v1, p2, v2, v3}, Landroidx/compose/foundation/text/input/internal/ChangeTracker;->trackChange(IIIZ)V

    .line 1338
    invoke-static {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->access$requireTextFieldBuffer(Landroidx/compose/foundation/text/input/TextFieldBuffer;)Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    move-result-object p0

    .line 1341
    invoke-static {v0}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getStartExpands-impl$foundation(I)Z

    move-result p3

    invoke-static {v0}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getEndExpands-impl$foundation(I)Z

    move-result v0

    invoke-static {v1, p2, p3, v0}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 1342
    invoke-static {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$getMutable$p(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1343
    const-string v0, "This TextStyleBuffer is immutable"

    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 1348
    :cond_0
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v0

    const/4 v1, 0x1

    .line 1350
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v2

    .line 1347
    invoke-static {p0, v0, v1, v2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result v0

    .line 1354
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v1

    .line 1356
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v2

    .line 1353
    invoke-static {p0, v1, v3, v2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result v1

    .line 1360
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v2

    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result p2

    invoke-static {v0, v1, v2, p2}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 1361
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->addInterval-ZYjWoSQ(Ljava/lang/Object;J)J

    move-result-wide p1

    .line 1362
    new-instance p3, Landroidx/compose/foundation/text/input/TrackedRange;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getId$foundation()Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    invoke-direct {p3, p0, p1, p2, v0}, Landroidx/compose/foundation/text/input/TrackedRange;-><init>(Ljava/lang/Object;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void

    .line 614
    :cond_1
    check-cast p1, Landroidx/compose/ui/text/AnnotatedString$Annotation;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->addAnnotation$foundation(Landroidx/compose/ui/text/AnnotatedString$Annotation;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-void
.end method

.method public final addStyle-Ym7hk7s(Landroidx/compose/ui/text/ParagraphStyle;JI)Landroidx/compose/foundation/text/input/TrackedRange;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/text/ParagraphStyle;",
            "JI)",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "Landroidx/compose/ui/text/ParagraphStyle;",
            ">;"
        }
    .end annotation

    .line 713
    invoke-direct {p0, p2, p3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireValidStyleRange-5zc-tL8(J)V

    .line 714
    sget-boolean v0, Landroidx/compose/foundation/ComposeFoundationFlags;->isBasicTextFieldStyledTextEnabled:Z

    if-eqz v0, :cond_1

    .line 715
    check-cast p1, Landroidx/compose/ui/text/AnnotatedString$Annotation;

    .line 1421
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v0

    .line 1422
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result p2

    .line 1424
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getChangeTracker$foundation()Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    move-result-object p3

    sub-int v1, p2, v0

    const/4 v2, 0x0

    invoke-virtual {p3, v0, p2, v1, v2}, Landroidx/compose/foundation/text/input/internal/ChangeTracker;->trackChange(IIIZ)V

    .line 1425
    invoke-static {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->access$requireTextFieldBuffer(Landroidx/compose/foundation/text/input/TextFieldBuffer;)Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    move-result-object p0

    .line 1428
    invoke-static {p4}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getStartExpands-impl$foundation(I)Z

    move-result p3

    invoke-static {p4}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getEndExpands-impl$foundation(I)Z

    move-result p4

    invoke-static {v0, p2, p3, p4}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 1429
    invoke-static {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$getMutable$p(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)Z

    move-result p4

    if-nez p4, :cond_0

    .line 1430
    const-string p4, "This TextStyleBuffer is immutable"

    invoke-static {p4}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 1435
    :cond_0
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result p4

    const/4 v0, 0x1

    .line 1437
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v1

    .line 1434
    invoke-static {p0, p4, v0, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result p4

    .line 1441
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v0

    .line 1443
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v1

    .line 1440
    invoke-static {p0, v0, v2, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result v0

    .line 1447
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v1

    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result p2

    invoke-static {p4, v0, v1, p2}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 1448
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object p4

    invoke-virtual {p4, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->addInterval-ZYjWoSQ(Ljava/lang/Object;J)J

    move-result-wide p1

    .line 1449
    new-instance p3, Landroidx/compose/foundation/text/input/TrackedRange;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getId$foundation()Ljava/lang/Object;

    move-result-object p0

    const/4 p4, 0x0

    invoke-direct {p3, p0, p1, p2, p4}, Landroidx/compose/foundation/text/input/TrackedRange;-><init>(Ljava/lang/Object;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p3

    .line 717
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 718
    const-string p1, "The ComposeFoundationFlags.isBasicTextFieldStyledTextEnabled must be enabled to use this API."

    .line 717
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final addStyle-Ym7hk7s(Landroidx/compose/ui/text/SpanStyle;JI)Landroidx/compose/foundation/text/input/TrackedRange;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/text/SpanStyle;",
            "JI)",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "Landroidx/compose/ui/text/SpanStyle;",
            ">;"
        }
    .end annotation

    .line 679
    invoke-direct {p0, p2, p3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireValidStyleRange-5zc-tL8(J)V

    .line 680
    sget-boolean v0, Landroidx/compose/foundation/ComposeFoundationFlags;->isBasicTextFieldStyledTextEnabled:Z

    if-eqz v0, :cond_1

    .line 681
    check-cast p1, Landroidx/compose/ui/text/AnnotatedString$Annotation;

    .line 1392
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v0

    .line 1393
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result p2

    .line 1395
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getChangeTracker$foundation()Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    move-result-object p3

    sub-int v1, p2, v0

    const/4 v2, 0x0

    invoke-virtual {p3, v0, p2, v1, v2}, Landroidx/compose/foundation/text/input/internal/ChangeTracker;->trackChange(IIIZ)V

    .line 1396
    invoke-static {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->access$requireTextFieldBuffer(Landroidx/compose/foundation/text/input/TextFieldBuffer;)Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    move-result-object p0

    .line 1399
    invoke-static {p4}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getStartExpands-impl$foundation(I)Z

    move-result p3

    invoke-static {p4}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getEndExpands-impl$foundation(I)Z

    move-result p4

    invoke-static {v0, p2, p3, p4}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 1400
    invoke-static {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$getMutable$p(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)Z

    move-result p4

    if-nez p4, :cond_0

    .line 1401
    const-string p4, "This TextStyleBuffer is immutable"

    invoke-static {p4}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 1406
    :cond_0
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result p4

    const/4 v0, 0x1

    .line 1408
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v1

    .line 1405
    invoke-static {p0, p4, v0, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result p4

    .line 1412
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v0

    .line 1414
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v1

    .line 1411
    invoke-static {p0, v0, v2, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result v0

    .line 1418
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v1

    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result p2

    invoke-static {p4, v0, v1, p2}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 1419
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object p4

    invoke-virtual {p4, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->addInterval-ZYjWoSQ(Ljava/lang/Object;J)J

    move-result-wide p1

    .line 1420
    new-instance p3, Landroidx/compose/foundation/text/input/TrackedRange;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getId$foundation()Ljava/lang/Object;

    move-result-object p0

    const/4 p4, 0x0

    invoke-direct {p3, p0, p1, p2, p4}, Landroidx/compose/foundation/text/input/TrackedRange;-><init>(Ljava/lang/Object;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p3

    .line 683
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 684
    const-string p1, "The ComposeFoundationFlags.isBasicTextFieldStyledTextEnabled must be enabled to use this API."

    .line 683
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public append(C)Ljava/lang/Appendable;
    .locals 12

    .line 388
    move-object v0, p0

    check-cast v0, Landroidx/compose/foundation/text/input/TextFieldBuffer;

    .line 389
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->onTextWillChange(IIIZ)V

    .line 390
    iget-object v4, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {v4}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result v5

    iget-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result v6

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Ljava/lang/CharSequence;

    const/16 v10, 0x18

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->replace$default(Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;IILjava/lang/CharSequence;IIILjava/lang/Object;)V

    .line 388
    check-cast p0, Ljava/lang/Appendable;

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .locals 12

    .line 370
    move-object v0, p0

    check-cast v0, Landroidx/compose/foundation/text/input/TextFieldBuffer;

    if-eqz p1, :cond_0

    .line 372
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->onTextWillChange(IIIZ)V

    .line 373
    iget-object v4, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {v4}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result v5

    iget-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result v6

    const/16 v10, 0x18

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, p1

    invoke-static/range {v4 .. v11}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->replace$default(Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;IILjava/lang/CharSequence;IIILjava/lang/Object;)V

    .line 370
    :cond_0
    check-cast p0, Ljava/lang/Appendable;

    return-object p0
.end method

.method public append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .locals 12

    .line 379
    move-object v0, p0

    check-cast v0, Landroidx/compose/foundation/text/input/TextFieldBuffer;

    if-eqz p1, :cond_0

    .line 381
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v1

    sub-int v2, p3, p2

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->onTextWillChange(IIIZ)V

    .line 382
    iget-object v4, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {v4}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result v5

    iget-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result v6

    invoke-interface {p1, p2, p3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v7

    const/16 v10, 0x18

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->replace$default(Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;IILjava/lang/CharSequence;IIILjava/lang/Object;)V

    .line 379
    :cond_0
    check-cast p0, Ljava/lang/Appendable;

    return-object p0
.end method

.method public final asCharSequence()Ljava/lang/CharSequence;
    .locals 0

    .line 431
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method public final charAt(I)C
    .locals 0

    .line 423
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->charAt(I)C

    move-result p0

    return p0
.end method

.method public final clearHighlight$foundation()V
    .locals 1

    const/4 v0, 0x0

    .line 287
    iput-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->highlight:Lkotlin/Pair;

    return-void
.end method

.method public final commitComposition$foundation()V
    .locals 1

    const/4 v0, 0x0

    .line 204
    invoke-direct {p0, v0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->setComposition-OEnZFl4(Landroidx/compose/ui/text/TextRange;)V

    return-void
.end method

.method public final getCanCallAddStyle$foundation()Z
    .locals 0

    .line 547
    iget-boolean p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->canCallAddStyle:Z

    return p0
.end method

.method public final getChangeTracker$foundation()Landroidx/compose/foundation/text/input/internal/ChangeTracker;
    .locals 3

    .line 91
    iget-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->backingChangeTracker:Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1, v2}, Landroidx/compose/foundation/text/input/internal/ChangeTracker;-><init>(Landroidx/compose/foundation/text/input/internal/ChangeTracker;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->backingChangeTracker:Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    :cond_0
    return-object v0
.end method

.method public final getChanges()Landroidx/compose/foundation/text/input/TextFieldBuffer$ChangeList;
    .locals 0

    .line 121
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getChangeTracker$foundation()Landroidx/compose/foundation/text/input/internal/ChangeTracker;

    move-result-object p0

    check-cast p0, Landroidx/compose/foundation/text/input/TextFieldBuffer$ChangeList;

    return-object p0
.end method

.method public final getComposingAnnotations$foundation()Landroidx/compose/runtime/collection/MutableVector;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/runtime/collection/MutableVector<",
            "Landroidx/compose/ui/text/AnnotatedString$Range<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;>;"
        }
    .end annotation

    .line 188
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composingAnnotations:Landroidx/compose/runtime/collection/MutableVector;

    return-object p0
.end method

.method public final getComposition-MzsxiRA$foundation()Landroidx/compose/ui/text/TextRange;
    .locals 0

    .line 172
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composition:Landroidx/compose/ui/text/TextRange;

    return-object p0
.end method

.method public final getExpandPolicy-DIMv-cw(Landroidx/compose/foundation/text/input/TrackedRange;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;)I"
        }
    .end annotation

    .line 973
    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->isValid(Landroidx/compose/foundation/text/input/TrackedRange;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 974
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getExpandPolicy-DIMv-cw$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)I

    move-result p0

    return p0

    .line 976
    :cond_0
    sget-object p0, Landroidx/compose/foundation/text/input/ExpandPolicy;->Companion:Landroidx/compose/foundation/text/input/ExpandPolicy$Companion;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/ExpandPolicy$Companion;->getInsideOnly-RfBwNNI()I

    move-result p0

    return p0
.end method

.method public final getHighlight$foundation()Lkotlin/Pair;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Pair<",
            "Landroidx/compose/foundation/text/input/TextHighlightType;",
            "Landroidx/compose/ui/text/TextRange;",
            ">;"
        }
    .end annotation

    .line 262
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->highlight:Lkotlin/Pair;

    return-object p0
.end method

.method public final getLength()I
    .locals 0

    .line 95
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result p0

    return p0
.end method

.method public final getOriginalSelection-d9O1mEE()J
    .locals 2

    .line 109
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->originalValue:Landroidx/compose/foundation/text/input/TextFieldCharSequence;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getSelection-d9O1mEE()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getOriginalText()Ljava/lang/CharSequence;
    .locals 0

    .line 102
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->originalValue:Landroidx/compose/foundation/text/input/TextFieldCharSequence;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public final getOriginalValue$foundation()Landroidx/compose/foundation/text/input/TextFieldCharSequence;
    .locals 0

    .line 62
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->originalValue:Landroidx/compose/foundation/text/input/TextFieldCharSequence;

    return-object p0
.end method

.method public final getOutputTransformationAnnotations$foundation()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/compose/ui/text/AnnotatedString$Range<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;>;"
        }
    .end annotation

    .line 549
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->outputTransformationAnnotations:Ljava/util/List;

    return-object p0
.end method

.method public final getParagraphStyle(Landroidx/compose/foundation/text/input/TrackedRange;)Landroidx/compose/ui/text/ParagraphStyle;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "Landroidx/compose/ui/text/ParagraphStyle;",
            ">;)",
            "Landroidx/compose/ui/text/ParagraphStyle;"
        }
    .end annotation

    .line 944
    invoke-virtual/range {p0 .. p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->isValid(Landroidx/compose/foundation/text/input/TrackedRange;)Z

    move-result v0

    if-eqz v0, :cond_3

    move-object/from16 v0, p0

    .line 945
    iget-object v0, v0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1622
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v1

    move-object/from16 v2, p1

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide v2

    .line 1623
    sget-object v0, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->Companion:Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;->getInvalid-mo69AQQ()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->equals-impl0(JJ)Z

    move-result v0

    const/4 v4, 0x0

    if-nez v0, :cond_1

    .line 1624
    invoke-static {v1, v2, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$findNode-vbMxnkM(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;J)I

    move-result v0

    .line 1625
    invoke-virtual {v1, v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroidx/compose/ui/text/ParagraphStyle;

    if-eqz v1, :cond_0

    move-object v4, v0

    :cond_0
    check-cast v4, Landroidx/compose/ui/text/ParagraphStyle;

    :cond_1
    if-nez v4, :cond_2

    .line 945
    new-instance v5, Landroidx/compose/ui/text/ParagraphStyle;

    const/16 v16, 0x1ff

    const/16 v17, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v5 .. v17}, Landroidx/compose/ui/text/ParagraphStyle;-><init>(IIJLandroidx/compose/ui/text/style/TextIndent;Landroidx/compose/ui/text/PlatformParagraphStyle;Landroidx/compose/ui/text/style/LineHeightStyle;IILandroidx/compose/ui/text/style/TextMotion;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v5

    :cond_2
    return-object v4

    .line 947
    :cond_3
    new-instance v6, Landroidx/compose/ui/text/ParagraphStyle;

    const/16 v17, 0x1ff

    const/16 v18, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v6 .. v18}, Landroidx/compose/ui/text/ParagraphStyle;-><init>(IIJLandroidx/compose/ui/text/style/TextIndent;Landroidx/compose/ui/text/PlatformParagraphStyle;Landroidx/compose/ui/text/style/LineHeightStyle;IILandroidx/compose/ui/text/style/TextMotion;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v6
.end method

.method public final getParagraphStyles-5zc-tL8(J)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "Landroidx/compose/ui/text/ParagraphStyle;",
            ">;>;"
        }
    .end annotation

    .line 815
    sget-boolean v0, Landroidx/compose/foundation/ComposeFoundationFlags;->isBasicTextFieldStyledTextEnabled:Z

    if-eqz v0, :cond_d

    .line 816
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getMin-impl(J)I

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 817
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getMax-impl(J)I

    move-result p1

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result p2

    invoke-static {p1, v2, p2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    .line 818
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    if-eqz p0, :cond_c

    if-le v0, p1, :cond_0

    .line 1532
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    goto/16 :goto_4

    .line 1533
    :cond_0
    invoke-static {p0, v0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalToGapBufferForGetStyle-fzxv0v0(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;II)J

    move-result-wide p1

    .line 1534
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v0

    .line 1535
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v1

    .line 1536
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result p1

    .line 1537
    invoke-static {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$getTempArray(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)Landroidx/collection/MutableIntList;

    move-result-object p2

    .line 1540
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v3

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v4

    invoke-static {v3, v4}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v3

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v3

    if-lt v3, v1, :cond_9

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v3

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v3

    if-gt v3, p1, :cond_9

    .line 1542
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v3

    :goto_0
    move v4, v2

    .line 1543
    :cond_1
    :goto_1
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-static {v3, v5}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v5

    if-nez v5, :cond_9

    const/4 v5, 0x1

    if-eqz v4, :cond_7

    const/4 v6, 0x2

    if-eq v4, v5, :cond_4

    if-ne v4, v6, :cond_1

    .line 1576
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_3

    .line 1578
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v4

    invoke-static {v3, v4}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_2

    :cond_2
    move v4, v6

    .line 1585
    :cond_3
    :goto_2
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v3

    goto :goto_1

    .line 1560
    :cond_4
    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v4

    .line 1561
    invoke-virtual {v0, v4, v1, p1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->overlaps-XzpGiIY(III)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1563
    invoke-static {v4}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v5

    invoke-virtual {v0, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Landroidx/compose/ui/text/ParagraphStyle;

    if-eqz v5, :cond_5

    .line 1564
    invoke-virtual {p2, v4}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 1568
    :cond_5
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-static {v4, v5}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v4

    if-lt v4, v1, :cond_6

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v4

    if-gt v4, p1, :cond_6

    .line 1569
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v3

    goto :goto_0

    :cond_6
    move v4, v6

    goto :goto_1

    .line 1548
    :cond_7
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v6

    invoke-static {v4, v6}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v4

    if-lt v4, v1, :cond_8

    .line 1550
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v3

    goto/16 :goto_0

    :cond_8
    move v4, v5

    goto/16 :goto_1

    .line 1590
    :cond_9
    invoke-virtual {p2}, Landroidx/collection/MutableIntList;->sort()V

    .line 1593
    move-object p1, p2

    check-cast p1, Landroidx/collection/IntList;

    .line 1594
    iget p1, p1, Landroidx/collection/IntList;->_size:I

    .line 1593
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_3
    if-ge v2, p1, :cond_b

    .line 1595
    invoke-virtual {p2, v2}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v3

    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v3

    .line 1596
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 1598
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getId-330cO7A(I)I

    move-result v4

    invoke-static {v4, v3}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->constructor-impl(II)J

    move-result-wide v3

    .line 1599
    new-instance v5, Landroidx/compose/foundation/text/input/TrackedRange;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getId$foundation()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v3, v4}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->constructor-impl(J)J

    move-result-wide v3

    const/4 v7, 0x0

    invoke-direct {v5, v6, v3, v4, v7}, Landroidx/compose/foundation/text/input/TrackedRange;-><init>(Ljava/lang/Object;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1593
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1600
    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "IntIntervalTree\'s item should not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1593
    :cond_b
    move-object p0, v1

    check-cast p0, Ljava/util/List;

    .line 1612
    invoke-virtual {p2}, Landroidx/collection/MutableIntList;->clear()V

    :goto_4
    if-eqz p0, :cond_c

    return-object p0

    .line 818
    :cond_c
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 820
    :cond_d
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getSelection-d9O1mEE()J
    .locals 2

    .line 155
    iget-wide v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->selectionInChars:J

    return-wide v0
.end method

.method public final getSpanStyle(Landroidx/compose/foundation/text/input/TrackedRange;)Landroidx/compose/ui/text/SpanStyle;
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "Landroidx/compose/ui/text/SpanStyle;",
            ">;)",
            "Landroidx/compose/ui/text/SpanStyle;"
        }
    .end annotation

    .line 918
    invoke-virtual/range {p0 .. p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->isValid(Landroidx/compose/foundation/text/input/TrackedRange;)Z

    move-result v0

    if-eqz v0, :cond_3

    move-object/from16 v0, p0

    .line 919
    iget-object v0, v0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1618
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v1

    move-object/from16 v2, p1

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide v2

    .line 1619
    sget-object v0, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->Companion:Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;->getInvalid-mo69AQQ()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->equals-impl0(JJ)Z

    move-result v0

    const/4 v4, 0x0

    if-nez v0, :cond_1

    .line 1620
    invoke-static {v1, v2, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$findNode-vbMxnkM(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;J)I

    move-result v0

    .line 1621
    invoke-virtual {v1, v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroidx/compose/ui/text/SpanStyle;

    if-eqz v1, :cond_0

    move-object v4, v0

    :cond_0
    check-cast v4, Landroidx/compose/ui/text/SpanStyle;

    :cond_1
    if-nez v4, :cond_2

    .line 919
    new-instance v5, Landroidx/compose/ui/text/SpanStyle;

    const v26, 0xffff

    const/16 v27, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-direct/range {v5 .. v27}, Landroidx/compose/ui/text/SpanStyle;-><init>(JJLandroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontSynthesis;Landroidx/compose/ui/text/font/FontFamily;Ljava/lang/String;JLandroidx/compose/ui/text/style/BaselineShift;Landroidx/compose/ui/text/style/TextGeometricTransform;Landroidx/compose/ui/text/intl/LocaleList;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/text/PlatformSpanStyle;Landroidx/compose/ui/graphics/drawscope/DrawStyle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v5

    :cond_2
    return-object v4

    .line 921
    :cond_3
    new-instance v6, Landroidx/compose/ui/text/SpanStyle;

    const v27, 0xffff

    const/16 v28, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-direct/range {v6 .. v28}, Landroidx/compose/ui/text/SpanStyle;-><init>(JJLandroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontSynthesis;Landroidx/compose/ui/text/font/FontFamily;Ljava/lang/String;JLandroidx/compose/ui/text/style/BaselineShift;Landroidx/compose/ui/text/style/TextGeometricTransform;Landroidx/compose/ui/text/intl/LocaleList;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/text/PlatformSpanStyle;Landroidx/compose/ui/graphics/drawscope/DrawStyle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v6
.end method

.method public final getSpanStyles-5zc-tL8(J)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "Landroidx/compose/ui/text/SpanStyle;",
            ">;>;"
        }
    .end annotation

    .line 766
    sget-boolean v0, Landroidx/compose/foundation/ComposeFoundationFlags;->isBasicTextFieldStyledTextEnabled:Z

    if-eqz v0, :cond_d

    .line 767
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getMin-impl(J)I

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 768
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getMax-impl(J)I

    move-result p1

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result p2

    invoke-static {p1, v2, p2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    .line 769
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    if-eqz p0, :cond_c

    if-le v0, p1, :cond_0

    .line 1450
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    goto/16 :goto_4

    .line 1451
    :cond_0
    invoke-static {p0, v0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalToGapBufferForGetStyle-fzxv0v0(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;II)J

    move-result-wide p1

    .line 1452
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v0

    .line 1453
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v1

    .line 1454
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result p1

    .line 1455
    invoke-static {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$getTempArray(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)Landroidx/collection/MutableIntList;

    move-result-object p2

    .line 1458
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v3

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v4

    invoke-static {v3, v4}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v3

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v3

    if-lt v3, v1, :cond_9

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v3

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v3

    if-gt v3, p1, :cond_9

    .line 1460
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v3

    :goto_0
    move v4, v2

    .line 1461
    :cond_1
    :goto_1
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-static {v3, v5}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v5

    if-nez v5, :cond_9

    const/4 v5, 0x1

    if-eqz v4, :cond_7

    const/4 v6, 0x2

    if-eq v4, v5, :cond_4

    if-ne v4, v6, :cond_1

    .line 1494
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_3

    .line 1496
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v4

    invoke-static {v3, v4}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_2

    :cond_2
    move v4, v6

    .line 1503
    :cond_3
    :goto_2
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v3

    goto :goto_1

    .line 1478
    :cond_4
    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v4

    .line 1479
    invoke-virtual {v0, v4, v1, p1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->overlaps-XzpGiIY(III)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1481
    invoke-static {v4}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v5

    invoke-virtual {v0, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Landroidx/compose/ui/text/SpanStyle;

    if-eqz v5, :cond_5

    .line 1482
    invoke-virtual {p2, v4}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 1486
    :cond_5
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-static {v4, v5}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v4

    if-lt v4, v1, :cond_6

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v4

    if-gt v4, p1, :cond_6

    .line 1487
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v3

    goto :goto_0

    :cond_6
    move v4, v6

    goto :goto_1

    .line 1466
    :cond_7
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v6

    invoke-static {v4, v6}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v4

    if-lt v4, v1, :cond_8

    .line 1468
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v3

    goto/16 :goto_0

    :cond_8
    move v4, v5

    goto/16 :goto_1

    .line 1508
    :cond_9
    invoke-virtual {p2}, Landroidx/collection/MutableIntList;->sort()V

    .line 1511
    move-object p1, p2

    check-cast p1, Landroidx/collection/IntList;

    .line 1512
    iget p1, p1, Landroidx/collection/IntList;->_size:I

    .line 1511
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_3
    if-ge v2, p1, :cond_b

    .line 1513
    invoke-virtual {p2, v2}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v3

    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v3

    .line 1514
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 1516
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getId-330cO7A(I)I

    move-result v4

    invoke-static {v4, v3}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->constructor-impl(II)J

    move-result-wide v3

    .line 1517
    new-instance v5, Landroidx/compose/foundation/text/input/TrackedRange;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getId$foundation()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v3, v4}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->constructor-impl(J)J

    move-result-wide v3

    const/4 v7, 0x0

    invoke-direct {v5, v6, v3, v4, v7}, Landroidx/compose/foundation/text/input/TrackedRange;-><init>(Ljava/lang/Object;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1511
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1518
    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "IntIntervalTree\'s item should not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1511
    :cond_b
    move-object p0, v1

    check-cast p0, Ljava/util/List;

    .line 1530
    invoke-virtual {p2}, Landroidx/collection/MutableIntList;->clear()V

    :goto_4
    if-eqz p0, :cond_c

    return-object p0

    .line 769
    :cond_c
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 771
    :cond_d
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getSuggestionSelected$foundation()Z
    .locals 0

    .line 84
    iget-boolean p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->suggestionSelected:Z

    return p0
.end method

.method public final getTextRange--jx7JFs(Landroidx/compose/foundation/text/input/TrackedRange;)J
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;)J"
        }
    .end annotation

    .line 884
    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->isValid(Landroidx/compose/foundation/text/input/TrackedRange;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 885
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getRange--jx7JFs$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide p0

    return-wide p0

    .line 887
    :cond_0
    sget-object p0, Landroidx/compose/ui/text/TextRange;->Companion:Landroidx/compose/ui/text/TextRange$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/text/TextRange$Companion;->getZero-d9O1mEE()J

    move-result-wide p0

    return-wide p0
.end method

.method public final getTextStyleBuffer$foundation()Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/foundation/text/input/internal/TextStyleBuffer<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    return-object p0
.end method

.method public final hasComposition$foundation()Z
    .locals 0

    .line 200
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composition:Landroidx/compose/ui/text/TextRange;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final hasSelection()Z
    .locals 2

    .line 133
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getSelection-d9O1mEE()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/ui/text/TextRange;->getCollapsed-impl(J)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final isValid(Landroidx/compose/foundation/text/input/TrackedRange;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;)Z"
        }
    .end annotation

    .line 861
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->isValid$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final placeCursorAfterCharAt(I)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 491
    invoke-direct {p0, p1, v0, v1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireValidIndex(IZZ)V

    add-int/2addr p1, v1

    .line 493
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p1

    invoke-static {p1}, Landroidx/compose/ui/text/TextRangeKt;->TextRange(I)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->selectionInChars:J

    return-void
.end method

.method public final placeCursorBeforeCharAt(I)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 472
    invoke-direct {p0, p1, v0, v1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireValidIndex(IZZ)V

    .line 474
    invoke-static {p1}, Landroidx/compose/ui/text/TextRangeKt;->TextRange(I)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->selectionInChars:J

    return-void
.end method

.method public final removeStyle(Landroidx/compose/foundation/text/input/TrackedRange;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;)Z"
        }
    .end annotation

    .line 841
    sget-boolean v0, Landroidx/compose/foundation/ComposeFoundationFlags;->isBasicTextFieldStyledTextEnabled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 842
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->removeStyle(Landroidx/compose/foundation/text/input/TrackedRange;)Z

    move-result p0

    return p0

    :cond_0
    return v1
.end method

.method public final replace(IILjava/lang/CharSequence;)V
    .locals 9

    .line 306
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/16 v7, 0x20

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v8}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->replace$foundation$default(Landroidx/compose/foundation/text/input/TextFieldBuffer;IILjava/lang/CharSequence;IIZILjava/lang/Object;)V

    return-void
.end method

.method public final replace$foundation(IILjava/lang/CharSequence;IIZ)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-gt p1, p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-nez v2, :cond_1

    .line 335
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Expected start="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " <= end="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1245
    invoke-static {v2}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    :cond_1
    if-le p4, p5, :cond_2

    move v0, v1

    :cond_2
    if-nez v0, :cond_3

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Expected textStart="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " <= textEnd="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1249
    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 340
    :cond_3
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    invoke-static {p1, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    .line 341
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    invoke-static {p2, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    .line 342
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {p4, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p4

    .line 343
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {p5, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p5

    sub-int v0, p5, p4

    .line 345
    invoke-direct {p0, p1, p2, v0, p6}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->onTextWillChange(IIIZ)V

    move p6, p5

    move p5, p4

    move-object p4, p3

    move p3, p2

    move p2, p1

    .line 351
    iget-object p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual/range {p1 .. p6}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->replace(IILjava/lang/CharSequence;II)V

    .line 353
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->commitComposition$foundation()V

    .line 354
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->clearHighlight$foundation()V

    return-void
.end method

.method public final revertAllChanges()V
    .locals 3

    .line 445
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    iget-object v1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->originalValue:Landroidx/compose/foundation/text/input/TextFieldCharSequence;

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0, v1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->replace(IILjava/lang/CharSequence;)V

    .line 446
    iget-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->originalValue:Landroidx/compose/foundation/text/input/TextFieldCharSequence;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getSelection-d9O1mEE()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->setSelection-5zc-tL8(J)V

    .line 447
    invoke-direct {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->clearChangeList()V

    .line 448
    sget-boolean v0, Landroidx/compose/foundation/ComposeFoundationFlags;->isBasicTextFieldStyledTextEnabled:Z

    if-eqz v0, :cond_1

    .line 449
    iget-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->originalValue:Landroidx/compose/foundation/text/input/TextFieldCharSequence;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getTextFieldTextStyles()Landroidx/compose/foundation/text/input/TextFieldTextStylesImpl;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 450
    invoke-direct {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireTextFieldBuffer()Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    move-result-object v0

    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->originalValue:Landroidx/compose/foundation/text/input/TextFieldCharSequence;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;->getTextFieldTextStyles()Landroidx/compose/foundation/text/input/TextFieldTextStylesImpl;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldTextStylesImpl;->getTextStyleBuffer$foundation()Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->syncTo(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)V

    return-void

    .line 452
    :cond_0
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->clear()V

    :cond_1
    return-void
.end method

.method public final setCanCallAddStyle$foundation(Z)V
    .locals 0

    .line 547
    iput-boolean p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->canCallAddStyle:Z

    return-void
.end method

.method public final setComposition$foundation(IILjava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Landroidx/compose/ui/text/AnnotatedString$Range<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;>;)V"
        }
    .end annotation

    .line 224
    const-string v0, ") offset is outside of text region "

    if-ltz p1, :cond_6

    iget-object v1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result v1

    if-gt p1, v1, :cond_6

    if-ltz p2, :cond_5

    .line 229
    iget-object v1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result v1

    if-gt p2, v1, :cond_5

    if-ge p1, p2, :cond_4

    .line 238
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRangeKt;->TextRange(II)J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/ui/text/TextRange;->box-impl(J)Landroidx/compose/ui/text/TextRange;

    move-result-object p2

    invoke-direct {p0, p2}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->setComposition-OEnZFl4(Landroidx/compose/ui/text/TextRange;)V

    .line 240
    iget-object p2, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composingAnnotations:Landroidx/compose/runtime/collection/MutableVector;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroidx/compose/runtime/collection/MutableVector;->clear()V

    .line 241
    :cond_0
    move-object p2, p3

    check-cast p2, Ljava/util/Collection;

    if-eqz p2, :cond_3

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 242
    iget-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composingAnnotations:Landroidx/compose/runtime/collection/MutableVector;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1238
    new-instance v0, Landroidx/compose/runtime/collection/MutableVector;

    const/16 v2, 0x10

    new-array v2, v2, [Landroidx/compose/ui/text/AnnotatedString$Range;

    invoke-direct {v0, v2, v1}, Landroidx/compose/runtime/collection/MutableVector;-><init>([Ljava/lang/Object;I)V

    .line 243
    iput-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composingAnnotations:Landroidx/compose/runtime/collection/MutableVector;

    .line 1239
    :cond_1
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    :goto_0
    if-ge v1, p2, :cond_3

    .line 1240
    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 1241
    move-object v2, v0

    check-cast v2, Landroidx/compose/ui/text/AnnotatedString$Range;

    .line 247
    iget-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->composingAnnotations:Landroidx/compose/runtime/collection/MutableVector;

    if-eqz v0, :cond_2

    .line 248
    invoke-virtual {v2}, Landroidx/compose/ui/text/AnnotatedString$Range;->getStart()I

    move-result v3

    add-int v4, v3, p1

    invoke-virtual {v2}, Landroidx/compose/ui/text/AnnotatedString$Range;->getEnd()I

    move-result v3

    add-int v5, v3, p1

    const/16 v7, 0x9

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Landroidx/compose/ui/text/AnnotatedString$Range;->copy$default(Landroidx/compose/ui/text/AnnotatedString$Range;Ljava/lang/Object;IILjava/lang/String;ILjava/lang/Object;)Landroidx/compose/ui/text/AnnotatedString$Range;

    move-result-object v2

    .line 247
    invoke-virtual {v0, v2}, Landroidx/compose/runtime/collection/MutableVector;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void

    .line 235
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Do not set reversed or empty range: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " > "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 230
    :cond_5
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    .line 231
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "end ("

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 230
    invoke-direct {p1, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 225
    :cond_6
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    .line 226
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->length()I

    move-result p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "start ("

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 225
    invoke-direct {p2, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final setExpandPolicy-JFYQ5Ro(Landroidx/compose/foundation/text/input/TrackedRange;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;I)V"
        }
    .end annotation

    .line 979
    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->isValid(Landroidx/compose/foundation/text/input/TrackedRange;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 980
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->setExpandPolicy-JFYQ5Ro$foundation(Landroidx/compose/foundation/text/input/TrackedRange;I)V

    :cond_0
    return-void
.end method

.method public final setHighlight-K7f2yys$foundation(III)V
    .locals 2

    if-ge p2, p3, :cond_0

    .line 279
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p2, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    .line 280
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->getLength()I

    move-result v0

    invoke-static {p3, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p3

    .line 282
    new-instance v0, Lkotlin/Pair;

    invoke-static {p1}, Landroidx/compose/foundation/text/input/TextHighlightType;->box-impl(I)Landroidx/compose/foundation/text/input/TextHighlightType;

    move-result-object p1

    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRangeKt;->TextRange(II)J

    move-result-wide p2

    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->box-impl(J)Landroidx/compose/ui/text/TextRange;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->highlight:Lkotlin/Pair;

    return-void

    .line 277
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Do not set reversed or empty range: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " > "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final setOutputTransformationAnnotations$foundation(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/compose/ui/text/AnnotatedString$Range<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;>;)V"
        }
    .end annotation

    .line 549
    iput-object p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->outputTransformationAnnotations:Ljava/util/List;

    return-void
.end method

.method public final setParagraphStyle(Landroidx/compose/foundation/text/input/TrackedRange;Landroidx/compose/ui/text/ParagraphStyle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "Landroidx/compose/ui/text/ParagraphStyle;",
            ">;",
            "Landroidx/compose/ui/text/ParagraphStyle;",
            ")V"
        }
    .end annotation

    .line 950
    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->isValid(Landroidx/compose/foundation/text/input/TrackedRange;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 951
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->setItem$foundation(Landroidx/compose/foundation/text/input/TrackedRange;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setSelection-5zc-tL8(J)V
    .locals 0

    .line 157
    invoke-direct {p0, p1, p2}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireValidRange-5zc-tL8(J)V

    .line 158
    iput-wide p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->selectionInChars:J

    const/4 p1, 0x0

    .line 159
    iput-object p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->highlight:Lkotlin/Pair;

    return-void
.end method

.method public final setSpanStyle(Landroidx/compose/foundation/text/input/TrackedRange;Landroidx/compose/ui/text/SpanStyle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "Landroidx/compose/ui/text/SpanStyle;",
            ">;",
            "Landroidx/compose/ui/text/SpanStyle;",
            ")V"
        }
    .end annotation

    .line 924
    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->isValid(Landroidx/compose/foundation/text/input/TrackedRange;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 925
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->setItem$foundation(Landroidx/compose/foundation/text/input/TrackedRange;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setSuggestionSelected$foundation(Z)V
    .locals 0

    .line 84
    iput-boolean p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->suggestionSelected:Z

    return-void
.end method

.method public final setTextIfChanged$foundation(Ljava/lang/CharSequence;)V
    .locals 12

    .line 362
    iget-object v1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    check-cast v1, Ljava/lang/CharSequence;

    .line 1253
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    .line 1255
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    .line 1258
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_6

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_6

    move v5, v6

    move v7, v5

    move v8, v7

    :cond_0
    const/4 v9, 0x1

    if-nez v6, :cond_2

    .line 1264
    invoke-interface {v1, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v10

    invoke-interface {p1, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v11

    if-ne v10, v11, :cond_1

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    move v6, v9

    :cond_2
    :goto_0
    if-nez v8, :cond_4

    add-int/lit8 v10, v2, -0x1

    .line 1272
    invoke-interface {v1, v10}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v10

    add-int/lit8 v11, v4, -0x1

    invoke-interface {p1, v11}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v11

    if-ne v10, v11, :cond_3

    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v4, v4, -0x1

    goto :goto_1

    :cond_3
    move v8, v9

    :cond_4
    :goto_1
    if-ge v5, v2, :cond_5

    if-ge v7, v4, :cond_5

    if-eqz v6, :cond_0

    if-eqz v8, :cond_0

    :cond_5
    move v1, v5

    move v5, v4

    move v4, v7

    goto :goto_2

    :cond_6
    move v5, v4

    move v1, v6

    move v4, v1

    :goto_2
    if-lt v1, v2, :cond_7

    if-lt v4, v5, :cond_7

    return-void

    :cond_7
    const/16 v7, 0x20

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v3, p1

    .line 363
    invoke-static/range {v0 .. v8}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->replace$foundation$default(Landroidx/compose/foundation/text/input/TextFieldBuffer;IILjava/lang/CharSequence;IIZILjava/lang/Object;)V

    return-void
.end method

.method public final setTextRange-FDrldGo(Landroidx/compose/foundation/text/input/TrackedRange;J)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;J)V"
        }
    .end annotation

    .line 890
    invoke-direct {p0, p2, p3}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->requireValidStyleRange-5zc-tL8(J)V

    .line 891
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getCollapsed-impl(J)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 892
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->toString-impl(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TrackedRange\'s textRange cannot be collapsed, but was "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1615
    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 894
    :cond_0
    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/TextFieldBuffer;->isValid(Landroidx/compose/foundation/text/input/TrackedRange;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 895
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->setRange-FDrldGo$foundation(Landroidx/compose/foundation/text/input/TrackedRange;J)V

    :cond_1
    return-void
.end method

.method public final setTextStyleBuffer$foundation(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/internal/TextStyleBuffer<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;)V"
        }
    .end annotation

    .line 68
    iput-object p1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->textStyleBuffer:Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 425
    iget-object p0, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final toTextFieldCharSequence-wFTz33Y$foundation(JLandroidx/compose/ui/text/TextRange;Ljava/util/List;Ljava/util/List;)Landroidx/compose/foundation/text/input/TextFieldCharSequence;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Landroidx/compose/ui/text/TextRange;",
            "Ljava/util/List<",
            "Landroidx/compose/ui/text/AnnotatedString$Range<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;>;",
            "Ljava/util/List<",
            "Landroidx/compose/ui/text/AnnotatedString$Range<",
            "Landroidx/compose/ui/text/AnnotatedString$Annotation;",
            ">;>;)",
            "Landroidx/compose/foundation/text/input/TextFieldCharSequence;"
        }
    .end annotation

    .line 513
    new-instance v0, Landroidx/compose/foundation/text/input/TextFieldCharSequence;

    .line 514
    iget-object v1, p0, Landroidx/compose/foundation/text/input/TextFieldBuffer;->buffer:Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/PartialGapBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 520
    sget-boolean v2, Landroidx/compose/foundation/ComposeFoundationFlags;->isBasicTextFieldStyledTextEnabled:Z

    if-eqz v2, :cond_0

    .line 521
    invoke-static {p0}, Landroidx/compose/foundation/text/input/TextFieldStateKt;->getTextFieldTextStyles(Landroidx/compose/foundation/text/input/TextFieldBuffer;)Landroidx/compose/foundation/text/input/TextFieldTextStylesImpl;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    move-object v8, p0

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/4 v5, 0x0

    move-wide v2, p1

    move-object v4, p3

    move-object v6, p4

    move-object/from16 v7, p5

    .line 513
    invoke-direct/range {v0 .. v10}, Landroidx/compose/foundation/text/input/TextFieldCharSequence;-><init>(Ljava/lang/CharSequence;JLandroidx/compose/ui/text/TextRange;Lkotlin/Pair;Ljava/util/List;Ljava/util/List;Landroidx/compose/foundation/text/input/TextFieldTextStylesImpl;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method
