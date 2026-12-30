.class final Lcom/trinadhthatakula/wadb/AdbWire$Packet;
.super Ljava/lang/Object;
.source "AdbWire.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/trinadhthatakula/wadb/AdbWire;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Packet"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0007H\u00c6\u0003J1\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0014\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0018\u001a\u00020\u0003H\u00d6\u0081\u0004J\n\u0010\u0019\u001a\u00020\u001aH\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/AdbWire$Packet;",
        "",
        "type",
        "",
        "first",
        "second",
        "data",
        "",
        "<init>",
        "(III[B)V",
        "getType",
        "()I",
        "getFirst",
        "getSecond",
        "getData",
        "()[B",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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


# instance fields
.field private final data:[B

.field private final first:I

.field private final second:I

.field private final type:I


# direct methods
.method public constructor <init>(III[B)V
    .locals 1
    .param p1, "type"    # I
    .param p2, "first"    # I
    .param p3, "second"    # I
    .param p4, "data"    # [B

    const-string v0, "data"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->type:I

    iput p2, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->first:I

    iput p3, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->second:I

    iput-object p4, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->data:[B

    return-void
.end method

.method public static synthetic copy$default(Lcom/trinadhthatakula/wadb/AdbWire$Packet;III[BILjava/lang/Object;)Lcom/trinadhthatakula/wadb/AdbWire$Packet;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->type:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->first:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->second:I

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->data:[B

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->copy(III[B)Lcom/trinadhthatakula/wadb/AdbWire$Packet;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->type:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->first:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->second:I

    return v0
.end method

.method public final component4()[B
    .locals 1

    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->data:[B

    return-object v0
.end method

.method public final copy(III[B)Lcom/trinadhthatakula/wadb/AdbWire$Packet;
    .locals 1

    const-string v0, "data"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/trinadhthatakula/wadb/AdbWire$Packet;-><init>(III[B)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/trinadhthatakula/wadb/AdbWire$Packet;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/trinadhthatakula/wadb/AdbWire$Packet;

    iget v3, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->type:I

    iget v4, v1, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->type:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->first:I

    iget v4, v1, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->first:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->second:I

    iget v4, v1, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->second:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->data:[B

    iget-object v1, v1, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->data:[B

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getData()[B
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->data:[B

    return-object v0
.end method

.method public final getFirst()I
    .locals 1

    .line 86
    iget v0, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->first:I

    return v0
.end method

.method public final getSecond()I
    .locals 1

    .line 86
    iget v0, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->second:I

    return v0
.end method

.method public final getType()I
    .locals 1

    .line 86
    iget v0, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->type:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->type:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->first:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->second:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->data:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->type:I

    iget v1, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->first:I

    iget v2, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->second:I

    iget-object v3, p0, Lcom/trinadhthatakula/wadb/AdbWire$Packet;->data:[B

    invoke-static {v3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Packet(type="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", first="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", second="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
