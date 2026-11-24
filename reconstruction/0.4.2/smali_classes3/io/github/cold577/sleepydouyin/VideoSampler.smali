.class public final Lio/github/cold577/sleepydouyin/VideoSampler;
.super Ljava/lang/Object;
.source "VideoSampler.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;,
        Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVideoSampler.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VideoSampler.kt\nio/github/cold577/sleepydouyin/VideoSampler\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 5 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,554:1\n1#2:555\n1#2:585\n2118#3,4:556\n2199#3,2:563\n777#3:565\n873#3,2:566\n2199#3,2:568\n2199#3,2:570\n2199#3,2:572\n1801#3,10:574\n2199#3:584\n2200#3:586\n1811#3:587\n1459#3,2:588\n1474#3,4:590\n777#3:594\n873#3,2:595\n2091#3,3:597\n3076#3,2:600\n3076#3,3:602\n3078#3:605\n2199#3,2:606\n1745#3:608\n1820#3,3:609\n832#3:612\n862#3,2:613\n1364#3,2:615\n1441#3,2:617\n2091#3,3:619\n777#3:622\n873#3,2:623\n2091#3,3:625\n1444#3:628\n2091#3,3:636\n296#3,2:639\n777#3:641\n873#3:642\n3076#3,3:643\n874#3:646\n2199#3,2:647\n193#4,3:560\n460#5,7:629\n*S KotlinDebug\n*F\n+ 1 VideoSampler.kt\nio/github/cold577/sleepydouyin/VideoSampler\n*L\n309#1:585\n79#1:556,4\n178#1:563,2\n206#1:565\n206#1:566,2\n206#1:568,2\n214#1:570,2\n261#1:572,2\n309#1:574,10\n309#1:584\n309#1:586\n309#1:587\n337#1:588,2\n337#1:590,4\n348#1:594\n348#1:595,2\n387#1:597,3\n407#1:600,2\n408#1:602,3\n407#1:605\n424#1:606,2\n428#1:608\n428#1:609,3\n429#1:612\n429#1:613,2\n430#1:615,2\n430#1:617,2\n432#1:619,3\n433#1:622\n433#1:623,2\n434#1:625,3\n430#1:628\n489#1:636,3\n490#1:639,2\n534#1:641\n534#1:642\n534#1:643,3\n534#1:646\n537#1:647,2\n133#1:560,3\n486#1:629,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00f4\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0015\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\"\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001:\u0004\u00a0\u0001\u00a1\u0001B=\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\t\u0012\u000e\u0008\u0002\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u0006\u0010m\u001a\u00020nJ\u0006\u0010o\u001a\u00020hJ\u0006\u0010p\u001a\u00020hJ\u0006\u0010q\u001a\u00020\u001eJ\u0006\u0010r\u001a\u00020\u001eJ\u0012\u0010s\u001a\u00020\u001e2\u0008\u0010t\u001a\u0004\u0018\u00010\u0003H\u0002J\u000e\u0010u\u001a\u00020\u00072\u0006\u0010v\u001a\u00020\u001eJ\u0006\u0010w\u001a\u00020\u001eJ\u000e\u0010x\u001a\u00020\u00072\u0006\u0010y\u001a\u00020zJ\u0018\u0010{\u001a\u00020\u00072\u0006\u0010|\u001a\u00020\u001e2\u0008\u0008\u0002\u0010}\u001a\u00020\u001eJ\u0008\u0010~\u001a\u00020\u001eH\u0002J\u0011\u0010\u007f\u001a\u00020\u00072\u0007\u0010\u0080\u0001\u001a\u00020\u001eH\u0002J\u0007\u0010\u0081\u0001\u001a\u00020\u001eJ\u000f\u0010\u0082\u0001\u001a\u00020\u00072\u0006\u0010|\u001a\u00020\u001eJ\u008e\u0001\u0010\u0083\u0001\u001a\u00020\u001e2\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u00032\u000c\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u00172\u000f\u0008\u0002\u0010\u0084\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00172\u000b\u0008\u0002\u0010\u0085\u0001\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u00101\u001a\u00020\u001e2\u0017\u0008\u0002\u0010\u0086\u0001\u001a\u0010\u0012\u0004\u0012\u00020\u0018\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u001a2\u0010\u0008\u0002\u0010\u0087\u0001\u001a\t\u0012\u0004\u0012\u00020\u00030\u0088\u00012\u000e\u0008\u0002\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00172\n\u0008\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u0003J\u0007\u0010\u0089\u0001\u001a\u00020\u0007J\u0007\u0010\u008a\u0001\u001a\u00020\u0007J\t\u0010\u008b\u0001\u001a\u00020\u0007H\u0002J\u0007\u0010\u008c\u0001\u001a\u00020\u0007J\u0007\u0010\u008d\u0001\u001a\u00020\u0007J\u0007\u0010\u008e\u0001\u001a\u00020\u0007J\u0007\u0010\u008f\u0001\u001a\u00020\u0007J\u0007\u0010\u0090\u0001\u001a\u00020\u0007J\u001b\u0010\u0091\u0001\u001a\u00020W2\u0007\u0010\u0092\u0001\u001a\u00020\u00182\u0007\u0010\u0093\u0001\u001a\u00020-H\u0002J\u001b\u0010\u0094\u0001\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020-0,0\u0017H\u0002J$\u0010\u0095\u0001\u001a\u00020\u00072\u0019\u0010\u0094\u0001\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020-0,0\u0017H\u0002J\u0013\u0010\u0096\u0001\u001a\u0004\u0018\u00010<2\u0006\u0010\u0015\u001a\u00020\u0003H\u0002JN\u0010\u0097\u0001\u001a\u00020\u00072\u0019\u0010\u0094\u0001\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020-0,0\u00172\u0015\u0010\u0086\u0001\u001a\u0010\u0012\u0004\u0012\u00020\u0018\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u001a2\u0008\u0010\u0098\u0001\u001a\u00030\u0099\u00012\u0007\u0010\u009a\u0001\u001a\u00020\u001eH\u0002J\t\u0010\u009b\u0001\u001a\u00020\u0007H\u0002J\u0018\u0010\u009c\u0001\u001a\u00020\u00072\r\u0010\u009d\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0017H\u0002J\u0018\u0010\u009e\u0001\u001a\u00020\u00072\r\u0010\u009f\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0017H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0010\u001a\n \u0012*\u0004\u0018\u00010\u00110\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0019\u001a\u0010\u0012\u0004\u0012\u00020\u0018\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020!X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\"\u001a\u0012\u0012\u0004\u0012\u00020\u00180#j\u0008\u0012\u0004\u0012\u00020\u0018`$X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020(X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R \u0010+\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020-0,0\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010.\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020(X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u00010\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00103\u001a\u0004\u0018\u00010\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R \u00108\u001a\u0014\u0012\u0004\u0012\u00020\u0003\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020:0\u001709X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010;\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020<09X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010=\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020&09X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010D\u001a\u0002078BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008E\u0010FR\u000e\u0010G\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010H\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010I\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010K\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010L\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010N\u001a\u0002072\u0006\u0010M\u001a\u000207@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008O\u0010FR\u000e\u0010P\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R.\u0010Q\u001a\"\u0012\u0004\u0012\u00020\u0018\u0012\u0006\u0012\u0004\u0018\u00010\u00030Rj\u0010\u0012\u0004\u0012\u00020\u0018\u0012\u0006\u0012\u0004\u0018\u00010\u0003`SX\u0082\u0004\u00a2\u0006\u0002\n\u0000R*\u0010T\u001a\u001e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020U0Rj\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020U`SX\u0082\u0004\u00a2\u0006\u0002\n\u0000R*\u0010V\u001a\u001e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020W0Rj\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020W`SX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010X\u001a\u00020YX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010Z\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010[\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\\\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010]\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010^\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010_\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010`\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010a\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010b\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010c\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010d\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010e\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010f\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010g\u001a\u00020hX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010i\u001a\u00020jX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010k\u001a\u00020lX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000e\u0008\u00a3\u0001\u0012\t\u0008\u00a4\u0001\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u00a2\u0001"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/VideoSampler;",
        "",
        "root",
        "Landroid/view/View;",
        "report",
        "Lkotlin/Function1;",
        "",
        "",
        "resolver",
        "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;",
        "refreshSources",
        "Lkotlin/Function0;",
        "<init>",
        "(Landroid/view/View;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lkotlin/jvm/functions/Function0;)V",
        "handler",
        "Landroid/os/Handler;",
        "choreographer",
        "Landroid/view/Choreographer;",
        "kotlin.jvm.PlatformType",
        "reader",
        "Lio/github/cold577/sleepydouyin/SceneMediaReader;",
        "source",
        "panes",
        "",
        "Lio/github/cold577/sleepydouyin/GlassPane;",
        "paneMedia",
        "",
        "mediaCandidates",
        "liveFeedPage",
        "playbackBackdropHeld",
        "",
        "liveFrameReady",
        "liveGlass",
        "Lio/github/cold577/sleepydouyin/LiveGlassScene;",
        "livePlaceholders",
        "Ljava/util/HashSet;",
        "Lkotlin/collections/HashSet;",
        "reportedLiveEpoch",
        "",
        "liveBackdrop",
        "Lio/github/cold577/sleepydouyin/LocalBackdrop;",
        "liveBackdropSource",
        "lastLiveComposeAt",
        "lastLiveJobs",
        "Lkotlin/Pair;",
        "Landroid/graphics/Rect;",
        "lastSources",
        "backdrop",
        "contentOwner",
        "photoPage",
        "photoGapStarted",
        "lastPublishedOwner",
        "carouselDragging",
        "carouselSettlesAt",
        "generation",
        "",
        "producerSlots",
        "Ljava/util/IdentityHashMap;",
        "Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;",
        "completedFrames",
        "Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;",
        "completedSerial",
        "alwaysTranslucent",
        "swipeSaver",
        "swipeInFeed",
        "swipeResumeAt",
        "feedDragging",
        "feedSettlesAt",
        "inFlight",
        "getInFlight",
        "()I",
        "framePending",
        "dirty",
        "active",
        "nextFrameTime",
        "pulseUntil",
        "firstFrameReported",
        "value",
        "completed",
        "getCompleted",
        "sequence",
        "publishedSources",
        "Ljava/util/HashMap;",
        "Lkotlin/collections/HashMap;",
        "publishedInputs",
        "Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;",
        "bands",
        "Landroid/graphics/Bitmap;",
        "paint",
        "Landroid/graphics/Paint;",
        "metricStart",
        "metricSamples",
        "metricCaptureTicks",
        "metricBottomUpdates",
        "metricCost",
        "metricMaxCost",
        "metricUnavailable",
        "producerCount",
        "metricStaleReads",
        "metricMotionUpdates",
        "metricComposeNs",
        "metricPublications",
        "metricCoveredPanes",
        "lastMetrics",
        "Lorg/json/JSONObject;",
        "next",
        "Ljava/lang/Runnable;",
        "frame",
        "Landroid/view/Choreographer$FrameCallback;",
        "describeLayers",
        "Lorg/json/JSONArray;",
        "metrics",
        "describeSources",
        "needsSourceDiscovery",
        "isPhotoPage",
        "isLive",
        "view",
        "holdPlaybackBackdrop",
        "held",
        "hasFeedMedia",
        "setRenderingOptions",
        "settings",
        "Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;",
        "feedMotion",
        "moving",
        "inFeed",
        "renderingSuppressed",
        "renderingModeChanged",
        "wasSuppressed",
        "isCarouselMoving",
        "carouselMotion",
        "configure",
        "backgroundLayers",
        "owner",
        "media",
        "contentRoots",
        "",
        "resume",
        "onHostDraw",
        "cancelScheduled",
        "pause",
        "pulse",
        "stopBurst",
        "sourceChanged",
        "request",
        "band",
        "pane",
        "bounds",
        "jobs",
        "publishLivePlaceholder",
        "usableFrame",
        "publish",
        "scene",
        "Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;",
        "liveScene",
        "capture",
        "retireProducers",
        "retained",
        "scheduleSources",
        "sources",
        "CompletedFrame",
        "PaneInput",
        "douyin-module",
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
.field public static final $stable:I = 0x8


