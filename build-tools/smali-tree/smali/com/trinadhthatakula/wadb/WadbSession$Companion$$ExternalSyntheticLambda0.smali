.class public final synthetic Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/net/LocalServerSocket;

.field public final synthetic f$2:[B


# direct methods
.method public synthetic constructor <init>(ILandroid/net/LocalServerSocket;[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda0;->f$0:I

    iput-object p2, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda0;->f$1:Landroid/net/LocalServerSocket;

    iput-object p3, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda0;->f$2:[B

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    .line 0
    iget v0, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda0;->f$0:I

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda0;->f$1:Landroid/net/LocalServerSocket;

    iget-object v2, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda0;->f$2:[B

    invoke-static {v0, v1, v2}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->$r8$lambda$vUvo_4oi8O0HK5l7zsx2TBls564(ILandroid/net/LocalServerSocket;[B)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
