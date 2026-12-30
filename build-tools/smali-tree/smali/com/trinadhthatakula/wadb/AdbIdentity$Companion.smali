.class public final Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;
.super Ljava/lang/Object;
.source "AdbIdentity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/trinadhthatakula/wadb/AdbIdentity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAdbIdentity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AdbIdentity.kt\ncom/trinadhthatakula/wadb/AdbIdentity$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,110:1\n1#2:111\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u000cJ\u0010\u0010\r\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005H\u0002J\u000e\u0010\u000e\u001a\u00020\u000c2\u0006\u0010\n\u001a\u00020\u0005J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\n\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;",
        "",
        "<init>",
        "()V",
        "KEYSTORE",
        "",
        "allowedIdentityName",
        "Lkotlin/text/Regex;",
        "load",
        "Lcom/trinadhthatakula/wadb/AdbIdentity;",
        "identityName",
        "create",
        "",
        "keyAlias",
        "exists",
        "forgetIdentity",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;-><init>()V

    return-void
.end method

.method private final keyAlias(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "identityName"    # Ljava/lang/String;

    .line 88
    invoke-static {}, Lcom/trinadhthatakula/wadb/AdbIdentity;->access$getAllowedIdentityName$cp()Lkotlin/text/Regex;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "wadb."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 111
    :cond_0
    const/4 v0, 0x0

    .line 88
    .local v0, "$i$a$-require-AdbIdentity$Companion$keyAlias$1":I
    nop

    .end local v0    # "$i$a$-require-AdbIdentity$Companion$keyAlias$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Choose a valid WADB identity name."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final exists(Ljava/lang/String;)Z
    .locals 4
    .param p1, "identityName"    # Ljava/lang/String;

    const-string v0, "identityName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    nop

    .line 93
    :try_start_0
    const-string v0, "AndroidKeyStore"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v0

    move-object v1, v0

    .line 111
    .local v1, "$this$exists_u24lambda_u240":Ljava/security/KeyStore;
    const/4 v2, 0x0

    .line 93
    .local v2, "$i$a$-apply-AdbIdentity$Companion$exists$1":I
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .end local v1    # "$this$exists_u24lambda_u240":Ljava/security/KeyStore;
    .end local v2    # "$i$a$-apply-AdbIdentity$Companion$exists$1":I
    invoke-direct {p0, p1}, Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;->keyAlias(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 96
    return v0

    .line 94
    :catch_0
    move-exception v0

    .line 95
    .local v0, "error":Ljava/security/GeneralSecurityException;
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Could not read WADB identities."

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-direct {v1, v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public final forgetIdentity(Ljava/lang/String;)V
    .locals 6
    .param p1, "identityName"    # Ljava/lang/String;

    const-string v0, "identityName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    invoke-direct {p0, p1}, Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;->keyAlias(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    .local v0, "alias":Ljava/lang/String;
    nop

    .line 101
    :try_start_0
    monitor-enter p0
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x0

    .line 102
    .local v1, "$i$a$-synchronized-AdbIdentity$Companion$forgetIdentity$1":I
    :try_start_1
    const-string v2, "AndroidKeyStore"

    invoke-static {v2}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v2

    move-object v3, v2

    .line 111
    .local v3, "$this$forgetIdentity_u24lambda_u240_u240":Ljava/security/KeyStore;
    const/4 v4, 0x0

    .line 102
    .local v4, "$i$a$-apply-AdbIdentity$Companion$forgetIdentity$1$1":I
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .end local v3    # "$this$forgetIdentity_u24lambda_u240_u240":Ljava/security/KeyStore;
    .end local v4    # "$i$a$-apply-AdbIdentity$Companion$forgetIdentity$1$1":I
    invoke-virtual {v2, v0}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V

    .line 103
    nop

    .end local v1    # "$i$a$-synchronized-AdbIdentity$Companion$forgetIdentity$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 101
    :try_start_2
    monitor-exit p0

    .line 107
    return-void

    .line 101
    :catchall_0
    move-exception v1

    monitor-exit p0

    .end local v0    # "alias":Ljava/lang/String;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;
    .end local p1    # "identityName":Ljava/lang/String;
    throw v1
    :try_end_2
    .catch Ljava/security/GeneralSecurityException; {:try_start_2 .. :try_end_2} :catch_0

    .line 104
    .restart local v0    # "alias":Ljava/lang/String;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;
    .restart local p1    # "identityName":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 105
    .local v1, "error":Ljava/security/GeneralSecurityException;
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Could not remove the WADB identity."

    move-object v4, v1

    check-cast v4, Ljava/lang/Throwable;

    invoke-direct {v2, v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public final declared-synchronized load(Ljava/lang/String;Z)Lcom/trinadhthatakula/wadb/AdbIdentity;
    .locals 8
    .param p1, "identityName"    # Ljava/lang/String;
    .param p2, "create"    # Z

    monitor-enter p0

    :try_start_0
    const-string v0, "identityName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    invoke-direct {p0, p1}, Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;->keyAlias(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 61
    .local v0, "alias":Ljava/lang/String;
    const-string v1, "AndroidKeyStore"

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    move-object v2, v1

    .line 111
    .local v2, "$this$load_u24lambda_u240":Ljava/security/KeyStore;
    const/4 v3, 0x0

    .line 61
    .local v3, "$i$a$-apply-AdbIdentity$Companion$load$store$1":I
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 62
    .end local v2    # "$this$load_u24lambda_u240":Ljava/security/KeyStore;
    .end local v3    # "$i$a$-apply-AdbIdentity$Companion$load$store$1":I
    .local v1, "store":Ljava/security/KeyStore;
    if-eqz p2, :cond_0

    invoke-virtual {v1, v0}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 63
    new-instance v2, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/4 v3, 0x4

    invoke-direct {v2, v0, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    .line 64
    const/16 v3, 0x800

    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    .line 66
    const-string v3, "NoPadding"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    .line 68
    const-string v3, "NONE"

    .line 69
    const-string v5, "SHA-256"

    .line 68
    nop

    .line 70
    const-string v6, "SHA-384"

    .line 68
    nop

    .line 71
    const-string v7, "SHA-512"

    filled-new-array {v3, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v3

    .line 68
    nop

    .line 67
    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    .line 74
    const-string v3, "PKCS1"

    .line 75
    const-string v5, "PSS"

    filled-new-array {v3, v5}, [Ljava/lang/String;

    move-result-object v3

    .line 74
    nop

    .line 73
    invoke-virtual {v2, v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setSignaturePaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v2

    .line 77
    invoke-virtual {v2}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v2

    const-string v3, "build(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    nop

    .line 78
    .local v2, "specification":Landroid/security/keystore/KeyGenParameterSpec;
    const-string v3, "RSA"

    const-string v5, "AndroidKeyStore"

    invoke-static {v3, v5}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v3

    .line 79
    .local v3, "generator":Ljava/security/KeyPairGenerator;
    move-object v5, v2

    check-cast v5, Ljava/security/spec/AlgorithmParameterSpec;

    invoke-virtual {v3, v5}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 80
    invoke-virtual {v3}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 82
    .end local v2    # "specification":Landroid/security/keystore/KeyGenParameterSpec;
    .end local v3    # "generator":Ljava/security/KeyPairGenerator;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;
    :cond_0
    invoke-virtual {v1, v0, v4}, Ljava/security/KeyStore;->getEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    move-result-object v2

    instance-of v3, v2, Ljava/security/KeyStore$PrivateKeyEntry;

    if-eqz v3, :cond_1

    move-object v4, v2

    check-cast v4, Ljava/security/KeyStore$PrivateKeyEntry;

    :cond_1
    if-eqz v4, :cond_2

    move-object v2, v4

    .line 84
    .local v2, "entry":Ljava/security/KeyStore$PrivateKeyEntry;
    new-instance v3, Lcom/trinadhthatakula/wadb/AdbIdentity;

    invoke-direct {v3, v0, v2}, Lcom/trinadhthatakula/wadb/AdbIdentity;-><init>(Ljava/lang/String;Ljava/security/KeyStore$PrivateKeyEntry;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v3

    .line 83
    .end local v2    # "entry":Ljava/security/KeyStore$PrivateKeyEntry;
    :cond_2
    :try_start_1
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Pair this installation in Wireless debugging first."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    .end local v0    # "alias":Ljava/lang/String;
    .end local v1    # "store":Ljava/security/KeyStore;
    .end local p1    # "identityName":Ljava/lang/String;
    .end local p2    # "create":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
