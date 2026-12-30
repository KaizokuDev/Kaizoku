.class public final Lcom/trinadhthatakula/wadb/WadbSession;
.super Ljava/lang/Object;
.source "WadbSession.kt"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/trinadhthatakula/wadb/WadbSession$Companion;,
        Lcom/trinadhthatakula/wadb/WadbSession$LocalAdbCertificate;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWadbSession.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WadbSession.kt\ncom/trinadhthatakula/wadb/WadbSession\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,195:1\n1#2:196\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 \u00162\u00020\u0001:\u0002\u0016\u0017B!\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0012\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000fH\u0007J\u001a\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000fH\u0007J\u0008\u0010\u0014\u001a\u00020\u0015H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/WadbSession;",
        "Ljava/io/Closeable;",
        "transport",
        "Ljava/net/Socket;",
        "tls",
        "Ljavax/net/ssl/SSLSocket;",
        "wire",
        "Lcom/trinadhthatakula/wadb/AdbWire;",
        "<init>",
        "(Ljava/net/Socket;Ljavax/net/ssl/SSLSocket;Lcom/trinadhthatakula/wadb/AdbWire;)V",
        "terminalOpened",
        "",
        "openTerminal",
        "Lcom/trinadhthatakula/wadb/WadbTerminal;",
        "timeoutMillis",
        "",
        "shell",
        "Lcom/trinadhthatakula/wadb/WadbShellResult;",
        "command",
        "",
        "close",
        "",
        "Companion",
        "LocalAdbCertificate",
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
.field public static final Companion:Lcom/trinadhthatakula/wadb/WadbSession$Companion;

.field private static final timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;


# instance fields
.field private terminalOpened:Z

.field private final tls:Ljavax/net/ssl/SSLSocket;

.field private final transport:Ljava/net/Socket;

.field private final wire:Lcom/trinadhthatakula/wadb/AdbWire;


