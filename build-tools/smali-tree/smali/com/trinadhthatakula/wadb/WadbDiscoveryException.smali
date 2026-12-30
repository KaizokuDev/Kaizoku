.class public final Lcom/trinadhthatakula/wadb/WadbDiscoveryException;
.super Ljava/io/IOException;
.source "AdbDiscovery.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0011\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0008\u001a\u00020\t8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0008\u0010\n\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/WadbDiscoveryException;",
        "Ljava/io/IOException;",
        "errorCode",
        "",
        "<init>",
        "(I)V",
        "getErrorCode",
        "()I",
        "isTransient",
        "",
        "()Z",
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
.field private final errorCode:I


# direct methods
.method public constructor <init>(I)V
    .locals 3
    .param p1, "errorCode"    # I

    .line 17
    nop

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Wireless debugging discovery failed (NSD error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 19
    const/4 v1, 0x7

    if-ne p1, v1, :cond_0

    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Local network discovery permission is required."

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    check-cast v1, Ljava/lang/Throwable;

    .line 17
    invoke-direct {p0, v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput p1, p0, Lcom/trinadhthatakula/wadb/WadbDiscoveryException;->errorCode:I

    return-void
.end method


# virtual methods
.method public final getErrorCode()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/trinadhthatakula/wadb/WadbDiscoveryException;->errorCode:I

    return v0
.end method

.method public final isTransient()Z
    .locals 2

    .line 20
    iget v0, p0, Lcom/trinadhthatakula/wadb/WadbDiscoveryException;->errorCode:I

    if-eqz v0, :cond_1

    .line 21
    iget v0, p0, Lcom/trinadhthatakula/wadb/WadbDiscoveryException;->errorCode:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/trinadhthatakula/wadb/WadbDiscoveryException;->errorCode:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
