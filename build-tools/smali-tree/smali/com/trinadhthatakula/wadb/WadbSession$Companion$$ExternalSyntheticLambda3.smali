.class public final synthetic Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Ljava/net/Socket;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/trinadhthatakula/wadb/AdbIdentity;

.field public final synthetic f$4:Lkotlin/jvm/internal/Ref$ObjectRef;


# direct methods
.method public synthetic constructor <init>(Ljava/net/Socket;IILcom/trinadhthatakula/wadb/AdbIdentity;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;->f$0:Ljava/net/Socket;

    iput p2, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;->f$1:I

    iput p3, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;->f$2:I

    iput-object p4, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;->f$3:Lcom/trinadhthatakula/wadb/AdbIdentity;

    iput-object p5, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;->f$4:Lkotlin/jvm/internal/Ref$ObjectRef;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;->f$0:Ljava/net/Socket;

    iget v1, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;->f$1:I

    iget v2, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;->f$2:I

    iget-object v3, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;->f$3:Lcom/trinadhthatakula/wadb/AdbIdentity;

    iget-object v4, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda3;->f$4:Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->$r8$lambda$ELcm2crKzG88m0fptCtUlM7sVak(Ljava/net/Socket;IILcom/trinadhthatakula/wadb/AdbIdentity;Lkotlin/jvm/internal/Ref$ObjectRef;)Lcom/trinadhthatakula/wadb/WadbSession;

    move-result-object v0

    return-object v0
.end method
