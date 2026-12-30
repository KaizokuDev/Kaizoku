.class public final Lcom/trinadhthatakula/wadb/AdbWire;
.super Ljava/lang/Object;
.source "AdbWire.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/trinadhthatakula/wadb/AdbWire$Companion;,
        Lcom/trinadhthatakula/wadb/AdbWire$Packet;,
        Lcom/trinadhthatakula/wadb/AdbWire$Stream;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAdbWire.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AdbWire.kt\ncom/trinadhthatakula/wadb/AdbWire\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,135:1\n295#2,2:136\n1#3:138\n*S KotlinDebug\n*F\n+ 1 AdbWire.kt\ncom/trinadhthatakula/wadb/AdbWire\n*L\n27#1:136,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u0000\u0018\u0000 -2\u00020\u0001:\u0003+,-B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0006\u0010\r\u001a\u00020\u000eJ\u0006\u0010\u000f\u001a\u00020\u000eJ<\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u00122\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u00142\u000e\u0008\u0002\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u00162\u0012\u0010\u0017\u001a\u000e\u0012\u0004\u0012\u00020\u0019\u0012\u0004\u0012\u00020\u000e0\u0018J\u000e\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u0011\u001a\u00020\u0012J\u0016\u0010\u001c\u001a\u00020\u000e2\u0006\u0010\u001d\u001a\u00020\u001b2\u0006\u0010\u001e\u001a\u00020\u0019J \u0010\u001f\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001d\u001a\u00020\u001b2\u000e\u0008\u0002\u0010 \u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0016J\u0010\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\u000bH\u0002J\u0008\u0010$\u001a\u00020\"H\u0002J*\u0010%\u001a\u00020\u000e2\u0006\u0010&\u001a\u00020\u000b2\u0006\u0010\'\u001a\u00020\u000b2\u0006\u0010(\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u001e\u001a\u00020\u0019H\u0002J\u0010\u0010)\u001a\u00020\u000b2\u0006\u0010*\u001a\u00020\u0019H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006."
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/AdbWire;",
        "",
        "input",
        "Ljava/io/InputStream;",
        "output",
        "Ljava/io/OutputStream;",
        "<init>",
        "(Ljava/io/InputStream;Ljava/io/OutputStream;)V",
        "reader",
        "Ljava/io/DataInputStream;",
        "nextStream",
        "",
        "peerMax",
        "requestTls",
        "",
        "acceptConnection",
        "readService",
        "service",
        "",
        "closeStdin",
        "",
        "onOpen",
        "Lkotlin/Function0;",
        "onData",
        "Lkotlin/Function1;",
        "",
        "openStream",
        "Lcom/trinadhthatakula/wadb/AdbWire$Stream;",
        "writeStream",
        "stream",
        "data",
        "readStream",
        "onWriteAcknowledged",
        "receiveFor",
        "Lcom/trinadhthatakula/wadb/AdbWire$Packet;",
        "local",
        "receive",
        "send",
        "type",
        "first",
        "second",
        "checksum",
        "bytes",
        "Stream",
        "Packet",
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
.field public static final CLSE:I = 0x45534c43
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CNXN:I = 0x4e584e43
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/trinadhthatakula/wadb/AdbWire$Companion;

.field public static final MAX_DATA:I = 0x40000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OKAY:I = 0x59414b4f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OPEN:I = 0x4e45504f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final STLS:I = 0x534c5453
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final STLS_VERSION:I = 0x1000000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final VERSION:I = 0x1000001
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WRTE:I = 0x45545257
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private nextStream:I

.field private final output:Ljava/io/OutputStream;

.field private peerMax:I

.field private final reader:Ljava/io/DataInputStream;