# instance fields
.field private active:Z

.field private alwaysTranslucent:Z

.field private backdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

.field private final bands:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private carouselDragging:Z

.field private carouselSettlesAt:J

.field private final choreographer:Landroid/view/Choreographer;

.field private completed:I

.field private final completedFrames:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;",
            ">;"
        }
    .end annotation
.end field

.field private final completedSerial:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private contentOwner:Landroid/view/View;

.field private dirty:Z

.field private feedDragging:Z

.field private feedSettlesAt:J

.field private firstFrameReported:Z

.field private final frame:Landroid/view/Choreographer$FrameCallback;

.field private framePending:Z

.field private generation:I

.field private final handler:Landroid/os/Handler;

.field private lastLiveComposeAt:J

.field private lastLiveJobs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            "Landroid/graphics/Rect;",
            ">;>;"
        }
    .end annotation
.end field

.field private lastMetrics:Lorg/json/JSONObject;

.field private lastPublishedOwner:Landroid/view/View;

.field private lastSources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private liveBackdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

.field private liveBackdropSource:Landroid/view/View;

.field private liveFeedPage:Landroid/view/View;

.field private liveFrameReady:Z

.field private final liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

.field private final livePlaceholders:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            ">;"
        }
    .end annotation
.end field

.field private mediaCandidates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private metricBottomUpdates:I

.field private metricCaptureTicks:I

.field private metricComposeNs:J

.field private metricCost:J

.field private metricCoveredPanes:I

.field private metricMaxCost:J

.field private metricMotionUpdates:I

.field private metricPublications:I

.field private metricSamples:I

.field private metricStaleReads:I

.field private metricStart:J

.field private metricUnavailable:I

.field private final next:Ljava/lang/Runnable;

.field private nextFrameTime:J

.field private final paint:Landroid/graphics/Paint;

.field private paneMedia:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            "+",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private panes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            ">;"
        }
    .end annotation
.end field

.field private photoGapStarted:J

.field private photoPage:Z

.field private playbackBackdropHeld:Z

.field private producerCount:I

.field private final producerSlots:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;",
            ">;>;"
        }
    .end annotation
.end field

.field private final publishedInputs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            "Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;",
            ">;"
        }
    .end annotation
.end field

.field private final publishedSources:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private pulseUntil:J

.field private final reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

.field private final refreshSources:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final report:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private reportedLiveEpoch:J

.field private final root:Landroid/view/View;

.field private sequence:J

.field private source:Landroid/view/View;

.field private swipeInFeed:Z

.field private swipeResumeAt:J

