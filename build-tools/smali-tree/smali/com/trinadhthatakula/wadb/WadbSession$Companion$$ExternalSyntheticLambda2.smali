.class public final synthetic Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:Ljava/net/Socket;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda2;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda2;->f$1:Ljava/net/Socket;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda2;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/WadbSession$Companion$$ExternalSyntheticLambda2;->f$1:Ljava/net/Socket;

    invoke-static {v0, v1}, Lcom/trinadhthatakula/wadb/WadbSession$Companion;->$r8$lambda$9FtOUzN268mewA2FeSeg8Kqb0BQ(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/net/Socket;)V

    return-void
.end method