# direct methods
.method public static synthetic $r8$lambda$ThU2ioxNQTUrs_whw2L6tzY2MGg()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Lcom/trinadhthatakula/wadb/AdbWire;->readStream$lambda$0()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$bqi6ysR3ERt-0OWGjNDrmdnNbfA()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Lcom/trinadhthatakula/wadb/AdbWire;->readService$lambda$0()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/trinadhthatakula/wadb/AdbWire$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/trinadhthatakula/wadb/AdbWire$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/trinadhthatakula/wadb/AdbWire;->Companion:Lcom/trinadhthatakula/wadb/AdbWire$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 1
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "output"    # Ljava/io/OutputStream;

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "output"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/trinadhthatakula/wadb/AdbWire;->output:Ljava/io/OutputStream;

    .line 11
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/AdbWire;->reader:Ljava/io/DataInputStream;

    .line 12
    const/4 v0, 0x1

    iput v0, p0, Lcom/trinadhthatakula/wadb/AdbWire;->nextStream:I

    .line 13
    const/high16 v0, 0x40000

    iput v0, p0, Lcom/trinadhthatakula/wadb/AdbWire;->peerMax:I

    .line 10
    return-void
.end method

.method private final checksum([B)I
    .locals 5
    .param p1, "bytes"    # [B

    .line 121
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    aget-byte v3, p1, v1

    .line 138
    nop

    .local v3, "it":B
    const/4 v4, 0x0

    .line 121
    .local v4, "$i$a$-sumOfInt-AdbWire$checksum$1":I
    and-int/lit16 v3, v3, 0xff

    .end local v3    # "it":B
    .end local v4    # "$i$a$-sumOfInt-AdbWire$checksum$1":I
    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public static synthetic readService$default(Lcom/trinadhthatakula/wadb/AdbWire;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)V
    .locals 0

    .line 35
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    .line 37
    const/4 p2, 0x0

    .line 35
    :cond_0
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_1

    .line 38
    new-instance p3, Lcom/trinadhthatakula/wadb/AdbWire$$ExternalSyntheticLambda1;

    invoke-direct {p3}, Lcom/trinadhthatakula/wadb/AdbWire$$ExternalSyntheticLambda1;-><init>()V

    .line 35
    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/trinadhthatakula/wadb/AdbWire;->readService(Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final readService$lambda$0()Lkotlin/Unit;
    .locals 1

    .line 38
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static synthetic readStream$default(Lcom/trinadhthatakula/wadb/AdbWire;Lcom/trinadhthatakula/wadb/AdbWire$Stream;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)[B
    .locals 0

    .line 66
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    new-instance p2, Lcom/trinadhthatakula/wadb/AdbWire$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/trinadhthatakula/wadb/AdbWire$$ExternalSyntheticLambda0;-><init>()V

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/trinadhthatakula/wadb/AdbWire;->readStream(Lcom/trinadhthatakula/wadb/AdbWire$Stream;Lkotlin/jvm/functions/Function0;)[B

    move-result-object p0

    return-object p0
.end method

.method private static final readStream$lambda$0()Lkotlin/Unit;
    .locals 1

    .line 66
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final receive()Lcom/trinadhthatakula/wadb/AdbWire$Packet;
    .locals 11

    .line 99
    const/16 v0, 0x18

    new-array v0, v0, [B

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbWire;->reader:Ljava/io/DataInputStream;

    move-object v2, v0

    .line 138
    .local v2, "p0":[B
    const/4 v3, 0x0

    .line 99
    .local v3, "$i$a$-also-AdbWire$receive$bytes$1":I
    invoke-virtual {v1, v2}, Ljava/io/DataInputStream;->readFully([B)V

    .line 100
    .end local v2    # "p0":[B
    .end local v3    # "$i$a$-also-AdbWire$receive$bytes$1":I
    .local v0, "bytes":[B
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 101
    .local v1, "header":Ljava/nio/ByteBuffer;
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 102
    .local v2, "type":I
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    .line 103
    .local v3, "first":I
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    .line 104
    .local v4, "second":I
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    .line 105
    .local v5, "length":I
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    .line 106
    .local v6, "checksum":I
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    not-int v8, v2

    if-ne v7, v8, :cond_3

    const/4 v7, 0x0

    if-ltz v5, :cond_0

    const v8, 0x40001

    if-ge v5, v8, :cond_0

    const/4 v7, 0x1

    :cond_0
    if-eqz v7, :cond_3

    .line 107
    new-array v7, v5, [B

    iget-object v8, p0, Lcom/trinadhthatakula/wadb/AdbWire;->reader:Ljava/io/DataInputStream;

    move-object v9, v7

    .line 138
    .local v9, "p0":[B
    const/4 v10, 0x0

    .line 107
    .local v10, "$i$a$-also-AdbWire$receive$data$1":I
    invoke-virtual {v8, v9}, Ljava/io/DataInputStream;->readFully([B)V

    .line 108
    .end local v9    # "p0":[B
    .end local v10    # "$i$a$-also-AdbWire$receive$data$1":I
    .local v7, "data":[B
    if-eqz v6, :cond_2

    invoke-direct {p0, v7}, Lcom/trinadhthatakula/wadb/AdbWire;->checksum([B)I

    move-result v8

    if-ne v6, v8, :cond_1

    goto :goto_0

    :cond_1
    new-instance v8, Ljava/io/IOException;

    const-string v9, "Invalid ADB checksum."

    invoke-direct {v8, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 109
    :cond_2
    :goto_0
    new-instance v8, Lcom/trinadhthatakula/wadb/AdbWire$Packet;

    invoke-direct {v8, v2, v3, v4, v7}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;-><init>(III[B)V

    return-object v8

    .line 106
    .end local v7    # "data":[B
    :cond_3
    new-instance v7, Ljava/io/IOException;

    const-string v8, "Invalid ADB packet header."

    invoke-direct {v7, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v7
.end method

.method private final receiveFor(I)Lcom/trinadhthatakula/wadb/AdbWire$Packet;
    .locals 4
    .param p1, "local"    # I

    .line 89
    nop

    :goto_0
    nop

    .line 90
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/AdbWire;->receive()Lcom/trinadhthatakula/wadb/AdbWire$Packet;

    move-result-object v0

    .line 91
    .local v0, "packet":Lcom/trinadhthatakula/wadb/AdbWire$Packet;
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getSecond()I

    move-result v1

    if-ne v1, p1, :cond_0

    return-object v0

    .line 93
    :cond_0
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getSecond()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gt v3, v1, :cond_1

    if-ge v1, p1, :cond_1

    move v2, v3

    :cond_1
    if-eqz v2, :cond_3

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getType()I

    move-result v1

    const v2, 0x45534c43

    if-eq v1, v2, :cond_2

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getType()I

    move-result v1

    const v2, 0x59414b4f

    if-ne v1, v2, :cond_3

    :cond_2
    goto :goto_0

    .line 94
    :cond_3
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Unexpected ADB stream ID."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private final declared-synchronized send(III[B)V
    .locals 3
    .param p1, "type"    # I
    .param p2, "first"    # I
    .param p3, "second"    # I
    .param p4, "data"    # [B

    monitor-enter p0

    .line 114
    const/16 v0, 0x18

    :try_start_0
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 115
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    array-length v1, p4

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-direct {p0, p4}, Lcom/trinadhthatakula/wadb/AdbWire;->checksum([B)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    not-int v1, p1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 114
    nop

    .line 116
    .local v0, "header":Ljava/nio/ByteBuffer;
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbWire;->output:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 117
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbWire;->output:Ljava/io/OutputStream;

    invoke-virtual {v1, p4}, Ljava/io/OutputStream;->write([B)V

    .line 118
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbWire;->output:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    monitor-exit p0

    return-void

    .line 113
    .end local v0    # "header":Ljava/nio/ByteBuffer;
    .end local p0    # "this":Lcom/trinadhthatakula/wadb/AdbWire;
    .end local p1    # "type":I
    .end local p2    # "first":I
    .end local p3    # "second":I
    .end local p4    # "data":[B
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static synthetic send$default(Lcom/trinadhthatakula/wadb/AdbWire;III[BILjava/lang/Object;)V
    .locals 0

    .line 113
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    new-array p4, p4, [B

    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/trinadhthatakula/wadb/AdbWire;->send(III[B)V

    return-void
.end method


# virtual methods
.method public final acceptConnection()V
    .locals 17

    .line 24
    invoke-direct/range {p0 .. p0}, Lcom/trinadhthatakula/wadb/AdbWire;->receive()Lcom/trinadhthatakula/wadb/AdbWire$Packet;

    move-result-object v0

    .line 25
    .local v0, "reply":Lcom/trinadhthatakula/wadb/AdbWire$Packet;
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getData()[B

    move-result-object v1

    invoke-static {v1}, Lkotlin/text/StringsKt;->decodeToString([B)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [C

    const/4 v4, 0x0

    aput-char v4, v3, v4

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v1

    .line 27
    .local v1, "banner":Ljava/lang/String;
    nop

    .line 26
    const-string v3, "::"

    const-string v5, ""

    invoke-static {v1, v3, v5}, Lkotlin/text/StringsKt;->substringAfter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    new-array v6, v2, [C

    const/16 v3, 0x3b

    aput-char v3, v6, v4

    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 27
    nop

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 136
    .local v5, "$i$f$firstOrNull":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x2

    const-string v9, "features="

    const/4 v10, 0x0

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v11, v7

    check-cast v11, Ljava/lang/String;

    .local v11, "it":Ljava/lang/String;
    const/4 v12, 0x0

    .line 27
    .local v12, "$i$a$-firstOrNull-AdbWire$acceptConnection$features$1":I
    invoke-static {v11, v9, v4, v8, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v11

    .line 136
    .end local v11    # "it":Ljava/lang/String;
    .end local v12    # "$i$a$-firstOrNull-AdbWire$acceptConnection$features$1":I
    if-eqz v11, :cond_0

    goto :goto_0

    .line 137
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_1
    move-object v7, v10

    .line 27
    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$firstOrNull":I
    :goto_0
    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_2

    .line 26
    nop

    .line 27
    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v7, v9}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 26
    move-object v11, v3

    check-cast v11, Ljava/lang/CharSequence;

    .line 27
    new-array v12, v2, [C

    const/16 v2, 0x2c

    aput-char v2, v12, v4

    const/4 v15, 0x6

    const/16 v16, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto :goto_1

    :cond_2
    move-object v2, v10

    .line 26
    :goto_1
    nop

    .line 28
    .local v2, "features":Ljava/util/List;
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getType()I

    move-result v3

    const v5, 0x4e584e43    # 9.072519E8f

    if-ne v3, v5, :cond_4

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getFirst()I

    move-result v3

    const v5, 0x1000001

    if-lt v3, v5, :cond_4

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getSecond()I

    move-result v3

    const/16 v5, 0x1000

    if-lt v3, v5, :cond_4

    .line 29
    const-string v3, "device::"

    invoke-static {v1, v3, v4, v8, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    if-eqz v2, :cond_3

    const-string v3, "shell_v2"

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 31
    const/high16 v3, 0x40000

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getSecond()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    move-object/from16 v4, p0

    iput v3, v4, Lcom/trinadhthatakula/wadb/AdbWire;->peerMax:I

    .line 32
    return-void

    .line 29
    :cond_3
    move-object/from16 v4, p0

    goto :goto_2

    .line 28
    :cond_4
    move-object/from16 v4, p0

    .line 30
    :goto_2
    new-instance v3, Ljava/io/IOException;

    const-string v5, "The device did not accept a shell-v2 connection."

    invoke-direct {v3, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public final openStream(Ljava/lang/String;)Lcom/trinadhthatakula/wadb/AdbWire$Stream;
    .locals 5
    .param p1, "service"    # Ljava/lang/String;

    const-string v0, "service"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u0000"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    .local v0, "destination":[B
    array-length v1, v0

    iget v2, p0, Lcom/trinadhthatakula/wadb/AdbWire;->peerMax:I

    const/4 v3, 0x0

    if-gt v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz v1, :cond_2

    .line 53
    iget v1, p0, Lcom/trinadhthatakula/wadb/AdbWire;->nextStream:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/trinadhthatakula/wadb/AdbWire;->nextStream:I

    .line 54
    .local v1, "local":I
    const v2, 0x4e45504f    # 8.2759366E8f

    invoke-direct {p0, v2, v1, v3, v0}, Lcom/trinadhthatakula/wadb/AdbWire;->send(III[B)V

    .line 55
    invoke-direct {p0, v1}, Lcom/trinadhthatakula/wadb/AdbWire;->receiveFor(I)Lcom/trinadhthatakula/wadb/AdbWire$Packet;

    move-result-object v2

    .line 56
    .local v2, "open":Lcom/trinadhthatakula/wadb/AdbWire$Packet;
    invoke-virtual {v2}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getType()I

    move-result v3

    const v4, 0x59414b4f

    if-ne v3, v4, :cond_1

    invoke-virtual {v2}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getFirst()I

    move-result v3

    if-eqz v3, :cond_1

    .line 57
    new-instance v3, Lcom/trinadhthatakula/wadb/AdbWire$Stream;

    invoke-virtual {v2}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getFirst()I

    move-result v4

    invoke-direct {v3, v1, v4}, Lcom/trinadhthatakula/wadb/AdbWire$Stream;-><init>(II)V

    return-object v3

    .line 56
    :cond_1
    new-instance v3, Ljava/io/IOException;

    const-string v4, "The device refused the ADB service."

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 138
    .end local v1    # "local":I
    .end local v2    # "open":Lcom/trinadhthatakula/wadb/AdbWire$Packet;
    :cond_2
    const/4 v1, 0x0

    .line 52
    .local v1, "$i$a$-require-AdbWire$openStream$1":I
    nop

    .end local v1    # "$i$a$-require-AdbWire$openStream$1":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "ADB service request is too long."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final readService(Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .locals 3
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "closeStdin"    # Z
    .param p3, "onOpen"    # Lkotlin/jvm/functions/Function0;
    .param p4, "onData"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-[B",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "service"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onOpen"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onData"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    invoke-virtual {p0, p1}, Lcom/trinadhthatakula/wadb/AdbWire;->openStream(Ljava/lang/String;)Lcom/trinadhthatakula/wadb/AdbWire$Stream;

    move-result-object v0

    .line 42
    .local v0, "stream":Lcom/trinadhthatakula/wadb/AdbWire$Stream;
    invoke-interface {p3}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 44
    if-eqz p2, :cond_0

    const/4 v1, 0x5

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    invoke-virtual {p0, v0, v1}, Lcom/trinadhthatakula/wadb/AdbWire;->writeStream(Lcom/trinadhthatakula/wadb/AdbWire$Stream;[B)V

    .line 45
    :cond_0
    :goto_0
    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p0, v0, v2, v1, v2}, Lcom/trinadhthatakula/wadb/AdbWire;->readStream$default(Lcom/trinadhthatakula/wadb/AdbWire;Lcom/trinadhthatakula/wadb/AdbWire$Stream;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)[B

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-interface {p4, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :array_0
    .array-data 1
        0x4t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public final readStream(Lcom/trinadhthatakula/wadb/AdbWire$Stream;Lkotlin/jvm/functions/Function0;)[B
    .locals 9
    .param p1, "stream"    # Lcom/trinadhthatakula/wadb/AdbWire$Stream;
    .param p2, "onWriteAcknowledged"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/trinadhthatakula/wadb/AdbWire$Stream;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)[B"
        }
    .end annotation

    const-string v0, "stream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onWriteAcknowledged"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    :goto_0
    nop

    .line 68
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbWire$Stream;->getLocal()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/trinadhthatakula/wadb/AdbWire;->receiveFor(I)Lcom/trinadhthatakula/wadb/AdbWire$Packet;

    move-result-object v0

    .line 69
    .local v0, "packet":Lcom/trinadhthatakula/wadb/AdbWire$Packet;
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getFirst()I

    move-result v1

    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbWire$Stream;->getRemote()I

    move-result v2

    if-eq v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getType()I

    move-result v1

    const v2, 0x45534c43

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getFirst()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 70
    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Unexpected ADB stream ID."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 71
    :cond_1
    :goto_1
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getType()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    .line 81
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Unexpected ADB stream packet."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 76
    :sswitch_0
    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    goto :goto_0

    .line 73
    :sswitch_1
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbWire$Stream;->getLocal()I

    move-result v4

    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbWire$Stream;->getRemote()I

    move-result v5

    const/16 v7, 0x8

    const/4 v8, 0x0

    const v3, 0x59414b4f

    const/4 v6, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v8}, Lcom/trinadhthatakula/wadb/AdbWire;->send$default(Lcom/trinadhthatakula/wadb/AdbWire;III[BILjava/lang/Object;)V

    .line 74
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getData()[B

    move-result-object v1

    return-object v1

    .line 78
    :sswitch_2
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbWire$Stream;->getLocal()I

    move-result v4

    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbWire$Stream;->getRemote()I

    move-result v5

    const/16 v7, 0x8

    const/4 v8, 0x0

    const v3, 0x45534c43

    const/4 v6, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v8}, Lcom/trinadhthatakula/wadb/AdbWire;->send$default(Lcom/trinadhthatakula/wadb/AdbWire;III[BILjava/lang/Object;)V

    .line 79
    const/4 v1, 0x0

    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x45534c43 -> :sswitch_2
        0x45545257 -> :sswitch_1
        0x59414b4f -> :sswitch_0
    .end sparse-switch
.end method

.method public final requestTls()V
    .locals 9

    .line 16
    const-string v0, "host::features=shell_v2\u0000"

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, 0x4e584e43    # 9.072519E8f

    const v2, 0x1000001

    const/high16 v3, 0x40000

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/trinadhthatakula/wadb/AdbWire;->send(III[B)V

    .line 17
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/AdbWire;->receive()Lcom/trinadhthatakula/wadb/AdbWire$Packet;

    move-result-object v0

    .line 18
    .local v0, "reply":Lcom/trinadhthatakula/wadb/AdbWire$Packet;
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getType()I

    move-result v1

    const v2, 0x534c5453

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getFirst()I

    move-result v1

    const/high16 v2, 0x1000000

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->getData()[B

    move-result-object v1

    array-length v1, v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    xor-int/2addr v1, v2

    if-nez v1, :cond_1

    .line 20
    const/16 v7, 0x8

    const/4 v8, 0x0

    const v3, 0x534c5453

    const/high16 v4, 0x1000000

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v8}, Lcom/trinadhthatakula/wadb/AdbWire;->send$default(Lcom/trinadhthatakula/wadb/AdbWire;III[BILjava/lang/Object;)V

    .line 21
    return-void

    .line 19
    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "The endpoint did not offer secure wireless debugging."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final writeStream(Lcom/trinadhthatakula/wadb/AdbWire$Stream;[B)V
    .locals 3
    .param p1, "stream"    # Lcom/trinadhthatakula/wadb/AdbWire$Stream;
    .param p2, "data"    # [B

    const-string v0, "stream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "data"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    array-length v0, p2

    iget v1, p0, Lcom/trinadhthatakula/wadb/AdbWire;->peerMax:I

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 62
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbWire$Stream;->getLocal()I

    move-result v0

    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbWire$Stream;->getRemote()I

    move-result v1

    const v2, 0x45545257

    invoke-direct {p0, v2, v0, v1, p2}, Lcom/trinadhthatakula/wadb/AdbWire;->send(III[B)V

    .line 63
    return-void

    .line 61
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
