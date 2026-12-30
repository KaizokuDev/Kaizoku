.class final Lcom/kaizo/lol/Vault;
.super Ljava/lang/Object;
.source "Vault.java"


# static fields
.field private static final KEY_LEN:I = 0x20

.field private static contentKey:[B

.field private static open:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    return-void
.end method

.method static declared-synchronized close()V
    .locals 3

    const-class v0, Lcom/kaizo/lol/Vault;

    monitor-enter v0

    .line 60
    :try_start_0
    sget-object v1, Lcom/kaizo/lol/Vault;->contentKey:[B

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 61
    sget-object v1, Lcom/kaizo/lol/Vault;->contentKey:[B

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 63
    :cond_0
    const/4 v1, 0x0

    sput-object v1, Lcom/kaizo/lol/Vault;->contentKey:[B

    .line 64
    sput-boolean v2, Lcom/kaizo/lol/Vault;->open:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    monitor-exit v0

    return-void

    .line 59
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static known(Ljava/lang/String;)Z
    .locals 5

    .line 121
    sget-object v0, Lcom/kaizo/lol/Gen;->PROFILES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 122
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 123
    const/4 p0, 0x1

    return p0

    .line 121
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 126
    :cond_1
    return v2
.end method

.method static declared-synchronized open(Landroid/content/Context;)Z
    .locals 5

    const-class v0, Lcom/kaizo/lol/Vault;

    monitor-enter v0

    .line 38
    :try_start_0
    invoke-static {}, Lcom/kaizo/lol/Vault;->requireWorker()V

    .line 39
    sget-boolean v1, Lcom/kaizo/lol/Vault;->open:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 40
    monitor-exit v0

    return v2

    .line 43
    :cond_0
    const/4 v1, 0x0

    :try_start_1
    const-string v3, "vault/pvm.bin"

    invoke-static {p0, v3}, Lcom/kaizo/lol/Vault;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    .line 44
    sget-object v3, Lcom/kaizo/lol/Gen;->WRAP:[B

    invoke-static {p0, v3}, Lcom/kaizo/lol/Pvm;->open([B[B)Lcom/kaizo/lol/Pvm$Image;

    move-result-object p0

    .line 45
    invoke-static {p0}, Lcom/kaizo/lol/Pvm;->run(Lcom/kaizo/lol/Pvm$Image;)[B

    move-result-object p0

    .line 46
    array-length v3, p0

    const/16 v4, 0x20

    if-ne v3, v4, :cond_1

    .line 50
    sput-object p0, Lcom/kaizo/lol/Vault;->contentKey:[B

    .line 51
    sput-boolean v2, Lcom/kaizo/lol/Vault;->open:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    monitor-exit v0

    return v2

    .line 47
    :cond_1
    :try_start_2
    invoke-static {p0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 48
    new-instance p0, Ljava/io/IOException;

    const-string v2, "vault output is not a payload key"

    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 53
    :catch_0
    move-exception p0

    .line 54
    :try_start_3
    invoke-static {}, Lcom/kaizo/lol/Vault;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 55
    monitor-exit v0

    return v1

    .line 37
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static payload(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)[B
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    invoke-static {}, Lcom/kaizo/lol/Vault;->requireWorker()V

    .line 85
    invoke-static {p1}, Lcom/kaizo/lol/Vault;->known(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 88
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "\\"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 92
    const-class v0, Lcom/kaizo/lol/Vault;

    monitor-enter v0

    .line 93
    :try_start_0
    sget-boolean v1, Lcom/kaizo/lol/Vault;->open:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/kaizo/lol/Vault;->contentKey:[B

    if-eqz v1, :cond_1

    .line 96
    sget-object v1, Lcom/kaizo/lol/Vault;->contentKey:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 97
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 100
    const/4 v2, 0x0

    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "vault/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "/"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".vlt"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/kaizo/lol/Vault;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    .line 101
    array-length p1, p0

    const/16 p2, 0x20

    if-lt p1, p2, :cond_0

    aget-byte p1, p0, v2

    const/16 p2, 0x47

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    aget-byte p1, p0, p1

    const/16 p2, 0x52

    if-ne p1, p2, :cond_0

    const/4 p1, 0x2

    aget-byte p2, p0, p1

    const/16 v3, 0x56

    if-ne p2, v3, :cond_0

    const/4 p2, 0x3

    aget-byte p2, p0, p2

    const/16 v3, 0x31

    if-ne p2, v3, :cond_0

    .line 105
    const/4 p2, 0x4

    const/16 v3, 0x10

    invoke-static {p0, p2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p2

    .line 106
    const-string v4, "AES/GCM/NoPadding"

    invoke-static {v4}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v4

    .line 107
    new-instance v5, Ljavax/crypto/spec/SecretKeySpec;

    const-string v6, "AES"

    invoke-direct {v5, v1, v6}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v6, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v7, 0x80

    invoke-direct {v6, v7, p2}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    invoke-virtual {v4, p1, v5, v6}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 109
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v4, p1}, Ljavax/crypto/Cipher;->updateAAD([B)V

    .line 110
    array-length p1, p0

    sub-int/2addr p1, v3

    invoke-virtual {v4, p0, v3, p1}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 116
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 110
    return-object p0

    .line 103
    :cond_0
    :try_start_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "A protected payload file is damaged."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 116
    :catchall_0
    move-exception p0

    goto :goto_0

    .line 113
    :catch_0
    move-exception p0

    .line 114
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "A protected payload file is damaged."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 111
    :catch_1
    move-exception p0

    .line 112
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 116
    :goto_0
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 117
    throw p0

    .line 94
    :cond_1
    :try_start_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Kaizoku is locked."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 97
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0

    .line 89
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Bad payload file name."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 86
    :cond_3
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown payload profile: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static profile(Landroid/content/Context;Ljava/lang/String;)Lcom/kaizo/lol/Profile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    invoke-static {}, Lcom/kaizo/lol/Vault;->requireWorker()V

    .line 75
    invoke-static {p1}, Lcom/kaizo/lol/Vault;->known(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    new-instance v0, Ljava/lang/String;

    const-string v1, "profile.txt"

    invoke-static {p0, p1, v1}, Lcom/kaizo/lol/Vault;->payload(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 79
    invoke-static {p1, v0}, Lcom/kaizo/lol/Profile;->parse(Ljava/lang/String;Ljava/lang/String;)Lcom/kaizo/lol/Profile;

    move-result-object p0

    return-object p0

    .line 76
    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown payload profile: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static profileIds()[Ljava/lang/String;
    .locals 1

    .line 69
    sget-object v0, Lcom/kaizo/lol/Gen;->PROFILES:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private static readAsset(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 131
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 132
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    .line 134
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    .line 135
    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 137
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 138
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 137
    :cond_1
    return-object p1

    .line 130
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method

.method private static requireWorker()V
    .locals 2

    .line 142
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 145
    return-void

    .line 143
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Kaizoku\'s vault must run on a background thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
