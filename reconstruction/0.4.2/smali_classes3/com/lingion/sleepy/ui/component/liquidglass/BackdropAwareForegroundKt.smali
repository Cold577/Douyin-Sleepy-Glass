.class public final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundKt;
.super Ljava/lang/Object;
.source "BackdropAwareForeground.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBackdropAwareForeground.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BackdropAwareForeground.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundKt\n+ 2 Rect.kt\nandroidx/compose/ui/geometry/Rect\n+ 3 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,245:1\n57#2,6:246\n57#3:252\n61#3:255\n60#4:253\n70#4:256\n23#5:254\n*S KotlinDebug\n*F\n+ 1 BackdropAwareForeground.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundKt\n*L\n101#1:246,6\n102#1:252\n102#1:255\n102#1:253\n102#1:256\n102#1:254\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u001a(\u0010\u0000\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u001a\u001f\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00082\u0006\u0010\u000c\u001a\u00020\rH\u0000\u00a2\u0006\u0004\u0008\u000e\u0010\u000f\"\u000e\u0010\u0010\u001a\u00020\u0011X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "backdropAwareForeground",
        "Landroidx/compose/ui/Modifier;",
        "backdrop",
        "Lcom/kyant/backdrop/Backdrop;",
        "response",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
        "sampleBoundsPx",
        "Lkotlin/Function0;",
        "Landroidx/compose/ui/geometry/Rect;",
        "isBackdropForegroundSampleValid",
        "",
        "bounds",
        "sizePx",
        "Landroidx/compose/ui/geometry/Size;",
        "isBackdropForegroundSampleValid-d16Qtg0",
        "(Landroidx/compose/ui/geometry/Rect;J)Z",
        "FOREGROUND_SHADER",
        "",
        "SleepyDYYT:runtime"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final FOREGROUND_SHADER:Ljava/lang/String; = "\n    uniform shader uTexture;\n    uniform float2 uOutputSize;\n    uniform float2 uMaskOffset;\n    uniform float4 uSampleBounds;\n    uniform float2 uResponse;\n    layout(color) uniform half4 uLow;\n    layout(color) uniform half4 uHigh;\n    layout(color) uniform half4 uBackground;\n\n    float4 sceneAt(float2 relative) {\n        float4 scene = uTexture.eval(uSampleBounds.xy + uSampleBounds.zw * relative);\n        return scene + float4(uBackground.rgb, 1.0) * (1.0 - scene.a);\n    }\n\n    half4 main(float2 point) {\n        if (point.x < 0.0 || point.y < 0.0 ||\n            point.x >= uOutputSize.x || point.y >= uOutputSize.y) return half4(0.0);\n        float mask = uTexture.eval(point + uMaskOffset).a;\n        float4 scene = 0.2 * (sceneAt(float2(0.5, 0.5)) +\n            sceneAt(float2(0.2, 0.3)) + sceneAt(float2(0.8, 0.3)) +\n            sceneAt(float2(0.2, 0.7)) + sceneAt(float2(0.8, 0.7)));\n        float luma = dot(scene.rgb, float3(0.2126, 0.7152, 0.0722));\n        half4 color = mix(uLow, uHigh, smoothstep(uResponse.x, uResponse.y, luma));\n        half alpha = color.a * mask;\n        return half4(color.rgb * alpha, alpha);\n    }\n"


# direct methods
.method public static final backdropAwareForeground(Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;)Landroidx/compose/ui/Modifier;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier;",
            "Lcom/kyant/backdrop/Backdrop;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;)",
            "Landroidx/compose/ui/Modifier;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "response"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sampleBoundsPx"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;

    invoke-direct {v0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;-><init>(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;)V

    check-cast v0, Landroidx/compose/ui/Modifier;

    invoke-interface {p0, v0}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    return-object p0
.end method

.method public static final isBackdropForegroundSampleValid-d16Qtg0(Landroidx/compose/ui/geometry/Rect;J)Z
    .locals 3

    const-string v0, "bounds"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 100
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    .line 246
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v1

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 251
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v2

    sub-float/2addr v0, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 101
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 102
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v0

    const/16 v1, 0x20

    shr-long v1, p1, v1

    long-to-int v1, v1

    .line 254
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    .line 102
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result p0

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    long-to-int p1, p1

    .line 254
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
