.class public final Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;
.super Ljava/lang/Object;
.source "AdbDiscovery.kt"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolveNext()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1",
        "Landroid/net/nsd/NsdManager$ResolveListener;",
        "onResolveFailed",
        "",
        "info",
        "Landroid/net/nsd/NsdServiceInfo;",
        "errorCode",
        "",
        "onServiceResolved",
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
.field final synthetic $entry:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

.field final synthetic this$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;


# direct methods
.method public static synthetic $r8$lambda$6qobQSPf76jhTIMj8LWISYL2ITU(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->onResolveFailed$lambda$0(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$a_Mr1zhdOuLOUr75idaIxvY0bLY(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->onServiceResolved$lambda$1(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method constructor <init>(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/trinadhthatakula/wadb/AdbDiscovery;
    .param p2, "$entry"    # Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    iput-object p1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->this$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    iput-object p2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->$entry:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onResolveFailed$lambda$0(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;I)V
    .locals 0
    .param p0, "this$0"    # Lcom/trinadhthatakula/wadb/AdbDiscovery;
    .param p1, "$entry"    # Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    .param p2, "$errorCode"    # I

    .line 83
    invoke-static {p0, p1, p2}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->access$resolveFailed(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;I)V

    return-void
.end method

.method private static final onServiceResolved$lambda$1(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0
    .param p0, "this$0"    # Lcom/trinadhthatakula/wadb/AdbDiscovery;
    .param p1, "$entry"    # Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    .param p2, "$info"    # Landroid/net/nsd/NsdServiceInfo;

    .line 86
    invoke-static {p0, p1, p2}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->access$resolved(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method


# virtual methods
.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 4
    .param p1, "info"    # Landroid/net/nsd/NsdServiceInfo;
    .param p2, "errorCode"    # I

    const-string v0, "info"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->this$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    invoke-static {v0}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->access$getMain$p(Lcom/trinadhthatakula/wadb/AdbDiscovery;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->this$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    iget-object v2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->$entry:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    new-instance v3, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, v2, p2}, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda0;-><init>(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;I)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 84
    return-void
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 4
    .param p1, "info"    # Landroid/net/nsd/NsdServiceInfo;

    const-string v0, "info"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->this$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    invoke-static {v0}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->access$getMain$p(Lcom/trinadhthatakula/wadb/AdbDiscovery;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->this$0:Lcom/trinadhthatakula/wadb/AdbDiscovery;

    iget-object v2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;->$entry:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    new-instance v3, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1, v2, p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1$$ExternalSyntheticLambda1;-><init>(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;Landroid/net/nsd/NsdServiceInfo;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 87
    return-void
.end method
