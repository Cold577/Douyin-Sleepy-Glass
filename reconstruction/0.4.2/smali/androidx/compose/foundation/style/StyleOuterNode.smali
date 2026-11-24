.class public final Landroidx/compose/foundation/style/StyleOuterNode;
.super Landroidx/compose/ui/node/DelegatingNode;
.source "StyleModifier.kt"

# interfaces
.implements Landroidx/compose/ui/node/LayoutModifierNode;
.implements Landroidx/compose/ui/node/DrawModifierNode;
.implements Landroidx/compose/ui/node/TraversableNode;
.implements Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;
.implements Landroidx/compose/ui/node/ObserverModifierNode;
.implements Landroidx/compose/runtime/CompositionLocalAccessorScope;
.implements Landroidx/compose/foundation/text/modifiers/TextStyleProviderNode;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStyleModifier.kt\nKotlin\n*S Kotlin\n*F\n+ 1 StyleModifier.kt\nandroidx/compose/foundation/style/StyleOuterNode\n+ 2 StyleModifier.kt\nandroidx/compose/foundation/style/StyleModifierKt\n+ 3 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 4 MathHelpers.kt\nandroidx/compose/ui/util/MathHelpersKt\n+ 5 Color.kt\nandroidx/compose/ui/graphics/ColorKt\n+ 6 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 7 ObjectList.kt\nandroidx/collection/ObjectListKt\n+ 8 ObjectList.kt\nandroidx/collection/ObjectList\n*L\n1#1,1193:1\n1115#2:1194\n1115#2:1195\n1131#2:1196\n1115#2:1197\n1115#2:1198\n1131#2:1199\n1115#2:1200\n1115#2:1201\n1131#2:1202\n1115#2:1203\n1115#2:1204\n1131#2:1205\n1134#2,4:1209\n1134#2,4:1215\n1118#2:1330\n1118#2:1331\n1118#2:1332\n1115#2:1333\n1115#2:1334\n1115#2:1335\n1115#2:1336\n1115#2:1337\n1123#2:1338\n1112#2:1339\n1112#2:1340\n1112#2:1341\n1129#2:1342\n1112#2:1343\n1123#2:1344\n1112#2:1345\n1123#2:1346\n1112#2:1347\n1123#2:1348\n1115#2:1349\n1129#2:1353\n1129#2:1354\n27#3:1206\n27#3:1207\n27#3:1220\n27#3:1222\n27#3:1233\n27#3:1264\n27#3:1275\n27#3:1277\n27#3:1288\n27#3:1319\n27#3:1362\n27#3:1363\n27#3:1364\n27#3:1365\n105#4:1208\n105#4:1213\n105#4:1214\n105#4:1219\n105#4:1221\n101#4,10:1223\n101#4,10:1234\n101#4,10:1244\n101#4,10:1254\n101#4,10:1265\n105#4:1276\n101#4,10:1278\n101#4,10:1289\n101#4,10:1299\n101#4,10:1309\n101#4,10:1320\n635#5:1350\n635#5:1351\n1#6:1352\n1516#7:1355\n1516#7:1366\n301#8,6:1356\n*S KotlinDebug\n*F\n+ 1 StyleModifier.kt\nandroidx/compose/foundation/style/StyleOuterNode\n*L\n341#1:1194\n342#1:1195\n342#1:1196\n345#1:1197\n346#1:1198\n346#1:1199\n349#1:1200\n350#1:1201\n350#1:1202\n353#1:1203\n354#1:1204\n354#1:1205\n360#1:1209,4\n362#1:1215,4\n488#1:1330\n489#1:1331\n490#1:1332\n491#1:1333\n492#1:1334\n493#1:1335\n494#1:1336\n495#1:1337\n496#1:1338\n501#1:1339\n504#1:1340\n509#1:1341\n510#1:1342\n534#1:1343\n535#1:1344\n537#1:1345\n538#1:1346\n539#1:1347\n540#1:1348\n541#1:1349\n604#1:1353\n655#1:1354\n356#1:1206\n357#1:1207\n369#1:1220\n372#1:1222\n376#1:1233\n399#1:1264\n413#1:1275\n416#1:1277\n420#1:1288\n443#1:1319\n457#1:1362\n459#1:1363\n463#1:1364\n465#1:1365\n359#1:1208\n360#1:1213\n361#1:1214\n362#1:1219\n369#1:1221\n372#1:1223,10\n376#1:1234,10\n385#1:1244,10\n391#1:1254,10\n400#1:1265,10\n413#1:1276\n416#1:1278,10\n420#1:1289,10\n429#1:1299,10\n435#1:1309,10\n444#1:1320,10\n545#1:1350\n546#1:1351\n841#1:1355\n857#1:1366\n871#1:1356,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00ae\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0007\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0010\u0008\u0001\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u00032\u00020\u00042\u00020\u00052\u00020\u00062\u00020\u00072\u00020\u0008B%\u0012\u0008\u0010\t\u001a\u0004\u0018\u00010\n\u0012\u0006\u0010\u000b\u001a\u00020\u000c\u0012\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u000e\u00a2\u0006\u0004\u0008\u000f\u0010\u0010J\u001f\u0010=\u001a\u00020*2\u0006\u0010>\u001a\u00020?2\u0008\u0008\u0002\u0010@\u001a\u00020*H\u0000\u00a2\u0006\u0002\u0008AJ\u001d\u0010B\u001a\u00020C2\u0006\u0010>\u001a\u00020?2\u0006\u0010D\u001a\u00020*H\u0000\u00a2\u0006\u0002\u0008EJ\u0008\u0010F\u001a\u00020*H\u0002J\u0008\u0010G\u001a\u00020*H\u0002J#\u0010H\u001a\u00020I*\u00020J2\u0006\u0010K\u001a\u00020L2\u0006\u0010M\u001a\u00020NH\u0016\u00a2\u0006\u0004\u0008O\u0010PJ\u000c\u0010[\u001a\u00020C*\u00020SH\u0002J#\u0010e\u001a\u00020d*\u00020f2\u0006\u0010g\u001a\u00020]2\u0006\u0010h\u001a\u00020bH\u0002\u00a2\u0006\u0004\u0008i\u0010jJ\u000c\u0010k\u001a\u00020C*\u00020fH\u0016J$\u0010s\u001a\u00020C*\u00020f2\u0006\u0010t\u001a\u00020?2\u0006\u0010h\u001a\u00020b2\u0006\u0010u\u001a\u00020nH\u0002J\u0016\u0010v\u001a\u00020C2\u0006\u0010w\u001a\u00020x2\u0006\u0010h\u001a\u00020bJ\u0012\u0010s\u001a\u00020C*\u00020f2\u0006\u0010y\u001a\u00020*J$\u0010~\u001a\u00020C*\u00020f2\u0006\u0010t\u001a\u00020?2\u0006\u0010h\u001a\u00020b2\u0006\u0010u\u001a\u00020nH\u0002J\u0016\u0010\u007f\u001a\u00020C2\u0006\u0010w\u001a\u00020x2\u0006\u0010h\u001a\u00020bJ\u0012\u0010~\u001a\u00020C*\u00020f2\u0006\u0010y\u001a\u00020*J\u0083\u0001\u0010\u0080\u0001\u001a\u00020C*\u00020f2\u0006\u0010h\u001a\u00020b2\u0007\u0010\u0081\u0001\u001a\u00020\u00142\u0007\u0010\u0082\u0001\u001a\u00020\u00142\u0007\u0010\u0083\u0001\u001a\u00020\u00142\u0008\u0010\u0084\u0001\u001a\u00030\u0085\u00012\n\u0010\u0086\u0001\u001a\u0005\u0018\u00010\u0087\u00012\u0008\u0010\u0088\u0001\u001a\u00030\u0085\u00012\n\u0010\u0089\u0001\u001a\u0005\u0018\u00010\u0087\u00012\u0008\u0010\u008a\u0001\u001a\u00030\u0085\u00012\n\u0010\u008b\u0001\u001a\u0005\u0018\u00010\u0087\u00012\u0008\u0010\u008c\u0001\u001a\u00030\u008d\u0001\u00a2\u0006\u0006\u0008\u008e\u0001\u0010\u008f\u0001J\u0012\u0010\u0093\u0001\u001a\u00020C2\t\u0008\u0002\u0010\u0094\u0001\u001a\u00020\u0014J\t\u0010\u0095\u0001\u001a\u00020CH\u0016J\u0007\u0010\u009c\u0001\u001a\u00020CJ\'\u0010\u00a2\u0001\u001a\u00030\u00a3\u00012\u0008\u0010\u00a4\u0001\u001a\u00030\u00a5\u00012\u0008\u0010\u00a6\u0001\u001a\u00030\u00a3\u0001H\u0016\u00a2\u0006\u0006\u0008\u00a7\u0001\u0010\u00a8\u0001J\u0019\u0010\u00af\u0001\u001a\u0004\u0018\u00010*2\u0006\u0010>\u001a\u00020?H\u0000\u00a2\u0006\u0003\u0008\u00b0\u0001J\u0011\u0010\u00b3\u0001\u001a\u0004\u0018\u00010*H\u0000\u00a2\u0006\u0003\u0008\u00b4\u0001J\u0017\u0010\u00b5\u0001\u001a\u00020C2\u0006\u0010\u000b\u001a\u00020*H\u0000\u00a2\u0006\u0003\u0008\u00b6\u0001J\t\u0010\u00b7\u0001\u001a\u00020CH\u0002J\t\u0010\u00b8\u0001\u001a\u00020CH\u0002J\t\u0010\u00b9\u0001\u001a\u00020CH\u0016R\u0013\u0010\r\u001a\u0004\u0018\u00010\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u00148VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\u0016R\u001c\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u001a\"\u0004\u0008\u001b\u0010\u001cR$\u0010\u001e\u001a\u00020\u00182\u0006\u0010\u001d\u001a\u00020\u00188@@@X\u0080\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001f\u0010\u001a\"\u0004\u0008 \u0010\u001cR$\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u001d\u001a\u00020\u000c@@X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008!\u0010\"\"\u0004\u0008#\u0010$R\u0014\u0010%\u001a\u00020\u000e8@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008&\u0010\u0012R\u000e\u0010\'\u001a\u00020(X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020*X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010*X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010,\u001a\u00020*8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008-\u0010.R\u0010\u0010/\u001a\u0004\u0018\u000100X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u00101\u001a\n\u0012\u0004\u0012\u000200\u0018\u000102X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u000204X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00106\u001a\u0004\u0018\u000107X\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u00108\u001a\u00020\n2\u0006\u0010\u001d\u001a\u00020\n8@@@X\u0080\u000e\u00a2\u0006\u000c\u001a\u0004\u00089\u0010:\"\u0004\u0008;\u0010<R-\u0010Q\u001a\u0015\u0012\u0004\u0012\u00020S\u0012\u0004\u0012\u00020C\u0018\u00010R\u00a2\u0006\u0002\u0008TX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008U\u0010V\"\u0004\u0008W\u0010XR%\u0010Y\u001a\u0013\u0012\u0004\u0012\u00020S\u0012\u0004\u0012\u00020C0R\u00a2\u0006\u0002\u0008T8@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008Z\u0010VR\u0010\u0010\\\u001a\u00020]X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010^R\u0010\u0010_\u001a\u0004\u0018\u00010`X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010a\u001a\u0004\u0018\u00010bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010c\u001a\u0004\u0018\u00010dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010l\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010n\u0018\u00010mX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010oR\u001a\u0010p\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010q\u0018\u00010mX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010rR\u001a\u0010z\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010n\u0018\u00010mX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010oR\u001a\u0010{\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010|\u0018\u00010mX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010}R\u0017\u0010\u0090\u0001\u001a\u00020x8VX\u0096\u0004\u00a2\u0006\u0008\u001a\u0006\u0008\u0091\u0001\u0010\u0092\u0001R\"\u0010\u0096\u0001\u001a\u0005\u0018\u00010\u0097\u0001X\u0086\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u0098\u0001\u0010\u0099\u0001\"\u0006\u0008\u009a\u0001\u0010\u009b\u0001R+\u0010\u009d\u0001\u001a\u0003H\u009e\u0001\"\u0005\u0008\u0000\u0010\u009e\u0001*\n\u0012\u0005\u0012\u0003H\u009e\u00010\u009f\u00018VX\u0096\u0004\u00a2\u0006\u0008\u001a\u0006\u0008\u00a0\u0001\u0010\u00a1\u0001R(\u0010\u00a9\u0001\u001a\u000b\u0012\u0004\u0012\u00020\u0000\u0018\u00010\u00aa\u0001X\u0080\u000e\u00a2\u0006\u0012\n\u0000\u001a\u0006\u0008\u00ab\u0001\u0010\u00ac\u0001\"\u0006\u0008\u00ad\u0001\u0010\u00ae\u0001R\u0011\u0010\u00b1\u0001\u001a\u0004\u0018\u00010*X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000f\u0010\u00b2\u0001\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00ba\u0001"
    }
    d2 = {
        "Landroidx/compose/foundation/style/StyleOuterNode;",
        "Landroidx/compose/ui/node/DelegatingNode;",
        "Landroidx/compose/ui/node/LayoutModifierNode;",
        "Landroidx/compose/ui/node/DrawModifierNode;",
        "Landroidx/compose/ui/node/TraversableNode;",
        "Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;",
        "Landroidx/compose/ui/node/ObserverModifierNode;",
        "Landroidx/compose/runtime/CompositionLocalAccessorScope;",
        "Landroidx/compose/foundation/text/modifiers/TextStyleProviderNode;",
        "styleState",
        "Landroidx/compose/foundation/style/StyleState;",
        "style",
        "Landroidx/compose/foundation/style/Style;",
        "overrideScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "<init>",
        "(Landroidx/compose/foundation/style/StyleState;Landroidx/compose/foundation/style/Style;Lkotlinx/coroutines/CoroutineScope;)V",
        "getOverrideScope",
        "()Lkotlinx/coroutines/CoroutineScope;",
        "shouldAutoInvalidate",
        "",
        "getShouldAutoInvalidate",
        "()Z",
        "innerNodeField",
        "Landroidx/compose/foundation/style/StyleInnerNode;",
        "getInnerNodeField$foundation",
        "()Landroidx/compose/foundation/style/StyleInnerNode;",
        "setInnerNodeField$foundation",
        "(Landroidx/compose/foundation/style/StyleInnerNode;)V",
        "value",
        "innerNode",
        "getInnerNode$foundation",
        "setInnerNode$foundation",
        "getStyle$foundation",
        "()Landroidx/compose/foundation/style/Style;",
        "setStyle$foundation",
        "(Landroidx/compose/foundation/style/Style;)V",
        "animationScope",
        "getAnimationScope$foundation",
        "builder",
        "Landroidx/compose/foundation/style/ResolvedStyle;",
        "_resolved",
        "Landroidx/compose/foundation/style/StyleProperties;",
        "_bufferOrNull",
        "bufferNonNull",
        "getBufferNonNull",
        "()Landroidx/compose/foundation/style/StyleProperties;",
        "borderLayer",
        "Landroidx/compose/ui/graphics/layer/GraphicsLayer;",
        "borderLayerProvider",
        "Lkotlin/Function0;",
        "borderLogic",
        "Landroidx/compose/foundation/border/BorderLogic;",
        "_state",
        "currentInteractionSource",
        "Landroidx/compose/foundation/interaction/InteractionSource;",
        "state",
        "getState$foundation",
        "()Landroidx/compose/foundation/style/StyleState;",
        "setState$foundation",
        "(Landroidx/compose/foundation/style/StyleState;)V",
        "resolveAnimatedStyleFor",
        "flags",
        "",
        "base",
        "resolveAnimatedStyleFor$foundation",
        "resolveAnimatedStyleForInto",
        "",
        "target",
        "resolveAnimatedStyleForInto$foundation",
        "currentLayerStyle",
        "currentLayoutStyle",
        "measure",
        "Landroidx/compose/ui/layout/MeasureResult;",
        "Landroidx/compose/ui/layout/MeasureScope;",
        "measurable",
        "Landroidx/compose/ui/layout/Measurable;",
        "constraints",
        "Landroidx/compose/ui/unit/Constraints;",
        "measure-3p2s80s",
        "(Landroidx/compose/ui/layout/MeasureScope;Landroidx/compose/ui/layout/Measurable;J)Landroidx/compose/ui/layout/MeasureResult;",
        "layerBlock",
        "Lkotlin/Function1;",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "Lkotlin/ExtensionFunctionType;",
        "getLayerBlock$foundation",
        "()Lkotlin/jvm/functions/Function1;",
        "setLayerBlock$foundation",
        "(Lkotlin/jvm/functions/Function1;)V",
        "layerBlockNonNull",
        "getLayerBlockNonNull$foundation",
        "updateLayer",
        "lastSize",
        "Landroidx/compose/ui/geometry/Size;",
        "J",
        "lastLayoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "lastShape",
        "Landroidx/compose/ui/graphics/Shape;",
        "lastOutline",
        "Landroidx/compose/ui/graphics/Outline;",
        "getOutline",
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
        "size",
        "shape",
        "getOutline-12SF9DM",
        "(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/graphics/Outline;",
        "draw",
        "lastInnerShadow",
        "",
        "Landroidx/compose/ui/graphics/shadow/Shadow;",
        "[Landroidx/compose/ui/graphics/shadow/Shadow;",
        "cachedInnerShadowPainters",
        "Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;",
        "[Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;",
        "drawInnerShadow",
        "index",
        "shadow",
        "reconcileInnerShadowCache",
        "shadowOrArray",
        "",
        "resolved",
        "lastDropShadow",
        "cachedDropShadowPainters",
        "Landroidx/compose/ui/graphics/shadow/DropShadowPainter;",
        "[Landroidx/compose/ui/graphics/shadow/DropShadowPainter;",
        "drawDropShadow",
        "reconcileDropShadowCache",
        "drawForShape",
        "hasBackground",
        "hasBorder",
        "hasForeground",
        "bgColor",
        "Landroidx/compose/ui/graphics/Color;",
        "bgBrush",
        "Landroidx/compose/ui/graphics/Brush;",
        "borderColor",
        "borderBrush",
        "foregroundColor",
        "foregroundBrush",
        "borderWidth",
        "",
        "drawForShape-9zt3ed4",
        "(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/Shape;ZZZJLandroidx/compose/ui/graphics/Brush;JLandroidx/compose/ui/graphics/Brush;JLandroidx/compose/ui/graphics/Brush;F)V",
        "traverseKey",
        "getTraverseKey",
        "()Ljava/lang/Object;",
        "resolveStyleAndInvalidate",
        "initial",
        "onObservedReadsChanged",
        "sourceJob",
        "Lkotlinx/coroutines/Job;",
        "getSourceJob",
        "()Lkotlinx/coroutines/Job;",
        "setSourceJob",
        "(Lkotlinx/coroutines/Job;)V",
        "updateInteractionSources",
        "currentValue",
        "T",
        "Landroidx/compose/runtime/CompositionLocal;",
        "getCurrentValue",
        "(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;",
        "computeInheritedTextStyle",
        "Landroidx/compose/ui/text/TextStyle;",
        "phase",
        "Landroidx/compose/foundation/text/modifiers/StylePhase;",
        "fallback",
        "computeInheritedTextStyle-B-LjeIk",
        "(ILandroidx/compose/ui/text/TextStyle;)Landroidx/compose/ui/text/TextStyle;",
        "ancestorNodes",
        "Landroidx/collection/MutableObjectList;",
        "getAncestorNodes$foundation",
        "()Landroidx/collection/MutableObjectList;",
        "setAncestorNodes$foundation",
        "(Landroidx/collection/MutableObjectList;)V",
        "resolveInheritedStyle",
        "resolveInheritedStyle$foundation",
        "cachedInheritedStyle",
        "inheritedStyleDirty",
        "getCachedInheritedStyle",
        "getCachedInheritedStyle$foundation",
        "saveInheritedStyles",
        "saveInheritedStyles$foundation",
        "invalidateTextLayout",
        "invalidateTextDraw",
        "onDetach",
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
.field private _bufferOrNull:Landroidx/compose/foundation/style/StyleProperties;

.field private _resolved:Landroidx/compose/foundation/style/StyleProperties;

.field private _state:Landroidx/compose/foundation/style/StyleState;

.field private ancestorNodes:Landroidx/collection/MutableObjectList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/style/StyleOuterNode;",
            ">;"
        }
    .end annotation
