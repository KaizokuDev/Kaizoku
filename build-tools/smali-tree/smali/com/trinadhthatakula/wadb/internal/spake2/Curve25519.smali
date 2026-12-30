.class public final Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;
.super Ljava/lang/Object;
.source "Curve25519.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCurve25519.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Curve25519.kt\ncom/trinadhthatakula/wadb/internal/spake2/Curve25519\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,309:1\n1#2:310\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0016\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0012\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0014\u0008\u00c0\u0002\u0018\u00002\u00020\u0001:\u0001CB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0002J\u0010\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0008H\u0002J\u0018\u0010\u0016\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u0005H\u0002J\u0010\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0005H\u0002J \u0010\u001c\u001a\u00020\u001a2\u0006\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020 H\u0002J\u0018\u0010!\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00122\u0006\u0010\"\u001a\u00020\u0005H\u0002J\u0018\u0010#\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010\"\u001a\u00020\u0012H\u0002J\u0010\u0010$\u001a\u00020%2\u0006\u0010\u0018\u001a\u00020\u0005H\u0002J\u0018\u0010&\u001a\u00020\'2\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u0005H\u0002J \u0010(\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u0005H\u0002J \u0010)\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u0005H\u0002J \u0010*\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u0005H\u0002J\u0018\u0010+\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u0005H\u0002J\u0018\u0010,\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010-\u001a\u00020\u0005H\u0002J\u0018\u0010.\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010-\u001a\u00020\u0005H\u0002J\u0008\u0010/\u001a\u000200H\u0002J\u0018\u00101\u001a\u00020\u001a2\u0006\u0010\u001d\u001a\u0002002\u0006\u0010\u001e\u001a\u000200H\u0002J \u00102\u001a\u00020\u001a2\u0006\u0010\u001d\u001a\u0002002\u0006\u0010\u001e\u001a\u0002002\u0006\u0010\u001f\u001a\u00020 H\u0002J\u0016\u0010(\u001a\u0002002\u0006\u0010\u001d\u001a\u0002002\u0006\u0010\u001e\u001a\u000200J\u000e\u00103\u001a\u0002002\u0006\u0010\u001d\u001a\u000200J\u0016\u00104\u001a\u0002002\u0006\u0010\u001e\u001a\u0002002\u0006\u00105\u001a\u00020\u0012J\u000e\u00106\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u000200J\u0010\u00107\u001a\u0004\u0018\u0001002\u0006\u00108\u001a\u00020\u0012J\u000e\u0010<\u001a\u00020\u00122\u0006\u0010=\u001a\u00020\u0012J\u000e\u0010>\u001a\u00020\u00122\u0006\u0010\"\u001a\u00020\u0012J\u001e\u0010?\u001a\u00020\u001a2\u0006\u0010@\u001a\u00020\u00122\u0006\u0010A\u001a\u00020\u00122\u0006\u0010B\u001a\u00020%R\u0016\u0010\t\u001a\n \n*\u0004\u0018\u00010\u00080\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\r\u001a\n \n*\u0004\u0018\u00010\u00080\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0011\u001a\u00020\u0012\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u000e\u0010\u0015\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u00109\u001a\u000200\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008:\u0010;\u00a8\u0006D"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;",
        "",
        "<init>",
        "()V",
        "gf",
        "",
        "gfOf",
        "v",
        "Ljava/math/BigInteger;",
        "P",
        "kotlin.jvm.PlatformType",
        "GF0",
        "GF1",
        "D_BIG",
        "D",
        "D2",
        "SQRT_M1",
        "L",
        "",
        "getL",
        "()[B",
        "L_LIMBS",
        "set",
        "r",
        "a",
        "carry",
        "",
        "o",
        "select",
        "p",
        "q",
        "b",
        "",
        "pack25519",
        "n",
        "unpack25519",
        "parity",
        "",
        "notEqual",
        "",
        "add",
        "sub",
        "mul",
        "square",
        "invert",
        "i",
        "pow2523",
        "identity",
        "Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;",
        "addInPlace",
        "conditionalSwap",
        "negate",
        "multiply",
        "s",
        "encode",
        "decode",
        "bytes",
        "BASE",
        "getBASE",
        "()Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;",
        "reduce",
        "bytes64",
        "timesEight",
        "addIf",
        "dest",
        "src",
        "mask",
        "Point",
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
.field private static final BASE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

