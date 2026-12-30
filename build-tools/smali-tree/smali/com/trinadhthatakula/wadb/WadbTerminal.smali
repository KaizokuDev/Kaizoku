.class public final Lcom/trinadhthatakula/wadb/WadbTerminal;
.super Ljava/lang/Object;
.source "WadbTerminal.kt"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWadbTerminal.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WadbTerminal.kt\ncom/trinadhthatakula/wadb/WadbTerminal\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,87:1\n1855#2,2:88\n*S KotlinDebug\n*F\n+ 1 WadbTerminal.kt\ncom/trinadhthatakula/wadb/WadbTerminal\n*L\n58#1:88,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B!\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u000e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\u0006\u0010\u0016\u001a\u00020\u0013J\u0010\u0010\u0017\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\u0008\u0010\u001a\u001a\u00020\u0013H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u000e\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/WadbTerminal;",
        "Ljava/io/Closeable;",
        "session",
        "Lcom/trinadhthatakula/wadb/WadbSession;",
        "wire",
        "Lcom/trinadhthatakula/wadb/AdbWire;",
        "stream",
        "Lcom/trinadhthatakula/wadb/AdbWire$Stream;",
        "<init>",
        "(Lcom/trinadhthatakula/wadb/WadbSession;Lcom/trinadhthatakula/wadb/AdbWire;Lcom/trinadhthatakula/wadb/AdbWire$Stream;)V",
        "closed",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "writePermit",
        "Ljava/util/concurrent/Semaphore;",
        "output",
        "Ljava/io/InputStream;",
        "getOutput",
        "()Ljava/io/InputStream;",
        "sendLine",
        "",
        "command",
        "",
        "interrupt",
        "write",
        "bytes",
        "",
        "close",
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
.field private final closed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final output:Ljava/io/InputStream;

.field private final session:Lcom/trinadhthatakula/wadb/WadbSession;

.field private final stream:Lcom/trinadhthatakula/wadb/AdbWire$Stream;

.field private final wire:Lcom/trinadhthatakula/wadb/AdbWire;

.field private final writePermit:Ljava/util/concurrent/Semaphore;


# direct methods
.method public constructor <init>(Lcom/trinadhthatakula/wadb/WadbSession;Lcom/trinadhthatakula/wadb/AdbWire;Lcom/trinadhthatakula/wadb/AdbWire$Stream;)V
    .locals 2
    .param p1, "session"    # Lcom/trinadhthatakula/wadb/WadbSession;
    .param p2, "wire"    # Lcom/trinadhthatakula/wadb/AdbWire;
    .param p3, "stream"    # Lcom/trinadhthatakula/wadb/AdbWire$Stream;

    const-string v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "wire"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stream"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->session:Lcom/trinadhthatakula/wadb/WadbSession;

    .line 15
    iput-object p2, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->wire:Lcom/trinadhthatakula/wadb/AdbWire;

    .line 16
    iput-object p3, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->stream:Lcom/trinadhthatakula/wadb/AdbWire$Stream;

    .line 18
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 19
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->writePermit:Ljava/util/concurrent/Semaphore;

    .line 22
    new-instance v0, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;

    invoke-direct {v0, p0}, Lcom/trinadhthatakula/wadb/WadbTerminal$output$1;-><init>(Lcom/trinadhthatakula/wadb/WadbTerminal;)V

    check-cast v0, Ljava/io/InputStream;

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->output:Ljava/io/InputStream;

    .line 13
    return-void
.end method

.method public static final synthetic access$getStream$p(Lcom/trinadhthatakula/wadb/WadbTerminal;)Lcom/trinadhthatakula/wadb/AdbWire$Stream;
    .locals 1
    .param p0, "$this"    # Lcom/trinadhthatakula/wadb/WadbTerminal;

    .line 12
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->stream:Lcom/trinadhthatakula/wadb/AdbWire$Stream;

    return-object v0
.end method

.method public static final synthetic access$getWire$p(Lcom/trinadhthatakula/wadb/WadbTerminal;)Lcom/trinadhthatakula/wadb/AdbWire;
    .locals 1
    .param p0, "$this"    # Lcom/trinadhthatakula/wadb/WadbTerminal;

    .line 12
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->wire:Lcom/trinadhthatakula/wadb/AdbWire;

    return-object v0
.end method

