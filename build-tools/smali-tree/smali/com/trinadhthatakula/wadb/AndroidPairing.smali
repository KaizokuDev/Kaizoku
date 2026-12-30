.class public final Lcom/trinadhthatakula/wadb/AndroidPairing;
.super Ljava/lang/Object;
.source "AndroidPairing.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/trinadhthatakula/wadb/AndroidPairing$PairingPeerTrust;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAndroidPairing.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AndroidPairing.kt\ncom/trinadhthatakula/wadb/AndroidPairing\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,123:1\n1#2:124\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001:\u0001\u0016B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J.\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\tJ0\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u000c\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0010\u001a\u00020\tH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/AndroidPairing;",
        "",
        "<init>",
        "()V",
        "LOOPBACK_ADDRESS",
        "",
        "TLS_PROTOCOL",
        "EXPORT_LABEL",
        "EXPORT_LENGTH",
        "",
        "pair",
        "Lcom/trinadhthatakula/wadb/WadbPairingResult;",
        "port",
        "code",
        "identityName",
        "displayName",
        "timeoutMillis",
        "exchangeOverLoopback",
        "tls",
        "Ljavax/net/ssl/SSLContext;",
        "clientInfo",
        "",
        "PairingPeerTrust",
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


# static fields
.field private static final EXPORT_LABEL:Ljava/lang/String; = "adb-label\u0000"

.field private static final EXPORT_LENGTH:I = 0x40

.field public static final INSTANCE:Lcom/trinadhthatakula/wadb/AndroidPairing;

.field private static final LOOPBACK_ADDRESS:Ljava/lang/String; = "127.0.0.1"

.field private static final TLS_PROTOCOL:Ljava/lang/String; = "TLSv1.3"


