.class public final Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;
.super Ljava/lang/Object;
.source "Spake2.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;,
        Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSpake2.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Spake2.kt\ncom/trinadhthatakula/wadb/internal/spake2/Spake2Context\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,171:1\n1#2:172\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0000\u0018\u0000 %2\u00020\u0001:\u0002$%B+\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\u000e\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u0005J\u000e\u0010\u0019\u001a\u00020\u00052\u0006\u0010\u001a\u001a\u00020\u0005J\u0006\u0010\u001b\u001a\u00020\u001cJ\u0014\u0010\u001d\u001a\u00020\u001c*\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u0005H\u0002J\u0018\u0010 \u001a\n !*\u0004\u0018\u00010\u00050\u00052\u0006\u0010\u001f\u001a\u00020\u0005H\u0002J\u0010\u0010\"\u001a\u00020\u00052\u0006\u0010#\u001a\u00020\u0005H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0011\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016\u00a8\u0006&"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;",
        "",
        "role",
        "Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;",
        "myName",
        "",
        "theirName",
        "random",
        "Ljava/security/SecureRandom;",
        "<init>",
        "(Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;[B[BLjava/security/SecureRandom;)V",
        "state",
        "Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;",
        "privateKey",
        "passwordScalar",
        "passwordHash",
        "myMessage",
        "disablePasswordScalarHack",
        "",
        "getDisablePasswordScalarHack",
        "()Z",
        "setDisablePasswordScalarHack",
        "(Z)V",
        "generateMessage",
        "password",
        "processMessage",
        "theirMessage",
        "destroy",
        "",
        "updateWithLength",
        "Ljava/security/MessageDigest;",
        "data",
        "sha512",
        "kotlin.jvm.PlatformType",
        "doubled",
        "n",
        "State",
        "Companion",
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
.field public static final Companion:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;

.field private static final M:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

.field private static final N:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;


# instance fields
.field private disablePasswordScalarHack:Z