.method public static final synthetic access$getWritePermit$p(Lcom/trinadhthatakula/wadb/WadbTerminal;)Ljava/util/concurrent/Semaphore;
    .locals 1
    .param p0, "$this"    # Lcom/trinadhthatakula/wadb/WadbTerminal;

    .line 12
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->writePermit:Ljava/util/concurrent/Semaphore;

    return-object v0
.end method

.method private final write([B)V
    .locals 5
    .param p1, "bytes"    # [B

    .line 69
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "Terminal is closed."

    if-nez v0, :cond_2

    .line 70
    nop

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->writePermit:Ljava/util/concurrent/Semaphore;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x5

    invoke-virtual {v0, v3, v4, v2}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    .line 76
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 77
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->wire:Lcom/trinadhthatakula/wadb/AdbWire;

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->stream:Lcom/trinadhthatakula/wadb/AdbWire$Stream;

    invoke-virtual {v0, v1, p1}, Lcom/trinadhthatakula/wadb/AdbWire;->writeStream(Lcom/trinadhthatakula/wadb/AdbWire$Stream;[B)V

    .line 78
    return-void

    .line 76
    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 71
    :cond_1
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Terminal input was not acknowledged."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/trinadhthatakula/wadb/WadbTerminal;
    .end local p1    # "bytes":[B
    throw v0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 72
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/WadbTerminal;
    .restart local p1    # "bytes":[B
    :catch_0
    move-exception v0

    .line 73
    .local v0, "error":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 74
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Terminal input interrupted."

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-direct {v1, v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 69
    .end local v0    # "error":Ljava/lang/InterruptedException;
    :cond_2
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 81
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->writePermit:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 83
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->session:Lcom/trinadhthatakula/wadb/WadbSession;

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/WadbSession;->close()V

    .line 85
    :cond_0
    return-void
.end method

.method public final getOutput()Ljava/io/InputStream;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbTerminal;->output:Ljava/io/InputStream;

    return-object v0
.end method

.method public final interrupt()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    const/4 v0, 0x1

    new-array v0, v0, [B

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    invoke-direct {p0, v0}, Lcom/trinadhthatakula/wadb/WadbTerminal;->write([B)V

    return-void
.end method

.method public final sendLine(Ljava/lang/String;)V
    .locals 10
    .param p1, "command"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "command"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    .local v0, "line":[B
    array-length v1, v0

    const/16 v2, 0xfa1

    const/4 v3, 0x0

    if-gt v1, v2, :cond_4

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    .local v1, "$this$none$iv":Ljava/lang/CharSequence;
    const/4 v2, 0x0

    .line 88
    .local v2, "$i$f$none":I
    move v4, v3

    :goto_0
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v6, 0x1

    if-ge v4, v5, :cond_3

    invoke-interface {v1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    .local v5, "element$iv":C
    move v7, v5

    .local v7, "it":C
    const/4 v8, 0x0

    .line 58
    .local v8, "$i$a$-none-WadbTerminal$sendLine$1":I
    if-eqz v7, :cond_1

    const/16 v9, 0xd

    if-eq v7, v9, :cond_1

    const/16 v9, 0xa

    if-ne v7, v9, :cond_0

    goto :goto_1

    :cond_0
    move v7, v3

    goto :goto_2

    :cond_1
    :goto_1
    move v7, v6

    .line 88
    .end local v7    # "it":C
    .end local v8    # "$i$a$-none-WadbTerminal$sendLine$1":I
    :goto_2
    if-eqz v7, :cond_2

    move v1, v3

    goto :goto_3

    .end local v5    # "element$iv":C
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 89
    :cond_3
    move v1, v6

    .line 58
    .end local v1    # "$this$none$iv":Ljava/lang/CharSequence;
    .end local v2    # "$i$f$none":I
    :goto_3
    if-eqz v1, :cond_4

    move v3, v6

    :cond_4
    if-eqz v3, :cond_5

    .line 61
    invoke-direct {p0, v0}, Lcom/trinadhthatakula/wadb/WadbTerminal;->write([B)V

    .line 62
    return-void

    .line 58
    :cond_5
    const/4 v1, 0x0

    .line 59
    .local v1, "$i$a$-require-WadbTerminal$sendLine$2":I
    nop

    .line 58
    .end local v1    # "$i$a$-require-WadbTerminal$sendLine$2":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Enter a single line of at most 4000 UTF-8 bytes."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
