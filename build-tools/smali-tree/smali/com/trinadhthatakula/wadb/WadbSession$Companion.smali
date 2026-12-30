.class public final Lcom/trinadhthatakula/wadb/WadbSession$Companion;
.super Ljava/lang/Object;
.source "WadbSession.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/trinadhthatakula/wadb/WadbSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWadbSession.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WadbSession.kt\ncom/trinadhthatakula/wadb/WadbSession$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,195:1\n1#2:196\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0080\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\tJ\u0018\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u000c\u001a\u00020\tH\u0002J\u001d\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0000\u00a2\u0006\u0002\u0008\u0016J1\u0010\u0017\u001a\u0002H\u0018\"\u0004\u0008\u0000\u0010\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\t2\u000c\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u0002H\u00180\u001dH\u0002\u00a2\u0006\u0002\u0010\u001eR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/WadbSession$Companion;",
        "",
        "<init>",
        "()V",
        "timer",
        "Ljava/util/concurrent/ScheduledThreadPoolExecutor;",
        "connect",
        "Lcom/trinadhthatakula/wadb/WadbSession;",
        "port",
        "",
        "identityName",
        "",
        "timeoutMillis",
        "verifyLocalDaemon",
        "",
        "wire",
        "Lcom/trinadhthatakula/wadb/AdbWire;",
        "writeDaemonChallenge",
        "peer",
        "Landroid/net/LocalSocket;",
        "challenge",
        "",
        "writeDaemonChallenge$wadb",
        "withDeadline",
        "T",
        "socket",
        "Ljava/net/Socket;",
        "millis",
        "operation",
        "Lkotlin/Function0;",
        "(Ljava/net/Socket;ILkotlin/jvm/functions/Function0;)Ljava/lang/Object;",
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
.method public static synthetic $r8$lambda$9FtOUzN268mewA2FeSeg8Kqb0BQ(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->withDeadline$lambda$0(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ELcm2crKzG88m0fptCtUlM7sVak(Ljava/net/Socket;IILcom/trinadhthatakula/wadb/AdbIdentity;Lkotlin/jvm/internal/Ref$ObjectRef;)Lcom/trinadhthatakula/wadb/WadbSession;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->connect$lambda$0(Ljava/net/Socket;IILcom/trinadhthatakula/wadb/AdbIdentity;Lkotlin/jvm/internal/Ref$ObjectRef;)Lcom/trinadhthatakula/wadb/WadbSession;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$icZsPXUHZ3jYXhbuM6qCF0UDisk([BLkotlin/jvm/internal/Ref$IntRef;[B[B)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->verifyLocalDaemon$lambda$0$1([BLkotlin/jvm/internal/Ref$IntRef;[B[B)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vUvo_4oi8O0HK5l7zsx2TBls564(ILandroid/net/LocalServerSocket;[B)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->verifyLocalDaemon$lambda$0$0(ILandroid/net/LocalServerSocket;[B)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$withDeadline(Lcom/trinadhthatakula/wadb/WadbSession$Companion;Ljava/net/Socket;ILkotlin/jvm/functions/Function0;)Ljava/lang/Object;
    .locals 1
    .param p0, "$this"    # Lcom/trinadhthatakula/wadb/WadbSession$Companion;
    .param p1, "socket"    # Ljava/net/Socket;
    .param p2, "millis"    # I
    .param p3, "operation"    # Lkotlin/jvm/functions/Function0;

    .line 92
    invoke-direct {p0, p1, p2, p3}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->withDeadline(Ljava/net/Socket;ILkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static final connect$lambda$0(Ljava/net/Socket;IILcom/trinadhthatakula/wadb/AdbIdentity;Lkotlin/jvm/internal/Ref$ObjectRef;)Lcom/trinadhthatakula/wadb/WadbSession;
    .locals 7
    .param p0, "$socket"    # Ljava/net/Socket;
    .param p1, "$port"    # I
    .param p2, "$timeoutMillis"    # I
    .param p3, "$identity"    # Lcom/trinadhthatakula/wadb/AdbIdentity;
    .param p4, "$secureSocket"    # Lkotlin/jvm/internal/Ref$ObjectRef;

    .line 103
    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    .line 104
    .local v0, "loopback":Ljava/net/InetAddress;
    new-instance v1, Ljava/net/InetSocketAddress;

    invoke-direct {v1, v0, p1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    check-cast v1, Ljava/net/SocketAddress;

    invoke-virtual {p0, v1, p2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 105
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 106
    new-instance v2, Lcom/trinadhthatakula/wadb/AdbWire;

    invoke-virtual {p0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "getInputStream(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    const-string v6, "getOutputStream(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v3, v5}, Lcom/trinadhthatakula/wadb/AdbWire;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-virtual {v2}, Lcom/trinadhthatakula/wadb/AdbWire;->requestTls()V

    .line 107
    sget-object v2, Lcom/trinadhthatakula/wadb/WadbSession$LocalAdbCertificate;->INSTANCE:Lcom/trinadhthatakula/wadb/WadbSession$LocalAdbCertificate;

    check-cast v2, Ljavax/net/ssl/X509TrustManager;

    invoke-virtual {p3, v2}, Lcom/trinadhthatakula/wadb/AdbIdentity;->tls(Ljavax/net/ssl/X509TrustManager;)Ljavax/net/ssl/SSLContext;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2

    .line 108
    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p0, v3, p1, v1}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object v1

    .line 107
    const-string v2, "null cannot be cast to non-null type javax.net.ssl.SSLSocket"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljavax/net/ssl/SSLSocket;

    .line 109
    .local v1, "tls":Ljavax/net/ssl/SSLSocket;
    iput-object v1, p4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 110
    const-string v2, "TLSv1.3"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljavax/net/ssl/SSLSocket;->setEnabledProtocols([Ljava/lang/String;)V

    .line 111
    invoke-virtual {v1}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 112
    new-instance v2, Lcom/trinadhthatakula/wadb/AdbWire;

    invoke-virtual {v1}, Ljavax/net/ssl/SSLSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljavax/net/ssl/SSLSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v3, v4}, Lcom/trinadhthatakula/wadb/AdbWire;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 113
    .local v2, "wire":Lcom/trinadhthatakula/wadb/AdbWire;
    invoke-virtual {v2}, Lcom/trinadhthatakula/wadb/AdbWire;->acceptConnection()V

    .line 114
    sget-object v3, Lcom/trinadhthatakula/wadb/WadbSession;->Companion:Lcom/trinadhthatakula/wadb/WadbSession$Companion;

    invoke-direct {v3, v2, p2}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->verifyLocalDaemon(Lcom/trinadhthatakula/wadb/AdbWire;I)V

    .line 115
    new-instance v3, Lcom/trinadhthatakula/wadb/WadbSession;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v1, v2, v4}, Lcom/trinadhthatakula/wadb/WadbSession;-><init>(Ljava/net/Socket;Ljavax/net/ssl/SSLSocket;Lcom/trinadhthatakula/wadb/AdbWire;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    nop

    :array_0
    .array-data 1
        0x7ft
        0x0t
        0x0t
        0x1t
    .end array-data
.end method

.method private final verifyLocalDaemon(Lcom/trinadhthatakula/wadb/AdbWire;I)V
    .locals 15
    .param p1, "wire"    # Lcom/trinadhthatakula/wadb/AdbWire;
    .param p2, "timeoutMillis"    # I

    .line 129
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "wadb-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 130
    .local v1, "name":Ljava/lang/String;
    const/16 v0, 0x20

    new-array v0, v0, [B

    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    move-object v3, v0

    .line 196
    .local v3, "p0":[B
    const/4 v4, 0x0

    .line 130
    .local v4, "$i$a$-also-WadbSession$Companion$verifyLocalDaemon$challenge$1":I
    invoke-virtual {v2, v3}, Ljava/security/SecureRandom;->nextBytes([B)V

    .end local v3    # "p0":[B
    .end local v4    # "$i$a$-also-WadbSession$Companion$verifyLocalDaemon$challenge$1":I
    move-object v2, v0

    .line 131
    .local v2, "challenge":[B
    array-length v0, v2

    new-array v3, v0, [B

    .line 132
    .local v3, "response":[B
    new-instance v0, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    move-object v4, v0

    .line 133
    .local v4, "received":Lkotlin/jvm/internal/Ref$IntRef;
    new-instance v0, Landroid/net/LocalServerSocket;

    invoke-direct {v0, v1}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V

    move-object v5, v0

    check-cast v5, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v5

    check-cast v0, Landroid/net/LocalServerSocket;

    .local v0, "server":Landroid/net/LocalServerSocket;
    const/4 v6, 0x0

    .line 134
    .local v6, "$i$a$-use-WadbSession$Companion$verifyLocalDaemon$1":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "localabstract:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v11, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move/from16 v7, p2

    :try_start_1
    invoke-direct {v11, v7, v0, v2}, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda0;-><init>(ILandroid/net/LocalServerSocket;[B)V

    new-instance v12, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v12, v2, v4, v3}, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda1;-><init>([BLkotlin/jvm/internal/Ref$IntRef;[B)V

    const/4 v13, 0x2

    const/4 v14, 0x0

    const/4 v10, 0x0

    move-object/from16 v8, p1

    invoke-static/range {v8 .. v14}, Lcom/trinadhthatakula/wadb/AdbWire;->readService$default(Lcom/trinadhthatakula/wadb/AdbWire;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    .line 151
    nop

    .end local v0    # "server":Landroid/net/LocalServerSocket;
    .end local v6    # "$i$a$-use-WadbSession$Companion$verifyLocalDaemon$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 133
    const/4 v0, 0x0

    invoke-static {v5, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 152
    iget v0, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    array-length v5, v2

    if-ne v0, v5, :cond_1

    .line 153
    invoke-static {v2, v3}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 154
    return-void

    .line 153
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v5, "Invalid local daemon response."

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 152
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v5, "Incomplete local daemon response."

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 133
    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move/from16 v7, p2

    :goto_0
    move-object v6, v0

    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "challenge":[B
    .end local v3    # "response":[B
    .end local v4    # "received":Lkotlin/jvm/internal/Ref$IntRef;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/WadbSession$Companion;
    .end local p1    # "wire":Lcom/trinadhthatakula/wadb/AdbWire;
    .end local p2    # "timeoutMillis":I
    :try_start_2
    throw v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .restart local v1    # "name":Ljava/lang/String;
    .restart local v2    # "challenge":[B
    .restart local v3    # "response":[B
    .restart local v4    # "received":Lkotlin/jvm/internal/Ref$IntRef;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/WadbSession$Companion;
    .restart local p1    # "wire":Lcom/trinadhthatakula/wadb/AdbWire;
    .restart local p2    # "timeoutMillis":I
    :catchall_2
    move-exception v0

    move-object v8, v0

    invoke-static {v5, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v8
.end method

.method private static final verifyLocalDaemon$lambda$0$0(ILandroid/net/LocalServerSocket;[B)Lkotlin/Unit;
    .locals 5
    .param p0, "$timeoutMillis"    # I
    .param p1, "$server"    # Landroid/net/LocalServerSocket;
    .param p2, "$challenge"    # [B

    .line 135
    const-string v0, "Could not verify the local debugging service."

    new-instance v1, Landroid/system/StructPollfd;

    invoke-direct {v1}, Landroid/system/StructPollfd;-><init>()V

    move-object v2, v1

    .local v2, "$this$verifyLocalDaemon_u24lambda_u240_u240_u240":Landroid/system/StructPollfd;
    const/4 v3, 0x0

    .line 136
    .local v3, "$i$a$-apply-WadbSession$Companion$verifyLocalDaemon$1$1$poll$1":I
    invoke-virtual {p1}, Landroid/net/LocalServerSocket;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    iput-object v4, v2, Landroid/system/StructPollfd;->fd:Ljava/io/FileDescriptor;

    .line 137
    sget v4, Landroid/system/OsConstants;->POLLIN:I

    int-to-short v4, v4

    iput-short v4, v2, Landroid/system/StructPollfd;->events:S

    .line 138
    nop

    .line 135
    .end local v2    # "$this$verifyLocalDaemon_u24lambda_u240_u240_u240":Landroid/system/StructPollfd;
    .end local v3    # "$i$a$-apply-WadbSession$Companion$verifyLocalDaemon$1$1$poll$1":I
    nop

    .line 139
    .local v1, "poll":Landroid/system/StructPollfd;
    nop

    .line 140
    :try_start_0
    filled-new-array {v1}, [Landroid/system/StructPollfd;

    move-result-object v2

    const/16 v3, 0x7d0

    invoke-static {v3, p0}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Landroid/system/Os;->poll([Landroid/system/StructPollfd;I)I

    move-result v2
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v2, :cond_0

    .line 145
    invoke-virtual {p1}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v0

    check-cast v0, Ljava/io/Closeable;

    :try_start_1
    move-object v2, v0

    check-cast v2, Landroid/net/LocalSocket;

    .line 196
    .local v2, "peer":Landroid/net/LocalSocket;
    const/4 v3, 0x0

    .line 145
    .local v3, "$i$a$-use-WadbSession$Companion$verifyLocalDaemon$1$1$1":I
    sget-object v4, Lcom/trinadhthatakula/wadb/WadbSession;->Companion:Lcom/trinadhthatakula/wadb/WadbSession$Companion;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4, v2, p2}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->writeDaemonChallenge$wadb(Landroid/net/LocalSocket;[B)V

    .end local v2    # "peer":Landroid/net/LocalSocket;
    .end local v3    # "$i$a$-use-WadbSession$Companion$verifyLocalDaemon$1$1$1":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 146
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 145
    :catchall_0
    move-exception v2

    .end local v1    # "poll":Landroid/system/StructPollfd;
    .end local p0    # "$timeoutMillis":I
    .end local p1    # "$server":Landroid/net/LocalServerSocket;
    .end local p2    # "$challenge":[B
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .restart local v1    # "poll":Landroid/system/StructPollfd;
    .restart local p0    # "$timeoutMillis":I
    .restart local p1    # "$server":Landroid/net/LocalServerSocket;
    .restart local p2    # "$challenge":[B
    :catchall_1
    move-exception v3

    invoke-static {v0, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3

    .line 141
    :cond_0
    :try_start_3
    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v1    # "poll":Landroid/system/StructPollfd;
    .end local p0    # "$timeoutMillis":I
    .end local p1    # "$server":Landroid/net/LocalServerSocket;
    .end local p2    # "$challenge":[B
    throw v2
    :try_end_3
    .catch Landroid/system/ErrnoException; {:try_start_3 .. :try_end_3} :catch_0

    .line 142
    .restart local v1    # "poll":Landroid/system/StructPollfd;
    .restart local p0    # "$timeoutMillis":I
    .restart local p1    # "$server":Landroid/net/LocalServerSocket;
    .restart local p2    # "$challenge":[B
    :catch_0
    move-exception v2

    .line 143
    .local v2, "error":Landroid/system/ErrnoException;
    new-instance v3, Ljava/io/IOException;

    move-object v4, v2

    check-cast v4, Ljava/lang/Throwable;

    invoke-direct {v3, v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private static final verifyLocalDaemon$lambda$0$1([BLkotlin/jvm/internal/Ref$IntRef;[B[B)Lkotlin/Unit;
    .locals 9
    .param p0, "$challenge"    # [B
    .param p1, "$received"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p2, "$response"    # [B
    .param p3, "bytes"    # [B

    const-string v0, "bytes"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 147
    array-length v0, p3

    array-length v1, p0

    iget v2, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_0

    .line 148
    iget v4, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p3

    move-object v3, p2

    invoke-static/range {v2 .. v8}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 149
    iget v0, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    array-length v1, p3

    add-int/2addr v0, v1

    iput v0, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 150
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 147
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid local daemon response."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final withDeadline(Ljava/net/Socket;ILkotlin/jvm/functions/Function0;)Ljava/lang/Object;
    .locals 8
    .param p1, "socket"    # Ljava/net/Socket;
    .param p2, "millis"    # I
    .param p3, "operation"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/net/Socket;",
            "I",
            "Lkotlin/jvm/functions/Function0<",
            "+TT;>;)TT;"
        }
    .end annotation

    .line 165
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 166
    .local v0, "expired":Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Lcom/trinadhthatakula/wadb/WadbSession;->access$getTimer$cp()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v1

    new-instance v2, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0, p1}, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda2;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V

    .line 169
    int-to-long v3, p2

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 166
    invoke-virtual {v1, v2, v3, v4, v5}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v1

    .line 170
    .local v1, "task":Ljava/util/concurrent/ScheduledFuture;
    nop

    .line 171
    const/4 v2, 0x0

    :try_start_0
    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 176
    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 171
    return-object v3

    .line 176
    :catchall_0
    move-exception v3

    goto :goto_0

    .line 172
    :catch_0
    move-exception v3

    .line 173
    .local v3, "error":Ljava/io/IOException;
    :try_start_1
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/net/SocketTimeoutException;

    const-string v5, "ADB operation timed out."

    invoke-direct {v4, v5}, Ljava/net/SocketTimeoutException;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    .line 196
    .local v5, "$this$withDeadline_u24lambda_u241":Ljava/net/SocketTimeoutException;
    const/4 v6, 0x0

    .line 173
    .local v6, "$i$a$-apply-WadbSession$Companion$withDeadline$1":I
    move-object v7, v3

    check-cast v7, Ljava/lang/Throwable;

    invoke-virtual {v5, v7}, Ljava/net/SocketTimeoutException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .end local v5    # "$this$withDeadline_u24lambda_u241":Ljava/net/SocketTimeoutException;
    .end local v6    # "$i$a$-apply-WadbSession$Companion$withDeadline$1":I
    check-cast v4, Ljava/lang/Throwable;

    .end local v0    # "expired":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v1    # "task":Ljava/util/concurrent/ScheduledFuture;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/WadbSession$Companion;
    .end local p1    # "socket":Ljava/net/Socket;
    .end local p2    # "millis":I
    .end local p3    # "operation":Lkotlin/jvm/functions/Function0;
    throw v4

    .line 174
    .restart local v0    # "expired":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v1    # "task":Ljava/util/concurrent/ScheduledFuture;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/WadbSession$Companion;
    .restart local p1    # "socket":Ljava/net/Socket;
    .restart local p2    # "millis":I
    .restart local p3    # "operation":Lkotlin/jvm/functions/Function0;
    :cond_0
    nop

    .end local v0    # "expired":Ljava/util/concurrent/atomic/AtomicBoolean;
    .end local v1    # "task":Ljava/util/concurrent/ScheduledFuture;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/WadbSession$Companion;
    .end local p1    # "socket":Ljava/net/Socket;
    .end local p2    # "millis":I
    .end local p3    # "operation":Lkotlin/jvm/functions/Function0;
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 176
    .end local v3    # "error":Ljava/io/IOException;
    .restart local v0    # "expired":Ljava/util/concurrent/atomic/AtomicBoolean;
    .restart local v1    # "task":Ljava/util/concurrent/ScheduledFuture;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/WadbSession$Companion;
    .restart local p1    # "socket":Ljava/net/Socket;
    .restart local p2    # "millis":I
    .restart local p3    # "operation":Lkotlin/jvm/functions/Function0;
    :goto_0
    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    throw v3
.end method

.method private static final withDeadline$lambda$0(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V
    .locals 2
    .param p0, "$expired"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p1, "$socket"    # Ljava/net/Socket;

    .line 167
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 168
    sget-object v0, Lcom/trinadhthatakula/wadb/WadbSession;->Companion:Lcom/trinadhthatakula/wadb/WadbSession$Companion;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 196
    .local v0, "$this$withDeadline_u24lambda_u240_u240":Lcom/trinadhthatakula/wadb/WadbSession$Companion;
    const/4 v1, 0x0

    .line 168
    .local v1, "$i$a$-runCatching-WadbSession$Companion$withDeadline$task$1$1":I
    invoke-virtual {p1}, Ljava/net/Socket;->close()V

    .end local v0    # "$this$withDeadline_u24lambda_u240_u240":Lcom/trinadhthatakula/wadb/WadbSession$Companion;
    .end local v1    # "$i$a$-runCatching-WadbSession$Companion$withDeadline$task$1$1":I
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

    .line 169
    :goto_0
    return-void
.end method


# virtual methods
.method public final connect(ILjava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbSession;
    .locals 9
    .param p1, "port"    # I
    .param p2, "identityName"    # Ljava/lang/String;
    .param p3, "timeoutMillis"    # I

    const-string v0, "identityName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 99
    .local v0, "socket":Ljava/net/Socket;
    new-instance v1, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    move-object v7, v1

    .line 100
    .local v7, "secureSocket":Lkotlin/jvm/internal/Ref$ObjectRef;
    nop

    .line 101
    :try_start_0
    sget-object v1, Lcom/trinadhthatakula/wadb/AdbIdentity;->Companion:Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;

    const/4 v2, 0x0

    invoke-virtual {v1, p2, v2}, Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;->load(Ljava/lang/String;Z)Lcom/trinadhthatakula/wadb/AdbIdentity;

    move-result-object v5

    .line 102
    .local v5, "identity":Lcom/trinadhthatakula/wadb/AdbIdentity;
    new-instance v8, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;

    move-object v1, v8

    move-object v2, v0

    move v3, p1

    move v4, p3

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;-><init>(Ljava/net/Socket;IILcom/trinadhthatakula/wadb/AdbIdentity;Lkotlin/jvm/internal/Ref$ObjectRef;)V

    invoke-direct {p0, v0, p3, v8}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->withDeadline(Ljava/net/Socket;ILkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/trinadhthatakula/wadb/WadbSession;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 117
    .end local v5    # "identity":Lcom/trinadhthatakula/wadb/AdbIdentity;
    :catch_0
    move-exception v1

    .line 118
    .local v1, "error":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    .line 119
    iget-object v2, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Ljavax/net/ssl/SSLSocket;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocket;->close()V

    .line 120
    :cond_0
    instance-of v2, v1, Ljava/security/GeneralSecurityException;

    if-eqz v2, :cond_1

    new-instance v2, Ljava/io/IOException;

    const-string v3, "Could not use the paired identity."

    move-object v4, v1

    check-cast v4, Ljava/lang/Throwable;

    invoke-direct {v2, v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 121
    :cond_1
    throw v1
.end method

.method public final writeDaemonChallenge$wadb(Landroid/net/LocalSocket;[B)V
    .locals 3
    .param p1, "peer"    # Landroid/net/LocalSocket;
    .param p2, "challenge"    # [B

    const-string v0, "peer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "challenge"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    invoke-virtual {p1}, Landroid/net/LocalSocket;->getPeerCredentials()Landroid/net/Credentials;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Credentials;->getUid()I

    move-result v0

    .line 158
    .local v0, "uid":I
    const/16 v1, 0x7d0

    if-eq v0, v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 159
    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "The local endpoint is not the Android debugging daemon."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 161
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 162
    return-void
.end method
