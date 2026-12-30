.class public final Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;
.super Ljava/io/InputStream;
.source "WadbTerminal.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/trinadhthatakula/wadb/WadbTerminal;-><init>(Lcom/trinadhthatakula/wadb/WadbSession;Lcom/trinadhthatakula/wadb/AdbWire;Lcom/trinadhthatakula/wadb/AdbWire$Stream;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0008\u001a\u00020\u0005H\u0016J \u0010\u0008\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u0005H\u0016J\u0008\u0010\u000c\u001a\u00020\rH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "com/trinadhthatakula/wadb/WadbTerminal$output$1",
        "Ljava/io/InputStream;",
        "buffer",
        "",
        "offset",
        "",
        "eof",
        "",
        "read",
        "bytes",
        "off",
        "len",
        "close",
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


# instance fields
.field private buffer:[B

.field private eof:Z

.field private offset:I

.field final synthetic this$0:Lcom/trinadhthatakula/wadb/WadbTerminal;


# direct methods
.method public static synthetic $r8$lambda$FR7HKFZMrDYDdc3o2bwnuI6xphU(Lcom/trinadhthatakula/wadb/WadbTerminal;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->read$lambda$0(Lcom/trinadhthatakula/wadb/WadbTerminal;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/trinadhthatakula/wadb/WadbTerminal;)V
    .locals 1
    .param p1, "$receiver"    # Lcom/trinadhthatakula/wadb/WadbTerminal;

    iput-object p1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->this$0:Lcom/trinadhthatakula/wadb/WadbTerminal;

    .line 22
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 23
    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->buffer:[B

    .line 22
    return-void
.end method

.method private static final read$lambda$0(Lcom/trinadhthatakula/wadb/WadbTerminal;)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Lcom/trinadhthatakula/wadb/WadbTerminal;

    .line 37
    invoke-static {p0}, Lcom/trinadhthatakula/wadb/WadbTerminal;->access$getWritePermit$p(Lcom/trinadhthatakula/wadb/WadbTerminal;)Ljava/util/concurrent/Semaphore;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->this$0:Lcom/trinadhthatakula/wadb/WadbTerminal;

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/WadbTerminal;->close()V

    return-void
.end method

.method public read()I
    .locals 3

    .line 28
    const/4 v0, 0x1

    new-array v0, v0, [B

    .line 29
    .local v0, "one":[B
    invoke-virtual {p0, v0}, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    aget-byte v1, v0, v1

    and-int/lit16 v2, v1, 0xff

    :goto_0
    return v2
.end method

.method public read([BII)I
    .locals 6
    .param p1, "bytes"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    const-string v0, "bytes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    if-ltz p2, :cond_4

    if-ltz p3, :cond_4

    array-length v0, p1

    sub-int/2addr v0, p3

    if-gt p2, v0, :cond_4

    .line 34
    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    .line 35
    :cond_0
    :goto_0
    iget v1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->offset:I

    iget-object v2, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->buffer:[B

    array-length v2, v2

    if-ne v1, v2, :cond_3

    .line 36
    iget-boolean v1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->eof:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_1

    return v2

    .line 37
    :cond_1
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->this$0:Lcom/trinadhthatakula/wadb/WadbTerminal;

    invoke-static {v1}, Lcom/trinadhthatakula/wadb/WadbTerminal;->access$getWire$p(Lcom/trinadhthatakula/wadb/WadbTerminal;)Lcom/trinadhthatakula/wadb/AdbWire;

    move-result-object v1

    iget-object v3, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->this$0:Lcom/trinadhthatakula/wadb/WadbTerminal;

    invoke-static {v3}, Lcom/trinadhthatakula/wadb/WadbTerminal;->access$getStream$p(Lcom/trinadhthatakula/wadb/WadbTerminal;)Lcom/trinadhthatakula/wadb/AdbWire$Stream;

    move-result-object v3

    iget-object v4, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->this$0:Lcom/trinadhthatakula/wadb/WadbTerminal;

    new-instance v5, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4}, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1$$ExternalSyntheticLambda0;-><init>(Lcom/trinadhthatakula/wadb/WadbTerminal;)V

    invoke-virtual {v1, v3, v5}, Lcom/trinadhthatakula/wadb/AdbWire;->readStream(Lcom/trinadhthatakula/wadb/AdbWire$Stream;Lkotlin/jvm/functions/Function0;)[B

    move-result-object v1

    .line 38
    .local v1, "next":[B
    if-nez v1, :cond_2

    .line 39
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->eof:Z

    .line 40
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->this$0:Lcom/trinadhthatakula/wadb/WadbTerminal;

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/WadbTerminal;->close()V

    .line 41
    return v2

    .line 43
    :cond_2
    iput-object v1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->buffer:[B

    .line 44
    iput v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->offset:I

    .end local v1    # "next":[B
    goto :goto_0

    .line 46
    :cond_3
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->buffer:[B

    array-length v0, v0

    iget v1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->offset:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 47
    .local v0, "count":I
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->buffer:[B

    iget v2, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->offset:I

    iget v3, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->offset:I

    add-int/2addr v3, v0

    invoke-static {v1, p1, p2, v2, v3}, Lkotlin/collections/ArraysKt;->copyInto([B[BIII)[B

    .line 48
    iget v1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->offset:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;->offset:I

    .line 49
    return v0

    .line 33
    .end local v0    # "count":I
    :cond_4
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method