# direct methods
.method public static synthetic $r8$lambda$qZKH6rKjoLgx1il6Mad3EFtEleI(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/trinadhthatakula/wadb/AndroidPairing;->exchangeOverLoopback$lambda$0$1(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yLCcRvGyjAVALcSXgdzDGB3IdvM(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    invoke-static {p0}, Lcom/trinadhthatakula/wadb/AndroidPairing;->exchangeOverLoopback$lambda$0$0(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/trinadhthatakula/wadb/AndroidPairing;

    invoke-direct {v0}, Lcom/trinadhthatakula/wadb/AndroidPairing;-><init>()V

    sput-object v0, Lcom/trinadhthatakula/wadb/AndroidPairing;->INSTANCE:Lcom/trinadhthatakula/wadb/AndroidPairing;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final exchangeOverLoopback(Ljavax/net/ssl/SSLContext;ILjava/lang/String;[BI)Ljava/lang/String;
    .locals 23
    .param p1, "tls"    # Ljavax/net/ssl/SSLContext;
    .param p2, "port"    # I
    .param p3, "code"    # Ljava/lang/String;
    .param p4, "clientInfo"    # [B
    .param p5, "timeoutMillis"    # I

    .line 58
    move/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p5

    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    move-object v4, v0

    check-cast v4, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v4

    check-cast v0, Ljava/net/Socket;

    move-object v5, v0

    .local v5, "socket":Ljava/net/Socket;
    const/4 v6, 0x0

    .line 59
    .local v6, "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    move-object v7, v0

    .line 60
    .local v7, "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    new-instance v0, Lcom/trinadhthatakula/wadb/AndroidPairing$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/trinadhthatakula/wadb/AndroidPairing$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    move-object v8, v0

    .line 63
    .local v8, "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    new-instance v0, Lcom/trinadhthatakula/wadb/AndroidPairing$$ExternalSyntheticLambda1;

    invoke-direct {v0, v7, v5}, Lcom/trinadhthatakula/wadb/AndroidPairing$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V

    .line 66
    int-to-long v9, v3

    sget-object v11, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 63
    invoke-interface {v8, v0, v9, v10, v11}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    move-object v9, v0

    .line 68
    .local v9, "deadline":Ljava/util/concurrent/ScheduledFuture;
    nop

    .line 69
    const/4 v0, 0x4

    :try_start_1
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    move-object v11, v0

    .line 70
    .local v11, "loopback":Ljava/net/InetAddress;
    new-instance v0, Ljava/net/InetSocketAddress;

    invoke-direct {v0, v11, v1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    check-cast v0, Ljava/net/SocketAddress;

    invoke-virtual {v5, v0, v3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 71
    invoke-virtual {v5, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 72
    invoke-virtual/range {p1 .. p1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    const-string v12, "127.0.0.1"

    const/4 v13, 0x1

    invoke-virtual {v0, v5, v12, v1, v13}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object v0

    const-string v12, "null cannot be cast to non-null type javax.net.ssl.SSLSocket"

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljavax/net/ssl/SSLSocket;

    move-object v12, v0

    .line 74
    .local v12, "secure":Ljavax/net/ssl/SSLSocket;
    move-object v13, v12

    check-cast v13, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    :try_start_2
    move-object v0, v13

    check-cast v0, Ljavax/net/ssl/SSLSocket;

    move-object v14, v0

    .local v14, "it":Ljavax/net/ssl/SSLSocket;
    const/4 v15, 0x0

    .line 75
    .local v15, "$i$a$-use-AndroidPairing$exchangeOverLoopback$1$1":I
    invoke-static {v12}, Landroid/net/ssl/SSLSockets;->isSupportedSocket(Ljavax/net/ssl/SSLSocket;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 76
    const-string v0, "TLSv1.3"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljavax/net/ssl/SSLSocket;->setEnabledProtocols([Ljava/lang/String;)V

    .line 77
    invoke-virtual {v12}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 78
    const-string v0, "adb-label\u0000"

    const/16 v10, 0x40

    const/4 v1, 0x0

    invoke-static {v12, v0, v1, v10}, Landroid/net/ssl/SSLSockets;->exportKeyingMaterial(Ljavax/net/ssl/SSLSocket;Ljava/lang/String;[BI)[B

    move-result-object v0

    if-eqz v0, :cond_1

    move-object v10, v0

    .line 80
    .local v10, "exporter":[B
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    array-length v1, v10

    add-int/2addr v0, v1

    new-array v0, v0, [B
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    move-object v1, v0

    .line 81
    .local v1, "secret":[B
    nop

    .line 82
    const/4 v0, 0x0

    .local v0, "index":I
    :try_start_3
    move-object/from16 v16, v2

    check-cast v16, Ljava/lang/CharSequence;

    move/from16 v17, v0

    .end local v0    # "index":I
    .local v17, "index":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/CharSequence;->length()I

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move/from16 v3, v17

    .end local v17    # "index":I
    .local v3, "index":I
    :goto_0
    if-ge v3, v0, :cond_0

    .line 83
    move/from16 v16, v0

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, v1, v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 82
    add-int/lit8 v3, v3, 0x1

    move/from16 v0, v16

    goto :goto_0

    .line 88
    .end local v3    # "index":I
    :catchall_0
    move-exception v0

    move-object/from16 v22, v5

    move-object/from16 v5, p4

    goto :goto_1

    .line 85
    :cond_0
    :try_start_5
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v18

    const/16 v21, 0xc

    const/16 v22, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v16, v10

    move-object/from16 v17, v1

    invoke-static/range {v16 .. v22}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 86
    sget-object v0, Lcom/trinadhthatakula/wadb/PairingProtocol;->INSTANCE:Lcom/trinadhthatakula/wadb/PairingProtocol;

    invoke-virtual {v12}, Ljavax/net/ssl/SSLSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v2, "getInputStream(...)"

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12}, Ljavax/net/ssl/SSLSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    move-object/from16 v22, v5

    .end local v5    # "socket":Ljava/net/Socket;
    .local v22, "socket":Ljava/net/Socket;
    :try_start_6
    const-string v5, "getOutputStream(...)"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move-object/from16 v5, p4

    :try_start_7
    invoke-virtual {v0, v3, v2, v1, v5}, Lcom/trinadhthatakula/wadb/PairingProtocol;->exchange(Ljava/io/InputStream;Ljava/io/OutputStream;[B[B)Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 88
    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v16, v1

    :try_start_8
    invoke-static/range {v16 .. v21}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 89
    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v16, v10

    invoke-static/range {v16 .. v21}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 90
    nop

    .line 74
    .end local v1    # "secret":[B
    .end local v10    # "exporter":[B
    .end local v14    # "it":Ljavax/net/ssl/SSLSocket;
    .end local v15    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1$1":I
    const/4 v1, 0x0

    :try_start_9
    invoke-static {v13, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    .line 100
    .end local v11    # "loopback":Ljava/net/InetAddress;
    .end local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    const/4 v1, 0x0

    :try_start_a
    invoke-interface {v9, v1}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 101
    invoke-interface {v8}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    .line 102
    nop

    .line 58
    .end local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .end local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .end local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .end local v22    # "socket":Ljava/net/Socket;
    const/4 v1, 0x0

    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 103
    return-object v0

    .line 88
    .restart local v1    # "secret":[B
    .restart local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .restart local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .restart local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .restart local v10    # "exporter":[B
    .restart local v11    # "loopback":Ljava/net/InetAddress;
    .restart local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    .restart local v14    # "it":Ljavax/net/ssl/SSLSocket;
    .restart local v15    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1$1":I
    .restart local v22    # "socket":Ljava/net/Socket;
    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object/from16 v5, p4

    goto :goto_1

    .end local v22    # "socket":Ljava/net/Socket;
    .restart local v5    # "socket":Ljava/net/Socket;
    :catchall_3
    move-exception v0

    move-object/from16 v22, v5

    move-object/from16 v5, p4

    .end local v5    # "socket":Ljava/net/Socket;
    .restart local v22    # "socket":Ljava/net/Socket;
    :goto_1
    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v16, v1

    :try_start_b
    invoke-static/range {v16 .. v21}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 89
    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v16, v10

    invoke-static/range {v16 .. v21}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .end local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .end local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .end local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .end local v11    # "loopback":Ljava/net/InetAddress;
    .end local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    .end local v22    # "socket":Ljava/net/Socket;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .end local p2    # "port":I
    .end local p3    # "code":Ljava/lang/String;
    .end local p4    # "clientInfo":[B
    .end local p5    # "timeoutMillis":I
    throw v0

    .line 79
    .end local v1    # "secret":[B
    .end local v10    # "exporter":[B
    .restart local v5    # "socket":Ljava/net/Socket;
    .restart local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .restart local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .restart local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .restart local v11    # "loopback":Ljava/net/InetAddress;
    .restart local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .restart local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .restart local p2    # "port":I
    .restart local p3    # "code":Ljava/lang/String;
    .restart local p4    # "clientInfo":[B
    .restart local p5    # "timeoutMillis":I
    :cond_1
    move-object/from16 v22, v5

    move-object/from16 v5, p4

    .end local v5    # "socket":Ljava/net/Socket;
    .restart local v22    # "socket":Ljava/net/Socket;
    new-instance v0, Ljavax/net/ssl/SSLException;

    const-string v1, "The pairing TLS exporter is unavailable."

    invoke-direct {v0, v1}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    .end local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .end local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .end local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .end local v11    # "loopback":Ljava/net/InetAddress;
    .end local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    .end local v22    # "socket":Ljava/net/Socket;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .end local p2    # "port":I
    .end local p3    # "code":Ljava/lang/String;
    .end local p4    # "clientInfo":[B
    .end local p5    # "timeoutMillis":I
    throw v0

    .line 124
    .restart local v5    # "socket":Ljava/net/Socket;
    .restart local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .restart local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .restart local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .restart local v11    # "loopback":Ljava/net/InetAddress;
    .restart local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .restart local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .restart local p2    # "port":I
    .restart local p3    # "code":Ljava/lang/String;
    .restart local p4    # "clientInfo":[B
    .restart local p5    # "timeoutMillis":I
    :cond_2
    move-object/from16 v22, v5

    move-object/from16 v5, p4

    .end local v5    # "socket":Ljava/net/Socket;
    .restart local v22    # "socket":Ljava/net/Socket;
    const/4 v0, 0x0

    .line 75
    .local v0, "$i$a$-check-AndroidPairing$exchangeOverLoopback$1$1$1":I
    const-string v1, "WADB requires Android\'s TLS provider."

    .end local v0    # "$i$a$-check-AndroidPairing$exchangeOverLoopback$1$1$1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .end local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .end local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .end local v11    # "loopback":Ljava/net/InetAddress;
    .end local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    .end local v22    # "socket":Ljava/net/Socket;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .end local p2    # "port":I
    .end local p3    # "code":Ljava/lang/String;
    .end local p4    # "clientInfo":[B
    .end local p5    # "timeoutMillis":I
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 74
    .end local v14    # "it":Ljavax/net/ssl/SSLSocket;
    .end local v15    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1$1":I
    .restart local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .restart local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .restart local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .restart local v11    # "loopback":Ljava/net/InetAddress;
    .restart local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    .restart local v22    # "socket":Ljava/net/Socket;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .restart local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .restart local p2    # "port":I
    .restart local p3    # "code":Ljava/lang/String;
    .restart local p4    # "clientInfo":[B
    .restart local p5    # "timeoutMillis":I
    :catchall_4
    move-exception v0

    move-object v1, v0

    goto :goto_2

    .end local v22    # "socket":Ljava/net/Socket;
    .restart local v5    # "socket":Ljava/net/Socket;
    :catchall_5
    move-exception v0

    move-object/from16 v22, v5

    move-object/from16 v5, p4

    move-object v1, v0

    .end local v5    # "socket":Ljava/net/Socket;
    .end local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .end local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .end local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .end local v11    # "loopback":Ljava/net/InetAddress;
    .end local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .end local p2    # "port":I
    .end local p3    # "code":Ljava/lang/String;
    .end local p4    # "clientInfo":[B
    .end local p5    # "timeoutMillis":I
    :goto_2
    :try_start_c
    throw v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .restart local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .restart local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .restart local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .restart local v11    # "loopback":Ljava/net/InetAddress;
    .restart local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    .restart local v22    # "socket":Ljava/net/Socket;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .restart local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .restart local p2    # "port":I
    .restart local p3    # "code":Ljava/lang/String;
    .restart local p4    # "clientInfo":[B
    .restart local p5    # "timeoutMillis":I
    :catchall_6
    move-exception v0

    move-object v2, v0

    :try_start_d
    invoke-static {v13, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .end local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .end local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .end local v22    # "socket":Ljava/net/Socket;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .end local p2    # "port":I
    .end local p3    # "code":Ljava/lang/String;
    .end local p4    # "clientInfo":[B
    .end local p5    # "timeoutMillis":I
    throw v2
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 92
    .end local v11    # "loopback":Ljava/net/InetAddress;
    .end local v12    # "secure":Ljavax/net/ssl/SSLSocket;
    .restart local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .restart local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .restart local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .restart local v22    # "socket":Ljava/net/Socket;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .restart local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .restart local p2    # "port":I
    .restart local p3    # "code":Ljava/lang/String;
    .restart local p4    # "clientInfo":[B
    .restart local p5    # "timeoutMillis":I
    :catch_0
    move-exception v0

    goto :goto_3

    .line 100
    .end local v22    # "socket":Ljava/net/Socket;
    .restart local v5    # "socket":Ljava/net/Socket;
    :catchall_7
    move-exception v0

    move-object/from16 v22, v5

    move-object/from16 v5, p4

    .end local v5    # "socket":Ljava/net/Socket;
    .restart local v22    # "socket":Ljava/net/Socket;
    goto :goto_4

    .line 92
    .end local v22    # "socket":Ljava/net/Socket;
    .restart local v5    # "socket":Ljava/net/Socket;
    :catch_1
    move-exception v0

    move-object/from16 v22, v5

    move-object/from16 v5, p4

    .line 93
    .end local v5    # "socket":Ljava/net/Socket;
    .local v0, "error":Ljava/io/IOException;
    .restart local v22    # "socket":Ljava/net/Socket;
    :goto_3
    :try_start_e
    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 94
    new-instance v1, Ljava/net/SocketTimeoutException;

    const-string v2, "Wireless debugging pairing timed out."

    invoke-direct {v1, v2}, Ljava/net/SocketTimeoutException;-><init>(Ljava/lang/String;)V

    move-object v2, v1

    .local v2, "$this$exchangeOverLoopback_u24lambda_u240_u243":Ljava/net/SocketTimeoutException;
    const/4 v3, 0x0

    .line 95
    .local v3, "$i$a$-apply-AndroidPairing$exchangeOverLoopback$1$2":I
    move-object v10, v0

    check-cast v10, Ljava/lang/Throwable;

    invoke-virtual {v2, v10}, Ljava/net/SocketTimeoutException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 96
    nop

    .line 94
    .end local v2    # "$this$exchangeOverLoopback_u24lambda_u240_u243":Ljava/net/SocketTimeoutException;
    .end local v3    # "$i$a$-apply-AndroidPairing$exchangeOverLoopback$1$2":I
    check-cast v1, Ljava/lang/Throwable;

    .end local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .end local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .end local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .end local v22    # "socket":Ljava/net/Socket;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .end local p2    # "port":I
    .end local p3    # "code":Ljava/lang/String;
    .end local p4    # "clientInfo":[B
    .end local p5    # "timeoutMillis":I
    throw v1

    .line 98
    .restart local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .restart local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .restart local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .restart local v22    # "socket":Ljava/net/Socket;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .restart local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .restart local p2    # "port":I
    .restart local p3    # "code":Ljava/lang/String;
    .restart local p4    # "clientInfo":[B
    .restart local p5    # "timeoutMillis":I
    :cond_3
    nop

    .end local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .end local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .end local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .end local v22    # "socket":Ljava/net/Socket;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .end local p2    # "port":I
    .end local p3    # "code":Ljava/lang/String;
    .end local p4    # "clientInfo":[B
    .end local p5    # "timeoutMillis":I
    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    .line 100
    .end local v0    # "error":Ljava/io/IOException;
    .restart local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .restart local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .restart local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .restart local v22    # "socket":Ljava/net/Socket;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .restart local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .restart local p2    # "port":I
    .restart local p3    # "code":Ljava/lang/String;
    .restart local p4    # "clientInfo":[B
    .restart local p5    # "timeoutMillis":I
    :catchall_8
    move-exception v0

    :goto_4
    const/4 v1, 0x0

    :try_start_f
    invoke-interface {v9, v1}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 101
    invoke-interface {v8}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .end local p2    # "port":I
    .end local p3    # "code":Ljava/lang/String;
    .end local p4    # "clientInfo":[B
    .end local p5    # "timeoutMillis":I
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    .line 58
    .end local v6    # "$i$a$-use-AndroidPairing$exchangeOverLoopback$1":I
    .end local v7    # "deadlineReached":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v8    # "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    .end local v9    # "deadline":Ljava/util/concurrent/ScheduledFuture;
    .end local v22    # "socket":Ljava/net/Socket;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .restart local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .restart local p2    # "port":I
    .restart local p3    # "code":Ljava/lang/String;
    .restart local p4    # "clientInfo":[B
    .restart local p5    # "timeoutMillis":I
    :catchall_9
    move-exception v0

    goto :goto_5

    :catchall_a
    move-exception v0

    move-object/from16 v5, p4

    :goto_5
    move-object v1, v0

    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .end local p2    # "port":I
    .end local p3    # "code":Ljava/lang/String;
    .end local p4    # "clientInfo":[B
    .end local p5    # "timeoutMillis":I
    :try_start_10
    throw v1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_b

    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .restart local p1    # "tls":Ljavax/net/ssl/SSLContext;
    .restart local p2    # "port":I
    .restart local p3    # "code":Ljava/lang/String;
    .restart local p4    # "clientInfo":[B
    .restart local p5    # "timeoutMillis":I
    :catchall_b
    move-exception v0

    move-object v2, v0

    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    nop

    :array_0
    .array-data 1
        0x7ft
        0x0t
        0x0t
        0x1t
    .end array-data
.end method

.method private static final exchangeOverLoopback$lambda$0$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 4
    .param p0, "task"    # Ljava/lang/Runnable;

    .line 61
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "WADB pairing deadline"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    move-object v1, v0

    .line 124
    .local v1, "$this$exchangeOverLoopback_u24lambda_u240_u240_u240":Ljava/lang/Thread;
    const/4 v2, 0x0

    .line 61
    .local v2, "$i$a$-apply-AndroidPairing$exchangeOverLoopback$1$scheduler$1$1":I
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .end local v1    # "$this$exchangeOverLoopback_u24lambda_u240_u240_u240":Ljava/lang/Thread;
    .end local v2    # "$i$a$-apply-AndroidPairing$exchangeOverLoopback$1$scheduler$1$1":I
    return-object v0
.end method

.method private static final exchangeOverLoopback$lambda$0$1(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V
    .locals 2
    .param p0, "$deadlineReached"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p1, "$socket"    # Ljava/net/Socket;

    .line 64
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 65
    sget-object v0, Lcom/trinadhthatakula/wadb/AndroidPairing;->INSTANCE:Lcom/trinadhthatakula/wadb/AndroidPairing;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 124
    .local v0, "$this$exchangeOverLoopback_u24lambda_u240_u241_u240":Lcom/trinadhthatakula/wadb/AndroidPairing;
    const/4 v1, 0x0

    .line 65
    .local v1, "$i$a$-runCatching-AndroidPairing$exchangeOverLoopback$1$deadline$1$1":I
    invoke-virtual {p1}, Ljava/net/Socket;->close()V

    .end local v0    # "$this$exchangeOverLoopback_u24lambda_u240_u241_u240":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local v1    # "$i$a$-runCatching-AndroidPairing$exchangeOverLoopback$1$deadline$1$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    :goto_0
    return-void
.end method


# virtual methods
.method public final pair(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbPairingResult;
    .locals 10
    .param p1, "port"    # I
    .param p2, "code"    # Ljava/lang/String;
    .param p3, "identityName"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "timeoutMillis"    # I

    const-string v0, "code"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "identityName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayName"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    sget-object v0, Lcom/trinadhthatakula/wadb/AdbPublicKey;->INSTANCE:Lcom/trinadhthatakula/wadb/AdbPublicKey;

    invoke-virtual {v0, p4}, Lcom/trinadhthatakula/wadb/AdbPublicKey;->validateDisplayName(Ljava/lang/String;)V

    .line 38
    nop

    .line 39
    :try_start_0
    sget-object v0, Lcom/trinadhthatakula/wadb/AdbIdentity;->Companion:Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;

    const/4 v1, 0x1

    invoke-virtual {v0, p3, v1}, Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;->load(Ljava/lang/String;Z)Lcom/trinadhthatakula/wadb/AdbIdentity;

    move-result-object v0

    .line 40
    .local v0, "identity":Lcom/trinadhthatakula/wadb/AdbIdentity;
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbIdentity;->getEntry()Ljava/security/KeyStore$PrivateKeyEntry;

    move-result-object v1

    invoke-virtual {v1}, Ljava/security/KeyStore$PrivateKeyEntry;->getCertificate()Ljava/security/cert/Certificate;

    move-result-object v1

    invoke-virtual {v1}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v1

    instance-of v2, v1, Ljava/security/interfaces/RSAPublicKey;

    if-eqz v2, :cond_0

    check-cast v1, Ljava/security/interfaces/RSAPublicKey;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 42
    .local v1, "publicKey":Ljava/security/interfaces/RSAPublicKey;
    sget-object v2, Lcom/trinadhthatakula/wadb/PairingProtocol;->INSTANCE:Lcom/trinadhthatakula/wadb/PairingProtocol;

    sget-object v3, Lcom/trinadhthatakula/wadb/AdbPublicKey;->INSTANCE:Lcom/trinadhthatakula/wadb/AdbPublicKey;

    invoke-virtual {v3, v1, p4}, Lcom/trinadhthatakula/wadb/AdbPublicKey;->encode(Ljava/security/interfaces/RSAPublicKey;Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/trinadhthatakula/wadb/PairingProtocol;->clientInfo([B)[B

    move-result-object v8

    .line 43
    .local v8, "clientInfo":[B
    sget-object v2, Lcom/trinadhthatakula/wadb/AndroidPairing$PairingPeerTrust;->INSTANCE:Lcom/trinadhthatakula/wadb/AndroidPairing$PairingPeerTrust;

    check-cast v2, Ljavax/net/ssl/X509TrustManager;

    invoke-virtual {v0, v2}, Lcom/trinadhthatakula/wadb/AdbIdentity;->tls(Ljavax/net/ssl/X509TrustManager;)Ljavax/net/ssl/SSLContext;

    move-result-object v5

    .line 45
    .local v5, "tls":Ljavax/net/ssl/SSLContext;
    move-object v4, p0

    move v6, p1

    move-object v7, p2

    move v9, p5

    invoke-direct/range {v4 .. v9}, Lcom/trinadhthatakula/wadb/AndroidPairing;->exchangeOverLoopback(Ljavax/net/ssl/SSLContext;ILjava/lang/String;[BI)Ljava/lang/String;

    move-result-object v2

    .line 46
    .local v2, "guid":Ljava/lang/String;
    new-instance v3, Lcom/trinadhthatakula/wadb/WadbPairingResult;

    invoke-direct {v3, v2}, Lcom/trinadhthatakula/wadb/WadbPairingResult;-><init>(Ljava/lang/String;)V

    return-object v3

    .line 41
    .end local v1    # "publicKey":Ljava/security/interfaces/RSAPublicKey;
    .end local v2    # "guid":Ljava/lang/String;
    .end local v5    # "tls":Ljavax/net/ssl/SSLContext;
    .end local v8    # "clientInfo":[B
    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "The WADB identity is not an RSA key."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .end local p1    # "port":I
    .end local p2    # "code":Ljava/lang/String;
    .end local p3    # "identityName":Ljava/lang/String;
    .end local p4    # "displayName":Ljava/lang/String;
    .end local p5    # "timeoutMillis":I
    throw v1
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    .end local v0    # "identity":Lcom/trinadhthatakula/wadb/AdbIdentity;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AndroidPairing;
    .restart local p1    # "port":I
    .restart local p2    # "code":Ljava/lang/String;
    .restart local p3    # "identityName":Ljava/lang/String;
    .restart local p4    # "displayName":Ljava/lang/String;
    .restart local p5    # "timeoutMillis":I
    :catch_0
    move-exception v0

    .line 48
    .local v0, "error":Ljava/security/GeneralSecurityException;
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Could not initialize WADB pairing."

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-direct {v1, v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
