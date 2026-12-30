.class public final Lcom/trinadhthatakula/wadb/PairingProtocol;
.super Ljava/lang/Object;
.source "PairingProtocol.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPairingProtocol.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PairingProtocol.kt\ncom/trinadhthatakula/wadb/PairingProtocol\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,134:1\n1#2:135\n1761#3,3:136\n*S KotlinDebug\n*F\n+ 1 PairingProtocol.kt\ncom/trinadhthatakula/wadb/PairingProtocol\n*L\n94#1:136,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u0005\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\t\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u000fJ&\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u000fJ \u0010\u001f\u001a\u00020 2\u0006\u0010\u001c\u001a\u00020!2\u0006\u0010\"\u001a\u00020\u00052\u0006\u0010#\u001a\u00020\u000fH\u0002J \u0010$\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00020%2\u0006\u0010\"\u001a\u00020\u00052\u0006\u0010&\u001a\u00020\u0005H\u0002J\u0010\u0010\'\u001a\u00020\u00192\u0006\u0010(\u001a\u00020\u000fH\u0002J\u001c\u0010)\u001a\u00020\u0005*\u00020\u000f2\u0006\u0010*\u001a\u00020\u000c2\u0006\u0010+\u001a\u00020\u0005H\u0002J\u0010\u0010,\u001a\u00020\u000f2\u0006\u0010-\u001a\u00020\u000fH\u0002J\u0018\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020\u00052\u0006\u00101\u001a\u00020\u000fH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000cX\u0082T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\u00020\u000f8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011R\u0014\u0010\u0012\u001a\u00020\u000f8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\u0011R\u0014\u0010\u0014\u001a\u00020\u000f8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\u0011\u00a8\u00062"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/PairingProtocol;",
        "",
        "<init>",
        "()V",
        "VERSION",
        "",
        "SPAKE_MESSAGE",
        "PEER_INFO_MESSAGE",
        "SPAKE_MESSAGE_BYTES",
        "PEER_INFO_BYTES",
        "GCM_TAG_BYTES",
        "HOST_KEY_TYPE",
        "",
        "DEVICE_GUID_TYPE",
        "clientName",
        "",
        "getClientName",
        "()[B",
        "serverName",
        "getServerName",
        "keyInfo",
        "getKeyInfo",
        "clientInfo",
        "publicKey",
        "exchange",
        "",
        "input",
        "Ljava/io/InputStream;",
        "output",
        "Ljava/io/OutputStream;",
        "secret",
        "writePacket",
        "",
        "Ljava/io/DataOutputStream;",
        "type",
        "payload",
        "readPacket",
        "Ljava/io/DataInputStream;",
        "size",
        "readDeviceGuid",
        "peerInfo",
        "indexOf",
        "byte",
        "startIndex",
        "deriveKey",
        "sharedSecret",
        "peerInfoCipher",
        "Ljavax/crypto/Cipher;",
        "mode",
        "key",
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
.field private static final DEVICE_GUID_TYPE:B = 0x1t

.field private static final GCM_TAG_BYTES:I = 0x10

.field private static final HOST_KEY_TYPE:B = 0x0t

.field public static final INSTANCE:Lcom/trinadhthatakula/wadb/PairingProtocol;

.field private static final PEER_INFO_BYTES:I = 0x2000

.field private static final PEER_INFO_MESSAGE:I = 0x1

.field private static final SPAKE_MESSAGE:I = 0x0

.field private static final SPAKE_MESSAGE_BYTES:I = 0x20