.field private static final D:[J

.field private static final D2:[J

.field private static final D_BIG:Ljava/math/BigInteger;

.field private static final GF0:[J

.field private static final GF1:[J

.field public static final INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

.field private static final L:[B

.field private static final L_LIMBS:[J

.field private static final P:Ljava/math/BigInteger;

.field private static final SQRT_M1:[J


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-direct {v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;-><init>()V

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    .line 28
    sget-object v0, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v0

    const-wide/16 v1, 0x13

    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->P:Ljava/math/BigInteger;

    .line 29
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-direct {v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v0

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->GF0:[J

    .line 30
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-direct {v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v0

    move-object v1, v0

    .line 310
    .local v1, "it":[J
    const/4 v2, 0x0

    .line 30
    .local v2, "$i$a$-also-Curve25519$GF1$1":I
    const-wide/16 v3, 0x1

    const/4 v5, 0x0

    aput-wide v3, v1, v5

    .end local v1    # "it":[J
    .end local v2    # "$i$a$-also-Curve25519$GF1$1":I
    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->GF1:[J

    .line 31
    const-wide/32 v0, -0x1db41

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->P:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    const-wide/32 v1, 0x1db42

    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v1

    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->P:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->modInverse(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->P:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->D_BIG:Ljava/math/BigInteger;

    .line 32
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->D_BIG:Ljava/math/BigInteger;

    const-string v2, "D_BIG"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gfOf(Ljava/math/BigInteger;)[J

    move-result-object v0

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->D:[J

    .line 33
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->D_BIG:Ljava/math/BigInteger;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v1

    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->P:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    const-string v2, "mod(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gfOf(Ljava/math/BigInteger;)[J

    move-result-object v0

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->D2:[J

    .line 35
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    const-wide/16 v1, 0x2

    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v1

    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->P:Ljava/math/BigInteger;

    sget-object v3, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    move-result-object v2

    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->P:Ljava/math/BigInteger;

    invoke-virtual {v1, v2, v3}, Ljava/math/BigInteger;->modPow(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    const-string v2, "modPow(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gfOf(Ljava/math/BigInteger;)[J

    move-result-object v0

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->SQRT_M1:[J

    .line 38
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    .local v0, "$this$L_u24lambda_u240":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;
    const/4 v1, 0x0

    .line 39
    .local v1, "$i$a$-run-Curve25519$L$1":I
    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    const/16 v3, 0xfc

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v2

    new-instance v3, Ljava/math/BigInteger;

    const-string v4, "27742317777372353535851937790883648493"

    invoke-direct {v3, v4}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    .line 40
    .local v2, "l":Ljava/math/BigInteger;
    const/16 v3, 0x20

    new-array v4, v3, [B

    move v6, v5

    :goto_0
    if-ge v6, v3, :cond_0

    mul-int/lit8 v7, v6, 0x8

    invoke-virtual {v2, v7}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    move-result-object v7

    invoke-virtual {v7}, Ljava/math/BigInteger;->intValue()I

    move-result v7

    int-to-byte v7, v7

    aput-byte v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 38
    .end local v0    # "$this$L_u24lambda_u240":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;
    .end local v1    # "$i$a$-run-Curve25519$L$1":I
    .end local v2    # "l":Ljava/math/BigInteger;
    :cond_0
    sput-object v4, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->L:[B

    .line 42
    new-array v0, v3, [J

    move v1, v5

    :goto_1
    if-ge v1, v3, :cond_1

    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->L:[B

    aget-byte v2, v2, v1

    int-to-long v6, v2

    const-wide/16 v8, 0xff

    and-long/2addr v6, v8

    aput-wide v6, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->L_LIMBS:[J

    .line 252
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    new-array v1, v3, [B

    :goto_2
    if-ge v5, v3, :cond_3

    if-nez v5, :cond_2

    const/16 v2, 0x58

    goto :goto_3

    :cond_2
    const/16 v2, 0x66

    :goto_3
    aput-byte v2, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    invoke-virtual {v0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->decode([B)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v0

    if-eqz v0, :cond_4

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->BASE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    return-void

    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "base point"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final add([J[J[J)V
    .locals 5
    .param p1, "o"    # [J
    .param p2, "a"    # [J
    .param p3, "b"    # [J

    .line 114
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    aget-wide v1, p2, v0

    aget-wide v3, p3, v0

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 115
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private final addInPlace(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)V
    .locals 20
    .param p1, "p"    # Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .param p2, "q"    # Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    .line 163
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v1

    .local v1, "a":[J
    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v2

    .local v2, "b":[J
    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v3

    .local v3, "c":[J
    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v4

    .local v4, "d":[J
    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v5

    .line 164
    .local v5, "t":[J
    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v6

    .local v6, "e":[J
    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v7

    .local v7, "f":[J
    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v8

    .local v8, "g":[J
    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v9

    .line 165
    .local v9, "h":[J
    invoke-virtual/range {p1 .. p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v10

    check-cast v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    aget-object v12, v10, v11

    check-cast v12, [J

    .local v12, "p0":[J
    const/4 v13, 0x1

    aget-object v14, v10, v13

    check-cast v14, [J

    .local v14, "p1":[J
    const/4 v15, 0x2

    aget-object v16, v10, v15

    move-object/from16 v15, v16

    check-cast v15, [J

    .local v15, "p2":[J
    const/16 v16, 0x3

    aget-object v10, v10, v16

    check-cast v10, [J

    .line 166
    .local v10, "p3":[J
    invoke-virtual/range {p2 .. p2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v18

    check-cast v18, [Ljava/lang/Object;

    aget-object v11, v18, v11

    check-cast v11, [J

    .local v11, "q0":[J
    aget-object v13, v18, v13

    check-cast v13, [J

    const/16 v17, 0x2

    .local v13, "q1":[J
    aget-object v17, v18, v17

    move-object/from16 v19, v9

    .end local v9    # "h":[J
    .local v19, "h":[J
    move-object/from16 v9, v17

    check-cast v9, [J

    .local v9, "q2":[J
    aget-object v16, v18, v16

    move-object/from16 v17, v8

    .end local v8    # "g":[J
    .local v17, "g":[J
    move-object/from16 v8, v16

    check-cast v8, [J

    .line 167
    .local v8, "q3":[J
    invoke-direct {v0, v1, v14, v12}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->sub([J[J[J)V

    invoke-direct {v0, v5, v13, v11}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->sub([J[J[J)V

    invoke-direct {v0, v1, v1, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 168
    invoke-direct {v0, v2, v12, v14}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->add([J[J[J)V

    invoke-direct {v0, v5, v11, v13}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->add([J[J[J)V

    invoke-direct {v0, v2, v2, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 169
    invoke-direct {v0, v3, v10, v8}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    move-object/from16 v16, v5

    .end local v5    # "t":[J
    .local v16, "t":[J
    sget-object v5, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->D2:[J

    invoke-direct {v0, v3, v3, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 170
    invoke-direct {v0, v4, v15, v9}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    invoke-direct {v0, v4, v4, v4}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->add([J[J[J)V

    .line 171
    invoke-direct {v0, v6, v2, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->sub([J[J[J)V

    invoke-direct {v0, v7, v4, v3}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->sub([J[J[J)V

    move-object/from16 v5, v17

    .end local v17    # "g":[J
    .local v5, "g":[J
    invoke-direct {v0, v5, v4, v3}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->add([J[J[J)V

    move-object/from16 v17, v3

    move-object/from16 v3, v19

    .end local v19    # "h":[J
    .local v3, "h":[J
    .local v17, "c":[J
    invoke-direct {v0, v3, v2, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->add([J[J[J)V

    .line 172
    invoke-direct {v0, v12, v6, v7}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    invoke-direct {v0, v14, v3, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    invoke-direct {v0, v15, v5, v7}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    invoke-direct {v0, v10, v6, v3}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 173
    return-void
.end method

.method private final carry([J)V
    .locals 11
    .param p1, "o"    # [J

    .line 50
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_1

    .line 51
    aget-wide v2, p1, v0

    const-wide/32 v4, 0x10000

    add-long/2addr v2, v4

    aput-wide v2, p1, v0

    .line 52
    aget-wide v2, p1, v0

    shr-long/2addr v2, v1

    .line 53
    .local v2, "c":J
    const/16 v4, 0xf

    const-wide/16 v5, 0x1

    if-ge v0, v4, :cond_0

    add-int/lit8 v4, v0, 0x1

    aget-wide v7, p1, v4

    sub-long v5, v2, v5

    add-long/2addr v7, v5

    aput-wide v7, p1, v4

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    aget-wide v7, p1, v4

    const/16 v9, 0x26

    int-to-long v9, v9

    sub-long v5, v2, v5

    mul-long/2addr v9, v5

    add-long/2addr v7, v9

    aput-wide v7, p1, v4

    .line 54
    :goto_1
    aget-wide v4, p1, v0

    shl-long v6, v2, v1

    sub-long/2addr v4, v6

    aput-wide v4, p1, v0

    .line 50
    .end local v2    # "c":J
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 56
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method private final conditionalSwap(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;J)V
    .locals 3
    .param p1, "p"    # Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .param p2, "q"    # Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .param p3, "b"    # J

    .line 176
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {p2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v2

    aget-object v2, v2, v0

    invoke-direct {p0, v1, v2, p3, p4}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->select([J[JJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 177
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private final gf()[J
    .locals 1

    .line 20
    const/16 v0, 0x10

    new-array v0, v0, [J

    return-object v0
.end method

.method private final gfOf(Ljava/math/BigInteger;)[J
    .locals 6
    .param p1, "v"    # Ljava/math/BigInteger;

    .line 23
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v0

    .line 24
    .local v0, "r":[J
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    mul-int/lit8 v2, v1, 0x10

    invoke-virtual {p1, v2}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v2

    const-wide/32 v4, 0xffff

    and-long/2addr v2, v4

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 25
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private final identity()Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .locals 6

    .line 159
    new-instance v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v1

    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->GF1:[J

    array-length v3, v2

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    const-string v3, "copyOf(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->GF1:[J

    array-length v5, v4

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v3

    filled-new-array {v1, v2, v4, v3}, [[J

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;-><init>([[J)V

    return-object v0
.end method

.method private final invert([J[J)V
    .locals 3
    .param p1, "o"    # [J
    .param p2, "i"    # [J

    .line 134
    array-length v0, p2

    invoke-static {p2, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    const-string v1, "copyOf(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 135
    .local v0, "c":[J
    const/16 v1, 0xfd

    .local v1, "a":I
    :goto_0
    const/4 v2, -0x1

    if-ge v2, v1, :cond_1

    .line 136
    invoke-direct {p0, v0, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->square([J[J)V

    .line 137
    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    invoke-direct {p0, v0, v0, p2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 135
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 139
    .end local v1    # "a":I
    :cond_1
    invoke-direct {p0, p1, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->set([J[J)[J

    .line 140
    return-void
.end method

.method private final mul([J[J[J)V
    .locals 11
    .param p1, "o"    # [J
    .param p2, "a"    # [J
    .param p3, "b"    # [J

    .line 122
    const/16 v0, 0x1f

    new-array v0, v0, [J

    .line 123
    .local v0, "t":[J
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_1

    const/4 v3, 0x0

    .local v3, "j":I
    :goto_1
    if-ge v3, v2, :cond_0

    add-int v4, v1, v3

    aget-wide v5, v0, v4

    aget-wide v7, p2, v1

    aget-wide v9, p3, v3

    mul-long/2addr v7, v9

    add-long/2addr v5, v7

    aput-wide v5, v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .end local v3    # "j":I
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 124
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    const/16 v3, 0xf

    if-ge v1, v3, :cond_2

    aget-wide v3, v0, v1

    const/16 v5, 0x26

    int-to-long v5, v5

    add-int/lit8 v7, v1, 0x10

    aget-wide v7, v0, v7

    mul-long/2addr v5, v7

    add-long/2addr v3, v5

    aput-wide v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 125
    .end local v1    # "i":I
    :cond_2
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_3
    if-ge v1, v2, :cond_3

    aget-wide v3, v0, v1

    aput-wide v3, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 126
    .end local v1    # "i":I
    :cond_3
    invoke-direct {p0, p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->carry([J)V

    .line 127
    invoke-direct {p0, p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->carry([J)V

    .line 128
    return-void
.end method

.method private final notEqual([J[J)Z
    .locals 7
    .param p1, "a"    # [J
    .param p2, "b"    # [J

    .line 104
    const/16 v0, 0x20

    new-array v1, v0, [B

    .line 105
    .local v1, "c":[B
    new-array v2, v0, [B

    .line 106
    .local v2, "d":[B
    invoke-direct {p0, v1, p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->pack25519([B[J)V

    .line 107
    invoke-direct {p0, v2, p2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->pack25519([B[J)V

    .line 108
    const/4 v3, 0x0

    .line 109
    .local v3, "diff":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v0, :cond_0

    aget-byte v5, v1, v4

    aget-byte v6, v2, v4

    xor-int/2addr v5, v6

    or-int/2addr v3, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 110
    .end local v4    # "i":I
    :cond_0
    if-eqz v3, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private final pack25519([B[J)V
    .locals 16
    .param p1, "o"    # [B
    .param p2, "n"    # [J

    .line 70
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    array-length v2, v1

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    const-string v3, "copyOf(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    .local v2, "t":[J
    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v3

    .line 72
    .local v3, "m":[J
    invoke-direct {v0, v2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->carry([J)V

    .line 73
    invoke-direct {v0, v2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->carry([J)V

    .line 74
    invoke-direct {v0, v2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->carry([J)V

    .line 75
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_0
    const/4 v5, 0x2

    const/16 v6, 0x10

    if-ge v4, v5, :cond_1

    .line 76
    const/4 v5, 0x0

    aget-wide v7, v2, v5

    const v9, 0xffed

    int-to-long v9, v9

    sub-long/2addr v7, v9

    aput-wide v7, v3, v5

    .line 77
    const/4 v5, 0x1

    .local v5, "i":I
    :goto_1
    const-wide/32 v7, 0xffff

    const-wide/16 v9, 0x1

    const/16 v11, 0xf

    if-ge v5, v11, :cond_0

    .line 78
    aget-wide v11, v2, v5

    const v13, 0xffff

    int-to-long v13, v13

    sub-long/2addr v11, v13

    add-int/lit8 v13, v5, -0x1

    aget-wide v13, v3, v13

    shr-long/2addr v13, v6

    and-long/2addr v9, v13

    sub-long/2addr v11, v9

    aput-wide v11, v3, v5

    .line 79
    add-int/lit8 v9, v5, -0x1

    add-int/lit8 v10, v5, -0x1

    aget-wide v10, v3, v10

    and-long/2addr v7, v10

    aput-wide v7, v3, v9

    .line 77
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 81
    .end local v5    # "i":I
    :cond_0
    aget-wide v12, v2, v11

    const/16 v5, 0x7fff

    int-to-long v14, v5

    sub-long/2addr v12, v14

    const/16 v5, 0xe

    aget-wide v14, v3, v5

    shr-long/2addr v14, v6

    and-long/2addr v14, v9

    sub-long/2addr v12, v14

    aput-wide v12, v3, v11

    .line 82
    aget-wide v11, v3, v11

    shr-long/2addr v11, v6

    and-long/2addr v11, v9

    .line 83
    .local v11, "b":J
    aget-wide v13, v3, v5

    and-long v6, v13, v7

    aput-wide v6, v3, v5

    .line 84
    sub-long/2addr v9, v11

    invoke-direct {v0, v2, v3, v9, v10}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->select([J[JJ)V

    .line 75
    .end local v11    # "b":J
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 86
    .end local v4    # "j":I
    :cond_1
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    if-ge v4, v6, :cond_2

    .line 87
    mul-int/lit8 v5, v4, 0x2

    aget-wide v7, v2, v4

    const-wide/16 v9, 0xff

    and-long/2addr v7, v9

    long-to-int v7, v7

    int-to-byte v7, v7

    aput-byte v7, p1, v5

    .line 88
    mul-int/lit8 v5, v4, 0x2

    add-int/lit8 v5, v5, 0x1

    aget-wide v7, v2, v4

    const/16 v11, 0x8

    shr-long/2addr v7, v11

    and-long/2addr v7, v9

    long-to-int v7, v7

    int-to-byte v7, v7

    aput-byte v7, p1, v5

    .line 86
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 90
    .end local v4    # "i":I
    :cond_2
    return-void
.end method

.method private final parity([J)I
    .locals 2
    .param p1, "a"    # [J

    .line 98
    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 99
    .local v0, "d":[B
    invoke-direct {p0, v0, p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->pack25519([B[J)V

    .line 100
    const/4 v1, 0x0

    aget-byte v1, v0, v1

    and-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private final pow2523([J[J)V
    .locals 3
    .param p1, "o"    # [J
    .param p2, "i"    # [J

    .line 144
    array-length v0, p2

    invoke-static {p2, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    const-string v1, "copyOf(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    .local v0, "c":[J
    const/16 v1, 0xfa

    .local v1, "a":I
    :goto_0
    const/4 v2, -0x1

    if-ge v2, v1, :cond_1

    .line 146
    invoke-direct {p0, v0, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->square([J[J)V

    .line 147
    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    invoke-direct {p0, v0, v0, p2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 145
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 149
    .end local v1    # "a":I
    :cond_1
    invoke-direct {p0, p1, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->set([J[J)[J

    .line 150
    return-void
.end method

.method private final select([J[JJ)V
    .locals 7
    .param p1, "p"    # [J
    .param p2, "q"    # [J
    .param p3, "b"    # J

    .line 60
    const-wide/16 v0, 0x1

    sub-long v0, p3, v0

    not-long v0, v0

    .line 61
    .local v0, "c":J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/16 v3, 0x10

    if-ge v2, v3, :cond_0

    .line 62
    aget-wide v3, p1, v2

    aget-wide v5, p2, v2

    xor-long/2addr v3, v5

    and-long/2addr v3, v0

    .line 63
    .local v3, "t":J
    aget-wide v5, p1, v2

    xor-long/2addr v5, v3

    aput-wide v5, p1, v2

    .line 64
    aget-wide v5, p2, v2

    xor-long/2addr v5, v3

    aput-wide v5, p2, v2

    .line 61
    .end local v3    # "t":J
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 66
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method private final set([J[J)[J
    .locals 7
    .param p1, "r"    # [J
    .param p2, "a"    # [J

    .line 46
    const/16 v5, 0xe

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p2

    move-object v1, p1

    invoke-static/range {v0 .. v6}, Lkotlin/collections/ArraysKt;->copyInto$default([J[JIIIILjava/lang/Object;)[J

    move-result-object v0

    return-object v0
.end method

.method private final square([J[J)V
    .locals 0
    .param p1, "o"    # [J
    .param p2, "a"    # [J

    .line 130
    invoke-direct {p0, p1, p2, p2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    return-void
.end method

.method private final sub([J[J[J)V
    .locals 5
    .param p1, "o"    # [J
    .param p2, "a"    # [J
    .param p3, "b"    # [J

    .line 118
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    aget-wide v1, p2, v0

    aget-wide v3, p3, v0

    sub-long/2addr v1, v3

    aput-wide v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 119
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private final unpack25519([J[B)V
    .locals 7
    .param p1, "o"    # [J
    .param p2, "n"    # [B

    .line 93
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    mul-int/lit8 v1, v0, 0x2

    aget-byte v1, p2, v1

    int-to-long v1, v1

    const-wide/16 v3, 0xff

    and-long/2addr v1, v3

    mul-int/lit8 v5, v0, 0x2

    add-int/lit8 v5, v5, 0x1

    aget-byte v5, p2, v5

    int-to-long v5, v5

    and-long/2addr v3, v5

    const/16 v5, 0x8

    shl-long/2addr v3, v5

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 94
    .end local v0    # "i":I
    :cond_0
    const/16 v0, 0xf

    aget-wide v1, p1, v0

    const-wide/16 v3, 0x7fff

    and-long/2addr v1, v3

    aput-wide v1, p1, v0

    .line 95
    return-void
.end method


# virtual methods
.method public final add(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .locals 4
    .param p1, "p"    # Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .param p2, "q"    # Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    const-string v0, "p"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "q"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 179
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->copy$wadb()Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v0

    move-object v1, v0

    .line 310
    .local v1, "it":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    const/4 v2, 0x0

    .line 179
    .local v2, "$i$a$-also-Curve25519$add$1":I
    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-direct {v3, v1, p2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->addInPlace(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)V

    .end local v1    # "it":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .end local v2    # "$i$a$-also-Curve25519$add$1":I
    return-object v0
.end method

.method public final addIf([B[BI)V
    .locals 4
    .param p1, "dest"    # [B
    .param p2, "src"    # [B
    .param p3, "mask"    # I

    const-string v0, "dest"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "src"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 301
    const/4 v0, 0x0

    .line 302
    .local v0, "carry":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x20

    if-ge v1, v2, :cond_0

    .line 303
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    aget-byte v3, p2, v1

    and-int/lit16 v3, v3, 0xff

    and-int/2addr v3, p3

    add-int/2addr v2, v3

    add-int/2addr v2, v0

    .line 304
    .local v2, "s":I
    int-to-byte v3, v2

    aput-byte v3, p1, v1

    .line 305
    ushr-int/lit8 v0, v2, 0x8

    .line 302
    .end local v2    # "s":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 307
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method public final decode([B)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .locals 14
    .param p1, "bytes"    # [B

    const-string v0, "bytes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 224
    array-length v0, p1

    const/16 v1, 0x20

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_4

    .line 225
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v0

    .local v0, "x":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v1

    .local v1, "y":[J
    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->GF1:[J

    array-length v4, v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v3

    const-string v4, "copyOf(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .local v3, "z":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v4

    .line 226
    .local v4, "t":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v5

    .local v5, "num":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v6

    .local v6, "den":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v7

    .local v7, "den2":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v8

    .local v8, "den4":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v9

    .local v9, "den6":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v10

    .local v10, "chk":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v11

    .line 227
    .local v11, "w":[J
    invoke-direct {p0, v1, p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->unpack25519([J[B)V

    .line 228
    invoke-direct {p0, v5, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->square([J[J)V

    .line 229
    sget-object v12, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->D:[J

    invoke-direct {p0, v6, v5, v12}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 230
    invoke-direct {p0, v5, v5, v3}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->sub([J[J[J)V

    .line 231
    invoke-direct {p0, v6, v3, v6}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->add([J[J[J)V

    .line 232
    invoke-direct {p0, v7, v6}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->square([J[J)V

    .line 233
    invoke-direct {p0, v8, v7}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->square([J[J)V

    .line 234
    invoke-direct {p0, v9, v8, v7}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 235
    invoke-direct {p0, v11, v9, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 236
    invoke-direct {p0, v11, v11, v6}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 237
    invoke-direct {p0, v11, v11}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->pow2523([J[J)V

    .line 238
    invoke-direct {p0, v11, v11, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 239
    invoke-direct {p0, v11, v11, v6}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 240
    invoke-direct {p0, v11, v11, v6}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 241
    invoke-direct {p0, v0, v11, v6}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 242
    invoke-direct {p0, v10, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->square([J[J)V

    invoke-direct {p0, v10, v10, v6}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 243
    invoke-direct {p0, v10, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->notEqual([J[J)Z

    move-result v12

    if-eqz v12, :cond_1

    sget-object v12, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->SQRT_M1:[J

    invoke-direct {p0, v0, v0, v12}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 244
    :cond_1
    invoke-direct {p0, v10, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->square([J[J)V

    invoke-direct {p0, v10, v10, v6}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 245
    invoke-direct {p0, v10, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->notEqual([J[J)Z

    move-result v12

    if-eqz v12, :cond_2

    const/4 v2, 0x0

    return-object v2

    .line 246
    :cond_2
    invoke-direct {p0, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->parity([J)I

    move-result v12

    const/16 v13, 0x1f

    aget-byte v13, p1, v13

    ushr-int/lit8 v13, v13, 0x7

    and-int/2addr v2, v13

    if-eq v12, v2, :cond_3

    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->GF0:[J

    invoke-direct {p0, v0, v2, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->sub([J[J[J)V

    .line 247
    :cond_3
    invoke-direct {p0, v4, v0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 248
    new-instance v2, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    filled-new-array {v0, v1, v3, v4}, [[J

    move-result-object v12

    invoke-direct {v2, v12}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;-><init>([[J)V

    return-object v2

    .line 224
    .end local v0    # "x":[J
    .end local v1    # "y":[J
    .end local v3    # "z":[J
    .end local v4    # "t":[J
    .end local v5    # "num":[J
    .end local v6    # "den":[J
    .end local v7    # "den2":[J
    .end local v8    # "den4":[J
    .end local v9    # "den6":[J
    .end local v10    # "chk":[J
    .end local v11    # "w":[J
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final encode(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)[B
    .locals 7
    .param p1, "p"    # Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    const-string v0, "p"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v0

    .local v0, "zi":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v1

    .local v1, "tx":[J
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->gf()[J

    move-result-object v2

    .line 210
    .local v2, "ty":[J
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v3

    const/4 v4, 0x2

    aget-object v3, v3, v4

    invoke-direct {p0, v0, v3}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->invert([J[J)V

    .line 211
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v3

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-direct {p0, v1, v3, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 212
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v3

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-direct {p0, v2, v3, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->mul([J[J[J)V

    .line 213
    const/16 v3, 0x20

    new-array v3, v3, [B

    .line 214
    .local v3, "r":[B
    invoke-direct {p0, v3, v2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->pack25519([B[J)V

    .line 215
    const/16 v4, 0x1f

    aget-byte v5, v3, v4

    invoke-direct {p0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->parity([J)I

    move-result v6

    shl-int/lit8 v6, v6, 0x7

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 216
    return-object v3
.end method

.method public final getBASE()Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .locals 1

    .line 252
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->BASE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    return-object v0
.end method

.method public final getL()[B
    .locals 1

    .line 38
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->L:[B

    return-object v0
.end method

.method public final multiply(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;[B)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .locals 6
    .param p1, "q"    # Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .param p2, "s"    # [B

    const-string v0, "q"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "s"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    array-length v0, p2

    const/16 v1, 0x20

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 195
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->identity()Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v0

    .line 196
    .local v0, "p":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->copy$wadb()Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v1

    .line 197
    .local v1, "qq":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    const/16 v3, 0xff

    .local v3, "i":I
    :goto_1
    const/4 v4, -0x1

    if-ge v4, v3, :cond_1

    .line 198
    ushr-int/lit8 v4, v3, 0x3

    aget-byte v4, p2, v4

    and-int/lit8 v5, v3, 0x7

    ushr-int/2addr v4, v5

    and-int/2addr v4, v2

    int-to-long v4, v4

    .line 199
    .local v4, "b":J
    invoke-direct {p0, v0, v1, v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->conditionalSwap(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;J)V

    .line 200
    invoke-direct {p0, v1, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->addInPlace(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)V

    .line 201
    invoke-direct {p0, v0, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->addInPlace(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)V

    .line 202
    invoke-direct {p0, v0, v1, v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->conditionalSwap(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;J)V

    .line 197
    .end local v4    # "b":J
    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    .line 204
    .end local v3    # "i":I
    :cond_1
    return-object v0

    .line 194
    .end local v0    # "p":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .end local v1    # "qq":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final negate(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .locals 5
    .param p1, "p"    # Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    const-string v0, "p"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 182
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->copy$wadb()Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v0

    .line 183
    .local v0, "r":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->GF0:[J

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v4

    aget-object v2, v4, v2

    invoke-direct {p0, v1, v3, v2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->sub([J[J[J)V

    .line 184
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v1

    const/4 v2, 0x3

    aget-object v1, v1, v2

    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->GF0:[J

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;->getC$wadb()[[J

    move-result-object v4

    aget-object v2, v4, v2

    invoke-direct {p0, v1, v3, v2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->sub([J[J[J)V

    .line 185
    return-object v0
.end method

.method public final reduce([B)[B
    .locals 14
    .param p1, "bytes64"    # [B

    const-string v0, "bytes64"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 258
    array-length v0, p1

    const/4 v1, 0x0

    const/16 v2, 0x40

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_7

    .line 259
    new-array v0, v2, [J

    :goto_1
    const-wide/16 v3, 0xff

    if-ge v1, v2, :cond_1

    aget-byte v5, p1, v1

    int-to-long v5, v5

    and-long/2addr v3, v5

    aput-wide v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 260
    .local v0, "x":[J
    :cond_1
    const/16 v1, 0x3f

    .local v1, "i":I
    :goto_2
    const/16 v2, 0x1f

    const/16 v5, 0x8

    if-ge v2, v1, :cond_3

    .line 261
    const-wide/16 v6, 0x0

    .line 262
    .local v6, "carry":J
    add-int/lit8 v2, v1, -0x20

    .line 263
    .local v2, "j":I
    :goto_3
    add-int/lit8 v8, v1, -0xc

    if-ge v2, v8, :cond_2

    .line 264
    aget-wide v8, v0, v2

    const/16 v10, 0x10

    int-to-long v10, v10

    aget-wide v12, v0, v1

    mul-long/2addr v10, v12

    sget-object v12, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->L_LIMBS:[J

    add-int/lit8 v13, v1, -0x20

    sub-int v13, v2, v13

    aget-wide v12, v12, v13

    mul-long/2addr v10, v12

    sub-long v10, v6, v10

    add-long/2addr v8, v10

    aput-wide v8, v0, v2

    .line 265
    aget-wide v8, v0, v2

    const/16 v10, 0x80

    int-to-long v10, v10

    add-long/2addr v8, v10

    shr-long v6, v8, v5

    .line 266
    aget-wide v8, v0, v2

    shl-long v10, v6, v5

    sub-long/2addr v8, v10

    aput-wide v8, v0, v2

    .line 267
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 269
    :cond_2
    aget-wide v8, v0, v2

    add-long/2addr v8, v6

    aput-wide v8, v0, v2

    .line 270
    const-wide/16 v8, 0x0

    aput-wide v8, v0, v1

    .line 260
    .end local v2    # "j":I
    .end local v6    # "carry":J
    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    .line 272
    .end local v1    # "i":I
    :cond_3
    const-wide/16 v6, 0x0

    .line 273
    .restart local v6    # "carry":J
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_4
    const/16 v8, 0x20

    if-ge v1, v8, :cond_4

    .line 274
    aget-wide v8, v0, v1

    aget-wide v10, v0, v2

    const/4 v12, 0x4

    shr-long/2addr v10, v12

    sget-object v12, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->L_LIMBS:[J

    aget-wide v12, v12, v1

    mul-long/2addr v10, v12

    sub-long v10, v6, v10

    add-long/2addr v8, v10

    aput-wide v8, v0, v1

    .line 275
    aget-wide v8, v0, v1

    shr-long v6, v8, v5

    .line 276
    aget-wide v8, v0, v1

    and-long/2addr v8, v3

    aput-wide v8, v0, v1

    .line 273
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 278
    .end local v1    # "j":I
    :cond_4
    const/4 v1, 0x0

    .restart local v1    # "j":I
    :goto_5
    if-ge v1, v8, :cond_5

    aget-wide v9, v0, v1

    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->L_LIMBS:[J

    aget-wide v11, v2, v1

    mul-long/2addr v11, v6

    sub-long/2addr v9, v11

    aput-wide v9, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 279
    .end local v1    # "j":I
    :cond_5
    new-array v1, v8, [B

    .line 280
    .local v1, "r":[B
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_6
    if-ge v2, v8, :cond_6

    .line 281
    add-int/lit8 v9, v2, 0x1

    aget-wide v10, v0, v9

    aget-wide v12, v0, v2

    shr-long/2addr v12, v5

    add-long/2addr v10, v12

    aput-wide v10, v0, v9

    .line 282
    aget-wide v9, v0, v2

    and-long/2addr v9, v3

    long-to-int v9, v9

    int-to-byte v9, v9

    aput-byte v9, v1, v2

    .line 280
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 284
    .end local v2    # "i":I
    :cond_6
    return-object v1

    .line 258
    .end local v0    # "x":[J
    .end local v1    # "r":[B
    .end local v6    # "carry":J
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final timesEight([B)[B
    .locals 6
    .param p1, "n"    # [B

    const-string v0, "n"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 289
    const/16 v0, 0x20

    new-array v1, v0, [B

    .line 290
    .local v1, "r":[B
    const/4 v2, 0x0

    .line 291
    .local v2, "carry":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v0, :cond_0

    .line 292
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    .line 293
    .local v4, "v":I
    shl-int/lit8 v5, v4, 0x3

    or-int/2addr v5, v2

    int-to-byte v5, v5

    aput-byte v5, v1, v3

    .line 294
    ushr-int/lit8 v2, v4, 0x5

    .line 291
    .end local v4    # "v":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 296
    .end local v3    # "i":I
    :cond_0
    return-object v1
.end method
