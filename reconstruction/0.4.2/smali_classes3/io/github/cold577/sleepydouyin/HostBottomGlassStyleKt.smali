.class public final Lio/github/cold577/sleepydouyin/HostBottomGlassStyleKt;
.super Ljava/lang/Object;
.source "HostBottomGlassStyle.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u001a\u0018\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0000\u00a8\u0006\u0006"
    }
    d2 = {
        "hostBottomGlassStyle",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;",
        "colors",
        "Landroidx/compose/material3/ColorScheme;",
        "dark",
        "",
        "douyin-module"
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
.method public static final hostBottomGlassStyle(Landroidx/compose/material3/ColorScheme;Z)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;
    .locals 1

    const-string v0, "colors"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/HostGlassStyleKt;->hostGlassStyle(Landroidx/compose/material3/ColorScheme;Z)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    move-result-object p0

    return-object p0
.end method