# direct methods
.method public static synthetic $r8$lambda$Cig4XHwCorCsM3bf7HzjwejsWNw(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    invoke-static {p0}, Lcom/trinadhthatakula/wadb/WadbSession;->timer$lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$emzHU1tlmLKA1HQm2YG6ZE6jJWA(Lcom/trinadhthatakula/wadb/WadbSession;)Lcom/trinadhthatakula/wadb/WadbTerminal;
    .locals 0

    invoke-static {p0}, Lcom/trinadhthatakula/wadb/WadbSession;->openTerminal$lambda$1(Lcom/trinadhthatakula/wadb/WadbSession;)Lcom/trinadhthatakula/wadb/WadbTerminal;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$loUnR_1enYh_049yrxwF51KD91k(Lcom/trinadhthatakula/wadb/WadbSession;Ljava/lang/String;)Lcom/trinadhthatakula/wadb/WadbShellResult;
    .locals 0

    invoke-static {p0, p1}, Lcom/trinadhthatakula/wadb/WadbSession;->shell$lambda$2(Lcom/trinadhthatakula/wadb/WadbSession;Ljava/lang/String;)Lcom/trinadhthatakula/wadb/WadbShellResult;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/trinadhthatakula/wadb/WadbSession$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/trinadhthatakula/wadb/WadbSession;->Companion:Lcom/trinadhthatakula/wadb/WadbSession$Companion;

    .line 95
    nop

    .line 93
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v1, Lcom/trinadhthatakula/wadb/WadbSession$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/trinadhthatakula/wadb/WadbSession$$ExternalSyntheticLambda2;-><init>()V

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    .line 95
    move-object v1, v0

    .line 196
    .local v1, "$this$timer_u24lambda_u241":Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    const/4 v3, 0x0

    .line 95
    .local v3, "$i$a$-apply-WadbSession$Companion$timer$2":I
    invoke-virtual {v1, v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->setRemoveOnCancelPolicy(Z)V

    .end local v1    # "$this$timer_u24lambda_u241":Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .end local v3    # "$i$a$-apply-WadbSession$Companion$timer$2":I
    sput-object v0, Lcom/trinadhthatakula/wadb/WadbSession;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-void
.end method

.method private constructor <init>(Ljava/net/Socket;Ljavax/net/ssl/SSLSocket;Lcom/trinadhthatakula/wadb/AdbWire;)V
    .locals 0
    .param p1, "transport"    # Ljava/net/Socket;
    .param p2, "tls"    # Ljavax/net/ssl/SSLSocket;
    .param p3, "wire"    # Lcom/trinadhthatakula/wadb/AdbWire;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/trinadhthatakula/wadb/WadbSession;->transport:Ljava/net/Socket;

    .line 33
    iput-object p2, p0, Lcom/trinadhthatakula/wadb/WadbSession;->tls:Ljavax/net/ssl/SSLSocket;

    .line 34
    iput-object p3, p0, Lcom/trinadhthatakula/wadb/WadbSession;->wire:Lcom/trinadhthatakula/wadb/AdbWire;

    .line 31
    return-void
.end method

.method public synthetic constructor <init>(Ljava/net/Socket;Ljavax/net/ssl/SSLSocket;Lcom/trinadhthatakula/wadb/AdbWire;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/trinadhthatakula/wadb/WadbSession;-><init>(Ljava/net/Socket;Ljavax/net/ssl/SSLSocket;Lcom/trinadhthatakula/wadb/AdbWire;)V

    return-void
.end method

.method public static final synthetic access$getTimer$cp()Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .locals 1

    .line 30
    sget-object v0, Lcom/trinadhthatakula/wadb/WadbSession;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object v0
.end method

.method public static synthetic openTerminal$default(Lcom/trinadhthatakula/wadb/WadbSession;IILjava/lang/Object;)Lcom/trinadhthatakula/wadb/WadbTerminal;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/16 p1, 0x2710

    :cond_0
    invoke-virtual {p0, p1}, Lcom/trinadhthatakula/wadb/WadbSession;->openTerminal(I)Lcom/trinadhthatakula/wadb/WadbTerminal;

    move-result-object p0

    return-object p0
.end method

.method private static final openTerminal$lambda$1(Lcom/trinadhthatakula/wadb/WadbSession;)Lcom/trinadhthatakula/wadb/WadbTerminal;
    .locals 3
    .param p0, "this$0"    # Lcom/trinadhthatakula/wadb/WadbSession;

    .line 51
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbSession;->wire:Lcom/trinadhthatakula/wadb/AdbWire;

    const-string v1, "shell,pty,TERM=dumb:"

    invoke-virtual {v0, v1}, Lcom/trinadhthatakula/wadb/AdbWire;->openStream(Ljava/lang/String;)Lcom/trinadhthatakula/wadb/AdbWire$Stream;

    move-result-object v0

    .line 52
    .local v0, "stream":Lcom/trinadhthatakula/wadb/AdbWire$Stream;
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/trinadhthatakula/wadb/WadbSession;->terminalOpened:Z

    .line 53
    new-instance v1, Lcom/trinadhthatakula/wadb/WadbTerminal;

    iget-object v2, p0, Lcom/trinadhthatakula/wadb/WadbSession;->wire:Lcom/trinadhthatakula/wadb/AdbWire;

    invoke-direct {v1, p0, v2, v0}, Lcom/trinadhthatakula/wadb/WadbTerminal;-><init>(Lcom/trinadhthatakula/wadb/WadbSession;Lcom/trinadhthatakula/wadb/AdbWire;Lcom/trinadhthatakula/wadb/AdbWire$Stream;)V

    return-object v1
.end method

.method public static synthetic shell$default(Lcom/trinadhthatakula/wadb/WadbSession;Ljava/lang/String;IILjava/lang/Object;)Lcom/trinadhthatakula/wadb/WadbShellResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/16 p2, 0x3a98

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/trinadhthatakula/wadb/WadbSession;->shell(Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbShellResult;

    move-result-object p0

    return-object p0
.end method

.method private static final shell$lambda$2(Lcom/trinadhthatakula/wadb/WadbSession;Ljava/lang/String;)Lcom/trinadhthatakula/wadb/WadbShellResult;
    .locals 8
    .param p0, "this$0"    # Lcom/trinadhthatakula/wadb/WadbSession;
    .param p1, "$command"    # Ljava/lang/String;

    .line 74
    new-instance v0, Lcom/trinadhthatakula/wadb/ShellOutput;

    const/high16 v1, 0x100000

    invoke-direct {v0, v1}, Lcom/trinadhthatakula/wadb/ShellOutput;-><init>(I)V

    .line 75
    .local v0, "output":Lcom/trinadhthatakula/wadb/ShellOutput;
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/WadbSession;->wire:Lcom/trinadhthatakula/wadb/AdbWire;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "shell,v2,raw:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/trinadhthatakula/wadb/WadbSession$shell$3$1;

    invoke-direct {v3, v0}, Lcom/trinadhthatakula/wadb/WadbSession$shell$3$1;-><init>(Ljava/lang/Object;)V

    move-object v5, v3

    check-cast v5, Lkotlin/jvm/functions/Function1;

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static/range {v1 .. v7}, Lcom/trinadhthatakula/wadb/AdbWire;->readService$default(Lcom/trinadhthatakula/wadb/AdbWire;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    .line 76
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/ShellOutput;->result()Lcom/trinadhthatakula/wadb/WadbShellResult;

    move-result-object v1

    return-object v1
.end method

.method private static final timer$lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 4
    .param p0, "task"    # Ljava/lang/Runnable;

    .line 94
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "WADB I/O deadline"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    move-object v1, v0

    .line 196
    .local v1, "$this$timer_u24lambda_u240_u240":Ljava/lang/Thread;
    const/4 v2, 0x0

    .line 94
    .local v2, "$i$a$-apply-WadbSession$Companion$timer$1$1":I
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .end local v1    # "$this$timer_u24lambda_u240_u240":Ljava/lang/Thread;
    .end local v2    # "$i$a$-apply-WadbSession$Companion$timer$1$1":I
    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 85
    nop

    .line 86
    :try_start_0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbSession;->transport:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbSession;->tls:Ljavax/net/ssl/SSLSocket;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->close()V

    .line 89
    nop

    .line 90
    return-void

    .line 88
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/WadbSession;->tls:Ljavax/net/ssl/SSLSocket;

    invoke-virtual {v1}, Ljavax/net/ssl/SSLSocket;->close()V

    throw v0
.end method

.method public final openTerminal()Lcom/trinadhthatakula/wadb/WadbTerminal;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/trinadhthatakula/wadb/WadbSession;->openTerminal$default(Lcom/trinadhthatakula/wadb/WadbSession;IILjava/lang/Object;)Lcom/trinadhthatakula/wadb/WadbTerminal;

    move-result-object v0

    return-object v0
.end method

.method public final declared-synchronized openTerminal(I)Lcom/trinadhthatakula/wadb/WadbTerminal;
    .locals 3
    .param p1, "timeoutMillis"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 46
    const/4 v0, 0x1

    if-lez p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_3

    .line 47
    :try_start_0
    iget-boolean v1, p0, Lcom/trinadhthatakula/wadb/WadbSession;->terminalOpened:Z

    xor-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 48
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbSession;->transport:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_1

    .line 49
    nop

    .line 50
    :try_start_1
    sget-object v0, Lcom/trinadhthatakula/wadb/WadbSession;->Companion:Lcom/trinadhthatakula/wadb/WadbSession$Companion;

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/WadbSession;->transport:Ljava/net/Socket;

    new-instance v2, Lcom/trinadhthatakula/wadb/WadbSession$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/trinadhthatakula/wadb/WadbSession$$ExternalSyntheticLambda0;-><init>(Lcom/trinadhthatakula/wadb/WadbSession;)V

    invoke-static {v0, v1, p1, v2}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->access$withDeadline(Lcom/trinadhthatakula/wadb/WadbSession$Companion;Ljava/net/Socket;ILkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/trinadhthatakula/wadb/WadbTerminal;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 49
    monitor-exit p0

    return-object v0

    .line 55
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/WadbSession;
    :catch_0
    move-exception v0

    .line 56
    .local v0, "error":Ljava/io/IOException;
    :try_start_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    .line 196
    .local v1, "$this$openTerminal_u24lambda_u242":Lcom/trinadhthatakula/wadb/WadbSession;
    const/4 v2, 0x0

    .line 56
    .local v2, "$i$a$-runCatching-WadbSession$openTerminal$3":I
    invoke-virtual {v1}, Lcom/trinadhthatakula/wadb/WadbSession;->close()V

    .end local v1    # "$this$openTerminal_u24lambda_u242":Lcom/trinadhthatakula/wadb/WadbSession;
    .end local v2    # "$i$a$-runCatching-WadbSession$openTerminal$3":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_3
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    :goto_1
    throw v0

    .line 48
    .end local v0    # "error":Ljava/io/IOException;
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Shell connection is closed."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 196
    :cond_2
    const/4 v0, 0x0

    .line 47
    .local v0, "$i$a$-check-WadbSession$openTerminal$1":I
    const-string v1, "The session already has an interactive terminal."

    .end local v0    # "$i$a$-check-WadbSession$openTerminal$1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 45
    .end local p1    # "timeoutMillis":I
    :catchall_1
    move-exception p1

    goto :goto_2

    .line 46
    .restart local p1    # "timeoutMillis":I
    :cond_3
    const-string v0, "Failed requirement."

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 45
    .end local p1    # "timeoutMillis":I
    :goto_2
    monitor-exit p0

    throw p1
.end method

.method public final shell(Ljava/lang/String;)Lcom/trinadhthatakula/wadb/WadbShellResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "command"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/trinadhthatakula/wadb/WadbSession;->shell$default(Lcom/trinadhthatakula/wadb/WadbSession;Ljava/lang/String;IILjava/lang/Object;)Lcom/trinadhthatakula/wadb/WadbShellResult;

    move-result-object v0

    return-object v0
.end method

.method public final declared-synchronized shell(Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbShellResult;
    .locals 5
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "timeoutMillis"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    const-string v0, "command"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v2, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v3, "getBytes(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v0, v0

    const/16 v3, 0xfa0

    if-gt v0, v3, :cond_0

    move v0, v1

    goto :goto_0

    .end local p0    # "this":Lcom/trinadhthatakula/wadb/WadbSession;
    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_5

    .line 69
    if-lez p2, :cond_1

    move v2, v1

    :cond_1
    if-eqz v2, :cond_4

    .line 70
    iget-boolean v0, p0, Lcom/trinadhthatakula/wadb/WadbSession;->terminalOpened:Z

    xor-int/2addr v0, v1

    if-eqz v0, :cond_3

    .line 71
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbSession;->transport:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_2

    .line 72
    nop

    .line 73
    :try_start_1
    sget-object v0, Lcom/trinadhthatakula/wadb/WadbSession;->Companion:Lcom/trinadhthatakula/wadb/WadbSession$Companion;

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/WadbSession;->transport:Ljava/net/Socket;

    new-instance v2, Lcom/trinadhthatakula/wadb/WadbSession$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1}, Lcom/trinadhthatakula/wadb/WadbSession$$ExternalSyntheticLambda1;-><init>(Lcom/trinadhthatakula/wadb/WadbSession;Ljava/lang/String;)V

    invoke-static {v0, v1, p2, v2}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->access$withDeadline(Lcom/trinadhthatakula/wadb/WadbSession$Companion;Ljava/net/Socket;ILkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/trinadhthatakula/wadb/WadbShellResult;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-object v0

    .line 78
    :catch_0
    move-exception v0

    .line 79
    .local v0, "error":Ljava/io/IOException;
    :try_start_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    .line 196
    .local v1, "$this$shell_u24lambda_u243":Lcom/trinadhthatakula/wadb/WadbSession;
    const/4 v2, 0x0

    .line 79
    .local v2, "$i$a$-runCatching-WadbSession$shell$4":I
    invoke-virtual {v1}, Lcom/trinadhthatakula/wadb/WadbSession;->close()V

    .end local v1    # "$this$shell_u24lambda_u243":Lcom/trinadhthatakula/wadb/WadbSession;
    .end local v2    # "$i$a$-runCatching-WadbSession$shell$4":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_3
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    :goto_1
    throw v0

    .line 71
    .end local v0    # "error":Ljava/io/IOException;
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Shell connection is closed."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 196
    :cond_3
    const/4 v0, 0x0

    .line 70
    .local v0, "$i$a$-check-WadbSession$shell$2":I
    const-string v1, "Use the open terminal to send commands."

    .end local v0    # "$i$a$-check-WadbSession$shell$2":I
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 69
    :cond_4
    const-string v0, "Failed requirement."

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 66
    :cond_5
    const/4 v0, 0x0

    .line 67
    .local v0, "$i$a$-require-WadbSession$shell$1":I
    const-string v1, "Enter a command of at most 4000 UTF-8 bytes without NUL characters."

    .line 66
    .end local v0    # "$i$a$-require-WadbSession$shell$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 65
    .end local p1    # "command":Ljava/lang/String;
    .end local p2    # "timeoutMillis":I
    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method
