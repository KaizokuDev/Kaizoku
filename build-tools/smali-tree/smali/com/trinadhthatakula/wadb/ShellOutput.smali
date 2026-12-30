.class public final Lcom/trinadhthatakula/wadb/ShellOutput;
.super Ljava/lang/Object;
.source "ShellOutput.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\u0006\u0010\u0016\u001a\u00020\u0017R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\t\u001a\n \u000b*\u0004\u0018\u00010\n0\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u000e\u001a\u0004\u0018\u00010\u0003X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/ShellOutput;",
        "",
        "limit",
        "",
        "<init>",
        "(I)V",
        "stdout",
        "Ljava/io/ByteArrayOutputStream;",
        "stderr",
        "header",
        "Ljava/nio/ByteBuffer;",
        "kotlin.jvm.PlatformType",
        "remaining",
        "channel",
        "exitCode",
        "Ljava/lang/Integer;",
        "truncated",
        "",
        "accept",
        "",
        "bytes",
        "",
        "result",
        "Lcom/trinadhthatakula/wadb/WadbShellResult;",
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
.field private channel:I

.field private exitCode:Ljava/lang/Integer;

.field private final header:Ljava/nio/ByteBuffer;

.field private final limit:I

.field private remaining:I

.field private final stderr:Ljava/io/ByteArrayOutputStream;

.field private final stdout:Ljava/io/ByteArrayOutputStream;

.field private truncated:Z


# direct methods
.method public constructor <init>(I)V
    .locals 2
    .param p1, "limit"    # I

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->limit:I

    .line 13
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->stdout:Ljava/io/ByteArrayOutputStream;

    .line 14
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->stderr:Ljava/io/ByteArrayOutputStream;

    .line 15
    const/4 v0, 0x5

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->header:Ljava/nio/ByteBuffer;

    .line 12
    return-void
.end method


# virtual methods
.method public final accept([B)V
    .locals 7
    .param p1, "bytes"    # [B

    const-string v0, "bytes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    const/4 v0, 0x0

    .line 23
    .local v0, "offset":I
    :cond_0
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_a

    .line 24
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->exitCode:Ljava/lang/Integer;

    if-nez v1, :cond_9

    .line 25
    iget v1, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->remaining:I

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-nez v1, :cond_5

    .line 26
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    array-length v4, p1

    sub-int/2addr v4, v0

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 27
    .local v1, "count":I
    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v4, p1, v0, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 28
    add-int/2addr v0, v1

    .line 29
    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v4

    if-eqz v4, :cond_1

    return-void

    .line 30
    :cond_1
    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 31
    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    iput v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->channel:I

    .line 32
    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->remaining:I

    .line 33
    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 34
    iget v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->channel:I

    const/4 v5, 0x0

    if-gt v3, v4, :cond_2

    const/4 v6, 0x4

    if-ge v4, v6, :cond_2

    move v5, v3

    :cond_2
    if-eqz v5, :cond_4

    iget v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->remaining:I

    if-ltz v4, :cond_4

    iget v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->channel:I

    if-ne v4, v2, :cond_3

    iget v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->remaining:I

    if-ne v4, v3, :cond_4

    :cond_3
    goto :goto_1

    .line 35
    :cond_4
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Invalid shell-v2 frame."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 37
    .end local v1    # "count":I
    :cond_5
    :goto_1
    iget v1, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->remaining:I

    array-length v4, p1

    sub-int/2addr v4, v0

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 38
    .restart local v1    # "count":I
    if-eqz v1, :cond_0

    .line 39
    iget v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->channel:I

    if-ne v4, v2, :cond_6

    .line 40
    aget-byte v2, p1, v0

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->exitCode:Ljava/lang/Integer;

    goto :goto_3

    .line 42
    :cond_6
    iget v2, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->limit:I

    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->stdout:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    sub-int/2addr v2, v4

    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->stderr:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    sub-int/2addr v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 43
    .local v2, "keep":I
    iget v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->channel:I

    if-ne v4, v3, :cond_7

    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->stdout:Ljava/io/ByteArrayOutputStream;

    goto :goto_2

    :cond_7
    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->stderr:Ljava/io/ByteArrayOutputStream;

    :goto_2
    invoke-virtual {v4, p1, v0, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 44
    if-ge v2, v1, :cond_8

    iput-boolean v3, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->truncated:Z

    .line 46
    .end local v2    # "keep":I
    :cond_8
    :goto_3
    add-int/2addr v0, v1

    .line 47
    iget v2, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->remaining:I

    sub-int/2addr v2, v1

    iput v2, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->remaining:I

    .end local v1    # "count":I
    goto/16 :goto_0

    .line 24
    :cond_9
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Unexpected output after shell exit."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 49
    :cond_a
    return-void
.end method

.method public final result()Lcom/trinadhthatakula/wadb/WadbShellResult;
    .locals 5

    .line 52
    iget v0, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->remaining:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->header:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-nez v0, :cond_1

    .line 53
    new-instance v0, Lcom/trinadhthatakula/wadb/WadbShellResult;

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->stdout:Ljava/io/ByteArrayOutputStream;

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "toString(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->stderr:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v4, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    iget-object v3, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->exitCode:Ljava/lang/Integer;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-boolean v4, p0, Lcom/trinadhthatakula/wadb/ShellOutput;->truncated:Z

    .line 53
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/trinadhthatakula/wadb/WadbShellResult;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V

    return-object v0

    .line 54
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Shell closed without an exit status."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 52
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Incomplete shell-v2 frame."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
