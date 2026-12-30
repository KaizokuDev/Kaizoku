.class public final Lcom/trinadhthatakula/wadb/AdbDiscovery;
.super Ljava/lang/Object;
.source "AdbDiscovery.kt"

# interfaces
.implements Landroid/net/nsd/NsdManager$DiscoveryListener;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAdbDiscovery.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AdbDiscovery.kt\ncom/trinadhthatakula/wadb/AdbDiscovery\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,173:1\n1761#2,3:174\n*S KotlinDebug\n*F\n+ 1 AdbDiscovery.kt\ncom/trinadhthatakula/wadb/AdbDiscovery\n*L\n128#1:174,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0015\u0008\u0000\u0018\u00002\u00020\u00012\u00020\u0002:\u00014Bq\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0014\u0010\u0007\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\t\u0012\u0004\u0012\u00020\n0\u0008\u0012\u0012\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\n0\u0008\u0012\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\n0\u0008\u0012\u001a\u0008\u0002\u0010\u000f\u001a\u0014\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\n0\u0010\u00a2\u0006\u0004\u0008\u0013\u0010\u0014J\u0006\u0010$\u001a\u00020\nJ\u0010\u0010%\u001a\u00020\n2\u0006\u0010&\u001a\u00020\u0011H\u0016J\u0010\u0010\'\u001a\u00020\n2\u0006\u0010&\u001a\u00020\u0011H\u0016J\u0008\u0010(\u001a\u00020\nH\u0002J\u0018\u0010)\u001a\u00020\n2\u0006\u0010*\u001a\u00020\u001c2\u0006\u0010+\u001a\u00020\tH\u0002J\u0018\u0010,\u001a\u00020\n2\u0006\u0010*\u001a\u00020\u001c2\u0006\u0010&\u001a\u00020\u0011H\u0002J\u0010\u0010-\u001a\u00020\n2\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u0010\u0010.\u001a\u00020\n2\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u0018\u0010/\u001a\u00020\n2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010+\u001a\u00020\tH\u0016J\u0018\u00100\u001a\u00020\n2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010+\u001a\u00020\tH\u0016J\u0010\u00101\u001a\u00020\n2\u0006\u00102\u001a\u00020\u000cH\u0002J\u0008\u00103\u001a\u00020\nH\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0007\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\t\u0012\u0004\u0012\u00020\n0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\n0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\n0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u000f\u001a\u0014\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\n0\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0015\u001a\n \u0017*\u0004\u0018\u00010\u00160\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u001c0\u001bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u001c0\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00065"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/AdbDiscovery;",
        "Landroid/net/nsd/NsdManager$DiscoveryListener;",
        "Ljava/io/Closeable;",
        "context",
        "Landroid/content/Context;",
        "serviceType",
        "",
        "onPortChanged",
        "Lkotlin/Function1;",
        "",
        "",
        "onError",
        "Ljava/io/IOException;",
        "onUnresolved",
        "Lcom/trinadhthatakula/wadb/WadbDiscoveryException;",
        "resolve",
        "Lkotlin/Function2;",
        "Landroid/net/nsd/NsdServiceInfo;",
        "Landroid/net/nsd/NsdManager$ResolveListener;",
        "<init>",
        "(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V",
        "nsd",
        "Landroid/net/nsd/NsdManager;",
        "kotlin.jvm.PlatformType",
        "main",
        "Landroid/os/Handler;",
        "found",
        "",
        "Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;",
        "pending",
        "Lkotlin/collections/ArrayDeque;",
        "resolving",
        "",
        "active",
        "registered",
        "closed",
        "start",
        "onServiceFound",
        "info",
        "onServiceLost",
        "resolveNext",
        "resolveFailed",
        "entry",
        "errorCode",
        "resolved",
        "onDiscoveryStarted",
        "onDiscoveryStopped",
        "onStopDiscoveryFailed",
        "onStartDiscoveryFailed",
        "fail",
        "error",
        "close",
        "Candidate",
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
.field private active:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

.field private closed:Z

.field private final found:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;",
            ">;"
        }
    .end annotation
.end field

.field private final main:Landroid/os/Handler;

.field private final nsd:Landroid/net/nsd/NsdManager;

