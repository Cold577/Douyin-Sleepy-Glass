.class public final Lcom/kyant/backdrop/RuntimeShaderKt;
.super Ljava/lang/Object;
.source "RuntimeShader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a.\u0010\u0000\u001a\u00020\u00012\u0016\u0008\u0001\u0010\u0002\u001a\u00020\u0003:\u000c\u0008\u0004\u0012\u0008\u0008\u0005\u0012\u0004\u0008\u0008(\u0006H\u0007b\u000c\u0008\u0007\u0012\u0008\u0008\u0005\u0012\u0004\u0008\u0003\u0010B\u001a\u000e\u0010\u0008\u001a\u00060\tj\u0002`\n*\u00020\u0001\u001a\n\u0010\u000b\u001a\u00020\u000c*\u00020\u0001\u00a8\u0006\r"
    }
    d2 = {
        "RuntimeShader",
        "Lcom/kyant/backdrop/RuntimeShader;",
        "shaderString",
        "",
        "Lorg/intellij/lang/annotations/Language;",
        "value",
        "AGSL",
        "Landroidx/annotation/RequiresApi;",
        "asComposeShader",
        "Landroid/graphics/Shader;",
        "Landroidx/compose/ui/graphics/Shader;",
        "asAndroidRuntimeShader",
        "Landroid/graphics/RuntimeShader;",
        "SleepyDYYT:backdrop"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final RuntimeShader(Ljava/lang/String;)Lcom/kyant/backdrop/RuntimeShader;
    .locals 1

    const-string v0, "shaderString"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    new-instance v0, Landroid/graphics/RuntimeShader;

    invoke-direct {v0, p0}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    .line 13
    new-instance p0, Lcom/kyant/backdrop/AndroidRuntimeShader;

    invoke-direct {p0, v0}, Lcom/kyant/backdrop/AndroidRuntimeShader;-><init>(Landroid/graphics/RuntimeShader;)V

    check-cast p0, Lcom/kyant/backdrop/RuntimeShader;

    return-object p0
.end method

.method public static final asAndroidRuntimeShader(Lcom/kyant/backdrop/RuntimeShader;)Landroid/graphics/RuntimeShader;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    check-cast p0, Lcom/kyant/backdrop/AndroidRuntimeShader;

    invoke-virtual {p0}, Lcom/kyant/backdrop/AndroidRuntimeShader;->getShader()Landroid/graphics/RuntimeShader;

    move-result-object p0

    return-object p0
.end method

.method public static final asComposeShader(Lcom/kyant/backdrop/RuntimeShader;)Landroid/graphics/Shader;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-static {p0}, Lcom/kyant/backdrop/RuntimeShaderKt;->asAndroidRuntimeShader(Lcom/kyant/backdrop/RuntimeShader;)Landroid/graphics/RuntimeShader;

    move-result-object p0

    check-cast p0, Landroid/graphics/Shader;

    return-object p0
.end method