.end field

.field private borderLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

.field private borderLayerProvider:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/graphics/layer/GraphicsLayer;",
            ">;"
        }
    .end annotation
.end field

.field private final borderLogic:Landroidx/compose/foundation/border/BorderLogic;

.field private final builder:Landroidx/compose/foundation/style/ResolvedStyle;

.field private cachedDropShadowPainters:[Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

.field private cachedInheritedStyle:Landroidx/compose/foundation/style/StyleProperties;

.field private cachedInnerShadowPainters:[Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

.field private currentInteractionSource:Landroidx/compose/foundation/interaction/InteractionSource;

.field private inheritedStyleDirty:Z

.field private innerNodeField:Landroidx/compose/foundation/style/StyleInnerNode;

.field private lastDropShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

.field private lastInnerShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

.field private lastLayoutDirection:Landroidx/compose/ui/unit/LayoutDirection;

.field private lastOutline:Landroidx/compose/ui/graphics/Outline;

.field private lastShape:Landroidx/compose/ui/graphics/Shape;

.field private lastSize:J

.field private layerBlock:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final overrideScope:Lkotlinx/coroutines/CoroutineScope;

.field private sourceJob:Lkotlinx/coroutines/Job;

.field private style:Landroidx/compose/foundation/style/Style;


# direct methods
.method public static synthetic $r8$lambda$GU5IV_GYPc_xgk7A0fcf_O7Qzyk(Landroidx/compose/foundation/style/StyleOuterNode;Landroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Landroidx/compose/foundation/style/StyleOuterNode;->_get_layerBlockNonNull_$lambda$0$0(Landroidx/compose/foundation/style/StyleOuterNode;Landroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/compose/foundation/style/StyleState;Landroidx/compose/foundation/style/Style;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    .line 219
    invoke-direct {p0}, Landroidx/compose/ui/node/DelegatingNode;-><init>()V

    .line 222
    iput-object p3, p0, Landroidx/compose/foundation/style/StyleOuterNode;->overrideScope:Lkotlinx/coroutines/CoroutineScope;

    .line 248
    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->style:Landroidx/compose/foundation/style/Style;

    .line 259
    new-instance p2, Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-direct {p2}, Landroidx/compose/foundation/style/ResolvedStyle;-><init>()V

    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    .line 269
    new-instance p2, Landroidx/compose/foundation/style/StyleProperties;

    invoke-direct {p2}, Landroidx/compose/foundation/style/StyleProperties;-><init>()V

    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_resolved:Landroidx/compose/foundation/style/StyleProperties;

    .line 280
    new-instance p2, Landroidx/compose/foundation/border/BorderLogic;

    invoke-direct {p2}, Landroidx/compose/foundation/border/BorderLogic;-><init>()V

    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->borderLogic:Landroidx/compose/foundation/border/BorderLogic;

    if-nez p1, :cond_0

    .line 282
    new-instance p1, Landroidx/compose/foundation/style/MutableStyleState;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Landroidx/compose/foundation/style/MutableStyleState;-><init>(Landroidx/compose/foundation/interaction/InteractionSource;)V

    check-cast p1, Landroidx/compose/foundation/style/StyleState;

    :cond_0
    iput-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_state:Landroidx/compose/foundation/style/StyleState;

    .line 514
    sget-object p1, Landroidx/compose/ui/geometry/Size;->Companion:Landroidx/compose/ui/geometry/Size$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/geometry/Size$Companion;->getUnspecified-NH-jbRc()J

    move-result-wide p1

    iput-wide p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastSize:J

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/foundation/style/StyleState;Landroidx/compose/foundation/style/Style;Lkotlinx/coroutines/CoroutineScope;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 219
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Landroidx/compose/foundation/style/StyleOuterNode;-><init>(Landroidx/compose/foundation/style/StyleState;Landroidx/compose/foundation/style/Style;Lkotlinx/coroutines/CoroutineScope;)V

    return-void
.end method

.method private static final _get_layerBlockNonNull_$lambda$0$0(Landroidx/compose/foundation/style/StyleOuterNode;Landroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;
    .locals 0

    .line 481
    invoke-direct {p0, p1}, Landroidx/compose/foundation/style/StyleOuterNode;->updateLayer(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$get_state$p(Landroidx/compose/foundation/style/StyleOuterNode;)Landroidx/compose/foundation/style/StyleState;
    .locals 0

    .line 219
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_state:Landroidx/compose/foundation/style/StyleState;

    return-object p0
.end method

.method private final currentLayerStyle()Landroidx/compose/foundation/style/StyleProperties;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x4

    .line 330
    invoke-static {p0, v2, v0, v1, v0}, Landroidx/compose/foundation/style/StyleOuterNode;->resolveAnimatedStyleFor$foundation$default(Landroidx/compose/foundation/style/StyleOuterNode;ILandroidx/compose/foundation/style/StyleProperties;ILjava/lang/Object;)Landroidx/compose/foundation/style/StyleProperties;

    move-result-object p0

    return-object p0
.end method

.method private final currentLayoutStyle()Landroidx/compose/foundation/style/StyleProperties;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/16 v2, 0xc

    .line 332
    invoke-static {p0, v2, v0, v1, v0}, Landroidx/compose/foundation/style/StyleOuterNode;->resolveAnimatedStyleFor$foundation$default(Landroidx/compose/foundation/style/StyleOuterNode;ILandroidx/compose/foundation/style/StyleProperties;ILjava/lang/Object;)Landroidx/compose/foundation/style/StyleProperties;

    move-result-object p0

    return-object p0
.end method

.method private final drawDropShadow(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;ILandroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/shadow/Shadow;)V
    .locals 10

    .line 625
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastDropShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, p2}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/compose/ui/graphics/shadow/Shadow;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 626
    :goto_0
    iget-object v2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedDropShadowPainters:[Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

    if-eqz v2, :cond_1

    invoke-static {v2, p2}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

    .line 628
    :cond_1
    invoke-static {v0, p4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-nez v1, :cond_3

    .line 629
    :cond_2
    move-object v0, p0

    check-cast v0, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v0}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireGraphicsContext(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/graphics/GraphicsContext;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/GraphicsContext;->getShadowContext()Landroidx/compose/ui/graphics/shadow/ShadowContext;

    move-result-object v0

    invoke-interface {v0, p3, p4}, Landroidx/compose/ui/graphics/shadow/ShadowContext;->createDropShadowPainter(Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/shadow/Shadow;)Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

    move-result-object v1

    .line 631
    :cond_3
    iget-object p3, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastDropShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

    if-eqz p3, :cond_4

    aput-object p4, p3, p2

    .line 632
    :cond_4
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedDropShadowPainters:[Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

    if-eqz p0, :cond_5

    aput-object v1, p0, p2

    .line 634
    :cond_5
    move-object v2, v1

    check-cast v2, Landroidx/compose/ui/graphics/painter/Painter;

    move-object v3, p1

    check-cast v3, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Landroidx/compose/ui/graphics/painter/Painter;->draw-x_KDEd0$default(Landroidx/compose/ui/graphics/painter/Painter;Landroidx/compose/ui/graphics/drawscope/DrawScope;JFLandroidx/compose/ui/graphics/ColorFilter;ILjava/lang/Object;)V

    return-void
.end method

.method static final drawForShape_9zt3ed4$lambda$0(F)F
    .locals 0

    return p0
.end method

.method static final drawForShape_9zt3ed4$lambda$1(Landroidx/compose/foundation/style/StyleOuterNode;)Landroidx/compose/ui/graphics/layer/GraphicsLayer;
    .locals 1

    .line 715
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->borderLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    if-nez v0, :cond_0

    .line 716
    move-object v0, p0

    check-cast v0, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v0}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireGraphicsContext(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/graphics/GraphicsContext;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/GraphicsContext;->createGraphicsLayer()Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    move-result-object v0

    .line 717
    iput-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->borderLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    :cond_0
    return-object v0
.end method

.method private final drawInnerShadow(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;ILandroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/shadow/Shadow;)V
    .locals 10

    .line 574
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastInnerShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, p2}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/compose/ui/graphics/shadow/Shadow;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 575
    :goto_0
    iget-object v2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedInnerShadowPainters:[Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

    if-eqz v2, :cond_1

    invoke-static {v2, p2}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

    .line 577
    :cond_1
    invoke-static {v0, p4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-nez v1, :cond_3

    .line 578
    :cond_2
    move-object v0, p0

    check-cast v0, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v0}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireGraphicsContext(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/graphics/GraphicsContext;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/ui/graphics/GraphicsContext;->getShadowContext()Landroidx/compose/ui/graphics/shadow/ShadowContext;

    move-result-object v0

    invoke-interface {v0, p3, p4}, Landroidx/compose/ui/graphics/shadow/ShadowContext;->createInnerShadowPainter(Landroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/shadow/Shadow;)Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

    move-result-object v1

    .line 580
    :cond_3
    iget-object p3, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastInnerShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

    if-eqz p3, :cond_4

    aput-object p4, p3, p2

    .line 581
    :cond_4
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedInnerShadowPainters:[Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

    if-eqz p0, :cond_5

    aput-object v1, p0, p2

    .line 583
    :cond_5
    move-object v2, v1

    check-cast v2, Landroidx/compose/ui/graphics/painter/Painter;

    move-object v3, p1

    check-cast v3, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Landroidx/compose/ui/graphics/painter/Painter;->draw-x_KDEd0$default(Landroidx/compose/ui/graphics/painter/Painter;Landroidx/compose/ui/graphics/drawscope/DrawScope;JFLandroidx/compose/ui/graphics/ColorFilter;ILjava/lang/Object;)V

    return-void
.end method

.method private final getBufferNonNull()Landroidx/compose/foundation/style/StyleProperties;
    .locals 1

    .line 273
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_bufferOrNull:Landroidx/compose/foundation/style/StyleProperties;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/compose/foundation/style/StyleProperties;

    invoke-direct {v0}, Landroidx/compose/foundation/style/StyleProperties;-><init>()V

    iput-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_bufferOrNull:Landroidx/compose/foundation/style/StyleProperties;

    .line 274
    :cond_0
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getOutline-12SF9DM(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/graphics/Outline;
    .locals 2

    .line 521
    iget-wide v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastSize:J

    invoke-static {v0, v1, p2, p3}, Landroidx/compose/ui/geometry/Size;->equals-impl0(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastLayoutDirection:Landroidx/compose/ui/unit/LayoutDirection;

    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastShape:Landroidx/compose/ui/graphics/Shape;

    invoke-static {v0, p4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 522
    iget-object p4, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastOutline:Landroidx/compose/ui/graphics/Outline;

    invoke-static {p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_0

    .line 524
    :cond_0
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Landroidx/compose/ui/unit/Density;

    invoke-interface {p4, p2, p3, v0, v1}, Landroidx/compose/ui/graphics/Shape;->createOutline-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;

    move-result-object p4

    .line 526
    :goto_0
    iput-object p4, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastOutline:Landroidx/compose/ui/graphics/Outline;

    .line 527
    iput-wide p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastSize:J

    .line 528
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastLayoutDirection:Landroidx/compose/ui/unit/LayoutDirection;

    return-object p4
.end method

.method private final invalidateTextDraw()V
    .locals 1

    const/4 v0, 0x1

    .line 947
    iput-boolean v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->inheritedStyleDirty:Z

    .line 948
    check-cast p0, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DelegatableNodeKt;->invalidateDrawForSubtree(Landroidx/compose/ui/node/DelegatableNode;)V

    return-void
.end method

.method private final invalidateTextLayout()V
    .locals 1

    const/4 v0, 0x1

    .line 940
    iput-boolean v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->inheritedStyleDirty:Z

    .line 943
    check-cast p0, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {p0}, Landroidx/compose/ui/node/DelegatableNodeKt;->invalidateMeasurementForSubtree(Landroidx/compose/ui/node/DelegatableNode;)V

    return-void
.end method

.method static final measure_3p2s80s$lambda$8(Landroidx/compose/foundation/style/StyleOuterNode;JLandroidx/compose/ui/layout/Placeable;FFFFLandroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 9

    .line 454
    invoke-direct {p0}, Landroidx/compose/foundation/style/StyleOuterNode;->currentLayoutStyle()Landroidx/compose/foundation/style/StyleProperties;

    move-result-object v0

    .line 456
    invoke-static {v0}, Landroidx/compose/foundation/style/StyleModifierKt;->access$shouldPlaceRelativeToRight(Landroidx/compose/foundation/style/StyleProperties;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 457
    invoke-static {p1, p2}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result p5

    invoke-virtual {p3}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v1

    sub-int/2addr p5, v1

    .line 1362
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    sub-int/2addr p5, p4

    goto :goto_0

    .line 1363
    :cond_0
    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p5

    :goto_0
    move v3, p5

    .line 462
    invoke-static {v0}, Landroidx/compose/foundation/style/StyleModifierKt;->access$shouldPlaceRelativeToBottom(Landroidx/compose/foundation/style/StyleProperties;)Z

    move-result p4

    if-eqz p4, :cond_1

    .line 463
    invoke-static {p1, p2}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result p1

    invoke-virtual {p3}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result p2

    sub-int/2addr p1, p2

    .line 1364
    invoke-static {p6}, Ljava/lang/Math;->round(F)I

    move-result p2

    sub-int/2addr p1, p2

    goto :goto_1

    .line 1365
    :cond_1
    invoke-static/range {p7 .. p7}, Ljava/lang/Math;->round(F)I

    move-result p1

    :goto_1
    move v4, p1

    .line 468
    invoke-virtual {v0}, Landroidx/compose/foundation/style/StyleProperties;->getPhaseFlags$foundation()I

    move-result p1

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_2

    .line 469
    invoke-virtual {p0}, Landroidx/compose/foundation/style/StyleOuterNode;->getLayerBlockNonNull$foundation()Lkotlin/jvm/functions/Function1;

    move-result-object v6

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-object v2, p3

    move-object/from16 v1, p8

    invoke-static/range {v1 .. v8}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->placeWithLayer$default(Landroidx/compose/ui/layout/Placeable$PlacementScope;Landroidx/compose/ui/layout/Placeable;IIFLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    goto :goto_2

    :cond_2
    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v2, p3

    move-object/from16 v1, p8

    .line 471
    invoke-static/range {v1 .. v7}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->place$default(Landroidx/compose/ui/layout/Placeable$PlacementScope;Landroidx/compose/ui/layout/Placeable;IIFILjava/lang/Object;)V

    .line 473
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static synthetic resolveAnimatedStyleFor$foundation$default(Landroidx/compose/foundation/style/StyleOuterNode;ILandroidx/compose/foundation/style/StyleProperties;ILjava/lang/Object;)Landroidx/compose/foundation/style/StyleProperties;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 315
    iget-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_resolved:Landroidx/compose/foundation/style/StyleProperties;

    .line 313
    :cond_0
    invoke-virtual {p0, p1, p2}, Landroidx/compose/foundation/style/StyleOuterNode;->resolveAnimatedStyleFor$foundation(ILandroidx/compose/foundation/style/StyleProperties;)Landroidx/compose/foundation/style/StyleProperties;

    move-result-object p0

    return-object p0
.end method

.method static final resolveInheritedStyle$lambda$1(Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/compose/foundation/style/StyleOuterNode;Landroidx/compose/ui/node/TraversableNode;)Z
    .locals 4

    .line 851
    instance-of v0, p2, Landroidx/compose/foundation/style/StyleOuterNode;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 853
    :cond_0
    move-object v0, p2

    check-cast v0, Landroidx/compose/foundation/style/StyleOuterNode;

    iget-object v2, v0, Landroidx/compose/foundation/style/StyleOuterNode;->_resolved:Landroidx/compose/foundation/style/StyleProperties;

    invoke-virtual {v2}, Landroidx/compose/foundation/style/StyleProperties;->getPhaseFlags$foundation()I

    move-result v2

    and-int/lit8 v2, v2, 0x30

    if-nez v2, :cond_1

    .line 854
    iget-object v0, v0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-virtual {v0}, Landroidx/compose/foundation/style/ResolvedStyle;->getAnimatingFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x30

    if-eqz v0, :cond_3

    .line 856
    :cond_1
    iget-object v0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Landroidx/collection/MutableObjectList;

    if-nez v0, :cond_2

    .line 1366
    new-instance v0, Landroidx/collection/MutableObjectList;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3}, Landroidx/collection/MutableObjectList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 858
    iput-object v0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 859
    iput-object v0, p1, Landroidx/compose/foundation/style/StyleOuterNode;->ancestorNodes:Landroidx/collection/MutableObjectList;

    .line 861
    :cond_2
    invoke-virtual {v0, p2}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    :cond_3
    return v1
.end method

.method public static synthetic resolveStyleAndInvalidate$default(Landroidx/compose/foundation/style/StyleOuterNode;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 729
    :cond_0
    invoke-virtual {p0, p1}, Landroidx/compose/foundation/style/StyleOuterNode;->resolveStyleAndInvalidate(Z)V

    return-void
.end method

.method static final resolveStyleAndInvalidate$lambda$0(Landroidx/compose/foundation/style/StyleOuterNode;Landroidx/compose/ui/unit/Density;Landroidx/compose/foundation/style/StyleProperties;Landroidx/compose/foundation/style/StyleProperties;Lkotlin/jvm/internal/Ref$IntRef;)Lkotlin/Unit;
    .locals 2

    .line 741
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    iget-object v1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->style:Landroidx/compose/foundation/style/Style;

    invoke-virtual {v0, v1, p0, p1}, Landroidx/compose/foundation/style/ResolvedStyle;->build$foundation(Landroidx/compose/foundation/style/Style;Landroidx/compose/foundation/style/StyleOuterNode;Landroidx/compose/ui/unit/Density;)V

    .line 744
    iget-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Landroidx/compose/foundation/style/ResolvedStyle;->resolveInto(ILandroidx/compose/foundation/style/StyleProperties;)V

    .line 745
    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_resolved:Landroidx/compose/foundation/style/StyleProperties;

    .line 746
    iput-object p3, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_bufferOrNull:Landroidx/compose/foundation/style/StyleProperties;

    .line 749
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-virtual {p0}, Landroidx/compose/foundation/style/ResolvedStyle;->getAnimatingFlags()I

    move-result p0

    iput p0, p4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 750
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final updateLayer(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 5

    .line 487
    invoke-direct {p0}, Landroidx/compose/foundation/style/StyleOuterNode;->currentLayerStyle()Landroidx/compose/foundation/style/StyleProperties;

    move-result-object p0

    const/16 v0, 0x15

    .line 1330
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    .line 488
    iget v0, p0, Landroidx/compose/foundation/style/StyleProperties;->alpha:F

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V

    const/16 v0, 0x16

    .line 1331
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 489
    iget v0, p0, Landroidx/compose/foundation/style/StyleProperties;->scaleX:F

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    const/16 v0, 0x17

    .line 1332
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 490
    iget v1, p0, Landroidx/compose/foundation/style/StyleProperties;->scaleY:F

    :cond_2
    invoke-interface {p1, v1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    const/16 v0, 0x18

    .line 1333
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 491
    iget v0, p0, Landroidx/compose/foundation/style/StyleProperties;->translationX:F

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    const/16 v0, 0x19

    .line 1334
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 492
    iget v0, p0, Landroidx/compose/foundation/style/StyleProperties;->translationY:F

    goto :goto_3

    :cond_4
    move v0, v1

    :goto_3
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    const/16 v0, 0x1a

    .line 1335
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 493
    iget v0, p0, Landroidx/compose/foundation/style/StyleProperties;->rotationX:F

    goto :goto_4

    :cond_5
    move v0, v1

    :goto_4
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationX(F)V

    const/16 v0, 0x1b

    .line 1336
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 494
    iget v0, p0, Landroidx/compose/foundation/style/StyleProperties;->rotationY:F

    goto :goto_5

    :cond_6
    move v0, v1

    :goto_5
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationY(F)V

    const/16 v0, 0x1c

    .line 1337
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 495
    iget v1, p0, Landroidx/compose/foundation/style/StyleProperties;->rotationZ:F

    :cond_7
    invoke-interface {p1, v1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V

    const/16 v0, 0x36

    .line 1338
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 496
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleProperties;->colorFilter:Landroidx/compose/ui/graphics/ColorFilter;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_6

    :cond_8
    const/4 v0, 0x0

    :goto_6
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setColorFilter(Landroidx/compose/ui/graphics/ColorFilter;)V

    .line 497
    sget-object v0, Landroidx/compose/ui/graphics/TransformOrigin;->Companion:Landroidx/compose/ui/graphics/TransformOrigin$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/TransformOrigin$Companion;->getCenter-SzJe1aQ()J

    move-result-wide v0

    const/16 v2, 0x1d

    .line 499
    invoke-virtual {p0, v2}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    const/16 v4, 0x1e

    if-nez v3, :cond_9

    invoke-virtual {p0, v4}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 501
    :cond_9
    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/TransformOrigin;->getPivotFractionX-impl(J)F

    move-result v3

    .line 1339
    invoke-virtual {p0, v2}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 502
    iget v3, p0, Landroidx/compose/foundation/style/StyleProperties;->transformOriginX:F

    .line 504
    :cond_a
    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/TransformOrigin;->getPivotFractionY-impl(J)F

    move-result v0

    .line 1340
    invoke-virtual {p0, v4}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 505
    iget v0, p0, Landroidx/compose/foundation/style/StyleProperties;->transformOriginY:F

    .line 500
    :cond_b
    invoke-static {v3, v0}, Landroidx/compose/ui/graphics/TransformOriginKt;->TransformOrigin(FF)J

    move-result-wide v0

    .line 498
    :cond_c
    invoke-interface {p1, v0, v1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTransformOrigin-__ExYCQ(J)V

    const/16 v0, 0x1f

    .line 1341
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 509
    iget-boolean v0, p0, Landroidx/compose/foundation/style/StyleProperties;->clip:Z

    goto :goto_7

    :cond_d
    const/4 v0, 0x0

    :goto_7
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setClip(Z)V

    .line 510
    invoke-static {}, Landroidx/compose/ui/graphics/RectangleShapeKt;->getRectangleShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    const/16 v1, 0x35

    .line 1342
    invoke-virtual {p0, v1}, Landroidx/compose/foundation/style/StyleProperties;->hasId(I)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 510
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleProperties;->shape:Landroidx/compose/ui/graphics/Shape;

    :cond_e
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setShape(Landroidx/compose/ui/graphics/Shape;)V

    return-void
.end method


# virtual methods
.method public computeInheritedTextStyle-B-LjeIk(ILandroidx/compose/ui/text/TextStyle;)Landroidx/compose/ui/text/TextStyle;
    .locals 0

    .line 829
    invoke-static {p1}, Landroidx/compose/foundation/style/StyleModifierKt;->access$toFlags-uwmK9pY(I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/style/StyleOuterNode;->resolveInheritedStyle$foundation(I)Landroidx/compose/foundation/style/StyleProperties;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {p0, p2}, Landroidx/compose/foundation/style/StyleModifierKt;->toTextStyle(Landroidx/compose/foundation/style/StyleProperties;Landroidx/compose/ui/text/TextStyle;)Landroidx/compose/ui/text/TextStyle;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    return-object p2
.end method

.method public draw(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 533
    invoke-static {v0, v2, v3, v2, v3}, Landroidx/compose/foundation/style/StyleOuterNode;->resolveAnimatedStyleFor$foundation$default(Landroidx/compose/foundation/style/StyleOuterNode;ILandroidx/compose/foundation/style/StyleProperties;ILjava/lang/Object;)Landroidx/compose/foundation/style/StyleProperties;

    move-result-object v2

    .line 534
    sget-object v4, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/graphics/Color$Companion;->getUnspecified-0d7_KjU()J

    move-result-wide v4

    const/16 v6, 0x22

    .line 1343
    invoke-virtual {v2, v6}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 534
    invoke-virtual {v2}, Landroidx/compose/foundation/style/StyleProperties;->getBackgroundColor-0d7_KjU$foundation()J

    move-result-wide v4

    :cond_0
    move-wide v6, v4

    const/16 v4, 0x33

    .line 1344
    invoke-virtual {v2, v4}, Landroidx/compose/foundation/style/StyleProperties;->hasId(I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 535
    iget-object v4, v2, Landroidx/compose/foundation/style/StyleProperties;->backgroundBrush:Landroidx/compose/ui/graphics/Brush;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v8, v4

    goto :goto_0

    :cond_1
    move-object v8, v3

    .line 537
    :goto_0
    sget-object v4, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/graphics/Color$Companion;->getUnspecified-0d7_KjU()J

    move-result-wide v4

    const/16 v9, 0x24

    .line 1345
    invoke-virtual {v2, v9}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 537
    invoke-virtual {v2}, Landroidx/compose/foundation/style/StyleProperties;->getForegroundColor-0d7_KjU$foundation()J

    move-result-wide v4

    :cond_2
    move-wide v12, v4

    const/16 v4, 0x34

    .line 1346
    invoke-virtual {v2, v4}, Landroidx/compose/foundation/style/StyleProperties;->hasId(I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 538
    iget-object v4, v2, Landroidx/compose/foundation/style/StyleProperties;->foregroundBrush:Landroidx/compose/ui/graphics/Brush;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v14, v4

    goto :goto_1

    :cond_3
    move-object v14, v3

    .line 539
    :goto_1
    sget-object v4, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/graphics/Color$Companion;->getBlack-0d7_KjU()J

    move-result-wide v4

    const/16 v9, 0x23

    .line 1347
    invoke-virtual {v2, v9}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 539
    invoke-virtual {v2}, Landroidx/compose/foundation/style/StyleProperties;->getBorderColor-0d7_KjU$foundation()J

    move-result-wide v4

    :cond_4
    move-wide v9, v4

    const/16 v4, 0x32

    .line 1348
    invoke-virtual {v2, v4}, Landroidx/compose/foundation/style/StyleProperties;->hasId(I)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 540
    iget-object v3, v2, Landroidx/compose/foundation/style/StyleProperties;->borderBrush:Landroidx/compose/ui/graphics/Brush;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :cond_5
    move-object v11, v3

    const/16 v3, 0x8

    .line 1349
    invoke-virtual {v2, v3}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_6

    .line 541
    iget v3, v2, Landroidx/compose/foundation/style/StyleProperties;->borderWidth:F

    move v15, v3

    goto :goto_2

    :cond_6
    move v15, v4

    :goto_2
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v15, v3

    .line 543
    iget-object v5, v2, Landroidx/compose/foundation/style/StyleProperties;->shape:Landroidx/compose/ui/graphics/Shape;

    cmpl-float v3, v3, v4

    const/4 v4, 0x1

    const/16 v16, 0x0

    if-lez v3, :cond_7

    move v3, v4

    goto :goto_3

    :cond_7
    move v3, v4

    move/from16 v4, v16

    :goto_3
    const-wide/16 v17, 0x10

    cmp-long v19, v6, v17

    if-nez v19, :cond_8

    if-eqz v8, :cond_9

    :cond_8
    move/from16 v19, v3

    goto :goto_4

    :cond_9
    move/from16 v19, v3

    move/from16 v3, v16

    :goto_4
    cmp-long v17, v12, v17

    if-nez v17, :cond_a

    if-eqz v14, :cond_b

    :cond_a
    move/from16 v16, v19

    .line 548
    :cond_b
    invoke-virtual {v0, v1, v2}, Landroidx/compose/foundation/style/StyleOuterNode;->drawDropShadow(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/foundation/style/StyleProperties;)V

    move-object/from16 v20, v2

    move-object v2, v5

    move/from16 v5, v16

    .line 549
    invoke-virtual/range {v0 .. v15}, Landroidx/compose/foundation/style/StyleOuterNode;->drawForShape-9zt3ed4(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/Shape;ZZZJLandroidx/compose/ui/graphics/Brush;JLandroidx/compose/ui/graphics/Brush;JLandroidx/compose/ui/graphics/Brush;F)V

    move-object v3, v2

    move-object/from16 v2, v20

    .line 562
    invoke-virtual {v0, v1, v2}, Landroidx/compose/foundation/style/StyleOuterNode;->drawInnerShadow(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/foundation/style/StyleProperties;)V

    .line 566
    iput-object v3, v0, Landroidx/compose/foundation/style/StyleOuterNode;->lastShape:Landroidx/compose/ui/graphics/Shape;

    return-void
.end method

.method public final drawDropShadow(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/foundation/style/StyleProperties;)V
    .locals 5

    const/16 v0, 0x37

    .line 653
    invoke-virtual {p2, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 654
    iget-object v0, p2, Landroidx/compose/foundation/style/StyleProperties;->dropShadow:Ljava/lang/Object;

    if-eqz v0, :cond_3

    .line 655
    invoke-static {}, Landroidx/compose/ui/graphics/RectangleShapeKt;->getRectangleShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v1

    const/16 v2, 0x35

    .line 1354
    invoke-virtual {p2, v2}, Landroidx/compose/foundation/style/StyleProperties;->hasId(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 655
    iget-object v1, p2, Landroidx/compose/foundation/style/StyleProperties;->shape:Landroidx/compose/ui/graphics/Shape;

    .line 657
    :cond_0
    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/style/StyleOuterNode;->reconcileDropShadowCache(Ljava/lang/Object;Landroidx/compose/ui/graphics/Shape;)V

    .line 659
    instance-of p2, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz p2, :cond_2

    .line 660
    check-cast v0, [Ljava/lang/Object;

    array-length p2, v0

    :goto_0
    if-ge v2, p2, :cond_3

    .line 661
    aget-object v3, v0, v2

    .line 662
    instance-of v4, v3, Landroidx/compose/ui/graphics/shadow/Shadow;

    if-eqz v4, :cond_1

    .line 663
    check-cast v3, Landroidx/compose/ui/graphics/shadow/Shadow;

    invoke-direct {p0, p1, v2, v1, v3}, Landroidx/compose/foundation/style/StyleOuterNode;->drawDropShadow(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;ILandroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/shadow/Shadow;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 666
    :cond_2
    instance-of p2, v0, Landroidx/compose/ui/graphics/shadow/Shadow;

    if-eqz p2, :cond_3

    .line 667
    check-cast v0, Landroidx/compose/ui/graphics/shadow/Shadow;

    invoke-direct {p0, p1, v2, v1, v0}, Landroidx/compose/foundation/style/StyleOuterNode;->drawDropShadow(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;ILandroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/shadow/Shadow;)V

    :cond_3
    return-void
.end method

.method public final drawForShape-9zt3ed4(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/ui/graphics/Shape;ZZZJLandroidx/compose/ui/graphics/Brush;JLandroidx/compose/ui/graphics/Brush;JLandroidx/compose/ui/graphics/Brush;F)V
    .locals 12

    .line 684
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1, p2}, Landroidx/compose/foundation/style/StyleOuterNode;->getOutline-12SF9DM(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/graphics/Outline;

    move-result-object v3

    if-eqz p3, :cond_1

    if-eqz p8, :cond_0

    .line 689
    move-object v2, p1

    check-cast v2, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    const/16 v9, 0x3c

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p8

    invoke-static/range {v2 .. v10}, Landroidx/compose/ui/graphics/OutlineKt;->drawOutline-hn5TExg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Outline;Landroidx/compose/ui/graphics/Brush;FLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_0

    .line 691
    :cond_0
    move-object v2, p1

    check-cast v2, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    const/16 v10, 0x3c

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-wide/from16 v4, p6

    invoke-static/range {v2 .. v11}, Landroidx/compose/ui/graphics/OutlineKt;->drawOutline-wDX37Ww$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Outline;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 695
    :cond_1
    :goto_0
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    if-eqz p5, :cond_3

    if-eqz p14, :cond_2

    .line 700
    move-object v2, p1

    check-cast v2, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    const/16 v9, 0x3c

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p14

    invoke-static/range {v2 .. v10}, Landroidx/compose/ui/graphics/OutlineKt;->drawOutline-hn5TExg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Outline;Landroidx/compose/ui/graphics/Brush;FLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_1

    .line 702
    :cond_2
    move-object v2, p1

    check-cast v2, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    const/16 v10, 0x3c

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-wide/from16 v4, p12

    invoke-static/range {v2 .. v11}, Landroidx/compose/ui/graphics/OutlineKt;->drawOutline-wDX37Ww$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Outline;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    :cond_3
    :goto_1
    if-eqz p4, :cond_6

    if-nez p11, :cond_4

    .line 708
    new-instance v0, Landroidx/compose/ui/graphics/SolidColor;

    const/4 v1, 0x0

    move-wide/from16 v4, p9

    invoke-direct {v0, v4, v5, v1}, Landroidx/compose/ui/graphics/SolidColor;-><init>(JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v0, Landroidx/compose/ui/graphics/Brush;

    goto :goto_2

    :cond_4
    move-object/from16 v0, p11

    .line 709
    :goto_2
    iget-object v1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->borderLogic:Landroidx/compose/foundation/border/BorderLogic;

    .line 710
    check-cast p1, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    .line 709
    new-instance v2, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda0;

    move/from16 v4, p15

    invoke-direct {v2, v4}, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda0;-><init>(F)V

    .line 713
    iget-object v4, p0, Landroidx/compose/foundation/style/StyleOuterNode;->borderLayerProvider:Lkotlin/jvm/functions/Function0;

    if-nez v4, :cond_5

    .line 720
    new-instance v4, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/foundation/style/StyleOuterNode;)V

    iput-object v4, p0, Landroidx/compose/foundation/style/StyleOuterNode;->borderLayerProvider:Lkotlin/jvm/functions/Function0;

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_5
    const/16 p0, 0x20

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    move/from16 p8, p0

    move-object p3, v0

    move-object p0, v1

    move-object p2, v2

    move-object/from16 p5, v3

    move-object/from16 p4, v4

    move-object/from16 p9, v5

    move-wide/from16 p6, v6

    .line 709
    invoke-static/range {p0 .. p9}, Landroidx/compose/foundation/border/BorderLogic;->drawBorder-2gY9BTk$foundation$default(Landroidx/compose/foundation/border/BorderLogic;Landroidx/compose/ui/graphics/drawscope/DrawScope;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/graphics/Brush;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/graphics/Outline;JILjava/lang/Object;)V

    :cond_6
    return-void
.end method

.method public final drawInnerShadow(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;Landroidx/compose/foundation/style/StyleProperties;)V
    .locals 5

    const/16 v0, 0x38

    .line 602
    invoke-virtual {p2, v0}, Landroidx/compose/foundation/style/StyleProperties;->hasId(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 603
    iget-object v0, p2, Landroidx/compose/foundation/style/StyleProperties;->innerShadow:Ljava/lang/Object;

    if-eqz v0, :cond_3

    .line 604
    invoke-static {}, Landroidx/compose/ui/graphics/RectangleShapeKt;->getRectangleShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v1

    const/16 v2, 0x35

    .line 1353
    invoke-virtual {p2, v2}, Landroidx/compose/foundation/style/StyleProperties;->hasId(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 604
    iget-object v1, p2, Landroidx/compose/foundation/style/StyleProperties;->shape:Landroidx/compose/ui/graphics/Shape;

    .line 606
    :cond_0
    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/style/StyleOuterNode;->reconcileInnerShadowCache(Ljava/lang/Object;Landroidx/compose/ui/graphics/Shape;)V

    .line 608
    instance-of p2, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz p2, :cond_2

    .line 609
    check-cast v0, [Ljava/lang/Object;

    array-length p2, v0

    :goto_0
    if-ge v2, p2, :cond_3

    .line 610
    aget-object v3, v0, v2

    .line 611
    instance-of v4, v3, Landroidx/compose/ui/graphics/shadow/Shadow;

    if-eqz v4, :cond_1

    .line 612
    check-cast v3, Landroidx/compose/ui/graphics/shadow/Shadow;

    invoke-direct {p0, p1, v2, v1, v3}, Landroidx/compose/foundation/style/StyleOuterNode;->drawInnerShadow(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;ILandroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/shadow/Shadow;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 615
    :cond_2
    instance-of p2, v0, Landroidx/compose/ui/graphics/shadow/Shadow;

    if-eqz p2, :cond_3

    .line 616
    check-cast v0, Landroidx/compose/ui/graphics/shadow/Shadow;

    invoke-direct {p0, p1, v2, v1, v0}, Landroidx/compose/foundation/style/StyleOuterNode;->drawInnerShadow(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;ILandroidx/compose/ui/graphics/Shape;Landroidx/compose/ui/graphics/shadow/Shadow;)V

    :cond_3
    return-void
.end method

.method public final getAncestorNodes$foundation()Landroidx/collection/MutableObjectList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/style/StyleOuterNode;",
            ">;"
        }
    .end annotation

    .line 831
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->ancestorNodes:Landroidx/collection/MutableObjectList;

    return-object p0
.end method

.method public final getAnimationScope$foundation()Lkotlinx/coroutines/CoroutineScope;
    .locals 1

    .line 257
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->overrideScope:Lkotlinx/coroutines/CoroutineScope;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/foundation/style/StyleOuterNode;->getCoroutineScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public final getCachedInheritedStyle$foundation()Landroidx/compose/foundation/style/StyleProperties;
    .locals 1

    .line 926
    iget-boolean v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->inheritedStyleDirty:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedInheritedStyle:Landroidx/compose/foundation/style/StyleProperties;

    return-object p0
.end method

.method public getCurrentValue(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/compose/runtime/CompositionLocal<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 808
    check-cast p0, Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;

    invoke-static {p0, p1}, Landroidx/compose/ui/node/CompositionLocalConsumerModifierNodeKt;->currentValueOf(Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getInnerNode$foundation()Landroidx/compose/foundation/style/StyleInnerNode;
    .locals 1

    .line 241
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->innerNodeField:Landroidx/compose/foundation/style/StyleInnerNode;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "StyleOuterNode with no corresponding StyleInnerNode"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final getInnerNodeField$foundation()Landroidx/compose/foundation/style/StyleInnerNode;
    .locals 0

    .line 239
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->innerNodeField:Landroidx/compose/foundation/style/StyleInnerNode;

    return-object p0
.end method

.method public final getLayerBlock$foundation()Lkotlin/jvm/functions/Function1;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 476
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->layerBlock:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public final getLayerBlockNonNull$foundation()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 479
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->layerBlock:Lkotlin/jvm/functions/Function1;

    if-nez v0, :cond_0

    .line 480
    move-object v0, p0

    check-cast v0, Landroidx/compose/foundation/style/StyleOuterNode;

    .line 481
    new-instance v0, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda4;-><init>(Landroidx/compose/foundation/style/StyleOuterNode;)V

    .line 482
    iput-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->layerBlock:Lkotlin/jvm/functions/Function1;

    :cond_0
    return-object v0
.end method

.method public final getOverrideScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    .line 222
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->overrideScope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public getShouldAutoInvalidate()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final getSourceJob()Lkotlinx/coroutines/Job;
    .locals 0

    .line 796
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->sourceJob:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public final getState$foundation()Landroidx/compose/foundation/style/StyleState;
    .locals 0

    .line 286
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_state:Landroidx/compose/foundation/style/StyleState;

    return-object p0
.end method

.method public final getStyle$foundation()Landroidx/compose/foundation/style/Style;
    .locals 0

    .line 248
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->style:Landroidx/compose/foundation/style/Style;

    return-object p0
.end method

.method public getTraverseKey()Ljava/lang/Object;
    .locals 0

    .line 727
    const-string p0, "StyleOuterNode"

    return-object p0
.end method

.method public measure-3p2s80s(Landroidx/compose/ui/layout/MeasureScope;Landroidx/compose/ui/layout/Measurable;J)Landroidx/compose/ui/layout/MeasureResult;
    .locals 21

    .line 338
    invoke-direct/range {p0 .. p0}, Landroidx/compose/foundation/style/StyleOuterNode;->currentLayoutStyle()Landroidx/compose/foundation/style/StyleProperties;

    move-result-object v0

    const/4 v1, 0x4

    .line 1194
    invoke-virtual {v0, v1}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 341
    iget v1, v0, Landroidx/compose/foundation/style/StyleProperties;->externalPaddingStart:F

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    const/16 v3, 0xd

    .line 1195
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 342
    iget v4, v0, Landroidx/compose/foundation/style/StyleProperties;->left:F

    goto :goto_1

    :cond_1
    move v4, v2

    .line 1196
    :goto_1
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_2

    add-float/2addr v1, v4

    :cond_2
    move v10, v1

    const/4 v1, 0x5

    .line 1197
    invoke-virtual {v0, v1}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 345
    iget v1, v0, Landroidx/compose/foundation/style/StyleProperties;->externalPaddingEnd:F

    goto :goto_2

    :cond_3
    move v1, v2

    :goto_2
    const/16 v4, 0xf

    .line 1198
    invoke-virtual {v0, v4}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 346
    iget v5, v0, Landroidx/compose/foundation/style/StyleProperties;->right:F

    goto :goto_3

    :cond_4
    move v5, v2

    .line 1199
    :goto_3
    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-nez v6, :cond_5

    add-float/2addr v1, v5

    :cond_5
    move v9, v1

    const/4 v1, 0x6

    .line 1200
    invoke-virtual {v0, v1}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 349
    iget v1, v0, Landroidx/compose/foundation/style/StyleProperties;->externalPaddingTop:F

    goto :goto_4

    :cond_6
    move v1, v2

    :goto_4
    const/16 v5, 0xe

    .line 1201
    invoke-virtual {v0, v5}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 350
    iget v6, v0, Landroidx/compose/foundation/style/StyleProperties;->top:F

    goto :goto_5

    :cond_7
    move v6, v2

    .line 1202
    :goto_5
    invoke-static {v6}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-nez v7, :cond_8

    add-float/2addr v1, v6

    :cond_8
    move v12, v1

    const/4 v1, 0x7

    .line 1203
    invoke-virtual {v0, v1}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 353
    iget v1, v0, Landroidx/compose/foundation/style/StyleProperties;->externalPaddingBottom:F

    goto :goto_6

    :cond_9
    move v1, v2

    :goto_6
    const/16 v6, 0x10

    .line 1204
    invoke-virtual {v0, v6}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 354
    iget v2, v0, Landroidx/compose/foundation/style/StyleProperties;->bottom:F

    .line 1205
    :cond_a
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-nez v7, :cond_b

    add-float/2addr v1, v2

    :cond_b
    move v11, v1

    add-float v1, v10, v9

    .line 1206
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-float v2, v12, v11

    .line 1207
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 359
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMinWidth-impl(J)I

    move-result v7

    sub-int/2addr v7, v1

    if-gez v7, :cond_c

    const/4 v7, 0x0

    .line 360
    :cond_c
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v13

    const v14, 0x7fffffff

    if-eq v13, v14, :cond_d

    add-int/2addr v13, v1

    if-gez v13, :cond_d

    const/4 v13, 0x0

    .line 361
    :cond_d
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMinHeight-impl(J)I

    move-result v15

    sub-int/2addr v15, v2

    if-gez v15, :cond_e

    const/4 v15, 0x0

    .line 362
    :cond_e
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result v8

    if-eq v8, v14, :cond_f

    add-int/2addr v8, v2

    if-gez v8, :cond_f

    const/4 v8, 0x0

    :cond_f
    const/16 v6, 0x13

    .line 368
    invoke-virtual {v0, v6}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v6

    if-eqz v6, :cond_10

    .line 369
    iget v6, v0, Landroidx/compose/foundation/style/StyleProperties;->maxWidth:F

    .line 1220
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    if-gez v6, :cond_11

    const/4 v6, 0x0

    goto :goto_7

    :cond_10
    move v6, v14

    :cond_11
    :goto_7
    const/16 v5, 0x11

    .line 371
    invoke-virtual {v0, v5}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 372
    iget v5, v0, Landroidx/compose/foundation/style/StyleProperties;->minWidth:F

    .line 1222
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    if-gez v5, :cond_12

    const/4 v5, 0x0

    :cond_12
    if-le v5, v6, :cond_14

    move v5, v6

    goto :goto_8

    :cond_13
    const/4 v5, 0x0

    :cond_14
    :goto_8
    const/16 v4, 0x9

    .line 374
    invoke-virtual {v0, v4}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v20

    if-eqz v20, :cond_17

    .line 376
    iget v3, v0, Landroidx/compose/foundation/style/StyleProperties;->width:F

    .line 1233
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    if-lt v3, v5, :cond_15

    move v5, v3

    :cond_15
    if-gt v5, v6, :cond_16

    move v6, v5

    :cond_16
    move v5, v6

    :cond_17
    if-eqz v5, :cond_19

    if-lt v5, v7, :cond_18

    move v7, v5

    :cond_18
    if-le v7, v13, :cond_19

    move v7, v13

    :cond_19
    if-eq v6, v14, :cond_1b

    if-ge v6, v7, :cond_1a

    move v6, v7

    :cond_1a
    if-gt v6, v13, :cond_1b

    move v13, v6

    .line 395
    :cond_1b
    invoke-virtual {v0, v4}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    if-nez v3, :cond_1f

    const/16 v3, 0xb

    .line 396
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getHasBoundedWidth-impl(J)Z

    move-result v3

    if-eqz v3, :cond_1e

    int-to-float v3, v13

    .line 398
    iget v4, v0, Landroidx/compose/foundation/style/StyleProperties;->widthFraction:F

    mul-float/2addr v3, v4

    .line 1264
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    if-lt v3, v7, :cond_1c

    move v7, v3

    :cond_1c
    if-le v7, v13, :cond_1d

    move v7, v13

    :cond_1d
    move v13, v7

    goto :goto_9

    :cond_1e
    const/16 v3, 0xd

    .line 403
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    if-eqz v3, :cond_1f

    const/16 v3, 0xf

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    if-eqz v3, :cond_1f

    move v7, v13

    :cond_1f
    :goto_9
    const/16 v3, 0x14

    .line 412
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 413
    iget v3, v0, Landroidx/compose/foundation/style/StyleProperties;->maxHeight:F

    .line 1275
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    if-gez v3, :cond_21

    const/4 v3, 0x0

    goto :goto_a

    :cond_20
    move v3, v14

    :cond_21
    :goto_a
    const/16 v4, 0x12

    .line 415
    invoke-virtual {v0, v4}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 416
    iget v4, v0, Landroidx/compose/foundation/style/StyleProperties;->minHeight:F

    .line 1277
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    if-gez v4, :cond_22

    const/4 v4, 0x0

    :cond_22
    if-le v4, v3, :cond_24

    move v4, v3

    goto :goto_b

    :cond_23
    const/4 v4, 0x0

    :cond_24
    :goto_b
    const/16 v5, 0xa

    .line 418
    invoke-virtual {v0, v5}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v6

    if-eqz v6, :cond_27

    .line 420
    iget v6, v0, Landroidx/compose/foundation/style/StyleProperties;->height:F

    .line 1288
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    if-lt v6, v4, :cond_25

    move v4, v6

    :cond_25
    if-gt v4, v3, :cond_26

    move v3, v4

    :cond_26
    move v4, v3

    :cond_27
    if-eqz v4, :cond_29

    if-lt v4, v15, :cond_28

    move v15, v4

    :cond_28
    if-le v15, v8, :cond_29

    move v15, v8

    :cond_29
    if-eq v3, v14, :cond_2b

    if-ge v3, v15, :cond_2a

    move v3, v15

    :cond_2a
    if-gt v3, v8, :cond_2b

    move v8, v3

    .line 439
    :cond_2b
    invoke-virtual {v0, v5}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    if-nez v3, :cond_2f

    const/16 v3, 0xc

    .line 440
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getHasBoundedHeight-impl(J)Z

    move-result v3

    if-eqz v3, :cond_2e

    int-to-float v3, v8

    .line 442
    iget v0, v0, Landroidx/compose/foundation/style/StyleProperties;->heightFraction:F

    mul-float/2addr v3, v0

    .line 1319
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-lt v0, v15, :cond_2c

    move v15, v0

    :cond_2c
    if-le v15, v8, :cond_2d

    move v15, v8

    :cond_2d
    move v8, v15

    goto :goto_c

    :cond_2e
    const/16 v3, 0xe

    .line 447
    invoke-virtual {v0, v3}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v3

    if-eqz v3, :cond_2f

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroidx/compose/foundation/style/StyleProperties;->hasId(B)Z

    move-result v0

    if-eqz v0, :cond_2f

    move v15, v8

    .line 452
    :cond_2f
    :goto_c
    invoke-static {v7, v13, v15, v8}, Landroidx/compose/ui/unit/ConstraintsKt;->Constraints(IIII)J

    move-result-wide v3

    move-object/from16 v0, p2

    invoke-interface {v0, v3, v4}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v8

    .line 453
    invoke-virtual {v8}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v0

    add-int v14, v0, v1

    invoke-virtual {v8}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v0

    add-int v15, v0, v2

    new-instance v17, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda2;

    move-object/from16 v5, p0

    move-wide/from16 v6, p3

    move-object/from16 v4, v17

    invoke-direct/range {v4 .. v12}, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda2;-><init>(Landroidx/compose/foundation/style/StyleOuterNode;JLandroidx/compose/ui/layout/Placeable;FFFF)V

    const/16 v18, 0x4

    const/16 v19, 0x0

    const/16 v16, 0x0

    move-object/from16 v13, p1

    invoke-static/range {v13 .. v19}, Landroidx/compose/ui/layout/MeasureScope;->layout$default(Landroidx/compose/ui/layout/MeasureScope;IILjava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/layout/MeasureResult;

    move-result-object v0

    return-object v0
.end method

.method public onDetach()V
    .locals 3

    .line 952
    invoke-super {p0}, Landroidx/compose/ui/node/DelegatingNode;->onDetach()V

    .line 953
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->borderLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 954
    move-object v2, p0

    check-cast v2, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v2}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireGraphicsContext(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/graphics/GraphicsContext;

    move-result-object v2

    invoke-interface {v2, v0}, Landroidx/compose/ui/graphics/GraphicsContext;->releaseGraphicsLayer(Landroidx/compose/ui/graphics/layer/GraphicsLayer;)V

    .line 955
    iput-object v1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->borderLayer:Landroidx/compose/ui/graphics/layer/GraphicsLayer;

    .line 957
    :cond_0
    iput-object v1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->borderLayerProvider:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public onObservedReadsChanged()V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 793
    invoke-static {p0, v2, v0, v1}, Landroidx/compose/foundation/style/StyleOuterNode;->resolveStyleAndInvalidate$default(Landroidx/compose/foundation/style/StyleOuterNode;ZILjava/lang/Object;)V

    return-void
.end method

.method public final reconcileDropShadowCache(Ljava/lang/Object;Landroidx/compose/ui/graphics/Shape;)V
    .locals 5

    .line 638
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastDropShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

    .line 639
    iget-object v1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedDropShadowPainters:[Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

    .line 641
    instance-of v2, p1, [Ljava/lang/Object;

    if-eqz v2, :cond_0

    check-cast p1, [Ljava/lang/Object;

    array-length p1, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    .line 643
    iget-object v4, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastShape:Landroidx/compose/ui/graphics/Shape;

    invoke-static {v4, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 646
    array-length p2, v0

    if-eq p2, p1, :cond_3

    .line 647
    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    const-string v0, "copyOf(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, [Landroidx/compose/ui/graphics/shadow/Shadow;

    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastDropShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

    if-eqz v1, :cond_1

    .line 648
    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, [Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

    if-nez p2, :cond_2

    :cond_1
    new-array p2, p1, [Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

    :goto_1
    if-ge v3, p1, :cond_2

    aput-object v2, p2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedDropShadowPainters:[Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

    :cond_3
    return-void

    .line 644
    :cond_4
    new-array p2, p1, [Landroidx/compose/ui/graphics/shadow/Shadow;

    move v0, v3

    :goto_2
    if-ge v0, p1, :cond_5

    aput-object v2, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_5
    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastDropShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

    .line 645
    new-array p2, p1, [Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

    :goto_3
    if-ge v3, p1, :cond_6

    aput-object v2, p2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_6
    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedDropShadowPainters:[Landroidx/compose/ui/graphics/shadow/DropShadowPainter;

    return-void
.end method

.method public final reconcileInnerShadowCache(Ljava/lang/Object;Landroidx/compose/ui/graphics/Shape;)V
    .locals 5

    .line 587
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastInnerShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

    .line 588
    iget-object v1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedInnerShadowPainters:[Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

    .line 590
    instance-of v2, p1, [Ljava/lang/Object;

    if-eqz v2, :cond_0

    check-cast p1, [Ljava/lang/Object;

    array-length p1, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    .line 592
    iget-object v4, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastShape:Landroidx/compose/ui/graphics/Shape;

    invoke-static {v4, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 595
    array-length p2, v0

    if-eq p2, p1, :cond_3

    .line 596
    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    const-string v0, "copyOf(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, [Landroidx/compose/ui/graphics/shadow/Shadow;

    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastInnerShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

    if-eqz v1, :cond_1

    .line 597
    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, [Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

    if-nez p2, :cond_2

    :cond_1
    new-array p2, p1, [Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

    :goto_1
    if-ge v3, p1, :cond_2

    aput-object v2, p2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedInnerShadowPainters:[Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

    :cond_3
    return-void

    .line 593
    :cond_4
    new-array p2, p1, [Landroidx/compose/ui/graphics/shadow/Shadow;

    move v0, v3

    :goto_2
    if-ge v0, p1, :cond_5

    aput-object v2, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_5
    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->lastInnerShadow:[Landroidx/compose/ui/graphics/shadow/Shadow;

    .line 594
    new-array p2, p1, [Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

    :goto_3
    if-ge v3, p1, :cond_6

    aput-object v2, p2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_6
    iput-object p2, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedInnerShadowPainters:[Landroidx/compose/ui/graphics/shadow/InnerShadowPainter;

    return-void
.end method

.method public final resolveAnimatedStyleFor$foundation(ILandroidx/compose/foundation/style/StyleProperties;)Landroidx/compose/foundation/style/StyleProperties;
    .locals 1

    .line 317
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-virtual {v0}, Landroidx/compose/foundation/style/ResolvedStyle;->getAnimatingFlags()I

    move-result v0

    and-int/2addr v0, p1

    if-eqz v0, :cond_0

    .line 318
    new-instance p2, Landroidx/compose/foundation/style/StyleProperties;

    invoke-direct {p2}, Landroidx/compose/foundation/style/StyleProperties;-><init>()V

    .line 319
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-virtual {p0, p1, p2}, Landroidx/compose/foundation/style/ResolvedStyle;->resolveInto(ILandroidx/compose/foundation/style/StyleProperties;)V

    :cond_0
    return-object p2
.end method

.method public final resolveAnimatedStyleForInto$foundation(ILandroidx/compose/foundation/style/StyleProperties;)V
    .locals 1

    .line 325
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-virtual {v0}, Landroidx/compose/foundation/style/ResolvedStyle;->getAnimatingFlags()I

    move-result v0

    and-int/2addr v0, p1

    if-eqz v0, :cond_0

    .line 326
    iget-object p0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-virtual {p0, p1, p2}, Landroidx/compose/foundation/style/ResolvedStyle;->resolveInto(ILandroidx/compose/foundation/style/StyleProperties;)V

    :cond_0
    return-void
.end method

.method public final resolveInheritedStyle$foundation(I)Landroidx/compose/foundation/style/StyleProperties;
    .locals 17

    move-object/from16 v0, p0

    .line 834
    new-instance v1, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iget-object v2, v0, Landroidx/compose/foundation/style/StyleOuterNode;->ancestorNodes:Landroidx/collection/MutableObjectList;

    iput-object v2, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 837
    iget-object v2, v0, Landroidx/compose/foundation/style/StyleOuterNode;->_resolved:Landroidx/compose/foundation/style/StyleProperties;

    invoke-virtual {v2}, Landroidx/compose/foundation/style/StyleProperties;->getPhaseFlags$foundation()I

    move-result v2

    const/16 v3, 0x30

    and-int/2addr v2, v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v2, :cond_0

    .line 838
    iget-object v2, v0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-virtual {v2}, Landroidx/compose/foundation/style/ResolvedStyle;->getAnimatingFlags()I

    move-result v2

    and-int/2addr v2, v3

    if-eqz v2, :cond_2

    .line 840
    :cond_0
    iget-object v2, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Landroidx/collection/MutableObjectList;

    if-nez v2, :cond_1

    .line 1355
    new-instance v2, Landroidx/collection/MutableObjectList;

    invoke-direct {v2, v5, v6, v4}, Landroidx/collection/MutableObjectList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 842
    iput-object v2, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 843
    iput-object v2, v0, Landroidx/compose/foundation/style/StyleOuterNode;->ancestorNodes:Landroidx/collection/MutableObjectList;

    .line 845
    :cond_1
    invoke-virtual {v2, v0}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    .line 850
    :cond_2
    move-object v2, v0

    check-cast v2, Landroidx/compose/ui/node/DelegatableNode;

    new-instance v7, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda5;

    invoke-direct {v7, v1, v0}, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda5;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/compose/foundation/style/StyleOuterNode;)V

    const-string v8, "StyleOuterNode"

    invoke-static {v2, v8, v7}, Landroidx/compose/ui/node/TraversableNodeKt;->traverseAncestors(Landroidx/compose/ui/node/DelegatableNode;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)V

    .line 866
    invoke-virtual {v0}, Landroidx/compose/foundation/style/StyleOuterNode;->getCachedInheritedStyle$foundation()Landroidx/compose/foundation/style/StyleProperties;

    move-result-object v2

    const/4 v7, -0x1

    const/4 v8, -0x2

    if-eqz v2, :cond_3

    move v9, v7

    goto :goto_0

    :cond_3
    move v9, v8

    .line 868
    :goto_0
    iget-object v10, v0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-virtual {v10}, Landroidx/compose/foundation/style/ResolvedStyle;->getAnimatingFlags()I

    move-result v10

    and-int/2addr v10, v3

    if-eqz v10, :cond_4

    move v10, v6

    goto :goto_1

    :cond_4
    move v10, v5

    .line 869
    :goto_1
    iget-object v11, v0, Landroidx/compose/foundation/style/StyleOuterNode;->_resolved:Landroidx/compose/foundation/style/StyleProperties;

    invoke-virtual {v11}, Landroidx/compose/foundation/style/StyleProperties;->getPhaseFlags$foundation()I

    move-result v11

    and-int/2addr v11, v3

    .line 871
    iget-object v12, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v12, Landroidx/collection/MutableObjectList;

    if-eqz v12, :cond_8

    check-cast v12, Landroidx/collection/ObjectList;

    .line 1357
    iget-object v13, v12, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 1358
    iget v12, v12, Landroidx/collection/ObjectList;->_size:I

    move v14, v5

    :goto_2
    if-ge v14, v12, :cond_8

    .line 1359
    aget-object v15, v13, v14

    check-cast v15, Landroidx/compose/foundation/style/StyleOuterNode;

    .line 872
    invoke-virtual {v15}, Landroidx/compose/foundation/style/StyleOuterNode;->getCachedInheritedStyle$foundation()Landroidx/compose/foundation/style/StyleProperties;

    move-result-object v16

    if-nez v10, :cond_5

    .line 873
    iget-object v10, v15, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-virtual {v10}, Landroidx/compose/foundation/style/ResolvedStyle;->getAnimatingFlags()I

    move-result v10

    and-int/2addr v10, v3

    if-nez v10, :cond_5

    move v10, v5

    goto :goto_3

    :cond_5
    move v10, v6

    .line 875
    :goto_3
    iget-object v15, v15, Landroidx/compose/foundation/style/StyleOuterNode;->_resolved:Landroidx/compose/foundation/style/StyleProperties;

    invoke-virtual {v15}, Landroidx/compose/foundation/style/StyleProperties;->getPhaseFlags$foundation()I

    move-result v15

    and-int/2addr v15, v3

    or-int/2addr v11, v15

    if-nez v16, :cond_6

    move-object v2, v4

    move v9, v8

    goto :goto_4

    :cond_6
    if-nez v2, :cond_7

    move v9, v14

    move-object/from16 v2, v16

    :cond_7
    :goto_4
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    :cond_8
    if-nez v11, :cond_9

    return-object v4

    :cond_9
    if-eqz v2, :cond_a

    if-gez v9, :cond_a

    if-nez v10, :cond_a

    return-object v2

    .line 896
    :cond_a
    iget-object v4, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v4, :cond_b

    if-ge v9, v7, :cond_b

    iget-object v4, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v4, Landroidx/collection/MutableObjectList;

    invoke-virtual {v4}, Landroidx/collection/MutableObjectList;->getSize()I

    move-result v4

    add-int/lit8 v9, v4, -0x1

    :cond_b
    :goto_5
    if-ge v8, v9, :cond_10

    if-gez v9, :cond_c

    move-object v4, v0

    goto :goto_6

    .line 898
    :cond_c
    iget-object v4, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v4, Landroidx/collection/MutableObjectList;

    if-eqz v4, :cond_f

    invoke-virtual {v4, v9}, Landroidx/collection/MutableObjectList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/compose/foundation/style/StyleOuterNode;

    .line 899
    :goto_6
    iget-object v7, v4, Landroidx/compose/foundation/style/StyleOuterNode;->cachedInheritedStyle:Landroidx/compose/foundation/style/StyleProperties;

    if-nez v7, :cond_d

    new-instance v7, Landroidx/compose/foundation/style/StyleProperties;

    invoke-direct {v7}, Landroidx/compose/foundation/style/StyleProperties;-><init>()V

    :cond_d
    if-eqz v2, :cond_e

    .line 900
    invoke-virtual {v2, v7, v3}, Landroidx/compose/foundation/style/StyleProperties;->copyInto$foundation(Landroidx/compose/foundation/style/StyleProperties;I)V

    .line 901
    :cond_e
    iget-object v2, v4, Landroidx/compose/foundation/style/StyleOuterNode;->_resolved:Landroidx/compose/foundation/style/StyleProperties;

    invoke-virtual {v2, v7, v3}, Landroidx/compose/foundation/style/StyleProperties;->copyInto$foundation(Landroidx/compose/foundation/style/StyleProperties;I)V

    .line 903
    invoke-virtual {v4, v7}, Landroidx/compose/foundation/style/StyleOuterNode;->saveInheritedStyles$foundation(Landroidx/compose/foundation/style/StyleProperties;)V

    move-object v2, v7

    :cond_f
    add-int/lit8 v9, v9, -0x1

    goto :goto_5

    :cond_10
    if-eqz v10, :cond_16

    .line 907
    new-instance v4, Landroidx/compose/foundation/style/StyleProperties;

    invoke-direct {v4}, Landroidx/compose/foundation/style/StyleProperties;-><init>()V

    if-eqz v2, :cond_11

    .line 908
    invoke-virtual {v2, v4, v3}, Landroidx/compose/foundation/style/StyleProperties;->copyInto$foundation(Landroidx/compose/foundation/style/StyleProperties;I)V

    .line 909
    :cond_11
    iget-object v2, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Landroidx/collection/MutableObjectList;

    if-eqz v2, :cond_12

    invoke-virtual {v2}, Landroidx/collection/MutableObjectList;->getSize()I

    move-result v5

    :cond_12
    sub-int/2addr v5, v6

    :goto_7
    if-ge v8, v5, :cond_15

    if-gez v5, :cond_13

    move-object v2, v0

    :goto_8
    move/from16 v3, p1

    goto :goto_9

    .line 911
    :cond_13
    iget-object v2, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Landroidx/collection/MutableObjectList;

    if-eqz v2, :cond_14

    invoke-virtual {v2, v5}, Landroidx/collection/MutableObjectList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/compose/foundation/style/StyleOuterNode;

    goto :goto_8

    .line 912
    :goto_9
    invoke-virtual {v2, v3, v4}, Landroidx/compose/foundation/style/StyleOuterNode;->resolveAnimatedStyleForInto$foundation(ILandroidx/compose/foundation/style/StyleProperties;)V

    :cond_14
    add-int/lit8 v5, v5, -0x1

    goto :goto_7

    :cond_15
    return-object v4

    :cond_16
    return-object v2
.end method

.method public final resolveStyleAndInvalidate(Z)V
    .locals 9

    .line 730
    invoke-virtual {p0}, Landroidx/compose/foundation/style/StyleOuterNode;->isAttached()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 731
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_resolved:Landroidx/compose/foundation/style/StyleProperties;

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    move-object v6, v0

    move-object v7, v1

    goto :goto_0

    .line 732
    :cond_0
    invoke-direct {p0}, Landroidx/compose/foundation/style/StyleOuterNode;->getBufferNonNull()Landroidx/compose/foundation/style/StyleProperties;

    move-result-object v2

    move-object v7, v0

    move-object v6, v2

    .line 733
    :goto_0
    move-object v0, p0

    check-cast v0, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v0}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireDensity(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/unit/Density;

    move-result-object v5

    .line 738
    new-instance v8, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 739
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->builder:Landroidx/compose/foundation/style/ResolvedStyle;

    invoke-virtual {v0}, Landroidx/compose/foundation/style/ResolvedStyle;->prepareBuild$foundation()V

    .line 740
    move-object v0, p0

    check-cast v0, Landroidx/compose/ui/Modifier$Node;

    new-instance v3, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda3;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Landroidx/compose/foundation/style/StyleOuterNode$$ExternalSyntheticLambda3;-><init>(Landroidx/compose/foundation/style/StyleOuterNode;Landroidx/compose/ui/unit/Density;Landroidx/compose/foundation/style/StyleProperties;Landroidx/compose/foundation/style/StyleProperties;Lkotlin/jvm/internal/Ref$IntRef;)V

    invoke-static {v0, v3}, Landroidx/compose/ui/node/ObserverModifierNodeKt;->observeReads(Landroidx/compose/ui/Modifier$Node;Lkotlin/jvm/functions/Function0;)V

    .line 755
    iget p0, v8, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-eqz v7, :cond_1

    const/4 v0, 0x0

    const/4 v2, 0x2

    invoke-static {v7, v6, v0, v2, v1}, Landroidx/compose/foundation/style/StyleProperties;->diff$foundation$default(Landroidx/compose/foundation/style/StyleProperties;Landroidx/compose/foundation/style/StyleProperties;IILjava/lang/Object;)I

    move-result v0

    goto :goto_1

    :cond_1
    invoke-virtual {v6}, Landroidx/compose/foundation/style/StyleProperties;->getPhaseFlags$foundation()I

    move-result v0

    :goto_1
    or-int/2addr p0, v0

    .line 757
    iget-object v0, v4, Landroidx/compose/foundation/style/StyleOuterNode;->_state:Landroidx/compose/foundation/style/StyleState;

    invoke-virtual {v0}, Landroidx/compose/foundation/style/StyleState;->getInteractionSource$foundation()Landroidx/compose/foundation/interaction/InteractionSource;

    move-result-object v0

    iget-object v1, v4, Landroidx/compose/foundation/style/StyleOuterNode;->currentInteractionSource:Landroidx/compose/foundation/interaction/InteractionSource;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 758
    invoke-virtual {v4}, Landroidx/compose/foundation/style/StyleOuterNode;->updateInteractionSources()V

    :cond_2
    if-nez p1, :cond_8

    and-int/lit8 p1, p0, 0x1

    if-eqz p1, :cond_3

    .line 766
    invoke-virtual {v4}, Landroidx/compose/foundation/style/StyleOuterNode;->getInnerNode$foundation()Landroidx/compose/foundation/style/StyleInnerNode;

    move-result-object p1

    check-cast p1, Landroidx/compose/ui/node/LayoutModifierNode;

    invoke-static {p1}, Landroidx/compose/ui/node/LayoutModifierNodeKt;->invalidateMeasurement(Landroidx/compose/ui/node/LayoutModifierNode;)V

    :cond_3
    and-int/lit8 p1, p0, 0x8

    if-eqz p1, :cond_4

    .line 769
    move-object p1, v4

    check-cast p1, Landroidx/compose/ui/node/LayoutModifierNode;

    invoke-static {p1}, Landroidx/compose/ui/node/LayoutModifierNodeKt;->invalidateMeasurement(Landroidx/compose/ui/node/LayoutModifierNode;)V

    :cond_4
    and-int/lit8 p1, p0, 0x2

    if-eqz p1, :cond_5

    .line 775
    move-object p1, v4

    check-cast p1, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p1}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    .line 776
    invoke-virtual {v4}, Landroidx/compose/foundation/style/StyleOuterNode;->getInnerNode$foundation()Landroidx/compose/foundation/style/StyleInnerNode;

    move-result-object p1

    check-cast p1, Landroidx/compose/ui/node/LayoutModifierNode;

    invoke-static {p1}, Landroidx/compose/ui/node/LayoutModifierNodeKt;->invalidateLayer(Landroidx/compose/ui/node/LayoutModifierNode;)V

    :cond_5
    and-int/lit8 p1, p0, 0x4

    if-eqz p1, :cond_6

    .line 779
    move-object p1, v4

    check-cast p1, Landroidx/compose/ui/node/LayoutModifierNode;

    invoke-virtual {v4}, Landroidx/compose/foundation/style/StyleOuterNode;->getLayerBlockNonNull$foundation()Lkotlin/jvm/functions/Function1;

    move-result-object v0

    invoke-static {p1, v0}, Landroidx/compose/ui/node/LayoutModifierNodeKt;->updateLayerBlock(Landroidx/compose/ui/node/LayoutModifierNode;Lkotlin/jvm/functions/Function1;)V

    :cond_6
    and-int/lit8 p1, p0, 0x10

    if-eqz p1, :cond_7

    .line 782
    invoke-direct {v4}, Landroidx/compose/foundation/style/StyleOuterNode;->invalidateTextLayout()V

    :cond_7
    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_8

    .line 785
    invoke-direct {v4}, Landroidx/compose/foundation/style/StyleOuterNode;->invalidateTextDraw()V

    :cond_8
    return-void
.end method

.method public final saveInheritedStyles$foundation(Landroidx/compose/foundation/style/StyleProperties;)V
    .locals 1

    const/4 v0, 0x0

    .line 935
    iput-boolean v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->inheritedStyleDirty:Z

    .line 936
    iput-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->cachedInheritedStyle:Landroidx/compose/foundation/style/StyleProperties;

    return-void
.end method

.method public final setAncestorNodes$foundation(Landroidx/collection/MutableObjectList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/style/StyleOuterNode;",
            ">;)V"
        }
    .end annotation

    .line 831
    iput-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->ancestorNodes:Landroidx/collection/MutableObjectList;

    return-void
.end method

.method public final setInnerNode$foundation(Landroidx/compose/foundation/style/StyleInnerNode;)V
    .locals 0

    .line 243
    iput-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->innerNodeField:Landroidx/compose/foundation/style/StyleInnerNode;

    return-void
.end method

.method public final setInnerNodeField$foundation(Landroidx/compose/foundation/style/StyleInnerNode;)V
    .locals 0

    .line 239
    iput-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->innerNodeField:Landroidx/compose/foundation/style/StyleInnerNode;

    return-void
.end method

.method public final setLayerBlock$foundation(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 476
    iput-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->layerBlock:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setSourceJob(Lkotlinx/coroutines/Job;)V
    .locals 0

    .line 796
    iput-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->sourceJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setState$foundation(Landroidx/compose/foundation/style/StyleState;)V
    .locals 2

    .line 288
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_state:Landroidx/compose/foundation/style/StyleState;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 289
    iput-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_state:Landroidx/compose/foundation/style/StyleState;

    const/4 p1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 290
    invoke-static {p0, v1, p1, v0}, Landroidx/compose/foundation/style/StyleOuterNode;->resolveStyleAndInvalidate$default(Landroidx/compose/foundation/style/StyleOuterNode;ZILjava/lang/Object;)V

    .line 291
    invoke-virtual {p0}, Landroidx/compose/foundation/style/StyleOuterNode;->getInnerNode$foundation()Landroidx/compose/foundation/style/StyleInnerNode;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/node/LayoutModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/LayoutModifierNodeKt;->invalidateLayer(Landroidx/compose/ui/node/LayoutModifierNode;)V

    :cond_0
    return-void
.end method

.method public final setStyle$foundation(Landroidx/compose/foundation/style/Style;)V
    .locals 2

    .line 252
    iput-object p1, p0, Landroidx/compose/foundation/style/StyleOuterNode;->style:Landroidx/compose/foundation/style/Style;

    const/4 p1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 253
    invoke-static {p0, v1, p1, v0}, Landroidx/compose/foundation/style/StyleOuterNode;->resolveStyleAndInvalidate$default(Landroidx/compose/foundation/style/StyleOuterNode;ZILjava/lang/Object;)V

    return-void
.end method

.method public final updateInteractionSources()V
    .locals 8

    .line 799
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->sourceJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 800
    :cond_0
    iget-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->_state:Landroidx/compose/foundation/style/StyleState;

    invoke-virtual {v0}, Landroidx/compose/foundation/style/StyleState;->getInteractionSource$foundation()Landroidx/compose/foundation/interaction/InteractionSource;

    move-result-object v0

    .line 801
    iput-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->currentInteractionSource:Landroidx/compose/foundation/interaction/InteractionSource;

    if-eqz v0, :cond_1

    .line 803
    invoke-virtual {p0}, Landroidx/compose/foundation/style/StyleOuterNode;->getCoroutineScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    new-instance v3, Landroidx/compose/foundation/style/StyleOuterNode$updateInteractionSources$1;

    invoke-direct {v3, p0, v0, v1}, Landroidx/compose/foundation/style/StyleOuterNode$updateInteractionSources$1;-><init>(Landroidx/compose/foundation/style/StyleOuterNode;Landroidx/compose/foundation/interaction/InteractionSource;Lkotlin/coroutines/Continuation;)V

    move-object v5, v3

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/foundation/style/StyleOuterNode;->sourceJob:Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method