.field private final onError:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/io/IOException;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onPortChanged:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onUnresolved:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/trinadhthatakula/wadb/WadbDiscoveryException;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final pending:Lkotlin/collections/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/collections/ArrayDeque<",
            "Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;",
            ">;"
        }
    .end annotation
.end field

.field private registered:Z

.field private final resolve:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Landroid/net/nsd/NsdServiceInfo;",
            "Landroid/net/nsd/NsdManager$ResolveListener;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private resolving:Z

.field private final serviceType:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$9rzyIsjr6O7f9ojP_VKTPGqQnzc(Lcom/trinadhthatakula/wadb/AdbDiscovery;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->onServiceLost$lambda$0(Lcom/trinadhthatakula/wadb/AdbDiscovery;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HjswPM9oTlnjUtbboWs4eDPjCDY(Lcom/trinadhthatakula/wadb/AdbDiscovery;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->onStartDiscoveryFailed$lambda$0(Lcom/trinadhthatakula/wadb/AdbDiscovery;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$UrrEawK3r74ZQydo7mLZdmdVVWg(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolveFailed$lambda$0(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yxoyrwmjPjCSBDp9XPCNx0KXxs0(Landroid/net/nsd/NsdServiceInfo;Lcom/trinadhthatakula/wadb/AdbDiscovery;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->onServiceFound$lambda$0(Landroid/net/nsd/NsdServiceInfo;Lcom/trinadhthatakula/wadb/AdbDiscovery;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "serviceType"    # Ljava/lang/String;
    .param p3, "onPortChanged"    # Lkotlin/jvm/functions/Function1;
    .param p4, "onError"    # Lkotlin/jvm/functions/Function1;
    .param p5, "onUnresolved"    # Lkotlin/jvm/functions/Function1;
    .param p6, "resolve"    # Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/io/IOException;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/trinadhthatakula/wadb/WadbDiscoveryException;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroid/net/nsd/NsdServiceInfo;",
            "-",
            "Landroid/net/nsd/NsdManager$ResolveListener;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "serviceType"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onPortChanged"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onError"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onUnresolved"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "resolve"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->serviceType:Ljava/lang/String;

    .line 29
    iput-object p3, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->onPortChanged:Lkotlin/jvm/functions/Function1;

    .line 30
    iput-object p4, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->onError:Lkotlin/jvm/functions/Function1;

    .line 31
    iput-object p5, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->onUnresolved:Lkotlin/jvm/functions/Function1;

    .line 32
    iput-object p6, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolve:Lkotlin/jvm/functions/Function2;

    .line 35
    const-class v0, Landroid/net/nsd/NsdManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/nsd/NsdManager;

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->main:Landroid/os/Handler;

    .line 39
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->found:Ljava/util/Map;

    .line 40
    new-instance v0, Lkotlin/collections/ArrayDeque;

    invoke-direct {v0}, Lkotlin/collections/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->pending:Lkotlin/collections/ArrayDeque;

    .line 26
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    .line 26
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_0

    .line 33
    new-instance p6, Lcom/trinadhthatakula/wadb/AdbDiscovery$1;

    const-class p7, Landroid/net/nsd/NsdManager;

    invoke-virtual {p1, p7}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p7

    const-string p8, "getSystemService(...)"

    invoke-static {p7, p8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p6, p7}, Lcom/trinadhthatakula/wadb/AdbDiscovery$1;-><init>(Ljava/lang/Object;)V

    check-cast p6, Lkotlin/jvm/functions/Function2;

    move-object v6, p6

    goto :goto_0

    .line 26
    :cond_0
    move-object v6, p6

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/trinadhthatakula/wadb/AdbDiscovery;-><init>(Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V

    .line 34
    return-void
.end method

.method public static final synthetic access$getMain$p(Lcom/trinadhthatakula/wadb/AdbDiscovery;)Landroid/os/Handler;
    .locals 1
    .param p0, "$this"    # Lcom/trinadhthatakula/wadb/AdbDiscovery;

    .line 25
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->main:Landroid/os/Handler;

    return-object v0
.end method

.method public static final synthetic access$resolveFailed(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;I)V
    .locals 0
    .param p0, "$this"    # Lcom/trinadhthatakula/wadb/AdbDiscovery;
    .param p1, "entry"    # Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    .param p2, "errorCode"    # I

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolveFailed(Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;I)V

    return-void
.end method

.method public static final synthetic access$resolved(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0
    .param p0, "$this"    # Lcom/trinadhthatakula/wadb/AdbDiscovery;
    .param p1, "entry"    # Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    .param p2, "info"    # Landroid/net/nsd/NsdServiceInfo;

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolved(Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method private final fail(Ljava/io/IOException;)V
    .locals 1
    .param p1, "error"    # Ljava/io/IOException;

    .line 151
    iget-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->closed:Z

    if-nez v0, :cond_0

    .line 152
    invoke-virtual {p0}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->close()V

    .line 153
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->onError:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    :cond_0
    return-void
.end method

.method private static final onServiceFound$lambda$0(Landroid/net/nsd/NsdServiceInfo;Lcom/trinadhthatakula/wadb/AdbDiscovery;)V
    .locals 4
    .param p0, "$info"    # Landroid/net/nsd/NsdServiceInfo;
    .param p1, "this$0"    # Lcom/trinadhthatakula/wadb/AdbDiscovery;

    .line 54
    new-instance v0, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;-><init>(Landroid/net/nsd/NsdServiceInfo;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 55
    .local v0, "entry":Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    iget-boolean v1, p1, Lcom/trinadhthatakula/wadb/AdbDiscovery;->closed:Z

    if-nez v1, :cond_0

    iget-object v1, p1, Lcom/trinadhthatakula/wadb/AdbDiscovery;->found:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 56
    iget-object v1, p1, Lcom/trinadhthatakula/wadb/AdbDiscovery;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v1, v0}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 57
    invoke-direct {p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolveNext()V

    .line 59
    :cond_0
    return-void
.end method

.method private static final onServiceLost$lambda$0(Lcom/trinadhthatakula/wadb/AdbDiscovery;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 3
    .param p0, "this$0"    # Lcom/trinadhthatakula/wadb/AdbDiscovery;
    .param p1, "$info"    # Landroid/net/nsd/NsdServiceInfo;

    .line 64
    iget-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->found:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    if-nez v0, :cond_1

    return-void

    .line 66
    .local v0, "lost":Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    :cond_1
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 67
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->active:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    if-ne v1, v0, :cond_2

    .line 68
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->active:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    .line 69
    iget-object v2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->onPortChanged:Lkotlin/jvm/functions/Function1;

    invoke-interface {v2, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    :cond_2
    return-void
.end method

.method private static final onStartDiscoveryFailed$lambda$0(Lcom/trinadhthatakula/wadb/AdbDiscovery;I)V
    .locals 1
    .param p0, "this$0"    # Lcom/trinadhthatakula/wadb/AdbDiscovery;
    .param p1, "$errorCode"    # I

    .line 147
    new-instance v0, Lcom/trinadhthatakula/wadb/WadbDiscoveryException;

    invoke-direct {v0, p1}, Lcom/trinadhthatakula/wadb/WadbDiscoveryException;-><init>(I)V

    check-cast v0, Ljava/io/IOException;

    invoke-direct {p0, v0}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->fail(Ljava/io/IOException;)V

    return-void
.end method

.method private final resolveFailed(Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;I)V
    .locals 6
    .param p1, "entry"    # Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    .param p2, "errorCode"    # I

    .line 98
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolving:Z

    .line 99
    iget-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->found:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;->getInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_3

    .line 101
    new-instance v0, Lcom/trinadhthatakula/wadb/WadbDiscoveryException;

    invoke-direct {v0, p2}, Lcom/trinadhthatakula/wadb/WadbDiscoveryException;-><init>(I)V

    .line 102
    .local v0, "error":Lcom/trinadhthatakula/wadb/WadbDiscoveryException;
    const/4 v1, 0x7

    if-ne p2, v1, :cond_1

    .line 103
    move-object v1, v0

    check-cast v1, Ljava/io/IOException;

    invoke-direct {p0, v1}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->fail(Ljava/io/IOException;)V

    .line 104
    return-void

    .line 106
    :cond_1
    invoke-static {}, Lcom/trinadhthatakula/wadb/AdbDiscoveryKt;->access$getResolveRetryDelaysMs$p()[J

    move-result-object v1

    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;->getRetries()I

    move-result v2

    invoke-static {v1, v2}, Lkotlin/collections/ArraysKt;->getOrNull([JI)Ljava/lang/Long;

    move-result-object v1

    .line 107
    .local v1, "delay":Ljava/lang/Long;
    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/WadbDiscoveryException;->isTransient()Z

    move-result v2

    if-eqz v2, :cond_2

    if-eqz v1, :cond_2

    .line 108
    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;->getRetries()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v2}, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;->setRetries(I)V

    .line 109
    iget-object v2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->main:Landroid/os/Handler;

    new-instance v3, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda2;-><init>(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;)V

    .line 114
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 109
    invoke-virtual {v2, v3, p1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    goto :goto_0

    .line 117
    :cond_2
    iget-object v2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->onUnresolved:Lkotlin/jvm/functions/Function1;

    invoke-interface {v2, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    .end local v0    # "error":Lcom/trinadhthatakula/wadb/WadbDiscoveryException;
    .end local v1    # "delay":Ljava/lang/Long;
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolveNext()V

    .line 121
    return-void
.end method

.method private static final resolveFailed$lambda$0(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;)V
    .locals 2
    .param p0, "this$0"    # Lcom/trinadhthatakula/wadb/AdbDiscovery;
    .param p1, "$entry"    # Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    .line 110
    iget-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->found:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;->getInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 111
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v0, p1}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 112
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolveNext()V

    .line 114
    :cond_0
    return-void
.end method

.method private final resolveNext()V
    .locals 5

    .line 75
    iget-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolving:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->closed:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->pending:Lkotlin/collections/ArrayDeque;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 77
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v0}, Lkotlin/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    .line 78
    .local v0, "entry":Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    iget-object v2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->found:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;->getInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_0

    .line 79
    iput-boolean v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolving:Z

    .line 80
    nop

    .line 81
    :try_start_0
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolve:Lkotlin/jvm/functions/Function2;

    invoke-virtual {v0}, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;->getInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v2

    new-instance v3, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;

    invoke-direct {v3, p0, v0}, Lcom/trinadhthatakula/wadb/AdbDiscovery$resolveNext$1;-><init>(Lcom/trinadhthatakula/wadb/AdbDiscovery;Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;)V

    invoke-interface {v1, v2, v3}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    return-void

    .line 90
    :catch_0
    move-exception v1

    .line 91
    .local v1, "error":Ljava/lang/SecurityException;
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Local network discovery permission is required."

    move-object v4, v1

    check-cast v4, Ljava/lang/Throwable;

    invoke-direct {v2, v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v2}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->fail(Ljava/io/IOException;)V

    .line 92
    return-void

    .line 95
    .end local v0    # "entry":Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    .end local v1    # "error":Ljava/lang/SecurityException;
    :cond_1
    return-void

    .line 75
    :cond_2
    :goto_0
    return-void
.end method

.method private final resolved(Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;Landroid/net/nsd/NsdServiceInfo;)V
    .locals 10
    .param p1, "entry"    # Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;
    .param p2, "info"    # Landroid/net/nsd/NsdServiceInfo;

    .line 124
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolving:Z

    .line 125
    iget-boolean v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->closed:Z

    if-eqz v1, :cond_0

    return-void

    .line 126
    :cond_0
    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->found:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;->getInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_9

    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v1

    const/4 v2, 0x1

    if-gt v2, v1, :cond_1

    const/high16 v3, 0x10000

    if-ge v1, v3, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    if-eqz v1, :cond_9

    .line 127
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    if-lt v1, v3, :cond_2

    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v1

    const-string v3, "getHostAddresses(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOfNotNull(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 128
    .local v1, "addresses":Ljava/util/List;
    :goto_1
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 174
    .local v4, "$i$f$any":I
    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_3

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_5

    .line 175
    :cond_3
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/net/InetAddress;

    .local v7, "address":Ljava/net/InetAddress;
    const/4 v8, 0x0

    .line 129
    .local v8, "$i$a$-any-AdbDiscovery$resolved$local$1":I
    invoke-virtual {v7}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v9

    if-nez v9, :cond_7

    .line 130
    :try_start_0
    invoke-static {v7}, Ljava/net/NetworkInterface;->getByInetAddress(Ljava/net/InetAddress;)Ljava/net/NetworkInterface;

    move-result-object v9
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v9, :cond_5

    move v9, v2

    goto :goto_2

    :cond_5
    move v9, v0

    goto :goto_2

    .line 131
    :catch_0
    move-exception v9

    .line 132
    .local v9, "<unused var>":Ljava/net/SocketException;
    move v9, v0

    .line 129
    .end local v9    # "<unused var>":Ljava/net/SocketException;
    :goto_2
    if-eqz v9, :cond_6

    goto :goto_3

    :cond_6
    move v9, v0

    goto :goto_4

    :cond_7
    :goto_3
    move v9, v2

    .line 133
    :goto_4
    nop

    .line 175
    .end local v7    # "address":Ljava/net/InetAddress;
    .end local v8    # "$i$a$-any-AdbDiscovery$resolved$local$1":I
    if-eqz v9, :cond_4

    move v0, v2

    goto :goto_5

    .line 176
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_8
    nop

    .line 128
    .end local v3    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$any":I
    :goto_5
    nop

    .line 135
    .local v0, "local":Z
    if-eqz v0, :cond_9

    .line 136
    iput-object p1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->active:Lcom/trinadhthatakula/wadb/AdbDiscovery$Candidate;

    .line 137
    iget-object v2, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->onPortChanged:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    .end local v0    # "local":Z
    .end local v1    # "addresses":Ljava/util/List;
    :cond_9
    invoke-direct {p0}, Lcom/trinadhthatakula/wadb/AdbDiscovery;->resolveNext()V

    .line 141
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 158
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 159
    iget-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 160
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->closed:Z

    .line 161
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 162
    iget-boolean v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->registered:Z

    if-eqz v0, :cond_1

    .line 163
    nop

    .line 164
    :try_start_0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    move-object v1, p0

    check-cast v1, Landroid/net/nsd/NsdManager$DiscoveryListener;

    invoke-virtual {v0, v1}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 165
    :catch_0
    move-exception v0

    .line 169
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v0}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 170
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->found:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 171
    return-void

    .line 158
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Check failed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onDiscoveryStarted(Ljava/lang/String;)V
    .locals 1
    .param p1, "serviceType"    # Ljava/lang/String;

    const-string v0, "serviceType"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    return-void
.end method

.method public onDiscoveryStopped(Ljava/lang/String;)V
    .locals 1
    .param p1, "serviceType"    # Ljava/lang/String;

    const-string v0, "serviceType"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    return-void
.end method

.method public onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 2
    .param p1, "info"    # Landroid/net/nsd/NsdServiceInfo;

    const-string v0, "info"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->main:Landroid/os/Handler;

    new-instance v1, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p0}, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda1;-><init>(Landroid/net/nsd/NsdServiceInfo;Lcom/trinadhthatakula/wadb/AdbDiscovery;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 60
    return-void
.end method

.method public onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 2
    .param p1, "info"    # Landroid/net/nsd/NsdServiceInfo;

    const-string v0, "info"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->main:Landroid/os/Handler;

    new-instance v1, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda0;-><init>(Lcom/trinadhthatakula/wadb/AdbDiscovery;Landroid/net/nsd/NsdServiceInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 72
    return-void
.end method

.method public onStartDiscoveryFailed(Ljava/lang/String;I)V
    .locals 2
    .param p1, "serviceType"    # Ljava/lang/String;
    .param p2, "errorCode"    # I

    const-string v0, "serviceType"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->main:Landroid/os/Handler;

    new-instance v1, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2}, Lcom/trinadhthatakula/wadb/AdbDiscovery$$ExternalSyntheticLambda3;-><init>(Lcom/trinadhthatakula/wadb/AdbDiscovery;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 148
    return-void
.end method

.method public onStopDiscoveryFailed(Ljava/lang/String;I)V
    .locals 1
    .param p1, "serviceType"    # Ljava/lang/String;
    .param p2, "errorCode"    # I

    const-string v0, "serviceType"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    return-void
.end method

.method public final start()V
    .locals 4

    .line 47
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    iget-object v1, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->serviceType:Ljava/lang/String;

    move-object v2, p0

    check-cast v2, Landroid/net/nsd/NsdManager$DiscoveryListener;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V

    .line 49
    iput-boolean v3, p0, Lcom/trinadhthatakula/wadb/AdbDiscovery;->registered:Z

    .line 50
    return-void

    .line 47
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Check failed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