.field private myMessage:[B

.field private final myName:[B

.field private passwordHash:[B

.field private passwordScalar:[B

.field private privateKey:[B

.field private final random:Ljava/security/SecureRandom;

.field private final role:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;

.field private state:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

.field private final theirName:[B


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->Companion:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;

    .line 163
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->Companion:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;

    const-string v2, "5ada7e4bf6ddd9adb6626d32131c6b5c51a1e347a3478f53cfcf441b88eed12e"

    invoke-static {v1, v2}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;->access$hex(Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->decode([B)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->M:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    .line 166
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->Companion:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;

    const-string v2, "10e3df0ae37d8e7a99b5fe74b44672103dbddcbd06af680d71329a11693bc778"

    invoke-static {v1, v2}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;->access$hex(Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$Companion;Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->decode([B)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sput-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->N:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    return-void
.end method

.method public constructor <init>(Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;[B[B)V
    .locals 8

    const-string v0, "role"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "myName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "theirName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v1 .. v7}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;-><init>(Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;[B[BLjava/security/SecureRandom;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;[B[BLjava/security/SecureRandom;)V
    .locals 2
    .param p1, "role"    # Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;
    .param p2, "myName"    # [B
    .param p3, "theirName"    # [B
    .param p4, "random"    # Ljava/security/SecureRandom;

    const-string v0, "role"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "myName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "theirName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "random"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->role:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;

    .line 35
    iput-object p4, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->random:Ljava/security/SecureRandom;

    .line 37
    array-length v0, p2

    invoke-static {p2, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    const-string v1, "copyOf(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->myName:[B

    .line 38
    array-length v0, p3

    invoke-static {p3, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->theirName:[B

    .line 42
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;->INIT:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->state:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    .line 45
    const/16 v0, 0x20

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->privateKey:[B

    .line 46
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->passwordScalar:[B

    .line 47
    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->passwordHash:[B

    .line 48
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->myMessage:[B

    .line 31
    return-void
.end method

.method public synthetic constructor <init>(Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;[B[BLjava/security/SecureRandom;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 31
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    .line 35
    new-instance p4, Ljava/security/SecureRandom;

    invoke-direct {p4}, Ljava/security/SecureRandom;-><init>()V

    .line 31
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;-><init>(Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;[B[BLjava/security/SecureRandom;)V

    .line 36
    return-void
.end method

.method private final doubled([B)[B
    .locals 6
    .param p1, "n"    # [B

    .line 151
    const/16 v0, 0x20

    new-array v1, v0, [B

    .line 152
    .local v1, "r":[B
    const/4 v2, 0x0

    .line 153
    .local v2, "carry":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v0, :cond_0

    .line 154
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x1

    or-int/2addr v4, v2

    .line 155
    .local v4, "v":I
    int-to-byte v5, v4

    aput-byte v5, v1, v3

    .line 156
    ushr-int/lit8 v2, v4, 0x8

    .line 153
    .end local v4    # "v":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 158
    .end local v3    # "i":I
    :cond_0
    return-object v1
.end method

.method private final sha512([B)[B
    .locals 1
    .param p1, "data"    # [B

    .line 147
    const-string v0, "SHA-512"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    return-object v0
.end method

.method private final updateWithLength(Ljava/security/MessageDigest;[B)V
    .locals 7
    .param p1, "$this$updateWithLength"    # Ljava/security/MessageDigest;
    .param p2, "data"    # [B

    .line 137
    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 138
    .local v1, "len":[B
    array-length v2, p2

    int-to-long v2, v2

    .line 139
    .local v2, "l":J
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v0, :cond_0

    .line 140
    const-wide/16 v5, 0xff

    and-long/2addr v5, v2

    long-to-int v5, v5

    int-to-byte v5, v5

    aput-byte v5, v1, v4

    .line 141
    ushr-long/2addr v2, v0

    .line 139
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 143
    .end local v4    # "i":I
    :cond_0
    invoke-virtual {p1, v1}, Ljava/security/MessageDigest;->update([B)V

    .line 144
    invoke-virtual {p1, p2}, Ljava/security/MessageDigest;->update([B)V

    .line 145
    return-void
.end method


# virtual methods
.method public final destroy()V
    .locals 12

    .line 127
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->privateKey:[B

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 128
    iget-object v6, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->passwordScalar:[B

    const/4 v10, 0x6

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 129
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->passwordHash:[B

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 130
    iget-object v6, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->myMessage:[B

    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 131
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->myName:[B

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 132
    iget-object v6, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->theirName:[B

    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 133
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;->DESTROYED:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->state:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    .line 134
    return-void
.end method

.method public final generateMessage([B)[B
    .locals 12
    .param p1, "password"    # [B

    const-string v0, "password"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->state:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;->INIT:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_3

    .line 61
    const/16 v0, 0x40

    new-array v0, v0, [B

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->random:Ljava/security/SecureRandom;

    move-object v4, v0

    .line 172
    .local v4, "p0":[B
    const/4 v5, 0x0

    .line 61
    .local v5, "$i$a$-also-Spake2Context$generateMessage$seed$1":I
    invoke-virtual {v1, v4}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 62
    .end local v4    # "p0":[B
    .end local v5    # "$i$a$-also-Spake2Context$generateMessage$seed$1":I
    .local v0, "seed":[B
    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    sget-object v4, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-virtual {v4, v0}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->reduce([B)[B

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->timesEight([B)[B

    move-result-object v1

    iput-object v1, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->privateKey:[B

    .line 63
    const/4 v10, 0x6

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v6, v0

    invoke-static/range {v6 .. v11}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 65
    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    sget-object v4, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-virtual {v4}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->getBASE()Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v4

    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->privateKey:[B

    invoke-virtual {v1, v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->multiply(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;[B)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v1

    .line 68
    .local v1, "pub":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    invoke-direct {p0, p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->sha512([B)[B

    move-result-object v4

    const-string v5, "sha512(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v4, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->passwordHash:[B

    .line 69
    sget-object v4, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->passwordHash:[B

    invoke-virtual {v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->reduce([B)[B

    move-result-object v4

    .line 70
    .local v4, "ps":[B
    iget-boolean v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->disablePasswordScalarHack:Z

    const-string v6, "copyOf(...)"

    if-nez v5, :cond_1

    .line 74
    sget-object v5, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-virtual {v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->getL()[B

    move-result-object v5

    array-length v7, v5

    invoke-static {v5, v7}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    .local v5, "order":[B
    const/4 v7, 0x0

    .local v7, "bit":I
    :goto_1
    const/4 v8, 0x3

    if-ge v7, v8, :cond_1

    .line 76
    aget-byte v8, v4, v2

    ushr-int/2addr v8, v7

    and-int/2addr v8, v3

    neg-int v8, v8

    .line 77
    .local v8, "mask":I
    sget-object v9, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-virtual {v9, v4, v5, v8}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->addIf([B[BI)V

    .line 78
    invoke-direct {p0, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->doubled([B)[B

    move-result-object v5

    .line 75
    .end local v8    # "mask":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 81
    .end local v5    # "order":[B
    .end local v7    # "bit":I
    :cond_1
    iput-object v4, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->passwordScalar:[B

    .line 83
    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    iget-object v3, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->role:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;

    sget-object v5, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;->ALICE:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;

    if-ne v3, v5, :cond_2

    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->M:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    goto :goto_2

    :cond_2
    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->N:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    :goto_2
    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->passwordScalar:[B

    invoke-virtual {v2, v3, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->multiply(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;[B)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v2

    .line 84
    .local v2, "mask":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    sget-object v5, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-virtual {v5, v1, v2}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->add(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->encode(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)[B

    move-result-object v3

    iput-object v3, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->myMessage:[B

    .line 85
    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;->MSG_GENERATED:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    iput-object v3, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->state:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    .line 86
    iget-object v3, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->myMessage:[B

    array-length v5, v3

    invoke-static {v3, v5}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v3

    .line 172
    .end local v0    # "seed":[B
    .end local v1    # "pub":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .end local v2    # "mask":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .end local v4    # "ps":[B
    :cond_3
    const/4 v0, 0x0

    .line 58
    .local v0, "$i$a$-check-Spake2Context$generateMessage$1":I
    nop

    .end local v0    # "$i$a$-check-Spake2Context$generateMessage$1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "generateMessage can only be called once"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getDisablePasswordScalarHack()Z
    .locals 1

    .line 54
    iget-boolean v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->disablePasswordScalarHack:Z

    return v0
.end method

.method public final processMessage([B)[B
    .locals 12
    .param p1, "theirMessage"    # [B

    const-string v0, "theirMessage"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->state:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;->MSG_GENERATED:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eqz v0, :cond_6

    .line 97
    array-length v0, p1

    const/16 v1, 0x20

    if-ne v0, v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    if-eqz v2, :cond_5

    .line 98
    sget-object v0, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-virtual {v0, p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->decode([B)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 101
    .local v0, "qStar":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    sget-object v1, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    iget-object v2, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->role:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;

    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;->ALICE:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;

    if-ne v2, v3, :cond_2

    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->N:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    goto :goto_2

    :cond_2
    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->M:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    :goto_2
    iget-object v3, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->passwordScalar:[B

    invoke-virtual {v1, v2, v3}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->multiply(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;[B)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v1

    .line 102
    .local v1, "peersMask":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    sget-object v2, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    invoke-virtual {v3, v1}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->negate(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->add(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v2

    .line 103
    .local v2, "q":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    sget-object v3, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    sget-object v4, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->INSTANCE:Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;

    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->privateKey:[B

    invoke-virtual {v4, v2, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->multiply(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;[B)Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519;->encode(Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;)[B

    move-result-object v3

    .line 105
    .local v3, "dhShared":[B
    const-string v4, "SHA-512"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    .line 106
    .local v4, "sha":Ljava/security/MessageDigest;
    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->role:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;

    sget-object v6, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;->ALICE:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Role;

    if-ne v5, v6, :cond_3

    .line 107
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->myName:[B

    invoke-direct {p0, v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->updateWithLength(Ljava/security/MessageDigest;[B)V

    .line 108
    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->theirName:[B

    invoke-direct {p0, v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->updateWithLength(Ljava/security/MessageDigest;[B)V

    .line 109
    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->myMessage:[B

    invoke-direct {p0, v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->updateWithLength(Ljava/security/MessageDigest;[B)V

    .line 110
    invoke-direct {p0, v4, p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->updateWithLength(Ljava/security/MessageDigest;[B)V

    goto :goto_3

    .line 112
    :cond_3
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->theirName:[B

    invoke-direct {p0, v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->updateWithLength(Ljava/security/MessageDigest;[B)V

    .line 113
    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->myName:[B

    invoke-direct {p0, v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->updateWithLength(Ljava/security/MessageDigest;[B)V

    .line 114
    invoke-direct {p0, v4, p1}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->updateWithLength(Ljava/security/MessageDigest;[B)V

    .line 115
    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->myMessage:[B

    invoke-direct {p0, v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->updateWithLength(Ljava/security/MessageDigest;[B)V

    .line 117
    :goto_3
    invoke-direct {p0, v4, v3}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->updateWithLength(Ljava/security/MessageDigest;[B)V

    .line 118
    iget-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->passwordHash:[B

    invoke-direct {p0, v4, v5}, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->updateWithLength(Ljava/security/MessageDigest;[B)V

    .line 119
    sget-object v5, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;->KEY_GENERATED:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    iput-object v5, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->state:Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context$State;

    .line 120
    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v11

    .line 121
    .local v11, "result":[B
    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v5, v3

    invoke-static/range {v5 .. v10}, Lkotlin/collections/ArraysKt;->fill$default([BBIIILjava/lang/Object;)V

    .line 122
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v11

    .line 98
    .end local v0    # "qStar":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .end local v1    # "peersMask":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .end local v2    # "q":Lcom/trinadhthatakula/wadb/internal/spake2/Curve25519$Point;
    .end local v3    # "dhShared":[B
    .end local v4    # "sha":Ljava/security/MessageDigest;
    .end local v11    # "result":[B
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "peer message is not a curve point"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 172
    :cond_5
    const/4 v0, 0x0

    .line 97
    .local v0, "$i$a$-require-Spake2Context$processMessage$2":I
    nop

    .end local v0    # "$i$a$-require-Spake2Context$processMessage$2":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "message must be 32 bytes"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 172
    :cond_6
    const/4 v0, 0x0

    .line 96
    .local v0, "$i$a$-check-Spake2Context$processMessage$1":I
    nop

    .end local v0    # "$i$a$-check-Spake2Context$processMessage$1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call generateMessage first, and processMessage only once"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setDisablePasswordScalarHack(Z)V
    .locals 0
    .param p1, "<set-?>"    # Z

    .line 54
    iput-boolean p1, p0, Lcom/trinadhthatakula/wadb/internal/spake2/Spake2Context;->disablePasswordScalarHack:Z

    return-void
.end method
