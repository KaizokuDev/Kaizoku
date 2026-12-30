.class final Lcom/kaizo/lol/Adb;
.super Ljava/lang/Object;
.source "Adb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kaizo/lol/Adb$Watcher;,
        Lcom/kaizo/lol/Adb$Done;
    }
.end annotation


# static fields
.field private static final CONNECT_RETRY_MS:J = 0x1f4L

.field static final DISPLAY_NAME:Ljava/lang/String; = "Kaizoku"

.field static final IDENTITY:Ljava/lang/String; = "groot"

.field private static final MAIN:Landroid/os/Handler;

.field private static final NET:Ljava/util/concurrent/ExecutorService;

.field private static app:Landroid/content/Context;

.field private static volatile connecting:Z

.field private static volatile connectionPort:Ljava/lang/Integer;

.field private static volatile connectionWanted:Z

.field private static connectionWatch:Ljava/io/Closeable;

.field private static final generation:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static volatile pairingPort:Ljava/lang/Integer;

.field private static pairingWatch:Ljava/io/Closeable;

.field private static volatile session:Lcom/trinadhthatakula/wadb/WadbSession;

.field private static volatile watcher:Lcom/kaizo/lol/Adb$Watcher;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    .line 54
    new-instance v0, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda18;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/kaizo/lol/Adb;->NET:Ljava/util/concurrent/ExecutorService;

    .line 70
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lcom/kaizo/lol/Adb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    return-void
.end method

.method static close()V
    .locals 2

    .line 350
    sget-object v0, Lcom/kaizo/lol/Adb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 351
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopPairingWatch()V

    .line 352
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopConnectionWatch()V

    .line 353
    sget-object v0, Lcom/kaizo/lol/Adb;->session:Lcom/trinadhthatakula/wadb/WadbSession;

    .line 354
    const/4 v1, 0x0

    sput-object v1, Lcom/kaizo/lol/Adb;->session:Lcom/trinadhthatakula/wadb/WadbSession;

    .line 355
    invoke-static {v0}, Lcom/kaizo/lol/Adb;->closeQuietly(Ljava/io/Closeable;)V

    .line 356
    return-void
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .locals 0

    .line 370
    if-eqz p0, :cond_0

    .line 372
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 374
    goto :goto_0

    .line 373
    :catch_0
    move-exception p0

    .line 376
    :cond_0
    :goto_0
    return-void
.end method

.method private static connect(I)V
    .locals 3

    .line 257
    const-class v0, Lcom/kaizo/lol/Adb;

    monitor-enter v0

    .line 259
    :try_start_0
    sget-boolean v1, Lcom/kaizo/lol/Adb;->connecting:Z

    if-nez v1, :cond_1

    sget-object v1, Lcom/kaizo/lol/Adb;->session:Lcom/trinadhthatakula/wadb/WadbSession;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 262
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lcom/kaizo/lol/Adb;->connecting:Z

    .line 263
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 264
    sget-object v0, Lcom/kaizo/lol/Adb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 265
    sget-object v1, Lcom/kaizo/lol/Adb;->NET:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda3;-><init>(II)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 291
    return-void

    .line 260
    :cond_1
    :goto_0
    :try_start_1
    monitor-exit v0

    return-void

    .line 263
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static connected()Z
    .locals 1

    .line 98
    sget-object v0, Lcom/kaizo/lol/Adb;->session:Lcom/trinadhthatakula/wadb/WadbSession;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static ensureConnected(J)Z
    .locals 4

    .line 305
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 306
    return v1

    .line 308
    :cond_0
    invoke-static {}, Lcom/kaizo/lol/Adb;->hasIdentity()Z

    move-result v0

    if-nez v0, :cond_1

    .line 309
    const/4 p0, 0x0

    return p0

    .line 311
    :cond_1
    invoke-static {}, Lcom/kaizo/lol/Adb;->startConnectionWatch()V

    .line 312
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    add-long/2addr v2, p0

    .line 313
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    cmp-long p0, p0, v2

    if-gez p0, :cond_3

    .line 314
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 315
    return v1

    .line 318
    :cond_2
    const-wide/16 p0, 0x64

    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 322
    goto :goto_0

    .line 319
    :catch_0
    move-exception p0

    .line 320
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 321
    nop

    .line 324
    :cond_3
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result p0

    return p0
