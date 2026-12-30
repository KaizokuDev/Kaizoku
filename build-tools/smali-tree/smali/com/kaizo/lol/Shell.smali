.class final Lcom/kaizo/lol/Shell;
.super Ljava/lang/Object;
.source "Shell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kaizo/lol/Shell$Out;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    return-void
.end method

.method static haveRoot()Z
    .locals 5

    .line 119
    const-string v0, "id -u"

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/kaizo/lol/Shell;->run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object v0

    .line 120
    invoke-virtual {v0}, Lcom/kaizo/lol/Shell$Out;->ok()Z

    move-result v2

    const-string v3, "0"

    if-eqz v2, :cond_0

    iget-object v0, v0, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    return v1

    .line 123
    :cond_0
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 125
    :try_start_0
    const-string v0, "su -c \'id -u\' 2>/dev/null"

    const/16 v4, 0x1f40

    invoke-static {v0, v4}, Lcom/kaizo/lol/Adb;->shell(Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbShellResult;

    move-result-object v0

    .line 126
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/WadbShellResult;->getExitCode()I

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/WadbShellResult;->getStdout()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 127
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/WadbShellResult;->getStdout()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 126
    :goto_0
    return v1

    .line 128
    :catch_0
    move-exception v0

    .line 131
    :cond_2
    return v2
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 72
    const-string v0, "\'\\\'\'"

    const-string v1, "\'"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static run(ZLjava/lang/String;)Lcom/kaizo/lol/Shell$Out;
    .locals 5

    .line 33
    const-string v0, "-c"

    if-nez p0, :cond_0

    .line 34
    const-string p0, "sh"

    filled-new-array {p0, v0, p1}, [Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/kaizo/lol/Shell;->runCommand([Ljava/lang/String;Z)Lcom/kaizo/lol/Shell$Out;

    move-result-object p0

    return-object p0

    .line 36
    :cond_0
    const-string p0, "su"

    filled-new-array {p0, v0, p1}, [Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/kaizo/lol/Shell;->runCommand([Ljava/lang/String;Z)Lcom/kaizo/lol/Shell$Out;

    move-result-object p0

    .line 37
    iget v2, p0, Lcom/kaizo/lol/Shell$Out;->code:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_3

    iget-object v2, p0, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    const-string v4, "su:"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 40
    const-string v2, "/system/bin/su"

    filled-new-array {v2, v0, p1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/kaizo/lol/Shell;->runCommand([Ljava/lang/String;Z)Lcom/kaizo/lol/Shell$Out;

    move-result-object v0

    .line 41
    iget v1, v0, Lcom/kaizo/lol/Shell$Out;->code:I

    if-ne v1, v3, :cond_2

    iget-object v1, v0, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 47
    :cond_1
    invoke-static {p1}, Lcom/kaizo/lol/Shell;->runViaAdb(Ljava/lang/String;)Lcom/kaizo/lol/Shell$Out;

    move-result-object p1

    .line 48
    if-eqz p1, :cond_3

    .line 49
    return-object p1

    .line 42
    :cond_2
    :goto_0
    return-object v0

    .line 52
    :cond_3
    return-object p0
.end method

.method private static runCommand([Ljava/lang/String;Z)Lcom/kaizo/lol/Shell$Out;
    .locals 6

    .line 76
    nop

    .line 78
    const/4 v0, -0x1

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/lang/ProcessBuilder;

    invoke-direct {v2, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 79
    const/4 p0, 0x1

    invoke-virtual {v2, p0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 80
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 81
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 82
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    .line 83
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 85
    :cond_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 86
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 87
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const v4, 0x61a80

    if-le v3, v4, :cond_0

    .line 88
    const-string v3, "(cut off)\n"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 89
    nop

    .line 92
    :cond_1
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 93
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x19

    invoke-virtual {v1, v3, v4, v2}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 94
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 95
    new-instance v2, Lcom/kaizo/lol/Shell$Out;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, "(it took too long, stopped)\n"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0, v0}, Lcom/kaizo/lol/Shell$Out;-><init>(Ljava/lang/String;I)V

    return-object v2

    .line 97
    :cond_2
    new-instance v2, Lcom/kaizo/lol/Shell$Out;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1}, Ljava/lang/Process;->exitValue()I

    move-result v3

    invoke-direct {v2, p0, v3}, Lcom/kaizo/lol/Shell$Out;-><init>(Ljava/lang/String;I)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v2

    .line 82
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0

    .line 103
    :catch_0
    move-exception p0

    .line 104
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 105
    if-eqz v1, :cond_3

    .line 106
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 108
    :cond_3
    new-instance p0, Lcom/kaizo/lol/Shell$Out;

    const-string p1, "(stopped)\n"

    invoke-direct {p0, p1, v0}, Lcom/kaizo/lol/Shell$Out;-><init>(Ljava/lang/String;I)V

    return-object p0

    .line 98
    :catch_1
    move-exception p0

    .line 99
    if-eqz p1, :cond_4

    .line 100
    const-string p0, "su: no root on this headset\n"

    goto :goto_1

    .line 101
    :cond_4
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sh: could not start: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 102
    :goto_1
    new-instance p1, Lcom/kaizo/lol/Shell$Out;

    invoke-direct {p1, p0, v0}, Lcom/kaizo/lol/Shell$Out;-><init>(Ljava/lang/String;I)V

    return-object p1
.end method

.method private static runViaAdb(Ljava/lang/String;)Lcom/kaizo/lol/Shell$Out;
    .locals 5

    .line 57
    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 58
    return-object v1

    .line 61
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/kaizo/lol/Shell;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "su -c "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " 2>&1"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x7530

    invoke-static {p0, v0}, Lcom/kaizo/lol/Adb;->shell(Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbShellResult;

    move-result-object p0

    .line 62
    invoke-virtual {p0}, Lcom/trinadhthatakula/wadb/WadbShellResult;->getStdout()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, ""

    if-nez v0, :cond_1

    move-object v0, v2

    goto :goto_0

    :cond_1
    :try_start_1
    invoke-virtual {p0}, Lcom/trinadhthatakula/wadb/WadbShellResult;->getStdout()Ljava/lang/String;

    move-result-object v0

    .line 63
    :goto_0
    invoke-virtual {p0}, Lcom/trinadhthatakula/wadb/WadbShellResult;->getStderr()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/trinadhthatakula/wadb/WadbShellResult;->getStderr()Ljava/lang/String;

    move-result-object v2

    .line 64
    :goto_1
    new-instance v3, Lcom/kaizo/lol/Shell$Out;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    :goto_2
    goto :goto_3

    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :goto_3
    invoke-virtual {p0}, Lcom/trinadhthatakula/wadb/WadbShellResult;->getExitCode()I

    move-result p0

    invoke-direct {v3, v0, p0}, Lcom/kaizo/lol/Shell$Out;-><init>(Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v3

    .line 65
    :catch_0
    move-exception p0

    .line 66
    return-object v1
.end method
