.class public final synthetic Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/nsd/NsdServiceInfo;

.field public final synthetic f$1:Lcom/trinadhthatakula/wadb/AdbDiscovery;


# direct methods
.method public synthetic constructor <init>(Landroid/net/nsd/NsdServiceInfo;Lcom/trinadhthatakula/wadb/AdbDiscovery;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda1;->f$0:Landroid/net/nsd/NsdServiceInfo;

    iput-object p2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda1;->f$1:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda1;->f$0:Landroid/net/nsd/NsdServiceInfo;

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda1;->f$1:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    invoke-static {v0, v1}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->$r8$lambda$yxoyrwmjPjCSBDp9XPCNx0KXxs0(Landroid/net/nsd/NsdServiceInfo;Lcom/trinadhthatakula/wadb/AdbDiscovery;)V

    return-void
.end method