.field private static final VERSION:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/trinadhthatakula/wadb/PairingProtocol;

    invoke-direct {v0}, Lcom/trinadhthatakula/wadb/PairingProtocol;-><init>()V

    sput-object v0, Lcom/trinadhthatakula/wadb/PairingProtocol;->INSTANCE:Lcom/trinadhthatakula/wadb/PairingProtocol;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final deriveKey([B)[B
    .locals 11
    .param p1, "sharedSecret"    # [B

    .line 110
    const-string v0, "HmacSHA256"

    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v0

    .line 111
    .local v0, "mac":Ljavax/crypto/Mac;
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {v0}, Ljavax/crypto/Mac;->getMacLength()I

    move-result v2

    new-array v2, v2, [B

    invoke-virtual {v0}, Ljavax/crypto/Mac;->getAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    check-cast v1, Ljava/security/Key;

    invoke-virtual {v0, v1}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 112
    invoke-virtual {v0, p1}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object v1

    .line 113
    .local v1, "extracted":[B
    nop

    .line 114
    :try_start_0
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {v0}, Ljavax/crypto/Mac;->getAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    check-cast v2, Ljava/security/Key;

    invoke-virtual {v0, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 115
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/PairingProtocol;->getKeyInfo()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljavax/crypto/Mac;->update([B)V

    .line 116
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljavax/crypto/Mac;->update(B)V

    .line 117
    invoke-virtual {v0}, Ljavax/crypto/Mac;->doFinal()[B

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v9, v2

    .line 118
    .local v9, "expanded":[B
    nop

    .line 119
    :try_start_1
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v2, 0x10

    invoke-static {v9, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v10

    const-string v2, "copyOf(...)"

    invoke-static {v10, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 121
    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, v9

    :try_start_2
    invoke-static/range {v3 .. v8}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 122
    nop

    .line 121
    nop

    .line 124
    .end local v9    # "expanded":[B
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, v1

    invoke-static/range {v2 .. v7}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    move-object v2, v9

    .line 118
    .local v2, "expanded":[B
    return-object v10

    .line 121
    .end local v2    # "expanded":[B
    .restart local v9    # "expanded":[B
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, v9

    invoke-static/range {v3 .. v8}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .end local v0    # "mac":Ljavax/crypto/Mac;
    .end local v1    # "extracted":[B
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/PairingProtocol;
    .end local p1    # "sharedSecret":[B
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 124
    .end local v9    # "expanded":[B
    .restart local v0    # "mac":Ljavax/crypto/Mac;
    .restart local v1    # "extracted":[B
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/PairingProtocol;
    .restart local p1    # "sharedSecret":[B
    :catchall_1
    move-exception v2

    move-object v8, v2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, v1

    invoke-static/range {v2 .. v7}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    throw v8
.end method

.method private final getClientName()[B
    .locals 2

    .line 25
    const-string v0, "adb pair client\u0000"

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method private final getKeyInfo()[B
    .locals 2

    .line 27
    const-string v0, "adb pairing_auth aes-128-gcm key"

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method private final getServerName()[B
    .locals 2

    .line 26
    const-string v0, "adb pair server\u0000"

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method private final indexOf([BBI)I
    .locals 3
    .param p1, "$this$indexOf"    # [B
    .param p2, "byte"    # B
    .param p3, "startIndex"    # I

    .line 102
    move v0, p3

    .local v0, "index":I
    array-length v1, p1

    :goto_0
    if-ge v0, v1, :cond_1

    .line 103
    aget-byte v2, p1, v0

    if-ne v2, p2, :cond_0

    return v0

    .line 102
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 105
    .end local v0    # "index":I
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method private final peerInfoCipher(I[B)Ljavax/crypto/Cipher;
    .locals 7
    .param p1, "mode"    # I
    .param p2, "key"    # [B

    .line 130
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$peerInfoCipher_u24lambda_u240":Ljavax/crypto/Cipher;
    const/4 v2, 0x0

    .line 131
    .local v2, "$i$a$-apply-PairingProtocol$peerInfoCipher$1":I
    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    const-string v4, "AES"

    invoke-direct {v3, p2, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    check-cast v3, Ljava/security/Key;

    new-instance v4, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v5, 0xc

    new-array v5, v5, [B

    const/16 v6, 0x80

    invoke-direct {v4, v6, v5}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    check-cast v4, Ljava/security/spec/AlgorithmParameterSpec;

    invoke-virtual {v1, p1, v3, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 132
    nop

    .line 130
    .end local v1    # "$this$peerInfoCipher_u24lambda_u240":Ljavax/crypto/Cipher;
    .end local v2    # "$i$a$-apply-PairingProtocol$peerInfoCipher$1":I
    const-string v1, "apply(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    return-object v0
.end method

.method private final readDeviceGuid([B)Ljava/lang/String;
    .locals 11
    .param p1, "peerInfo"    # [B

    .line 92
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/trinadhthatakula/wadb/PairingProtocol;->indexOf([BBI)I

    move-result v2

    .line 93
    .local v2, "end":I
    aget-byte v3, p1, v0

    if-ne v3, v1, :cond_4

    if-le v2, v1, :cond_4

    .line 94
    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 136
    .local v4, "$i$f$any":I
    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_0

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 137
    :cond_0
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    move-object v6, v5

    check-cast v6, Lkotlin/collections/IntIterator;

    invoke-virtual {v6}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v6

    .local v6, "element$iv":I
    move v7, v6

    .local v7, "it":I
    const/4 v8, 0x0

    .line 94
    .local v8, "$i$a$-any-PairingProtocol$readDeviceGuid$1":I
    aget-byte v9, p1, v7

    const/16 v10, 0x21

    if-gt v10, v9, :cond_2

    const/16 v10, 0x7f

    if-ge v9, v10, :cond_2

    move v9, v1

    goto :goto_0

    :cond_2
    move v9, v0

    .line 137
    .end local v7    # "it":I
    .end local v8    # "$i$a$-any-PairingProtocol$readDeviceGuid$1":I
    :goto_0
    xor-int/lit8 v7, v9, 0x1

    if-eqz v7, :cond_1

    move v0, v1

    goto :goto_1

    .line 138
    .end local v6    # "element$iv":I
    :cond_3
    nop

    .line 94
    .end local v3    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$any":I
    :goto_1
    if-nez v0, :cond_4

    .line 96
    new-instance v0, Ljava/lang/String;

    .line 98
    add-int/lit8 v3, v2, -0x1

    sget-object v4, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0

    .line 96
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "The pairing peer did not return a valid device identity."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final readPacket(Ljava/io/DataInputStream;II)[B
    .locals 6
    .param p1, "input"    # Ljava/io/DataInputStream;
    .param p2, "type"    # I
    .param p3, "size"    # I

    .line 82
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    .line 83
    .local v0, "version":I
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v1

    .line 84
    .local v1, "actualType":I
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 85
    .local v2, "actualSize":I
    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    if-ne v1, p2, :cond_0

    if-ne v2, p3, :cond_0

    .line 88
    new-array v3, p3, [B

    move-object v4, v3

    .line 135
    .local v4, "p0":[B
    const/4 v5, 0x0

    .line 88
    .local v5, "$i$a$-also-PairingProtocol$readPacket$1":I
    invoke-virtual {p1, v4}, Ljava/io/DataInputStream;->readFully([B)V

    .end local v4    # "p0":[B
    .end local v5    # "$i$a$-also-PairingProtocol$readPacket$1":I
    return-object v3

    .line 86
    :cond_0
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Unexpected wireless debugging pairing packet."

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private final writePacket(Ljava/io/DataOutputStream;I[B)V
    .locals 1
    .param p1, "output"    # Ljava/io/DataOutputStream;
    .param p2, "type"    # I
    .param p3, "payload"    # [B

    .line 74
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 75
    invoke-virtual {p1, p2}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 76
    array-length v0, p3

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 77
    invoke-virtual {p1, p3}, Ljava/io/DataOutputStream;->write([B)V

    .line 78
    invoke-virtual {p1}, Ljava/io/DataOutputStream;->flush()V

    .line 79
    return-void
.end method


# virtual methods
.method public final clientInfo([B)[B
    .locals 11
    .param p1, "publicKey"    # [B

    const-string v0, "publicKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    array-length v0, p1

    const/4 v1, 0x0

    const/16 v2, 0x2000

    if-ge v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 31
    new-array v0, v2, [B

    move-object v9, v0

    .local v9, "$this$clientInfo_u24lambda_u240":[B
    const/4 v10, 0x0

    .line 32
    .local v10, "$i$a$-apply-PairingProtocol$clientInfo$1":I
    aput-byte v1, v9, v1

    .line 33
    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    move-object v3, v9

    invoke-static/range {v2 .. v8}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 34
    nop

    .line 31
    .end local v9    # "$this$clientInfo_u24lambda_u240":[B
    .end local v10    # "$i$a$-apply-PairingProtocol$clientInfo$1":I
    return-object v0

    .line 30
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final exchange(Ljava/io/InputStream;Ljava/io/OutputStream;[B[B)Ljava/lang/String;
    .locals 25
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "output"    # Ljava/io/OutputStream;
    .param p3, "secret"    # [B
    .param p4, "clientInfo"    # [B

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    const-string v0, "input"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "output"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "secret"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clientInfo"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    array-length v0, v5

    const/16 v6, 0x2000

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v0, v6, :cond_0

    move v0, v8

    goto :goto_0

    :cond_0
    move v0, v7

    :goto_0
    if-eqz v0, :cond_1

    .line 39
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v6, v0

    .line 40
    .local v6, "reader":Ljava/io/DataInputStream;
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-direct {v0, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object v9, v0

    .line 41
    .local v9, "writer":Ljava/io/DataOutputStream;
    new-instance v0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;

    sget-object v11, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;->ALICE:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;

    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/PairingProtocol;->getClientName()[B

    move-result-object v12

    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/PairingProtocol;->getServerName()[B

    move-result-object v13

    const/16 v15, 0x8

    const/16 v16, 0x0

    const/4 v14, 0x0

    move-object v10, v0

    invoke-direct/range {v10 .. v16}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;-><init>(Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;[B[BLjava/security/SecureRandom;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 42
    .local v10, "spake":Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
    nop

    .line 43
    :try_start_0
    invoke-virtual {v10, v4}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->generateMessage([B)[B

    move-result-object v0

    invoke-direct {v1, v9, v7, v0}, Lcom/trinadhthatakula/wadb/PairingProtocol;->writePacket(Ljava/io/DataOutputStream;I[B)V

    .line 44
    const/16 v0, 0x20

    invoke-direct {v1, v6, v7, v0}, Lcom/trinadhthatakula/wadb/PairingProtocol;->readPacket(Ljava/io/DataInputStream;II)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object v7, v0

    .line 45
    .local v7, "message":[B
    nop

    .line 46
    :try_start_1
    invoke-virtual {v10, v7}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->processMessage([B)[B

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 45
    move-object v15, v0

    .line 50
    .local v15, "sharedSecret":[B
    nop

    .line 51
    :try_start_2
    invoke-direct {v1, v15}, Lcom/trinadhthatakula/wadb/PairingProtocol;->deriveKey([B)[B

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 53
    const/16 v16, 0x6

    const/16 v17, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v11, v15

    move-object/from16 v18, v15

    .end local v15    # "sharedSecret":[B
    .local v18, "sharedSecret":[B
    move/from16 v15, v16

    move-object/from16 v16, v17

    :try_start_3
    invoke-static/range {v11 .. v16}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 54
    nop

    .line 50
    move-object v11, v0

    .line 56
    .local v11, "key":[B
    nop

    .line 57
    :try_start_4
    invoke-direct {v1, v8, v11}, Lcom/trinadhthatakula/wadb/PairingProtocol;->peerInfoCipher(I[B)Ljavax/crypto/Cipher;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0

    const-string v12, "doFinal(...)"

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v9, v8, v0}, Lcom/trinadhthatakula/wadb/PairingProtocol;->writePacket(Ljava/io/DataOutputStream;I[B)V

    .line 58
    const/16 v0, 0x2010

    invoke-direct {v1, v6, v8, v0}, Lcom/trinadhthatakula/wadb/PairingProtocol;->readPacket(Ljava/io/DataInputStream;II)[B

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object v8, v0

    .line 59
    .local v8, "encryptedPeer":[B
    nop

    .line 60
    const/4 v0, 0x2

    :try_start_5
    invoke-direct {v1, v0, v11}, Lcom/trinadhthatakula/wadb/PairingProtocol;->peerInfoCipher(I[B)Ljavax/crypto/Cipher;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0
    :try_end_5
    .catch Ljavax/crypto/AEADBadTagException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 59
    nop

    .line 64
    .local v0, "peer":[B
    :try_start_6
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v0}, Lcom/trinadhthatakula/wadb/PairingProtocol;->readDeviceGuid([B)Ljava/lang/String;

    move-result-object v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 66
    .end local v0    # "peer":[B
    .end local v8    # "encryptedPeer":[B
    const/16 v23, 0x6

    const/16 v24, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v19, v11

    :try_start_7
    invoke-static/range {v19 .. v24}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 69
    .end local v7    # "message":[B
    .end local v11    # "key":[B
    .end local v18    # "sharedSecret":[B
    invoke-virtual {v10}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->destroy()V

    .restart local v0    # "peer":[B
    .restart local v7    # "message":[B
    move-object/from16 v13, v18

    .line 64
    .restart local v8    # "encryptedPeer":[B
    .restart local v11    # "key":[B
    .local v13, "sharedSecret":[B
    return-object v12

    .line 61
    .end local v0    # "peer":[B
    .end local v13    # "sharedSecret":[B
    .restart local v18    # "sharedSecret":[B
    :catch_0
    move-exception v0

    .line 62
    .local v0, "error":Ljavax/crypto/AEADBadTagException;
    :try_start_8
    new-instance v12, Ljava/io/IOException;

    const-string v13, "Wireless debugging pairing authentication failed."

    move-object v14, v0

    check-cast v14, Ljava/lang/Throwable;

    invoke-direct {v12, v13, v14}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v6    # "reader":Ljava/io/DataInputStream;
    .end local v7    # "message":[B
    .end local v9    # "writer":Ljava/io/DataOutputStream;
    .end local v10    # "spake":Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
    .end local v11    # "key":[B
    .end local v18    # "sharedSecret":[B
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/PairingProtocol;
    .end local p1    # "input":Ljava/io/InputStream;
    .end local p2    # "output":Ljava/io/OutputStream;
    .end local p3    # "secret":[B
    .end local p4    # "clientInfo":[B
    throw v12
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 66
    .end local v0    # "error":Ljavax/crypto/AEADBadTagException;
    .end local v8    # "encryptedPeer":[B
    .restart local v6    # "reader":Ljava/io/DataInputStream;
    .restart local v7    # "message":[B
    .restart local v9    # "writer":Ljava/io/DataOutputStream;
    .restart local v10    # "spake":Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
    .restart local v11    # "key":[B
    .restart local v18    # "sharedSecret":[B
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/PairingProtocol;
    .restart local p1    # "input":Ljava/io/InputStream;
    .restart local p2    # "output":Ljava/io/OutputStream;
    .restart local p3    # "secret":[B
    .restart local p4    # "clientInfo":[B
    :catchall_0
    move-exception v0

    const/16 v23, 0x6

    const/16 v24, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v19, v11

    :try_start_9
    invoke-static/range {v19 .. v24}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .end local v6    # "reader":Ljava/io/DataInputStream;
    .end local v9    # "writer":Ljava/io/DataOutputStream;
    .end local v10    # "spake":Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/PairingProtocol;
    .end local p1    # "input":Ljava/io/InputStream;
    .end local p2    # "output":Ljava/io/OutputStream;
    .end local p3    # "secret":[B
    .end local p4    # "clientInfo":[B
    throw v0

    .line 53
    .end local v11    # "key":[B
    .end local v18    # "sharedSecret":[B
    .restart local v6    # "reader":Ljava/io/DataInputStream;
    .restart local v9    # "writer":Ljava/io/DataOutputStream;
    .restart local v10    # "spake":Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
    .restart local v15    # "sharedSecret":[B
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/PairingProtocol;
    .restart local p1    # "input":Ljava/io/InputStream;
    .restart local p2    # "output":Ljava/io/OutputStream;
    .restart local p3    # "secret":[B
    .restart local p4    # "clientInfo":[B
    :catchall_1
    move-exception v0

    move-object/from16 v18, v15

    move-object v8, v0

    .end local v15    # "sharedSecret":[B
    .restart local v18    # "sharedSecret":[B
    const/4 v15, 0x6

    const/16 v16, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v11, v18

    invoke-static/range {v11 .. v16}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .end local v6    # "reader":Ljava/io/DataInputStream;
    .end local v9    # "writer":Ljava/io/DataOutputStream;
    .end local v10    # "spake":Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/PairingProtocol;
    .end local p1    # "input":Ljava/io/InputStream;
    .end local p2    # "output":Ljava/io/OutputStream;
    .end local p3    # "secret":[B
    .end local p4    # "clientInfo":[B
    throw v8

    .line 47
    .end local v18    # "sharedSecret":[B
    .restart local v6    # "reader":Ljava/io/DataInputStream;
    .restart local v9    # "writer":Ljava/io/DataOutputStream;
    .restart local v10    # "spake":Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/PairingProtocol;
    .restart local p1    # "input":Ljava/io/InputStream;
    .restart local p2    # "output":Ljava/io/OutputStream;
    .restart local p3    # "secret":[B
    .restart local p4    # "clientInfo":[B
    :catch_1
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .line 48
    .local v0, "error":Ljava/lang/IllegalArgumentException;
    new-instance v8, Ljava/io/IOException;

    const-string v11, "Invalid wireless debugging pairing message."

    move-object v12, v0

    check-cast v12, Ljava/lang/Throwable;

    invoke-direct {v8, v11, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v6    # "reader":Ljava/io/DataInputStream;
    .end local v9    # "writer":Ljava/io/DataOutputStream;
    .end local v10    # "spake":Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/PairingProtocol;
    .end local p1    # "input":Ljava/io/InputStream;
    .end local p2    # "output":Ljava/io/OutputStream;
    .end local p3    # "secret":[B
    .end local p4    # "clientInfo":[B
    throw v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 69
    .end local v0    # "error":Ljava/lang/IllegalArgumentException;
    .end local v7    # "message":[B
    .restart local v6    # "reader":Ljava/io/DataInputStream;
    .restart local v9    # "writer":Ljava/io/DataOutputStream;
    .restart local v10    # "spake":Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
    .restart local p0    # "this":Lcom/trinadhthatakula/wadb/PairingProtocol;
    .restart local p1    # "input":Ljava/io/InputStream;
    .restart local p2    # "output":Ljava/io/OutputStream;
    .restart local p3    # "secret":[B
    .restart local p4    # "clientInfo":[B
    :catchall_2
    move-exception v0

    invoke-virtual {v10}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->destroy()V

    throw v0

    .line 38
    .end local v6    # "reader":Ljava/io/DataInputStream;
    .end local v9    # "writer":Ljava/io/DataOutputStream;
    .end local v10    # "spake":Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v6, "Failed requirement."

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
