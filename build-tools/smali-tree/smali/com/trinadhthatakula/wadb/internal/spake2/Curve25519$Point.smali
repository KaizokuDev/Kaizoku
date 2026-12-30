.class public final Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
.super Ljava/lang/Object;
.source "Curve25519.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Point"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0011\n\u0002\u0010\u0016\n\u0002\u0008\u0008\u0018\u00002\u00020\u0001B\u0017\u0008\u0000\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\r\u0010\n\u001a\u00020\u0000H\u0000\u00a2\u0006\u0002\u0008\u000bR\u001c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003X\u0080\u0004\u00a2\u0006\n\n\u0002\u0010\t\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;",
        "",
        "c",
        "",
        "",
        "<init>",
        "([[J)V",
        "getC$wadb",
        "()[[J",
        "[[J",
        "copy",
        "copy$wadb",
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


# instance fields
.field private final c:[[J


# direct methods
.method public constructor <init>([[J)V
    .locals 1
    .param p1, "c"    # [[J

    const-string v0, "c"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->c:[[J

    return-void
.end method


# virtual methods
.method public final copy$wadb()Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .locals 5

    .line 156
    const/4 v0, 0x4

    new-array v1, v0, [[J

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    iget-object v3, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->c:[[J

    aget-object v3, v3, v2

    array-length v4, v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v3

    const-string v4, "copyOf(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    invoke-direct {v0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;-><init>([[J)V

    return-object v0
.end method

.method public final getC$wadb()[[J
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->c:[[J

    return-object v0
.end method
