.class public final synthetic Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

.field public final synthetic f$1:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

.field public final synthetic f$2:Landroid/net/nsd/NsdServiceInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda1;->f$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    iput-object p2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda1;->f$1:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    iput-object p3, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda1;->f$2:Landroid/net/nsd/NsdServiceInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda1;->f$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda1;->f$1:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    iget-object v2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda1;->f$2:Landroid/net/nsd/NsdServiceInfo;

    invoke-static {v0, v1, v2}, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->$r8$lambda$a_Mr1zhdOuLOUr75idaIxvY0bLY(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method
