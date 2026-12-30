.class final Lcom/kaizo/lol/Pvm;
.super Ljava/lang/Object;
.source "Pvm.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kaizo/lol/Pvm$Image;
    }
.end annotation


# static fields
.field static final ADD:I = 0x3

.field static final EMIT:I = 0x9

.field static final HALT:I = 0xa

.field static final JZ:I = 0x8

.field static final LOAD:I = 0x6

.field private static final MAGIC:[B

.field private static final MAX_STEPS:I = 0x1e8480

.field private static final MEM:I = 0x200

.field static final NOP:I = 0x0

.field private static final OPS:I = 0xb

.field static final POP:I = 0x2

.field static final PUSH:I = 0x1

.field static final ROL:I = 0x5

.field static final STORE:I = 0x7

.field static final XOR:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 30
    const-string v0, "GRPVM1\u0000\u0000"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lcom/kaizo/lol/Pvm;->MAGIC:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 183
    return-void
.end method

.method static open([B[B)Lcom/kaizo/lol/Pvm$Image;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    nop

    .line 47
    if-eqz p0, :cond_5

    array-length v0, p0

    const/16 v1, 0x50

    if-lt v0, v1, :cond_5

    .line 50
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/kaizo/lol/Pvm;->MAGIC:[B

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 51
    aget-byte v2, p0, v1

    sget-object v3, Lcom/kaizo/lol/Pvm;->MAGIC:[B

    aget-byte v3, v3, v1

    if-ne v2, v3, :cond_0

    .line 50
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 52
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "pvm: bad magic"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 55
    :cond_1
    const/16 v1, 0x8

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 56
    const/16 v2, 0xb

    if-ne v1, v2, :cond_4

    .line 59
    nop

    .line 60
    const/16 v2, 0x100

    new-array v2, v2, [I

    .line 61
    const/4 v3, -0x1

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([II)V

    .line 62
    move v4, v0

    :goto_1
    const/16 v5, 0x9

    if-ge v4, v1, :cond_3

    .line 63
    add-int/2addr v5, v4

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    .line 64
    aget v6, v2, v5

    if-ne v6, v3, :cond_2

    .line 67
    aput v4, v2, v5

    .line 62
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 65
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "pvm: duplicate opcode"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 69
    :cond_3
    add-int/2addr v5, v1

    .line 70
    add-int/lit8 v1, v5, 0x20

    invoke-static {p0, v5, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    .line 71
    nop

    .line 72
    add-int/lit8 v4, v1, 0xc

    invoke-static {p0, v1, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 73
    nop

    .line 74
    invoke-static {p0, v0, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    .line 75
    array-length v6, p0

    invoke-static {p0, v4, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    .line 77
    const-string v4, "groot.pvm.rest.v1"

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    .line 78
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 79
    array-length v7, v4

    invoke-virtual {v6, v4, v0, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 80
    array-length v4, v3

    invoke-virtual {v6, v3, v0, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 81
    array-length v4, p1

    invoke-virtual {v6, p1, v0, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 82
    const-string p1, "SHA-256"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    .line 84
    const-string v4, "AES/GCM/NoPadding"

    invoke-static {v4}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v4

    .line 85
    new-instance v6, Ljavax/crypto/spec/SecretKeySpec;

    const-string v7, "AES"

    invoke-direct {v6, p1, v7}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v7, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v8, 0x80

    invoke-direct {v7, v8, v1}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    const/4 v1, 0x2

    invoke-virtual {v4, v1, v6, v7}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 86
    invoke-virtual {v4, v5}, Ljavax/crypto/Cipher;->updateAAD([B)V

    .line 87
    invoke-virtual {v4, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    .line 88
    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([BB)V

    .line 89
    new-instance p1, Lcom/kaizo/lol/Pvm$Image;

    invoke-direct {p1, p0, v2, v3}, Lcom/kaizo/lol/Pvm$Image;-><init>([B[I[B)V

    return-object p1

    .line 57
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "pvm: bad opcode count"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 48
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "pvm: short blob"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static run(Lcom/kaizo/lol/Pvm$Image;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lcom/kaizo/lol/Pvm$Image;->program:[B

    iget-object p0, p0, Lcom/kaizo/lol/Pvm$Image;->canon:[I

    invoke-static {v0, p0}, Lcom/kaizo/lol/Pvm;->run([B[I)[B

    move-result-object p0

    return-object p0
.end method

.method static run([B[I)[B
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 97
    const/16 v0, 0x40

    new-array v1, v0, [I

    .line 98
    nop

    .line 99
    const/16 v2, 0x200

    new-array v2, v2, [I

    .line 100
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 101
    nop

    .line 102
    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    .line 104
    :goto_0
    add-int/lit8 v4, v4, 0x1

    const v7, 0x1e8480

    if-gt v4, v7, :cond_4

    .line 107
    if-ltz v5, :cond_3

    array-length v7, p0

    if-ge v5, v7, :cond_3

    .line 110
    add-int/lit8 v7, v5, 0x1

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    aget v5, p1, v5

    .line 111
    packed-switch v5, :pswitch_data_0

    .line 168
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "pvm: bad opcode"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 166
    :pswitch_0
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 163
    :pswitch_1
    add-int/lit8 v6, v6, -0x1

    aget v5, v1, v6

    and-int/lit16 v5, v5, 0xff

    invoke-virtual {v3, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 164
    move v5, v7

    goto/16 :goto_2

    .line 152
    :pswitch_2
    invoke-static {p0, v7}, Lcom/kaizo/lol/Pvm;->u16([BI)I

    move-result v5

    .line 153
    add-int/lit8 v7, v7, 0x2

    .line 154
    add-int/lit8 v6, v6, -0x1

    aget v8, v1, v6

    if-nez v8, :cond_1

    .line 155
    if-ltz v5, :cond_0

    array-length v7, p0

    if-ge v5, v7, :cond_0

    .line 158
    goto/16 :goto_2

    .line 156
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "pvm: bad jump"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 154
    :cond_1
    move v5, v7

    goto/16 :goto_2

    .line 146
    :pswitch_3
    add-int/lit8 v6, v6, -0x1

    aget v5, v1, v6

    .line 147
    add-int/lit8 v6, v6, -0x1

    aget v8, v1, v6

    .line 148
    and-int/lit16 v5, v5, 0x1ff

    aput v8, v2, v5

    .line 149
    move v5, v7

    goto :goto_2

    .line 141
    :pswitch_4
    add-int/lit8 v5, v6, -0x1

    aget v8, v1, v5

    .line 142
    and-int/lit16 v8, v8, 0x1ff

    aget v8, v2, v8

    aput v8, v1, v5

    .line 143
    goto :goto_1

    .line 136
    :pswitch_5
    add-int/lit8 v6, v6, -0x1

    aget v5, v1, v6

    .line 137
    add-int/lit8 v8, v6, -0x1

    aget v9, v1, v8

    and-int/lit8 v5, v5, 0x1f

    invoke-static {v9, v5}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result v5

    aput v5, v1, v8

    .line 138
    move v5, v7

    goto :goto_2

    .line 131
    :pswitch_6
    add-int/lit8 v6, v6, -0x1

    aget v5, v1, v6

    .line 132
    add-int/lit8 v8, v6, -0x1

    aget v9, v1, v8

    xor-int/2addr v5, v9

    aput v5, v1, v8

    .line 133
    move v5, v7

    goto :goto_2

    .line 126
    :pswitch_7
    add-int/lit8 v6, v6, -0x1

    aget v5, v1, v6

    .line 127
    add-int/lit8 v8, v6, -0x1

    aget v9, v1, v8

    add-int/2addr v9, v5

    aput v9, v1, v8

    .line 128
    move v5, v7

    goto :goto_2

    .line 123
    :pswitch_8
    add-int/lit8 v6, v6, -0x1

    .line 124
    move v5, v7

    goto :goto_2

    .line 115
    :pswitch_9
    if-ge v6, v0, :cond_2

    add-int/lit8 v5, v7, 0x4

    array-length v8, p0

    if-gt v5, v8, :cond_2

    .line 118
    add-int/lit8 v8, v6, 0x1

    invoke-static {p0, v7}, Lcom/kaizo/lol/Pvm;->u32([BI)I

    move-result v7

    aput v7, v1, v6

    .line 119
    nop

    .line 120
    move v6, v8

    goto :goto_2

    .line 116
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "pvm: bad push"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 113
    :pswitch_a
    nop

    .line 170
    :goto_1
    move v5, v7

    :goto_2
    goto/16 :goto_0

    .line 108
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "pvm: pc out of range"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 105
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "pvm: too many steps"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static u16([BI)I
    .locals 1

    .line 174
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)I
    .locals 2

    .line 178
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method