.end method

.method static forgetIdentity()V
    .locals 2

    .line 183
    sget-object v0, Lcom/kaizo/lol/Adb;->NET:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda19;

    invoke-direct {v1}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda19;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 189
    return-void
.end method

.method static hasIdentity()Z
    .locals 1

    .line 91
    :try_start_0
    const-string v0, "groot"

    invoke-static {v0}, Lcom/trinadhthatakula/wadb/Wadb;->hasIdentity(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 92
    :catch_0
    move-exception v0

    .line 93
    const/4 v0, 0x0

    return v0
.end method

.method static init(Landroid/content/Context;)V
    .locals 1

    .line 76
    sget-object v0, Lcom/kaizo/lol/Adb;->app:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/kaizo/lol/Adb;->app:Landroid/content/Context;

    .line 79
    :cond_0
    return-void
.end method

.method static synthetic lambda$connect$14(II)V
    .locals 5

    .line 266
    nop

    .line 268
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "groot"

    const/16 v2, 0x2710

    invoke-static {p0, v1, v2}, Lcom/trinadhthatakula/wadb/Wadb;->connect(ILjava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbSession;

    move-result-object v1

    .line 269
    const-string v2, "id -u"

    const/16 v3, 0x1388

    invoke-virtual {v1, v2, v3}, Lcom/trinadhthatakula/wadb/WadbSession;->shell(Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbShellResult;

    move-result-object v2

    .line 270
    invoke-virtual {v2}, Lcom/trinadhthatakula/wadb/WadbShellResult;->getStdout()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 271
    invoke-virtual {v2}, Lcom/trinadhthatakula/wadb/WadbShellResult;->getExitCode()I

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "2000"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/kaizo/lol/Adb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    if-ne p1, v2, :cond_0

    .line 272
    sput-object v1, Lcom/kaizo/lol/Adb;->session:Lcom/trinadhthatakula/wadb/WadbSession;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 273
    nop

    .line 274
    const/4 v1, 0x1

    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ADB shell connected (uid "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", port "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/kaizo/lol/Adb;->log(Ljava/lang/String;)V

    .line 275
    invoke-static {v1}, Lcom/kaizo/lol/Adb;->postConnected(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    goto :goto_0

    .line 280
    :catch_0
    move-exception v2

    goto :goto_1

    .line 277
    :cond_0
    :try_start_2
    invoke-static {v1}, Lcom/kaizo/lol/Adb;->closeQuietly(Ljava/io/Closeable;)V

    .line 278
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ADB shell test failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/kaizo/lol/Adb;->log(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move v1, v0

    .line 283
    :goto_0
    const-class v2, Lcom/kaizo/lol/Adb;

    monitor-enter v2

    .line 284
    :try_start_3
    sput-boolean v0, Lcom/kaizo/lol/Adb;->connecting:Z

    .line 285
    monitor-exit v2

    .line 286
    if-nez v1, :cond_1

    .line 287
    goto :goto_2

    .line 285
    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0

    .line 283
    :catchall_1
    move-exception v2

    move v1, v0

    goto :goto_3

    .line 280
    :catch_1
    move-exception v2

    move v1, v0

    .line 281
    :goto_1
    :try_start_4
    invoke-static {v2}, Lcom/kaizo/lol/Adb;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ADB connect: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/kaizo/lol/Adb;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 283
    const-class v2, Lcom/kaizo/lol/Adb;

    monitor-enter v2

    .line 284
    :try_start_5
    sput-boolean v0, Lcom/kaizo/lol/Adb;->connecting:Z

    .line 285
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 286
    if-nez v1, :cond_1

    .line 287
    :goto_2
    invoke-static {p0, p1}, Lcom/kaizo/lol/Adb;->retryConnect(II)V

    .line 290
    :cond_1
    return-void

    .line 285
    :catchall_2
    move-exception p0

    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p0

    .line 283
    :catchall_3
    move-exception v2

    :goto_3
    const-class v3, Lcom/kaizo/lol/Adb;

    monitor-enter v3

    .line 284
    :try_start_7
    sput-boolean v0, Lcom/kaizo/lol/Adb;->connecting:Z

    .line 285
    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 286
    if-nez v1, :cond_2

    .line 287
    invoke-static {p0, p1}, Lcom/kaizo/lol/Adb;->retryConnect(II)V

    .line 289
    :cond_2
    throw v2

    .line 285
    :catchall_4
    move-exception p0

    :try_start_8
    monitor-exit v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    throw p0
.end method

.method static synthetic lambda$forgetIdentity$8()V
    .locals 1

    .line 185
    :try_start_0
    const-string v0, "groot"

    invoke-static {v0}, Lcom/trinadhthatakula/wadb/Wadb;->forgetIdentity(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 187
    goto :goto_0

    .line 186
    :catch_0
    move-exception v0

    .line 188
    :goto_0
    return-void
.end method

.method static synthetic lambda$log$1(Lcom/kaizo/lol/Adb$Watcher;Ljava/lang/String;)V
    .locals 0

    .line 108
    invoke-interface {p0, p1}, Lcom/kaizo/lol/Adb$Watcher;->onLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$pair$7(ILjava/lang/String;Lcom/kaizo/lol/Adb$Done;)V
    .locals 3

    .line 174
    :try_start_0
    const-string v0, "groot"

    const-string v1, "Kaizoku"

    const/16 v2, 0x3a98

    invoke-static {p0, p1, v0, v1, v2}, Lcom/trinadhthatakula/wadb/Wadb;->pair(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbPairingResult;

    move-result-object p0

    .line 175
    invoke-virtual {p0}, Lcom/trinadhthatakula/wadb/WadbPairingResult;->getDeviceGuid()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Paired ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    invoke-static {p2, p1, p0}, Lcom/kaizo/lol/Adb;->post(Lcom/kaizo/lol/Adb$Done;ZLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 178
    goto :goto_0

    .line 176
    :catch_0
    move-exception p0

    .line 177
    const/4 p1, 0x0

    invoke-static {p0}, Lcom/kaizo/lol/Adb;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p1, p0}, Lcom/kaizo/lol/Adb;->post(Lcom/kaizo/lol/Adb$Done;ZLjava/lang/String;)V

    .line 179
    :goto_0
    return-void
.end method

.method static synthetic lambda$post$16(Lcom/kaizo/lol/Adb$Done;ZLjava/lang/String;)V
    .locals 0

    .line 360
    invoke-interface {p0, p1, p2}, Lcom/kaizo/lol/Adb$Done;->done(ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$postConnected$2(Lcom/kaizo/lol/Adb$Watcher;Z)V
    .locals 0

    .line 115
    invoke-interface {p0, p1}, Lcom/kaizo/lol/Adb$Watcher;->onConnected(Z)V

    return-void
.end method

.method static synthetic lambda$retryConnect$15(II)V
    .locals 1

    .line 296
    sget-boolean v0, Lcom/kaizo/lol/Adb;->connectionWanted:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/kaizo/lol/Adb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ne p0, v0, :cond_1

    sget-object p0, Lcom/kaizo/lol/Adb;->session:Lcom/trinadhthatakula/wadb/WadbSession;

    if-eqz p0, :cond_0

    goto :goto_0

    .line 299
    :cond_0
    invoke-static {p1}, Lcom/kaizo/lol/Adb;->connect(I)V

    .line 300
    return-void

    .line 297
    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$startConnectionWatch$10()V
    .locals 1

    .line 226
    sget-boolean v0, Lcom/kaizo/lol/Adb;->connectionWanted:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/kaizo/lol/Adb;->connectionWatch:Ljava/io/Closeable;

    if-nez v0, :cond_0

    .line 227
    invoke-static {}, Lcom/kaizo/lol/Adb;->startConnectionWatch()V

    .line 229
    :cond_0
    return-void
.end method

.method static synthetic lambda$startConnectionWatch$11()V
    .locals 4

    .line 220
    sget-boolean v0, Lcom/kaizo/lol/Adb;->connectionWanted:Z

    if-nez v0, :cond_0

    .line 221
    return-void

    .line 224
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/kaizo/lol/Adb;->connectionWatch:Ljava/io/Closeable;

    .line 225
    sget-object v0, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda2;-><init>()V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 230
    return-void
.end method

.method static synthetic lambda$startConnectionWatch$12(Ljava/io/IOException;)Lkotlin/Unit;
    .locals 2

    .line 218
    invoke-static {p0}, Lcom/kaizo/lol/Adb;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Connection discovery: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/kaizo/lol/Adb;->log(Ljava/lang/String;)V

    .line 219
    sget-object p0, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v0, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 231
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$startConnectionWatch$13()V
    .locals 1

    .line 237
    sget-boolean v0, Lcom/kaizo/lol/Adb;->connectionWanted:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/kaizo/lol/Adb;->connectionWatch:Ljava/io/Closeable;

    if-nez v0, :cond_0

    .line 238
    invoke-static {}, Lcom/kaizo/lol/Adb;->startConnectionWatch()V

    .line 240
    :cond_0
    return-void
.end method

.method static synthetic lambda$startConnectionWatch$9(Ljava/lang/Integer;)Lkotlin/Unit;
    .locals 1

    .line 207
    sput-object p0, Lcom/kaizo/lol/Adb;->connectionPort:Ljava/lang/Integer;

    .line 208
    sget-object v0, Lcom/kaizo/lol/Adb;->watcher:Lcom/kaizo/lol/Adb$Watcher;

    .line 209
    if-eqz v0, :cond_0

    .line 210
    invoke-interface {v0, p0}, Lcom/kaizo/lol/Adb$Watcher;->onConnectionPort(Ljava/lang/Integer;)V

    .line 212
    :cond_0
    if-eqz p0, :cond_1

    .line 213
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/kaizo/lol/Adb;->connect(I)V

    .line 215
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$startPairingWatch$3(Ljava/lang/Integer;)Lkotlin/Unit;
    .locals 1

    .line 133
    sput-object p0, Lcom/kaizo/lol/Adb;->pairingPort:Ljava/lang/Integer;

    .line 134
    sget-object v0, Lcom/kaizo/lol/Adb;->watcher:Lcom/kaizo/lol/Adb$Watcher;

    .line 135
    if-eqz v0, :cond_0

    .line 136
    invoke-interface {v0, p0}, Lcom/kaizo/lol/Adb$Watcher;->onPairingPort(Ljava/lang/Integer;)V

    .line 138
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$startPairingWatch$4(Lcom/kaizo/lol/Adb$Watcher;Ljava/lang/String;)V
    .locals 0

    .line 146
    invoke-interface {p0, p1}, Lcom/kaizo/lol/Adb$Watcher;->onPairingError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$startPairingWatch$5(Ljava/io/IOException;)Lkotlin/Unit;
    .locals 3

    .line 141
    const/4 v0, 0x0

    sput-object v0, Lcom/kaizo/lol/Adb;->pairingPort:Ljava/lang/Integer;

    .line 142
    invoke-static {p0}, Lcom/kaizo/lol/Adb;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Pairing discovery: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/kaizo/lol/Adb;->log(Ljava/lang/String;)V

    .line 144
    sget-object v0, Lcom/kaizo/lol/Adb;->watcher:Lcom/kaizo/lol/Adb$Watcher;

    .line 145
    if-eqz v0, :cond_0

    .line 146
    sget-object v1, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda20;

    invoke-direct {v2, v0, p0}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda20;-><init>(Lcom/kaizo/lol/Adb$Watcher;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 148
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$startPairingWatch$6(Lcom/kaizo/lol/Adb$Watcher;Ljava/lang/String;)V
    .locals 0

    .line 155
    invoke-interface {p0, p1}, Lcom/kaizo/lol/Adb$Watcher;->onPairingError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 55
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "groot-adb"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 56
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 57
    return-object v0
.end method

.method private static log(Ljava/lang/String;)V
    .locals 3

    .line 106
    sget-object v0, Lcom/kaizo/lol/Adb;->watcher:Lcom/kaizo/lol/Adb$Watcher;

    .line 107
    if-eqz v0, :cond_0

    .line 108
    sget-object v1, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0, p0}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda9;-><init>(Lcom/kaizo/lol/Adb$Watcher;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 110
    :cond_0
    return-void
.end method

.method private static message(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 365
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 366
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method static pair(ILjava/lang/String;Lcom/kaizo/lol/Adb$Done;)V
    .locals 2

    .line 172
    sget-object v0, Lcom/kaizo/lol/Adb;->NET:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda1;-><init>(ILjava/lang/String;Lcom/kaizo/lol/Adb$Done;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 180
    return-void
.end method

.method static pairingPort()Ljava/lang/Integer;
    .locals 1

    .line 102
    sget-object v0, Lcom/kaizo/lol/Adb;->pairingPort:Ljava/lang/Integer;

    return-object v0
.end method

.method private static post(Lcom/kaizo/lol/Adb$Done;ZLjava/lang/String;)V
    .locals 2

    .line 359
    if-eqz p0, :cond_0

    .line 360
    sget-object v0, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda4;-><init>(Lcom/kaizo/lol/Adb$Done;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 362
    :cond_0
    return-void
.end method

.method private static postConnected(Z)V
    .locals 3

    .line 113
    sget-object v0, Lcom/kaizo/lol/Adb;->watcher:Lcom/kaizo/lol/Adb$Watcher;

    .line 114
    if-eqz v0, :cond_0

    .line 115
    sget-object v1, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda17;

    invoke-direct {v2, v0, p0}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda17;-><init>(Lcom/kaizo/lol/Adb$Watcher;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 117
    :cond_0
    return-void
.end method

.method private static retryConnect(II)V
    .locals 2

    .line 295
    sget-object v0, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda10;

    invoke-direct {v1, p1, p0}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda10;-><init>(II)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 301
    return-void
.end method

.method static setWatcher(Lcom/kaizo/lol/Adb$Watcher;)V
    .locals 0

    .line 82
    sput-object p0, Lcom/kaizo/lol/Adb;->watcher:Lcom/kaizo/lol/Adb$Watcher;

    .line 83
    return-void
.end method

.method static shell(Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbShellResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 329
    sget-object v0, Lcom/kaizo/lol/Adb;->session:Lcom/trinadhthatakula/wadb/WadbSession;

    .line 330
    if-eqz v0, :cond_1

    .line 334
    :try_start_0
    invoke-virtual {v0, p0, p1}, Lcom/trinadhthatakula/wadb/WadbSession;->shell(Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbShellResult;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 335
    :catch_0
    move-exception p0

    .line 336
    sget-object p1, Lcom/kaizo/lol/Adb;->session:Lcom/trinadhthatakula/wadb/WadbSession;

    if-ne p1, v0, :cond_0

    .line 337
    const/4 p1, 0x0

    sput-object p1, Lcom/kaizo/lol/Adb;->session:Lcom/trinadhthatakula/wadb/WadbSession;

    .line 338
    invoke-static {v0}, Lcom/kaizo/lol/Adb;->closeQuietly(Ljava/io/Closeable;)V

    .line 339
    const/4 p1, 0x0

    invoke-static {p1}, Lcom/kaizo/lol/Adb;->postConnected(Z)V

    .line 340
    sget-object p1, Lcom/kaizo/lol/Adb;->connectionPort:Ljava/lang/Integer;

    .line 341
    if-eqz p1, :cond_0

    sget-boolean v0, Lcom/kaizo/lol/Adb;->connectionWanted:Z

    if-eqz v0, :cond_0

    .line 342
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sget-object v0, Lcom/kaizo/lol/Adb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-static {p1, v0}, Lcom/kaizo/lol/Adb;->retryConnect(II)V

    .line 345
    :cond_0
    throw p0

    .line 331
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "ADB shell is not connected"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static startConnectionWatch()V
    .locals 4

    .line 194
    sget-object v0, Lcom/kaizo/lol/Adb;->app:Landroid/content/Context;

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/kaizo/lol/Adb;->supported()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 197
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    .line 198
    sget-object v0, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda12;

    invoke-direct {v1}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda12;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 199
    return-void

    .line 201
    :cond_1
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopConnectionWatch()V

    .line 202
    const/4 v0, 0x1

    sput-boolean v0, Lcom/kaizo/lol/Adb;->connectionWanted:Z

    .line 204
    :try_start_0
    sget-object v0, Lcom/kaizo/lol/Adb;->app:Landroid/content/Context;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda13;

    invoke-direct {v1}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda13;-><init>()V

    new-instance v2, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda14;

    invoke-direct {v2}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda14;-><init>()V

    invoke-static {v0, v1, v2}, Lcom/trinadhthatakula/wadb/Wadb;->discoverConnectionPort(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Ljava/io/Closeable;

    move-result-object v0

    sput-object v0, Lcom/kaizo/lol/Adb;->connectionWatch:Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 241
    goto :goto_0

    .line 233
    :catch_0
    move-exception v0

    .line 234
    invoke-static {v0}, Lcom/kaizo/lol/Adb;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Connection discovery could not start: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/kaizo/lol/Adb;->log(Ljava/lang/String;)V

    .line 235
    const/4 v0, 0x0

    sput-object v0, Lcom/kaizo/lol/Adb;->connectionWatch:Ljava/io/Closeable;

    .line 236
    sget-object v0, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda15;

    invoke-direct {v1}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda15;-><init>()V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 242
    :goto_0
    return-void

    .line 195
    :cond_2
    :goto_1
    return-void
.end method

.method static startPairingWatch()V
    .locals 4

    .line 122
    sget-object v0, Lcom/kaizo/lol/Adb;->app:Landroid/content/Context;

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/kaizo/lol/Adb;->supported()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 125
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_1

    .line 126
    sget-object v0, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 127
    return-void

    .line 129
    :cond_1
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopPairingWatch()V

    .line 131
    :try_start_0
    sget-object v0, Lcom/kaizo/lol/Adb;->app:Landroid/content/Context;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda6;-><init>()V

    new-instance v2, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda7;-><init>()V

    invoke-static {v0, v1, v2}, Lcom/trinadhthatakula/wadb/Wadb;->discoverPairingPort(Landroid/content/Context;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Ljava/io/Closeable;

    move-result-object v0

    sput-object v0, Lcom/kaizo/lol/Adb;->pairingWatch:Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 157
    goto :goto_0

    .line 150
    :catch_0
    move-exception v0

    .line 151
    invoke-static {v0}, Lcom/kaizo/lol/Adb;->message(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 152
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Pairing discovery could not start: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/kaizo/lol/Adb;->log(Ljava/lang/String;)V

    .line 153
    sget-object v1, Lcom/kaizo/lol/Adb;->watcher:Lcom/kaizo/lol/Adb$Watcher;

    .line 154
    if-eqz v1, :cond_2

    .line 155
    sget-object v2, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v3, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda8;

    invoke-direct {v3, v1, v0}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda8;-><init>(Lcom/kaizo/lol/Adb$Watcher;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 158
    :cond_2
    :goto_0
    return-void

    .line 123
    :cond_3
    :goto_1
    return-void
.end method

.method static stopConnectionWatch()V
    .locals 2

    .line 245
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 246
    sget-object v0, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda16;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 247
    return-void

    .line 249
    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/kaizo/lol/Adb;->connectionWanted:Z

    .line 251
    sget-object v0, Lcom/kaizo/lol/Adb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 252
    sget-object v0, Lcom/kaizo/lol/Adb;->connectionWatch:Ljava/io/Closeable;

    invoke-static {v0}, Lcom/kaizo/lol/Adb;->closeQuietly(Ljava/io/Closeable;)V

    .line 253
    const/4 v0, 0x0

    sput-object v0, Lcom/kaizo/lol/Adb;->connectionWatch:Ljava/io/Closeable;

    .line 254
    return-void
.end method

.method static stopPairingWatch()V
    .locals 2

    .line 161
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 162
    sget-object v0, Lcom/kaizo/lol/Adb;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda11;

    invoke-direct {v1}, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda11;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 163
    return-void

    .line 165
    :cond_0
    sget-object v0, Lcom/kaizo/lol/Adb;->pairingWatch:Ljava/io/Closeable;

    invoke-static {v0}, Lcom/kaizo/lol/Adb;->closeQuietly(Ljava/io/Closeable;)V

    .line 166
    const/4 v0, 0x0

    sput-object v0, Lcom/kaizo/lol/Adb;->pairingWatch:Ljava/io/Closeable;

    .line 167
    sput-object v0, Lcom/kaizo/lol/Adb;->pairingPort:Ljava/lang/Integer;

    .line 168
    return-void
.end method

.method static supported()Z
    .locals 1

    .line 86
    invoke-static {}, Lcom/trinadhthatakula/wadb/Wadb;->isSupported()Z

    move-result v0

    return v0
.end method
