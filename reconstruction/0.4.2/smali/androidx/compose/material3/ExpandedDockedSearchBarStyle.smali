.class public interface abstract Landroidx/compose/material3/ExpandedDockedSearchBarStyle;
.super Ljava/lang/Object;
.source "ComponentStyles.kt"

# interfaces
.implements Landroidx/compose/material3/ComponentStyle;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/compose/material3/ComponentStyle<",
        "Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComponentStyles.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/ExpandedDockedSearchBarStyle\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1050:1\n1#2:1051\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u00e0\u0080\u0001\u0018\u0000 \u00052\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0005J\u0011\u0010\u0003\u001a\u00020\u00002\u0006\u0010\u0004\u001a\u00020\u0000H\u0096\u0004\u00f8\u0001\u0000\u0082\u0002\u0006\n\u0004\u0008!0\u0001\u00a8\u0006\u0006\u00c0\u0006\u0001"
    }
    d2 = {
        "Landroidx/compose/material3/ExpandedDockedSearchBarStyle;",
        "Landroidx/compose/material3/ComponentStyle;",
        "Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;",
        "then",
        "other",
        "Companion",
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


# static fields
.field public static final Companion:Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;->$$INSTANCE:Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;

    sput-object v0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle;->Companion:Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;

    return-void
.end method

.method public static then$lambda$0(Landroidx/compose/material3/ExpandedDockedSearchBarStyle;Landroidx/compose/material3/ExpandedDockedSearchBarStyle;Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;)V
    .locals 0

    .line 670
    check-cast p2, Landroidx/compose/material3/StyleResolver;

    invoke-interface {p0, p2}, Landroidx/compose/material3/ExpandedDockedSearchBarStyle;->applyStyle(Landroidx/compose/material3/StyleResolver;)V

    .line 671
    invoke-interface {p1, p2}, Landroidx/compose/material3/ExpandedDockedSearchBarStyle;->applyStyle(Landroidx/compose/material3/StyleResolver;)V

    return-void
.end method


# virtual methods
.method public then(Landroidx/compose/material3/ExpandedDockedSearchBarStyle;)Landroidx/compose/material3/ExpandedDockedSearchBarStyle;
    .locals 1

    .line 669
    new-instance v0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/material3/ExpandedDockedSearchBarStyle;Landroidx/compose/material3/ExpandedDockedSearchBarStyle;)V

    return-object v0
.end method
