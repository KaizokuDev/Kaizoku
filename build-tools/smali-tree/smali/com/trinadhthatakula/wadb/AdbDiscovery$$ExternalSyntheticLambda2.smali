.class public final synthetic Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

.field public final synthetic f$1:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;


# direct methods
.method public synthetic constructor <init>(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda2;->f$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    iput-object p2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda2;->f$1:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda2;->f$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda2;->f$1:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    invoke-static {v0, v1}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->$r8$lambda$UrrEawK3r74ZQydo7mLZdmdVVWg(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;)V

    return-void
.end method