.field private swipeSaver:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "root"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "report"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "refreshSources"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->report:Lkotlin/jvm/functions/Function1;

    .line 40
    iput-object p4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->refreshSources:Lkotlin/jvm/functions/Function0;

    .line 41
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p4

    invoke-direct {p1, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    .line 42
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->choreographer:Landroid/view/Choreographer;

    .line 43
    new-instance p1, Lio/github/cold577/sleepydouyin/SceneMediaReader;

    invoke-direct {p1, p3, p2}, Lio/github/cold577/sleepydouyin/SceneMediaReader;-><init>(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lkotlin/jvm/functions/Function1;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    .line 45
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->panes:Ljava/util/List;

    .line 46
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->paneMedia:Ljava/util/Map;

    .line 47
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->mediaCandidates:Ljava/util/List;

    .line 51
    new-instance p1, Lio/github/cold577/sleepydouyin/LiveGlassScene;

    invoke-direct {p1}, Lio/github/cold577/sleepydouyin/LiveGlassScene;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    .line 52
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->livePlaceholders:Ljava/util/HashSet;

    const-wide/16 p1, -0x1

    .line 53
    iput-wide p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->reportedLiveEpoch:J

    .line 54
    new-instance p1, Lio/github/cold577/sleepydouyin/LocalBackdrop;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    const/4 p3, 0x0

    const/4 p4, 0x2

    invoke-direct {p1, p2, p3, p4, p3}, Lio/github/cold577/sleepydouyin/LocalBackdrop;-><init>(Ljava/util/List;Ljava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveBackdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

    .line 57
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveJobs:Ljava/util/List;

    .line 58
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastSources:Ljava/util/List;

    .line 59
    new-instance p1, Lio/github/cold577/sleepydouyin/LocalBackdrop;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2, p3, p4, p3}, Lio/github/cold577/sleepydouyin/LocalBackdrop;-><init>(Ljava/util/List;Ljava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->backdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

    .line 67
    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->producerSlots:Ljava/util/IdentityHashMap;

    .line 71
    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completedFrames:Ljava/util/IdentityHashMap;

    .line 72
    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completedSerial:Ljava/util/IdentityHashMap;

    .line 89
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedSources:Ljava/util/HashMap;

    .line 92
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedInputs:Ljava/util/HashMap;

    .line 93
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->bands:Ljava/util/HashMap;

    .line 94
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->paint:Landroid/graphics/Paint;

    .line 108
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastMetrics:Lorg/json/JSONObject;

    .line 109
    new-instance p1, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda1;-><init>(Lio/github/cold577/sleepydouyin/VideoSampler;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    .line 110
    new-instance p1, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda2;-><init>(Lio/github/cold577/sleepydouyin/VideoSampler;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->frame:Landroid/view/Choreographer$FrameCallback;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/View;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    .line 40
    new-instance p4, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda0;

    invoke-direct {p4}, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda0;-><init>()V

    .line 39
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/cold577/sleepydouyin/VideoSampler;-><init>(Landroid/view/View;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method static final _init_$lambda$0()Lkotlin/Unit;
    .locals 1

    .line 40
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final band(Lio/github/cold577/sleepydouyin/GlassPane;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
    .locals 5

    .line 299
    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/GlassPane;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "feed-sidebar"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x43c00000    # 384.0f

    div-float/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 300
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v2

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    const/4 v2, 0x1

    const/16 v3, 0x180

    invoke-static {v0, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 301
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    int-to-float v4, v0

    mul-float/2addr v2, v4

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr v2, p2

    invoke-static {v2}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p2

    .line 302
    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/GlassPane;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const/16 v3, 0x80

    :cond_1
    const/4 v1, 0x4

    invoke-static {p2, v1, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    .line 303
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->bands:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    .line 304
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v2, v0, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-ne v2, p2, :cond_2

    return-object v1

    :cond_2
    if-eqz v1, :cond_3

    .line 305
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 306
    :cond_3
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, p2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->bands:Ljava/util/HashMap;

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "also(...)"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p2
.end method

.method private final cancelScheduled()V
    .locals 2

    .line 239
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 240
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->framePending:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->choreographer:Landroid/view/Choreographer;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->frame:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_0
    const/4 v0, 0x0

    .line 241
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->framePending:Z

    return-void
.end method

.method private final capture()V
    .locals 31

    move-object/from16 v1, p0

    .line 377
    iget-boolean v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-eqz v0, :cond_3e

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/VideoSampler;->isCarouselMoving()Z

    move-result v0

    if-nez v0, :cond_3e

    iget-boolean v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->playbackBackdropHeld:Z

    if-nez v0, :cond_3e

    invoke-direct {v1}, Lio/github/cold577/sleepydouyin/VideoSampler;->renderingSuppressed()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 378
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->refreshSources:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 379
    invoke-direct {v1}, Lio/github/cold577/sleepydouyin/VideoSampler;->jobs()Ljava/util/List;

    move-result-object v12

    .line 380
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 381
    iget v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCaptureTicks:I

    const/4 v13, 0x1

    add-int/2addr v0, v13

    iput v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCaptureTicks:I

    .line 382
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 383
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveFeedPage:Landroid/view/View;

    const/4 v14, 0x0

    if-eqz v0, :cond_0

    .line 384
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v14

    :goto_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_1
    move-object v2, v14

    .line 385
    :goto_1
    iget-object v3, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->source:Landroid/view/View;

    if-eqz v3, :cond_2

    invoke-direct {v1, v3}, Lio/github/cold577/sleepydouyin/VideoSampler;->isLive(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_2

    move-object v5, v3

    goto :goto_2

    :cond_2
    move-object v5, v14

    :goto_2
    const/4 v15, 0x0

    if-eqz v5, :cond_3

    move v11, v13

    goto :goto_3

    :cond_3
    move v11, v15

    .line 387
    :goto_3
    iget-object v3, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->source:Landroid/view/View;

    if-nez v3, :cond_7

    if-nez v0, :cond_6

    iget-object v3, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->mediaCandidates:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .line 597
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_4

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    .line 598
    :cond_4
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 387
    invoke-direct {v1, v4}, Lio/github/cold577/sleepydouyin/VideoSampler;->isLive(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_5

    :cond_6
    move/from16 v16, v13

    goto :goto_4

    :cond_7
    move/from16 v16, v15

    :goto_4
    if-eqz v0, :cond_9

    if-eqz v2, :cond_8

    .line 388
    invoke-static {v2}, Lio/github/cold577/sleepydouyin/VideoSamplerKt;->centeredFeedPage(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    if-eq v3, v0, :cond_9

    :cond_8
    move/from16 v17, v13

    goto :goto_5

    :cond_9
    move/from16 v17, v15

    .line 389
    :goto_5
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    if-nez v0, :cond_a

    move-object v0, v5

    :cond_a
    if-eqz v0, :cond_b

    .line 390
    invoke-virtual {v0, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 391
    :cond_b
    invoke-virtual {v3}, Landroid/graphics/Rect;->hashCode()I

    move-result v0

    int-to-long v3, v0

    const-wide/16 v6, 0x1f

    mul-long/2addr v3, v6

    if-eqz v2, :cond_c

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getScrollY()I

    move-result v0

    goto :goto_6

    :cond_c
    move v0, v15

    :goto_6
    int-to-long v6, v0

    add-long/2addr v6, v3

    .line 392
    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    if-nez v11, :cond_d

    if-nez v16, :cond_d

    move v3, v15

    goto :goto_7

    :cond_d
    move v3, v13

    :goto_7
    iget-object v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->contentOwner:Landroid/view/View;

    iget-boolean v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->feedDragging:Z

    if-nez v0, :cond_e

    if-nez v17, :cond_e

    move v8, v15

    goto :goto_8

    :cond_e
    move v8, v13

    :goto_8
    invoke-virtual/range {v2 .. v10}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->update(ZLandroid/view/View;Landroid/view/View;JZJ)V

    move-object v6, v5

    .line 393
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->getActive()Z

    move-result v0

    const-wide/16 v2, 0x10

    const-wide/16 v7, 0x0

    if-eqz v0, :cond_10

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    invoke-virtual {v0, v9, v10}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->canRead(J)Z

    move-result v0

    if-nez v0, :cond_10

    .line 394
    invoke-direct {v1, v12}, Lio/github/cold577/sleepydouyin/VideoSampler;->publishLivePlaceholder(Ljava/util/List;)V

    .line 395
    iput-wide v7, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveComposeAt:J

    .line 396
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    iget-object v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 397
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    iget-object v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    if-eqz v16, :cond_f

    iget-boolean v1, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->feedDragging:Z

    if-nez v1, :cond_f

    if-nez v17, :cond_f

    const-wide/16 v2, 0x20

    :cond_f
    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 400
    :cond_10
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveBackdropSource:Landroid/view/View;

    if-eq v0, v6, :cond_11

    .line 401
    iput-object v6, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveBackdropSource:Landroid/view/View;

    .line 402
    new-instance v0, Lio/github/cold577/sleepydouyin/LocalBackdrop;

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOfNotNull(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x2

    invoke-direct {v0, v4, v14, v5, v14}, Lio/github/cold577/sleepydouyin/LocalBackdrop;-><init>(Ljava/util/List;Ljava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveBackdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

    :cond_11
    if-eqz v11, :cond_17

    .line 406
    iget-boolean v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->feedDragging:Z

    if-nez v0, :cond_17

    iget-wide v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->feedSettlesAt:J

    cmp-long v0, v9, v4

    if-ltz v0, :cond_17

    iget-boolean v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveFrameReady:Z

    if-nez v0, :cond_17

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveJobs:Ljava/util/List;

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 407
    iget-wide v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveComposeAt:J

    sub-long v4, v9, v4

    const-wide/16 v16, 0x21

    cmp-long v0, v4, v16

    if-gez v0, :cond_17

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastSources:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 600
    instance-of v4, v0, Ljava/util/Collection;

    if-eqz v4, :cond_12

    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_16

    .line 601
    :cond_12
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 408
    iget-object v5, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    invoke-virtual {v5, v4}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->retryDelay(Landroid/view/View;)J

    move-result-wide v16

    cmp-long v5, v16, v7

    if-nez v5, :cond_13

    iget-object v5, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->producerSlots:Ljava/util/IdentityHashMap;

    invoke-virtual {v5, v4}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_17

    check-cast v4, Ljava/lang/Iterable;

    .line 602
    instance-of v5, v4, Ljava/util/Collection;

    if-eqz v5, :cond_14

    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_17

    .line 603
    :cond_14
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_15
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_17

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    .line 408
    invoke-virtual {v5}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->getBusy()Z

    move-result v5

    if-eqz v5, :cond_15

    goto :goto_9

    .line 410
    :cond_16
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastSources:Ljava/util/List;

    invoke-direct {v1, v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->scheduleSources(Ljava/util/List;)V

    return-void

    :cond_17
    if-eqz v11, :cond_18

    .line 413
    iput-wide v9, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveComposeAt:J

    iput-object v12, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveJobs:Ljava/util/List;

    goto :goto_a

    :cond_18
    iput-wide v7, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveComposeAt:J

    .line 414
    :goto_a
    iput-boolean v15, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveFrameReady:Z

    .line 415
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->source:Landroid/view/View;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_1a

    :cond_19
    move-object v0, v14

    .line 416
    :cond_1a
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    if-eqz v0, :cond_1b

    .line 417
    invoke-virtual {v0, v4}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 418
    :cond_1b
    iget-boolean v5, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->photoPage:Z

    if-eqz v5, :cond_1e

    instance-of v5, v0, Landroid/widget/ImageView;

    if-eqz v5, :cond_1c

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v5, 0x3f75c28f    # 0.96f

    mul-float/2addr v0, v5

    cmpg-float v0, v4, v0

    if-gez v0, :cond_1e

    .line 419
    :cond_1c
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->contentOwner:Landroid/view/View;

    if-eqz v0, :cond_1e

    iget-object v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastPublishedOwner:Landroid/view/View;

    if-ne v4, v0, :cond_1e

    .line 420
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 421
    iget-wide v9, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->photoGapStarted:J

    cmp-long v0, v9, v7

    if-nez v0, :cond_1d

    iput-wide v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->photoGapStarted:J

    move-wide v9, v4

    :cond_1d
    sub-long/2addr v4, v9

    const-wide/16 v9, 0x1f4

    cmp-long v0, v4, v9

    if-gez v0, :cond_1f

    .line 422
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    iget-object v1, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 423
    :cond_1e
    iput-wide v7, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->photoGapStarted:J

    .line 424
    :cond_1f
    move-object v0, v12

    check-cast v0, Ljava/lang/Iterable;

    .line 606
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_20

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Pair;

    .line 424
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/github/cold577/sleepydouyin/GlassPane;

    invoke-virtual {v3}, Lio/github/cold577/sleepydouyin/GlassPane;->getAppearance()Lio/github/cold577/sleepydouyin/PaneAppearance;

    move-result-object v3

    invoke-static {v3, v15, v13, v14}, Lio/github/cold577/sleepydouyin/PaneAppearance;->refresh$default(Lio/github/cold577/sleepydouyin/PaneAppearance;ZILjava/lang/Object;)V

    goto :goto_b

    .line 427
    :cond_20
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    if-eqz v11, :cond_21

    .line 428
    iget-object v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveBackdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

    goto :goto_c

    :cond_21
    iget-object v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->backdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

    .line 608
    :goto_c
    new-instance v5, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v0, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v5, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 609
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_d
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_22

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 610
    check-cast v16, Lkotlin/Pair;

    .line 428
    invoke-virtual/range {v16 .. v16}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v16

    move-wide/from16 v17, v7

    move-object/from16 v7, v16

    check-cast v7, Landroid/graphics/Rect;

    .line 610
    invoke-interface {v5, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-wide/from16 v7, v17

    goto :goto_d

    :cond_22
    move-wide/from16 v17, v7

    .line 611
    check-cast v5, Ljava/util/List;

    .line 428
    invoke-virtual {v4, v5}, Lio/github/cold577/sleepydouyin/LocalBackdrop;->prepare(Ljava/util/List;)Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

    move-result-object v7

    if-eqz v11, :cond_23

    .line 429
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_f

    :cond_23
    iget-object v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->mediaCandidates:Ljava/util/List;

    check-cast v4, Ljava/lang/Iterable;

    .line 612
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 613
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_24
    :goto_e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_25

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Landroid/view/View;

    .line 429
    invoke-direct {v1, v10}, Lio/github/cold577/sleepydouyin/VideoSampler;->isLive(Landroid/view/View;)Z

    move-result v10

    if-nez v10, :cond_24

    .line 613
    invoke-interface {v5, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 614
    :cond_25
    move-object v4, v5

    check-cast v4, Ljava/util/List;

    .line 615
    :goto_f
    invoke-static {v0, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-static {v5}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v5

    const/16 v8, 0x10

    invoke-static {v5, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    .line 616
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8, v5}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v8, Ljava/util/Map;

    .line 617
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 618
    check-cast v5, Lkotlin/Pair;

    invoke-virtual {v5}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lio/github/cold577/sleepydouyin/GlassPane;

    invoke-virtual {v5}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Rect;

    if-eqz v11, :cond_29

    if-eqz v6, :cond_28

    .line 432
    invoke-virtual {v9, v6}, Lio/github/cold577/sleepydouyin/GlassPane;->ownsSampleSource(Landroid/view/View;)Z

    move-result v10

    if-eqz v10, :cond_28

    invoke-virtual {v7}, Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;->getLayers()Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .line 619
    instance-of v14, v10, Ljava/util/Collection;

    if-eqz v14, :cond_26

    move-object v14, v10

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_28

    .line 620
    :cond_26
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_27
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_28

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lio/github/cold577/sleepydouyin/LocalBackdrop$PreparedLayer;

    .line 432
    invoke-virtual {v14}, Lio/github/cold577/sleepydouyin/LocalBackdrop$PreparedLayer;->getVisible()Landroid/graphics/Rect;

    move-result-object v14

    invoke-static {v14, v5}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v14

    if-eqz v14, :cond_27

    move-object v10, v6

    move/from16 v19, v13

    goto :goto_13

    :cond_28
    move/from16 v19, v13

    const/4 v10, 0x0

    goto :goto_13

    .line 433
    :cond_29
    invoke-virtual {v9}, Lio/github/cold577/sleepydouyin/GlassPane;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v14, "feed-sidebar"

    invoke-static {v10, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2c

    move-object v10, v4

    check-cast v10, Ljava/lang/Iterable;

    .line 622
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    check-cast v14, Ljava/util/Collection;

    .line 623
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_11
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_2b

    move/from16 v19, v13

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v15, v13

    check-cast v15, Landroid/view/View;

    .line 433
    invoke-virtual {v9, v15}, Lio/github/cold577/sleepydouyin/GlassPane;->ownsSampleSource(Landroid/view/View;)Z

    move-result v15

    if-eqz v15, :cond_2a

    .line 623
    invoke-interface {v14, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_2a
    move/from16 v13, v19

    goto :goto_11

    :cond_2b
    move/from16 v19, v13

    .line 624
    check-cast v14, Ljava/util/List;

    goto :goto_12

    :cond_2c
    move/from16 v19, v13

    move-object v14, v4

    .line 433
    :goto_12
    invoke-virtual {v7, v5, v14}, Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;->mediaFor(Landroid/graphics/Rect;Ljava/util/List;)Landroid/view/View;

    move-result-object v10

    :goto_13
    if-nez v10, :cond_2f

    .line 434
    invoke-virtual {v7}, Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;->getLayers()Ljava/util/List;

    move-result-object v13

    check-cast v13, Ljava/lang/Iterable;

    .line 625
    instance-of v14, v13, Ljava/util/Collection;

    if-eqz v14, :cond_2d

    move-object v14, v13

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_2f

    .line 626
    :cond_2d
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_14
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2f

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lio/github/cold577/sleepydouyin/LocalBackdrop$PreparedLayer;

    .line 434
    iget-object v15, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->mediaCandidates:Ljava/util/List;

    move-object/from16 v21, v0

    invoke-virtual {v14}, Lio/github/cold577/sleepydouyin/LocalBackdrop$PreparedLayer;->getView()Landroid/view/View;

    move-result-object v0

    invoke-interface {v15, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual {v14}, Lio/github/cold577/sleepydouyin/LocalBackdrop$PreparedLayer;->getVisible()Landroid/graphics/Rect;

    move-result-object v0

    invoke-static {v0, v5}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 435
    iget v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCoveredPanes:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCoveredPanes:I

    goto :goto_15

    :cond_2e
    move-object/from16 v0, v21

    goto :goto_14

    :cond_2f
    move-object/from16 v21, v0

    .line 436
    :goto_15
    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 618
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v8, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v13, v19

    move-object/from16 v0, v21

    goto/16 :goto_10

    :cond_30
    move/from16 v19, v13

    .line 440
    iget-wide v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricComposeNs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v9

    sub-long/2addr v9, v2

    add-long/2addr v4, v9

    iput-wide v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricComposeNs:J

    .line 441
    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v13

    .line 442
    iput-object v13, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastSources:Ljava/util/List;

    .line 443
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0

    iput v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->producerCount:I

    .line 444
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->mediaCandidates:Ljava/util/List;

    invoke-direct {v1, v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->retireProducers(Ljava/util/List;)V

    .line 445
    iget-wide v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->sequence:J

    const-wide/16 v4, 0x1

    add-long v9, v2, v4

    iput-wide v9, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->sequence:J

    .line 446
    iget v5, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->generation:I

    .line 447
    iget-object v14, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->contentOwner:Landroid/view/View;

    .line 448
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->getEpoch()J

    move-result-wide v2

    move-object/from16 v21, v7

    move v15, v11

    move-wide/from16 v29, v9

    move-object v9, v6

    move-wide/from16 v6, v29

    .line 449
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    const/4 v0, 0x0

    .line 450
    iput-boolean v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->dirty:Z

    .line 484
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_16
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3b

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 485
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    invoke-virtual {v0, v4}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->retryDelay(Landroid/view/View;)J

    move-result-wide v23

    cmp-long v0, v23, v17

    if-gtz v0, :cond_3a

    .line 486
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->producerSlots:Ljava/util/IdentityHashMap;

    check-cast v0, Ljava/util/Map;

    .line 629
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v23

    move-wide/from16 v24, v2

    if-nez v23, :cond_32

    .line 486
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    move/from16 v26, v5

    const/4 v5, 0x0

    :goto_17
    if-ge v5, v3, :cond_31

    new-instance v3, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    invoke-direct {v3}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;-><init>()V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x3

    goto :goto_17

    :cond_31
    check-cast v2, Ljava/util/List;

    .line 632
    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v23, v2

    goto :goto_18

    :cond_32
    move/from16 v26, v5

    .line 486
    :goto_18
    check-cast v23, Ljava/util/List;

    .line 489
    move-object/from16 v0, v23

    check-cast v0, Ljava/lang/Iterable;

    .line 636
    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_33

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_35

    .line 637
    :cond_33
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_34
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    .line 489
    invoke-virtual {v3}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->getBusy()Z

    move-result v3

    if-eqz v3, :cond_34

    goto :goto_1b

    .line 639
    :cond_35
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    .line 490
    invoke-virtual {v3}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->getBusy()Z

    move-result v5

    if-nez v5, :cond_36

    iget-object v5, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->completedFrames:Ljava/util/IdentityHashMap;

    invoke-virtual {v5, v4}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;

    if-eqz v5, :cond_37

    invoke-virtual {v5}, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;->getSlot()Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    move-result-object v5

    goto :goto_19

    :cond_37
    const/4 v5, 0x0

    :goto_19
    if-eq v5, v3, :cond_36

    goto :goto_1a

    :cond_38
    const/4 v2, 0x0

    :goto_1a
    move-object v0, v2

    check-cast v0, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    if-nez v0, :cond_39

    :goto_1b
    move-wide/from16 v2, v24

    move/from16 v5, v26

    goto/16 :goto_16

    :cond_39
    move/from16 v2, v19

    .line 491
    invoke-virtual {v0, v2}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->setBusy(Z)V

    .line 492
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->retain(Ljava/util/List;)V

    .line 493
    invoke-direct {v1, v4}, Lio/github/cold577/sleepydouyin/VideoSampler;->isLive(Landroid/view/View;)Z

    move-result v3

    .line 494
    iget-object v5, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    move-object/from16 v19, v0

    new-instance v0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;

    move-object/from16 v22, v8

    move-object/from16 v23, v14

    move-object/from16 v8, v19

    move-object/from16 v19, v4

    move-object v14, v5

    move/from16 v5, v26

    move-object v4, v1

    move v1, v3

    move-wide/from16 v29, v24

    move/from16 v25, v2

    move-wide/from16 v2, v29

    invoke-direct/range {v0 .. v5}, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;-><init>(ZJLio/github/cold577/sleepydouyin/VideoSampler;I)V

    new-instance v1, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;

    move-object/from16 v27, v21

    move-object/from16 v28, v22

    move-wide/from16 v21, v17

    move-object/from16 v17, v13

    move/from16 v18, v15

    move-object v13, v0

    move-object v0, v1

    move-object v15, v9

    move-object/from16 v1, p0

    move v9, v5

    move-wide v4, v2

    move-object/from16 v2, v19

    move-object/from16 v3, v23

    invoke-direct/range {v0 .. v11}, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;-><init>(Lio/github/cold577/sleepydouyin/VideoSampler;Landroid/view/View;Landroid/view/View;JJLio/github/cold577/sleepydouyin/SceneMediaReader$Slot;IJ)V

    move-wide/from16 v29, v4

    move-object v4, v0

    move-object v0, v8

    move v5, v9

    move-wide/from16 v8, v29

    invoke-virtual {v14, v2, v0, v13, v4}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->read(Landroid/view/View;Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    move-object v14, v3

    move-wide v2, v8

    move-object v9, v15

    move-object/from16 v13, v17

    move/from16 v15, v18

    move-wide/from16 v17, v21

    move/from16 v19, v25

    goto :goto_1c

    :cond_3a
    move-object/from16 v28, v8

    move-object/from16 v27, v21

    move-wide/from16 v21, v17

    move/from16 v18, v15

    move-object v15, v9

    move-object v9, v15

    move/from16 v15, v18

    move-wide/from16 v17, v21

    :goto_1c
    move-object/from16 v21, v27

    move-object/from16 v8, v28

    goto/16 :goto_16

    :cond_3b
    move-object/from16 v28, v8

    move-object/from16 v17, v13

    move/from16 v18, v15

    move-object/from16 v27, v21

    move-object v15, v9

    move-wide v8, v2

    move-object v3, v14

    if-eqz v15, :cond_3c

    .line 522
    invoke-direct {v1, v15}, Lio/github/cold577/sleepydouyin/VideoSampler;->usableFrame(Landroid/view/View;)Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;

    move-result-object v0

    if-nez v0, :cond_3c

    invoke-direct {v1, v12}, Lio/github/cold577/sleepydouyin/VideoSampler;->publishLivePlaceholder(Ljava/util/List;)V

    goto :goto_1d

    :cond_3c
    move/from16 v13, v18

    move-object/from16 v0, v27

    move-object/from16 v2, v28

    .line 524
    invoke-direct {v1, v12, v2, v0, v13}, Lio/github/cold577/sleepydouyin/VideoSampler;->publish(Ljava/util/List;Ljava/util/Map;Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;Z)V

    if-eqz v15, :cond_3d

    .line 525
    iget-wide v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->reportedLiveEpoch:J

    cmp-long v0, v4, v8

    if-eqz v0, :cond_3d

    .line 526
    iput-wide v8, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->reportedLiveEpoch:J

    .line 527
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->report:Lkotlin/jvm/functions/Function1;

    invoke-static {v3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v15}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "live glass accepted epoch="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " page="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " source="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3d
    :goto_1d
    move-object/from16 v0, v17

    .line 530
    invoke-direct {v1, v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->scheduleSources(Ljava/util/List;)V

    :cond_3e
    return-void
.end method

.method static final capture$lambda$10(ZJLio/github/cold577/sleepydouyin/VideoSampler;I)Z
    .locals 2

    .line 494
    invoke-static {p3, p4}, Lio/github/cold577/sleepydouyin/VideoSampler;->capture$valid(Lio/github/cold577/sleepydouyin/VideoSampler;I)Z

    move-result p4

    if-eqz p4, :cond_1

    if-eqz p0, :cond_0

    iget-object p0, p3, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->getEpoch()J

    move-result-wide v0

    cmp-long p0, p1, v0

    if-nez p0, :cond_1

    iget-boolean p0, p3, Lio/github/cold577/sleepydouyin/VideoSampler;->playbackBackdropHeld:Z

    if-nez p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static final capture$lambda$11(Lio/github/cold577/sleepydouyin/VideoSampler;Landroid/view/View;Landroid/view/View;JJLio/github/cold577/sleepydouyin/SceneMediaReader$Slot;IJLio/github/cold577/sleepydouyin/SceneMediaReader$Result;)Lkotlin/Unit;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v9, p3

    move/from16 v5, p8

    const-string v2, "result"

    move-object/from16 v11, p11

    invoke-static {v11, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v12, 0x0

    .line 497
    :try_start_0
    invoke-direct/range {p0 .. p1}, Lio/github/cold577/sleepydouyin/VideoSampler;->isLive(Landroid/view/View;)Z

    move-result v13

    .line 498
    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->getStale()Z

    move-result v2

    const/4 v14, 0x1

    if-nez v2, :cond_9

    if-eqz v13, :cond_0

    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->contentOwner:Landroid/view/View;

    move-object/from16 v3, p2

    if-ne v3, v2, :cond_9

    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    invoke-virtual {v2}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->getEpoch()J

    move-result-wide v6

    cmp-long v2, v9, v6

    if-eqz v2, :cond_1

    goto/16 :goto_3

    :cond_0
    move-object/from16 v3, p2

    .line 501
    :cond_1
    invoke-static {v1, v5}, Lio/github/cold577/sleepydouyin/VideoSampler;->capture$valid(Lio/github/cold577/sleepydouyin/VideoSampler;I)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->getPixels()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_6

    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->completedSerial:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, v0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_0

    :cond_2
    const-wide/16 v6, 0x0

    :goto_0
    cmp-long v2, p5, v6

    if-ltz v2, :cond_6

    if-eqz v13, :cond_3

    .line 502
    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->getProducer()Landroid/view/Surface;

    move-result-object v4

    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->getLiveBinding()Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    move-result-object v6

    invoke-virtual {v2, v9, v10, v4, v6}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->confirmFrame(JLandroid/view/Surface;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 503
    :cond_3
    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->completedFrames:Ljava/util/IdentityHashMap;

    move-object v15, v2

    check-cast v15, Ljava/util/Map;

    new-instance v2, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;

    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->getPixels()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->getProducer()Landroid/view/Surface;

    move-result-object v6

    if-nez v13, :cond_4

    const/4 v3, 0x0

    :cond_4
    move-object v7, v3

    .line 504
    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->getLiveBinding()Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v3, p7

    .line 503
    :try_start_1
    invoke-direct/range {v2 .. v10}, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;-><init>(Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;Landroid/graphics/Bitmap;ILandroid/view/Surface;Landroid/view/View;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;J)V

    invoke-interface {v15, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 505
    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->completedSerial:Ljava/util/IdentityHashMap;

    check-cast v2, Ljava/util/Map;

    invoke-static/range {p5 .. p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v13, :cond_5

    .line 506
    iput-boolean v14, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->liveFrameReady:Z

    .line 507
    :cond_5
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    goto :goto_1

    :cond_6
    move-object/from16 v3, p7

    .line 509
    :goto_1
    invoke-static {v1, v5}, Lio/github/cold577/sleepydouyin/VideoSampler;->capture$valid(Lio/github/cold577/sleepydouyin/VideoSampler;I)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v11}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;->getFailed()Z

    move-result v0

    move-wide/from16 v4, p9

    invoke-static {v1, v4, v5, v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->capture$recordRead(Lio/github/cold577/sleepydouyin/VideoSampler;JZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 511
    :cond_7
    invoke-virtual {v3, v12}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->setBusy(Z)V

    .line 512
    iget-boolean v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-eqz v0, :cond_8

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 513
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->mediaCandidates:Ljava/util/List;

    invoke-direct {v1, v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->retireProducers(Ljava/util/List;)V

    .line 514
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    goto :goto_2

    .line 515
    :cond_8
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->retireProducers(Ljava/util/List;)V

    .line 517
    :goto_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :cond_9
    :goto_3
    move-object/from16 v3, p7

    .line 499
    :try_start_2
    iget v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricStaleReads:I

    add-int/2addr v0, v14

    iput v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricStaleReads:I

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 511
    invoke-virtual {v3, v12}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->setBusy(Z)V

    .line 512
    iget-boolean v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-eqz v2, :cond_a

    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->hasWindowFocus()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 513
    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->mediaCandidates:Ljava/util/List;

    invoke-direct {v1, v2}, Lio/github/cold577/sleepydouyin/VideoSampler;->retireProducers(Ljava/util/List;)V

    .line 514
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-object v0

    .line 515
    :cond_a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Lio/github/cold577/sleepydouyin/VideoSampler;->retireProducers(Ljava/util/List;)V

    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object/from16 v3, p7

    .line 511
    :goto_4
    invoke-virtual {v3, v12}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->setBusy(Z)V

    .line 512
    iget-boolean v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-eqz v2, :cond_b

    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->hasWindowFocus()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 513
    iget-object v2, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->mediaCandidates:Ljava/util/List;

    invoke-direct {v1, v2}, Lio/github/cold577/sleepydouyin/VideoSampler;->retireProducers(Ljava/util/List;)V

    .line 514
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    goto :goto_5

    .line 515
    :cond_b
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Lio/github/cold577/sleepydouyin/VideoSampler;->retireProducers(Ljava/util/List;)V

    :goto_5
    throw v0
.end method

.method private static final capture$recordRead(Lio/github/cold577/sleepydouyin/VideoSampler;JZ)V
    .locals 8

    .line 454
    iget v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completed:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completed:I

    .line 455
    iget v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricSamples:I

    add-int/2addr v0, v1

    iput v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricSamples:I

    if-eqz p3, :cond_0

    .line 456
    iget p3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricUnavailable:I

    add-int/2addr p3, v1

    iput p3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricUnavailable:I

    .line 457
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, p1

    .line 458
    iget-wide p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCost:J

    add-long/2addr p1, v2

    iput-wide p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCost:J

    iget-wide p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricMaxCost:J

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricMaxCost:J

    .line 459
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    .line 460
    iget-boolean p3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->firstFrameReported:Z

    if-eqz p3, :cond_1

    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricStart:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x2710

    cmp-long p3, v2, v4

    if-gez p3, :cond_1

    return-void

    .line 461
    :cond_1
    iput-boolean v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->firstFrameReported:Z

    .line 462
    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricStart:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x1

    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v2

    .line 463
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    sget-object v0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->Companion:Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v0, v4}, Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;->samplingHz(Landroid/view/View;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-string/jumbo v4, "targetHz"

    invoke-virtual {p3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    const/high16 v0, 0x42700000    # 60.0f

    .line 464
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-string v4, "requestedMinHz"

    invoke-virtual {p3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    const/high16 v0, 0x42f00000    # 120.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-string v4, "requestedMaxHz"

    invoke-virtual {p3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    .line 465
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-string v4, "displayRefreshHz"

    invoke-virtual {p3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    const-string/jumbo v0, "windowMs"

    invoke-virtual {p3, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p3

    .line 466
    const-string v0, "captureTicks"

    iget v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCaptureTicks:I

    invoke-virtual {p3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    iget v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCaptureTicks:I

    int-to-double v4, v0

    const-wide v6, 0x408f400000000000L    # 1000.0

    mul-double/2addr v4, v6

    long-to-double v2, v2

    div-double/2addr v4, v2

    const-string v0, "captureHz"

    invoke-virtual {p3, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object p3

    .line 467
    const-string v0, "completedSamples"

    iget v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricSamples:I

    invoke-virtual {p3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    iget v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricSamples:I

    int-to-double v4, v0

    mul-double/2addr v4, v6

    div-double/2addr v4, v2

    const-string v0, "sampleHz"

    invoke-virtual {p3, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object p3

    .line 468
    const-string v0, "bottomChangedFrames"

    iget v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricBottomUpdates:I

    invoke-virtual {p3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    iget v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricBottomUpdates:I

    int-to-double v4, v0

    mul-double/2addr v4, v6

    div-double/2addr v4, v2

    const-string v0, "bottomUpdateHz"

    invoke-virtual {p3, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object p3

    .line 469
    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCost:J

    long-to-double v2, v2

    iget v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricSamples:I

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    int-to-double v4, v0

    div-double/2addr v2, v4

    const-string v0, "meanReadInputMs"

    invoke-virtual {p3, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object p3

    .line 470
    const-string v0, "maxReadInputMs"

    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricMaxCost:J

    invoke-virtual {p3, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p3

    const-string v0, "producerCount"

    iget v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->producerCount:I

    invoke-virtual {p3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    .line 471
    const-string/jumbo v0, "unavailableReads"

    iget v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricUnavailable:I

    invoke-virtual {p3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    const-string v0, "inFlightReads"

    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->getInFlight()I

    move-result v2

    invoke-virtual {p3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    .line 472
    const-string/jumbo v0, "staleReads"

    iget v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricStaleReads:I

    invoke-virtual {p3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    const-string v0, "motionPaneUpdates"

    iget v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricMotionUpdates:I

    invoke-virtual {p3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    .line 473
    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricComposeNs:J

    long-to-double v2, v2

    const-wide v4, 0x412e848000000000L    # 1000000.0

    div-double/2addr v2, v4

    iget v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCaptureTicks:I

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    int-to-double v0, v0

    div-double/2addr v2, v0

    const-string v0, "composeMsPerTick"

    invoke-virtual {p3, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object p3

    .line 474
    const-string v0, "compositionPasses"

    iget v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricPublications:I

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    const-string v0, "fullyCoveredMediaPanes"

    iget v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCoveredPanes:I

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p3

    .line 475
    const-string v0, "sampleUnit"

    const-string v1, "completed producer reads; latest input composed once per sampling display tick, not display FPS"

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    .line 465
    const-string v0, "put(...)"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 463
    iput-object p3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastMetrics:Lorg/json/JSONObject;

    .line 476
    iget p3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricSamples:I

    iget v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricUnavailable:I

    if-le p3, v0, :cond_3

    const-string p3, "source success"

    goto :goto_1

    :cond_3
    const-string p3, "source unavailable"

    .line 477
    :goto_1
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->report:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->source:Landroid/view/View;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->source:Landroid/view/View;

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    iget v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completed:I

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastMetrics:Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p3, " source="

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, "@"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, " completed="

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, " metrics="

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {v0, p3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 478
    iput-wide p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricStart:J

    const/4 p1, 0x0

    iput p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricSamples:I

    iput p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricBottomUpdates:I

    const-wide/16 p2, 0x0

    iput-wide p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCost:J

    iput-wide p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricMaxCost:J

    iput p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricUnavailable:I

    .line 479
    iput p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCaptureTicks:I

    .line 480
    iput p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricStaleReads:I

    iput p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricMotionUpdates:I

    iput-wide p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricComposeNs:J

    .line 481
    iput p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricPublications:I

    iput p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCoveredPanes:I

    return-void
.end method

.method private static final capture$valid(Lio/github/cold577/sleepydouyin/VideoSampler;I)Z
    .locals 1

    .line 451
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->generation:I

    if-ne p1, v0, :cond_0

    .line 452
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->isCarouselMoving()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->renderingSuppressed()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic configure$default(Lio/github/cold577/sleepydouyin/VideoSampler;Landroid/view/View;Ljava/util/List;Ljava/util/List;Landroid/view/View;ZLjava/util/Map;Ljava/util/Set;Ljava/util/List;Landroid/view/View;ILjava/lang/Object;)Z
    .locals 10

    move/from16 v0, p10

    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_0

    .line 190
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p3

    :cond_0
    move-object v3, p3

    and-int/lit8 p3, v0, 0x8

    const/4 v1, 0x0

    if-eqz p3, :cond_1

    move-object v4, v1

    goto :goto_0

    :cond_1
    move-object v4, p4

    :goto_0
    and-int/lit8 p3, v0, 0x10

    if-eqz p3, :cond_2

    const/4 p3, 0x0

    move v5, p3

    goto :goto_1

    :cond_2
    move v5, p5

    :goto_1
    and-int/lit8 p3, v0, 0x20

    if-eqz p3, :cond_3

    .line 191
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p3

    move-object v6, p3

    goto :goto_2

    :cond_3
    move-object/from16 v6, p6

    :goto_2
    and-int/lit8 p3, v0, 0x40

    if-eqz p3, :cond_4

    .line 192
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p3

    move-object v7, p3

    goto :goto_3

    :cond_4
    move-object/from16 v7, p7

    :goto_3
    and-int/lit16 p3, v0, 0x80

    if-eqz p3, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p3

    move-object v8, p3

    goto :goto_4

    :cond_5
    move-object/from16 v8, p8

    :goto_4
    and-int/lit16 p3, v0, 0x100

    if-eqz p3, :cond_6

    move-object v9, v1

    move-object v0, p0

    move-object v2, p2

    move-object v1, p1

    goto :goto_5

    :cond_6
    move-object/from16 v9, p9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 190
    :goto_5
    invoke-virtual/range {v0 .. v9}, Lio/github/cold577/sleepydouyin/VideoSampler;->configure(Landroid/view/View;Ljava/util/List;Ljava/util/List;Landroid/view/View;ZLjava/util/Map;Ljava/util/Set;Ljava/util/List;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic feedMotion$default(Lio/github/cold577/sleepydouyin/VideoSampler;ZZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 155
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/VideoSampler;->feedMotion(ZZ)V

    return-void
.end method

.method static final frame$lambda$0(Lio/github/cold577/sleepydouyin/VideoSampler;J)V
    .locals 8

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->framePending:Z

    .line 112
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 113
    sget-object v0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->Companion:Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v0, v1}, Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;->samplingHz(Landroid/view/View;)F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v2, v0

    double-to-long v0, v2

    const-wide/32 v2, 0x7a120

    add-long/2addr v2, p1

    .line 114
    iget-wide v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->nextFrameTime:J

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-void

    :cond_0
    const-wide/16 v2, 0x0

    cmp-long v2, v4, v2

    if-eqz v2, :cond_1

    sub-long v2, p1, v4

    const/4 v6, 0x1

    shl-long v6, v0, v6

    cmp-long v2, v2, v6

    if-gtz v2, :cond_1

    add-long/2addr v4, v0

    goto :goto_0

    :cond_1
    add-long v4, p1, v0

    .line 115
    :goto_0
    iput-wide v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->nextFrameTime:J

    .line 117
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->capture()V

    :cond_2
    return-void
.end method

.method private final getInFlight()I
    .locals 5

    .line 79
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->producerSlots:Ljava/util/IdentityHashMap;

    invoke-virtual {p0}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    const-string v0, "<get-values>(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 556
    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v0

    goto :goto_2

    .line 558
    :cond_0
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v0

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    .line 79
    invoke-virtual {v4}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->getBusy()Z

    move-result v4

    if-eqz v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    if-gez v3, :cond_1

    .line 558
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_1

    :cond_2
    :goto_2
    add-int/2addr v1, v3

    goto :goto_0

    :cond_3
    return v1
.end method

.method private final isLive(Landroid/view/View;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 137
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string p1, "com.bytedance.android.livesdkapi.view.SurfaceRenderView"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final jobs()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            "Landroid/graphics/Rect;",
            ">;>;"
        }
    .end annotation

    .line 309
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->panes:Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    .line 574
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 584
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 583
    check-cast v1, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 310
    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/GlassPane;->bounds()Landroid/graphics/Rect;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_0

    .line 583
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 587
    :cond_2
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method static final next$lambda$0(Lio/github/cold577/sleepydouyin/VideoSampler;)V
    .locals 0

    .line 109
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-void
.end method

.method private final publish(Ljava/util/List;Ljava/util/Map;Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;Z)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            "Landroid/graphics/Rect;",
            ">;>;",
            "Ljava/util/Map<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            "+",
            "Landroid/view/View;",
            ">;",
            "Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;",
            "Z)V"
        }
    .end annotation

    move-object/from16 v1, p0

    .line 333
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 334
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v2

    .line 336
    :try_start_0
    iget v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricPublications:I

    const/4 v4, 0x1

    add-int/2addr v0, v4

    iput v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricPublications:I

    .line 337
    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 588
    new-instance v5, Ljava/util/LinkedHashMap;

    const/16 v6, 0xa

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 589
    check-cast v5, Ljava/util/Map;

    .line 590
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 591
    move-object v7, v6

    check-cast v7, Landroid/view/View;

    .line 338
    invoke-direct {v1, v7}, Lio/github/cold577/sleepydouyin/VideoSampler;->usableFrame(Landroid/view/View;)Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;

    move-result-object v7

    .line 591
    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 340
    :cond_1
    iget-boolean v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->feedDragging:Z

    const/4 v6, 0x0

    if-nez v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    iget-wide v9, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->feedSettlesAt:J

    cmp-long v0, v7, v9

    if-ltz v0, :cond_2

    move v7, v6

    goto :goto_1

    :cond_2
    move v7, v4

    .line 341
    :goto_1
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Pair;

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lio/github/cold577/sleepydouyin/GlassPane;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/graphics/Rect;

    move-object/from16 v10, p2

    .line 342
    invoke-interface {v10, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/view/View;

    .line 343
    invoke-interface {v5, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;

    .line 344
    iget-object v11, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedSources:Ljava/util/HashMap;

    invoke-virtual {v11, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/View;

    .line 345
    invoke-direct {v1, v13}, Lio/github/cold577/sleepydouyin/VideoSampler;->isLive(Landroid/view/View;)Z

    move-result v14

    if-nez v14, :cond_3

    invoke-direct {v1, v11}, Lio/github/cold577/sleepydouyin/VideoSampler;->isLive(Landroid/view/View;)Z

    move-result v14

    if-eqz v14, :cond_4

    :cond_3
    if-eq v11, v13, :cond_4

    move v11, v4

    goto :goto_3

    :cond_4
    move v11, v6

    .line 346
    :goto_3
    invoke-direct {v1, v13}, Lio/github/cold577/sleepydouyin/VideoSampler;->isLive(Landroid/view/View;)Z

    move-result v14

    if-eqz v14, :cond_5

    iget-object v14, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->completedFrames:Ljava/util/IdentityHashMap;

    invoke-virtual {v14, v13}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5

    if-nez v0, :cond_5

    move v14, v4

    goto :goto_4

    :cond_5
    move v14, v6

    :goto_4
    const-wide/16 v15, 0x0

    if-eqz v13, :cond_6

    if-nez v0, :cond_6

    move/from16 v20, v4

    .line 347
    iget-object v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    invoke-virtual {v4, v13}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->retryDelay(Landroid/view/View;)J

    move-result-wide v17

    cmp-long v4, v17, v15

    if-nez v4, :cond_7

    if-nez v11, :cond_7

    if-eqz v14, :cond_12

    goto :goto_5

    :cond_6
    move/from16 v20, v4

    .line 348
    :cond_7
    :goto_5
    invoke-virtual/range {p3 .. p3}, Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;->getLayers()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 594
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/Collection;

    .line 595
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_8
    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v17, v14

    check-cast v17, Lio/github/cold577/sleepydouyin/LocalBackdrop$PreparedLayer;

    .line 349
    invoke-virtual/range {v17 .. v17}, Lio/github/cold577/sleepydouyin/LocalBackdrop$PreparedLayer;->getVisible()Landroid/graphics/Rect;

    move-result-object v15

    invoke-static {v15, v12}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v15

    if-eqz v15, :cond_8

    invoke-virtual/range {v17 .. v17}, Lio/github/cold577/sleepydouyin/LocalBackdrop$PreparedLayer;->getView()Landroid/view/View;

    move-result-object v15

    invoke-virtual {v9, v15}, Lio/github/cold577/sleepydouyin/GlassPane;->acceptsBackdropLayer(Landroid/view/View;)Z

    move-result v15

    if-eqz v15, :cond_8

    .line 595
    invoke-interface {v11, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 596
    :cond_9
    check-cast v11, Ljava/util/List;

    .line 348
    new-instance v4, Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;

    invoke-direct {v4, v11}, Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;-><init>(Ljava/util/List;)V

    .line 351
    new-instance v11, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;

    new-instance v14, Landroid/graphics/Rect;

    invoke-direct {v14, v12}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    if-eqz v0, :cond_a

    iget-object v15, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->completedSerial:Ljava/util/IdentityHashMap;

    invoke-virtual {v15, v13}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Long;

    if-eqz v15, :cond_a

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    move-wide/from16 v16, v15

    goto :goto_7

    :cond_a
    const-wide/16 v16, 0x0

    :goto_7
    if-eqz p4, :cond_b

    move/from16 v18, v6

    :goto_8
    move-object/from16 v19, v4

    move-object v15, v13

    move-object v13, v11

    goto :goto_9

    .line 352
    :cond_b
    invoke-virtual {v9}, Lio/github/cold577/sleepydouyin/GlassPane;->getAppearance()Lio/github/cold577/sleepydouyin/PaneAppearance;

    move-result-object v15

    invoke-virtual {v15}, Lio/github/cold577/sleepydouyin/PaneAppearance;->getBaseColor()I

    move-result v15

    move/from16 v18, v15

    goto :goto_8

    .line 351
    :goto_9
    invoke-direct/range {v13 .. v19}, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;-><init>(Landroid/graphics/Rect;Landroid/view/View;JILio/github/cold577/sleepydouyin/LocalBackdrop$Frame;)V

    move-object v4, v13

    move-object v13, v15

    .line 356
    invoke-virtual/range {v19 .. v19}, Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;->getReusable()Z

    move-result v11

    if-eqz v11, :cond_c

    iget-object v11, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedInputs:Ljava/util/HashMap;

    invoke-virtual {v11, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    .line 357
    invoke-virtual {v9}, Lio/github/cold577/sleepydouyin/GlassPane;->sampleRetainedAppearance()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto/16 :goto_c

    .line 360
    :cond_c
    :try_start_1
    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v11, v1

    check-cast v11, Lio/github/cold577/sleepydouyin/VideoSampler;

    .line 361
    invoke-direct {v1, v9, v12}, Lio/github/cold577/sleepydouyin/VideoSampler;->band(Lio/github/cold577/sleepydouyin/GlassPane;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object v11

    if-eqz v0, :cond_d

    .line 362
    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;->getPixels()Landroid/graphics/Bitmap;

    move-result-object v15

    goto :goto_a

    :cond_d
    const/4 v15, 0x0

    :goto_a
    iget-object v14, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Lio/github/cold577/sleepydouyin/VideoSampler$PaneInput;->getBaseColor()I

    move-result v16

    move-object/from16 p1, v15

    move-object v15, v14

    move-object/from16 v14, p1

    move-object/from16 p1, v0

    move-object/from16 v10, v19

    const/4 v0, 0x0

    invoke-virtual/range {v10 .. v16}, Lio/github/cold577/sleepydouyin/LocalBackdrop$Frame;->renderInto(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/view/View;Landroid/graphics/Bitmap;Landroid/graphics/Paint;I)V

    const/4 v10, 0x2

    .line 363
    invoke-static {v9, v11, v6, v10, v0}, Lio/github/cold577/sleepydouyin/GlassPane;->offer$default(Lio/github/cold577/sleepydouyin/GlassPane;Landroid/graphics/Bitmap;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    if-eqz v7, :cond_e

    .line 364
    iget v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricMotionUpdates:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricMotionUpdates:I

    .line 365
    :cond_e
    invoke-virtual {v9}, Lio/github/cold577/sleepydouyin/GlassPane;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v10, "bottom"

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricBottomUpdates:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricBottomUpdates:I

    .line 367
    :cond_f
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->livePlaceholders:Ljava/util/HashSet;

    invoke-virtual {v0, v9}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 368
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedInputs:Ljava/util/HashMap;

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, v9, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedSources:Ljava/util/HashMap;

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, v9, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v13, :cond_10

    if-eqz p1, :cond_11

    .line 370
    :cond_10
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->contentOwner:Landroid/view/View;

    iput-object v0, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->lastPublishedOwner:Landroid/view/View;

    .line 371
    :cond_11
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 360
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_b

    :catchall_0
    move-exception v0

    :try_start_2
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 371
    :goto_b
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_12

    iget-object v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->report:Lkotlin/jvm/functions/Function1;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "local scene render failed: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_12
    :goto_c
    move/from16 v4, v20

    goto/16 :goto_2

    .line 373
    :cond_13
    iget-wide v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricComposeNs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    sub-long/2addr v6, v2

    add-long/2addr v4, v6

    iput-wide v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricComposeNs:J

    return-void

    :catchall_1
    move-exception v0

    iget-wide v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricComposeNs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    sub-long/2addr v6, v2

    add-long/2addr v4, v6

    iput-wide v4, v1, Lio/github/cold577/sleepydouyin/VideoSampler;->metricComposeNs:J

    throw v0
.end method

.method private final publishLivePlaceholder(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            "Landroid/graphics/Rect;",
            ">;>;)V"
        }
    .end annotation

    .line 314
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Pair;

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 315
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->livePlaceholders:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 317
    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/GlassPane;->clearBackdrop()V

    .line 318
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->livePlaceholders:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 319
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedInputs:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedSources:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-void
.end method

.method static final pulse$lambda$0(Lio/github/cold577/sleepydouyin/VideoSampler;)V
    .locals 0

    .line 265
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->pulse()V

    return-void
.end method

.method private final renderingModeChanged(Z)V
    .locals 2

    .line 169
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->renderingSuppressed()Z

    move-result v0

    if-nez p1, :cond_0

    if-eqz v0, :cond_0

    .line 171
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->cancelScheduled()V

    .line 172
    iget p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->generation:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->generation:I

    .line 173
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completedFrames:Ljava/util/IdentityHashMap;

    invoke-virtual {p1}, Ljava/util/IdentityHashMap;->clear()V

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completedSerial:Ljava/util/IdentityHashMap;

    invoke-virtual {p1}, Ljava/util/IdentityHashMap;->clear()V

    .line 174
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedInputs:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedSources:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->livePlaceholders:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    .line 175
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->reset()V

    const/4 p1, 0x0

    .line 176
    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveFrameReady:Z

    const-wide/16 v0, 0x0

    .line 177
    iput-wide v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->nextFrameTime:J

    iput-wide v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveComposeAt:J

    .line 178
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->panes:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    .line 563
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 178
    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/GlassPane;->showLightweight()V

    goto :goto_0

    .line 180
    :cond_0
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-void
.end method

.method private final renderingSuppressed()Z
    .locals 4

    .line 165
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->alwaysTranslucent:Z

    if-nez v0, :cond_1

    .line 166
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeSaver:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeInFeed:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->feedDragging:Z

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeResumeAt:J

    cmp-long p0, v0, v2

    if-ltz p0, :cond_1

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private final retireProducers(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 534
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->producerSlots:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    const-string v1, "<get-entries>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 641
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 642
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/util/Map$Entry;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 534
    invoke-interface {p1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 643
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_1

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 644
    :cond_1
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    .line 534
    invoke-virtual {v4}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->getBusy()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 642
    :cond_3
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 646
    :cond_4
    check-cast v1, Ljava/util/List;

    .line 535
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "next(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 536
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completedFrames:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, v1}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completedSerial:Ljava/util/IdentityHashMap;

    invoke-virtual {v2, v1}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 537
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 647
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    .line 537
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;->retain(Ljava/util/List;)V

    goto :goto_2

    .line 538
    :cond_5
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->producerSlots:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, v1}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_6
    return-void
.end method

.method private final scheduleSources(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 543
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->isCarouselMoving()Z

    move-result v0

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->playbackBackdropHeld:Z

    if-nez v0, :cond_6

    .line 544
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 545
    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    invoke-virtual {v1, v0}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->retryDelay(Landroid/view/View;)J

    move-result-wide v0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    invoke-virtual {v3, v2}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->retryDelay(Landroid/view/View;)J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    move-wide v0, v2

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_2

    .line 546
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-void

    .line 547
    :cond_2
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 548
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 545
    :cond_3
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    .line 550
    :cond_4
    iget-boolean p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->dirty:Z

    if-nez p1, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->pulseUntil:J

    cmp-long p1, v0, v2

    if-gez p1, :cond_6

    :cond_5
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    :cond_6
    return-void
.end method

.method static final stopBurst$lambda$0(Lio/github/cold577/sleepydouyin/VideoSampler;)V
    .locals 0

    .line 271
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->stopBurst()V

    return-void
.end method

.method private final usableFrame(Landroid/view/View;)Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;
    .locals 6

    .line 324
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completedFrames:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 325
    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;->getEpoch()I

    move-result v2

    iget v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->generation:I

    if-ne v2, v3, :cond_2

    invoke-direct {p0, p1}, Lio/github/cold577/sleepydouyin/VideoSampler;->isLive(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;->getLiveOwner()Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->contentOwner:Landroid/view/View;

    if-ne v2, v3, :cond_2

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;->getLiveEpoch()J

    move-result-wide v2

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    invoke-virtual {v4}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->getEpoch()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    .line 326
    :cond_0
    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;->getLiveBinding()Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;->isBound()Lkotlin/jvm/functions/Function0;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-interface {v2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    :goto_0
    if-eqz v2, :cond_2

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/VideoSampler$CompletedFrame;->getProducer()Landroid/view/Surface;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->stillBound(Landroid/view/View;Landroid/view/Surface;)Z

    move-result p0

    if-eqz p0, :cond_2

    return-object v0

    :cond_2
    return-object v1
.end method


# virtual methods
.method public final carouselMotion(Z)V
    .locals 4

    .line 184
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->photoPage:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    return-void

    .line 185
    :cond_0
    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->carouselDragging:Z

    const-wide/16 v0, 0x20

    if-eqz p1, :cond_1

    const-wide/16 v2, 0x0

    goto :goto_0

    .line 186
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    add-long/2addr v2, v0

    :goto_0
    iput-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->carouselSettlesAt:J

    if-eqz p1, :cond_2

    .line 187
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->cancelScheduled()V

    return-void

    :cond_2
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final configure(Landroid/view/View;Ljava/util/List;Ljava/util/List;Landroid/view/View;ZLjava/util/Map;Ljava/util/Set;Ljava/util/List;Landroid/view/View;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/view/View;",
            ">;",
            "Landroid/view/View;",
            "Z",
            "Ljava/util/Map<",
            "Lio/github/cold577/sleepydouyin/GlassPane;",
            "+",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/view/View;",
            ">;",
            "Landroid/view/View;",
            ")Z"
        }
    .end annotation

    const-string v0, "panes"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundLayers"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "media"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentRoots"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mediaCandidates"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->source:Landroid/view/View;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->panes:Ljava/util/List;

    invoke-static {v0, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->backdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/LocalBackdrop;->getLayers()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 194
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->contentOwner:Landroid/view/View;

    if-ne v0, p4, :cond_0

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->photoPage:Z

    if-ne v0, p5, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->paneMedia:Ljava/util/Map;

    invoke-static {v0, p6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->backdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/LocalBackdrop;->getContentRoots()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0, p7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->mediaCandidates:Ljava/util/List;

    invoke-static {v0, p8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveFeedPage:Landroid/view/View;

    if-ne v0, p9, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 196
    :goto_0
    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->source:Landroid/view/View;

    if-ne v3, p1, :cond_1

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->contentOwner:Landroid/view/View;

    if-ne v3, p4, :cond_1

    iget-boolean v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->photoPage:Z

    if-ne v3, p5, :cond_1

    move v1, v2

    .line 197
    :cond_1
    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->contentOwner:Landroid/view/View;

    const-wide/16 v4, 0x0

    if-eq v3, p4, :cond_2

    iput-wide v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->photoGapStarted:J

    .line 198
    :cond_2
    iput-object p4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->contentOwner:Landroid/view/View;

    .line 199
    iput-boolean p5, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->photoPage:Z

    if-nez p5, :cond_3

    .line 200
    iput-boolean v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->carouselDragging:Z

    iput-wide v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->carouselSettlesAt:J

    :cond_3
    if-eqz v0, :cond_9

    .line 206
    iget-object p4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->panes:Ljava/util/List;

    check-cast p4, Ljava/lang/Iterable;

    .line 565
    new-instance p5, Ljava/util/ArrayList;

    invoke-direct {p5}, Ljava/util/ArrayList;-><init>()V

    check-cast p5, Ljava/util/Collection;

    .line 566
    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_4
    :goto_1
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 206
    invoke-interface {p2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 566
    invoke-interface {p5, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 567
    :cond_5
    check-cast p5, Ljava/util/List;

    .line 565
    check-cast p5, Ljava/lang/Iterable;

    .line 568
    invoke-interface {p5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_2
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_7

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 207
    invoke-virtual {p5}, Lio/github/cold577/sleepydouyin/GlassPane;->reset()V

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->bands:Ljava/util/HashMap;

    invoke-virtual {v2, p5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 208
    :cond_6
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedSources:Ljava/util/HashMap;

    invoke-virtual {v2, p5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedInputs:Ljava/util/HashMap;

    invoke-virtual {v2, p5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->livePlaceholders:Ljava/util/HashSet;

    invoke-virtual {v2, p5}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    .line 212
    :cond_7
    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->source:Landroid/view/View;

    .line 213
    iput-object p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->panes:Ljava/util/List;

    .line 214
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->renderingSuppressed()Z

    move-result p1

    if-eqz p1, :cond_8

    check-cast p2, Ljava/lang/Iterable;

    .line 570
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 214
    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/GlassPane;->showLightweight()V

    goto :goto_3

    .line 215
    :cond_8
    iput-object p6, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->paneMedia:Ljava/util/Map;

    .line 216
    iput-object p8, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->mediaCandidates:Ljava/util/List;

    .line 217
    iput-object p9, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveFeedPage:Landroid/view/View;

    .line 218
    iput-wide v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveComposeAt:J

    .line 219
    new-instance p1, Lio/github/cold577/sleepydouyin/LocalBackdrop;

    invoke-direct {p1, p3, p7}, Lio/github/cold577/sleepydouyin/LocalBackdrop;-><init>(Ljava/util/List;Ljava/util/Set;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->backdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

    .line 220
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedInputs:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    if-eqz v1, :cond_9

    .line 221
    iput-wide v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->nextFrameTime:J

    :cond_9
    return v0
.end method

.method public final describeLayers()Lorg/json/JSONArray;
    .locals 0

    .line 122
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->backdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/LocalBackdrop;->describe()Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public final describeSources()Lorg/json/JSONObject;
    .locals 8

    .line 124
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 125
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->panes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/cold577/sleepydouyin/GlassPane;

    .line 126
    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedSources:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 127
    invoke-virtual {v2}, Lio/github/cold577/sleepydouyin/GlassPane;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_0
    move-object v6, v5

    :goto_1
    const-string v7, "class"

    invoke-virtual {v4, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v3, :cond_1

    .line 128
    invoke-static {v3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_2

    :cond_1
    move-object v6, v5

    :goto_2
    const-string v7, "identity"

    invoke-virtual {v4, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v3, :cond_2

    .line 129
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v3, v5}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-virtual {v5}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v5

    :cond_2
    const-string v3, "bounds"

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 127
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public final feedMotion(ZZ)V
    .locals 7

    .line 156
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->renderingSuppressed()Z

    move-result v0

    .line 157
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    if-eqz p1, :cond_0

    .line 158
    iput-boolean p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeInFeed:Z

    goto :goto_0

    .line 159
    :cond_0
    iget-boolean p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeInFeed:Z

    if-eqz p2, :cond_1

    const-wide/16 v5, 0x40

    add-long/2addr v5, v1

    goto :goto_1

    :cond_1
    :goto_0
    move-wide v5, v3

    :goto_1
    iput-wide v5, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeResumeAt:J

    .line 160
    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->feedDragging:Z

    if-nez p1, :cond_2

    const-wide/16 p1, 0xdc

    add-long v3, v1, p1

    .line 161
    :cond_2
    iput-wide v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->feedSettlesAt:J

    .line 162
    invoke-direct {p0, v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->renderingModeChanged(Z)V

    return-void
.end method

.method public final getCompleted()I
    .locals 0

    .line 86
    iget p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completed:I

    return p0
.end method

.method public final hasFeedMedia()Z
    .locals 1

    .line 143
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->source:Landroid/view/View;

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveFeedPage:Landroid/view/View;

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->photoPage:Z

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final holdPlaybackBackdrop(Z)V
    .locals 2

    .line 139
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->playbackBackdropHeld:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 140
    :cond_0
    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->playbackBackdropHeld:Z

    if-eqz p1, :cond_1

    .line 141
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->cancelScheduled()V

    return-void

    :cond_1
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveComposeAt:J

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-void
.end method

.method public final isCarouselMoving()Z
    .locals 4

    .line 182
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->carouselDragging:Z

    if-nez v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->carouselSettlesAt:J

    cmp-long p0, v0, v2

    if-ltz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final isPhotoPage()Z
    .locals 0

    .line 136
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->photoPage:Z

    return p0
.end method

.method public final metrics()Lorg/json/JSONObject;
    .locals 0

    .line 123
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastMetrics:Lorg/json/JSONObject;

    return-object p0
.end method

.method public final needsSourceDiscovery()Z
    .locals 3

    .line 132
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->source:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_2

    .line 133
    :cond_0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->paneMedia:Ljava/util/Map;

    .line 560
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 561
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/cold577/sleepydouyin/GlassPane;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_1

    .line 133
    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Lio/github/cold577/sleepydouyin/GlassPane;->bounds()Landroid/graphics/Rect;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 134
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v0, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {v1, v2}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public final onHostDraw()V
    .locals 1

    const/4 v0, 0x1

    .line 237
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->dirty:Z

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-void
.end method

.method public final pause()V
    .locals 7

    .line 244
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 245
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    .line 246
    iget v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->generation:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->generation:I

    .line 247
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completedFrames:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->clear()V

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completedSerial:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->clear()V

    const-wide/16 v1, 0x0

    .line 248
    iput-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveComposeAt:J

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastLiveJobs:Ljava/util/List;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->lastSources:Ljava/util/List;

    .line 249
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveFrameReady:Z

    .line 250
    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveGlass:Lio/github/cold577/sleepydouyin/LiveGlassScene;

    invoke-virtual {v3}, Lio/github/cold577/sleepydouyin/LiveGlassScene;->reset()V

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->livePlaceholders:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->clear()V

    const/4 v3, 0x0

    iput-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveBackdropSource:Landroid/view/View;

    .line 251
    new-instance v4, Lio/github/cold577/sleepydouyin/LocalBackdrop;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x2

    invoke-direct {v4, v5, v3, v6, v3}, Lio/github/cold577/sleepydouyin/LocalBackdrop;-><init>(Ljava/util/List;Ljava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v4, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->liveBackdrop:Lio/github/cold577/sleepydouyin/LocalBackdrop;

    .line 252
    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->publishedInputs:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->clear()V

    .line 253
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->feedDragging:Z

    iput-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->feedSettlesAt:J

    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeInFeed:Z

    iput-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeResumeAt:J

    .line 254
    iput-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->pulseUntil:J

    .line 255
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->carouselDragging:Z

    .line 256
    iput-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->carouselSettlesAt:J

    .line 257
    iput-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->nextFrameTime:J

    .line 258
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->cancelScheduled()V

    .line 260
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/github/cold577/sleepydouyin/VideoSampler;->retireProducers(Ljava/util/List;)V

    .line 261
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->bands:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "<get-values>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 572
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 261
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->bands:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 262
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->report:Lkotlin/jvm/functions/Function1;

    iget v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->completed:I

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    invoke-virtual {v2}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->getRequested()I

    move-result v2

    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->getInFlight()I

    move-result p0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "sampling paused completed="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " requested="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " inFlight="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final pulse()V
    .locals 4

    .line 265
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    new-instance v1, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda3;-><init>(Lio/github/cold577/sleepydouyin/VideoSampler;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 266
    :cond_0
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 267
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1a4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->pulseUntil:J

    .line 268
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    :cond_1
    return-void
.end method

.method public final request()V
    .locals 6

    .line 286
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->framePending:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->panes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->isCarouselMoving()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->playbackBackdropHeld:Z

    if-nez v0, :cond_1

    .line 287
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->renderingSuppressed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 288
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->alwaysTranslucent:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->feedDragging:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 289
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    iget-wide v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeResumeAt:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1

    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 292
    :cond_0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->next:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    .line 293
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->framePending:Z

    .line 294
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->choreographer:Landroid/view/Choreographer;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->frame:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_1
    return-void
.end method

.method public final resume()V
    .locals 3

    .line 227
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    if-nez v0, :cond_0

    .line 228
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricStart:J

    const/4 v0, 0x0

    .line 229
    iput v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricSamples:I

    iput v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricBottomUpdates:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCost:J

    iput-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricMaxCost:J

    .line 230
    iput v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCaptureTicks:I

    .line 231
    iput v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricStaleReads:I

    iput v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricMotionUpdates:I

    iput-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricComposeNs:J

    .line 232
    iput v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricPublications:I

    iput v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricCoveredPanes:I

    iput v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->metricUnavailable:I

    :cond_0
    const/4 v0, 0x1

    .line 234
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->active:Z

    .line 235
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-void
.end method

.method public final setRenderingOptions(Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;)V
    .locals 2

    const-string v0, "settings"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    const-string v0, "render_translucent_only"

    invoke-static {p1, v0}, Lio/github/cold577/sleepydouyin/LayoutOptionsKt;->flag(Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;Ljava/lang/String;)Z

    move-result v0

    .line 147
    const-string v1, "render_swipe_saver"

    invoke-static {p1, v1}, Lio/github/cold577/sleepydouyin/LayoutOptionsKt;->flag(Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;Ljava/lang/String;)Z

    move-result p1

    .line 148
    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->alwaysTranslucent:Z

    if-ne v0, v1, :cond_0

    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeSaver:Z

    if-ne p1, v1, :cond_0

    return-void

    .line 149
    :cond_0
    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->renderingSuppressed()Z

    move-result v1

    .line 150
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->alwaysTranslucent:Z

    .line 151
    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->swipeSaver:Z

    .line 152
    invoke-direct {p0, v1}, Lio/github/cold577/sleepydouyin/VideoSampler;->renderingModeChanged(Z)V

    return-void
.end method

.method public final sourceChanged()V
    .locals 4

    .line 279
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->alwaysTranslucent:Z

    if-eqz v0, :cond_0

    return-void

    .line 280
    :cond_0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->reader:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->sourceChanged()V

    .line 281
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1a4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->pulseUntil:J

    const-wide/16 v0, 0x0

    .line 282
    iput-wide v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->nextFrameTime:J

    .line 283
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-void
.end method

.method public final stopBurst()V
    .locals 2

    .line 271
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler;->handler:Landroid/os/Handler;

    new-instance v1, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda6;-><init>(Lio/github/cold577/sleepydouyin/VideoSampler;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 274
    :cond_0
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->request()V

    return-void
.end method
