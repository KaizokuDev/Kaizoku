.class public final Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;
.super Ljava/lang/Object;
.source "Spake2.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;",
        "",
        "<init>",
        "()V",
        "M",
        "Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;",
        "N",
        "hex",
        "",
        "s",
        "",
        "wadb"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$hex(Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;Ljava/lang/String;)[B
    .locals 1
    .param p0, "$this"    # Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;
    .param p1, "s"    # Ljava/lang/String;

    .line 161
    invoke-direct {p0, p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;->hex(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method private final hex(Ljava/lang/String;)[B
    .locals 5
    .param p1, "s"    # Ljava/lang/String;

    .line 168
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v4, "substring(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v4, 0x10

    invoke-static {v4}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method
