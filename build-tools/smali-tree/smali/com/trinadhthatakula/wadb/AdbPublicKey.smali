.class public final Lcom/trinadhthatakula/wadb/AdbPublicKey;
.super Ljava/lang/Object;
.source "AdbPublicKey.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAdbPublicKey.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AdbPublicKey.kt\ncom/trinadhthatakula/wadb/AdbPublicKey\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,49:1\n1855#2,2:50\n*S KotlinDebug\n*F\n+ 1 AdbPublicKey.kt\ncom/trinadhthatakula/wadb/AdbPublicKey\n*L\n17#1:50,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rJ\u0016\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u000c\u001a\u00020\rJ\u0010\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\u0008H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0007\u001a\n \t*\u0004\u0018\u00010\u00080\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/AdbPublicKey;",
        "",
        "<init>",
        "()V",
        "MODULUS_BYTES",
        "",
        "KEY_BYTES",
        "wordRange",
        "Ljava/math/BigInteger;",
        "kotlin.jvm.PlatformType",
        "validateDisplayName",
        "",
        "displayName",
        "",
        "encode",
        "",
        "key",
        "Ljava/security/interfaces/RSAPublicKey;",
        "littleEndian",
        "value",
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
.field public static final INSTANCE:Lcom/trinadhthatakula/wadb/AdbPublicKey;

.field private static final KEY_BYTES:I = 0x20c

.field private static final MODULUS_BYTES:I = 0x100

.field private static final wordRange:Ljava/math/BigInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/trinadhthatakula/wadb/AdbPublicKey;

    invoke-direct {v0}, Lcom/trinadhthatakula/wadb/AdbPublicKey;-><init>()V

    sput-object v0, Lcom/trinadhthatakula/wadb/AdbPublicKey;->INSTANCE:Lcom/trinadhthatakula/wadb/AdbPublicKey;

    .line 13
    sget-object v0, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v0

    sput-object v0, Lcom/trinadhthatakula/wadb/AdbPublicKey;->wordRange:Ljava/math/BigInteger;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final littleEndian(Ljava/math/BigInteger;)[B
    .locals 2
    .param p1, "value"    # Ljava/math/BigInteger;

    .line 47
    invoke-virtual {p1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v0

    const-string v1, "toByteArray(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lkotlin/collections/ArraysKt;->reversedArray([B)[B

    move-result-object v0

    const/16 v1, 0x100

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    const-string v1, "copyOf(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public final encode(Ljava/security/interfaces/RSAPublicKey;Ljava/lang/String;)[B
    .locals 6
    .param p1, "key"    # Ljava/security/interfaces/RSAPublicKey;
    .param p2, "displayName"    # Ljava/lang/String;

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-virtual {p0, p2}, Lcom/trinadhthatakula/wadb/AdbPublicKey;->validateDisplayName(Ljava/lang/String;)V

    .line 24
    invoke-interface {p1}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v0

    .line 25
    .local v0, "modulus":Ljava/math/BigInteger;
    invoke-virtual {v0}, Ljava/math/BigInteger;->signum()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_0

    invoke-virtual {v0}, Ljava/math/BigInteger;->bitLength()I

    move-result v1

    const/16 v4, 0x800

    if-ne v1, v4, :cond_0

    invoke-virtual {v0, v3}, Ljava/math/BigInteger;->testBit(I)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz v1, :cond_3

    .line 28
    invoke-interface {p1}, Ljava/security/interfaces/RSAPublicKey;->getPublicExponent()Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/math/BigInteger;->signum()I

    move-result v1

    if-lez v1, :cond_1

    invoke-interface {p1}, Ljava/security/interfaces/RSAPublicKey;->getPublicExponent()Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/math/BigInteger;->bitLength()I

    move-result v1

    const/16 v4, 0x1f

    if-gt v1, v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    if-eqz v2, :cond_2

    .line 32
    sget-object v1, Lcom/trinadhthatakula/wadb/AdbPublicKey;->wordRange:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    sget-object v2, Lcom/trinadhthatakula/wadb/AdbPublicKey;->wordRange:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->modInverse(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 33
    .local v1, "inverse":Ljava/math/BigInteger;
    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    const/16 v3, 0x1000

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    .line 34
    .local v2, "modulusSquared":Ljava/math/BigInteger;
    const/16 v3, 0x20c

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 35
    const/16 v4, 0x40

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 36
    sget-object v4, Lcom/trinadhthatakula/wadb/AdbPublicKey;->wordRange:Ljava/math/BigInteger;

    invoke-virtual {v4, v1}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/math/BigInteger;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 37
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Lcom/trinadhthatakula/wadb/AdbPublicKey;->littleEndian(Ljava/math/BigInteger;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 38
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lcom/trinadhthatakula/wadb/AdbPublicKey;->littleEndian(Ljava/math/BigInteger;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 39
    invoke-interface {p1}, Ljava/security/interfaces/RSAPublicKey;->getPublicExponent()Ljava/math/BigInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/math/BigInteger;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 40
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    .line 34
    nop

    .line 42
    .local v3, "wire":[B
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\u0000"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 43
    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const-string v5, "getBytes(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    return-object v4

    .line 28
    .end local v1    # "inverse":Ljava/math/BigInteger;
    .end local v2    # "modulusSquared":Ljava/math/BigInteger;
    .end local v3    # "wire":[B
    :cond_2
    const/4 v1, 0x0

    .line 29
    .local v1, "$i$a$-require-AdbPublicKey$encode$2":I
    nop

    .line 28
    .end local v1    # "$i$a$-require-AdbPublicKey$encode$2":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unsupported ADB public-key exponent."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 25
    :cond_3
    const/4 v1, 0x0

    .line 26
    .local v1, "$i$a$-require-AdbPublicKey$encode$1":I
    nop

    .line 25
    .end local v1    # "$i$a$-require-AdbPublicKey$encode$1":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "ADB pairing requires a 2048-bit RSA public key."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final validateDisplayName(Ljava/lang/String;)V
    .locals 8
    .param p1, "displayName"    # Ljava/lang/String;

    const-string v0, "displayName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 17
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    .local v0, "$this$none$iv":Ljava/lang/CharSequence;
    const/4 v3, 0x0

    .line 50
    .local v3, "$i$f$none":I
    move v4, v2

    :goto_0
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    invoke-interface {v0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    .local v5, "element$iv":C
    move v6, v5

    .local v6, "p0":C
    const/4 v7, 0x0

    .line 17
    .local v7, "$i$a$-none-AdbPublicKey$validateDisplayName$1":I
    invoke-static {v6}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v6

    .line 50
    .end local v6    # "p0":C
    .end local v7    # "$i$a$-none-AdbPublicKey$validateDisplayName$1":I
    if-eqz v6, :cond_0

    move v0, v2

    goto :goto_1

    .end local v5    # "element$iv":C
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 51
    :cond_1
    move v0, v1

    .line 17
    .end local v0    # "$this$none$iv":Ljava/lang/CharSequence;
    .end local v3    # "$i$f$none":I
    :goto_1
    if-eqz v0, :cond_2

    .line 18
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v3, "getBytes(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v0, v0

    const/16 v3, 0x80

    if-gt v0, v3, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    .line 16
    :goto_2
    if-eqz v1, :cond_3

    .line 20
    return-void

    .line 16
    :cond_3
    const/4 v0, 0x0

    .line 19
    .local v0, "$i$a$-require-AdbPublicKey$validateDisplayName$2":I
    nop

    .line 16
    .end local v0    # "$i$a$-require-AdbPublicKey$validateDisplayName$2":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Choose a display name of up to 128 UTF-8 bytes without control characters."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
