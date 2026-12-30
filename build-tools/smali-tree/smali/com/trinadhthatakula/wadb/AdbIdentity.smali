.class public final Lcom/trinadhthatakula/wadb/AdbIdentity;
.super Ljava/lang/Object;
.source "AdbIdentity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;,
        Lcom/trinadhthatakula/wadb/AdbIdentity$IdentityKeyManager;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0000\u0018\u0000 \u000f2\u00020\u0001:\u0002\u000e\u000fB\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/trinadhthatakula/wadb/AdbIdentity;",
        "",
        "alias",
        "",
        "entry",
        "Ljava/security/KeyStore$PrivateKeyEntry;",
        "<init>",
        "(Ljava/lang/String;Ljava/security/KeyStore$PrivateKeyEntry;)V",
        "getEntry",
        "()Ljava/security/KeyStore$PrivateKeyEntry;",
        "tls",
        "Ljavax/net/ssl/SSLContext;",
        "trust",
        "Ljavax/net/ssl/X509TrustManager;",
        "IdentityKeyManager",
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
.field public static final Companion:Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;

.field private static final KEYSTORE:Ljava/lang/String; = "AndroidKeyStore"

.field private static final allowedIdentityName:Lkotlin/text/Regex;


# instance fields
.field private final alias:Ljava/lang/String;

.field private final entry:Ljava/security/KeyStore$PrivateKeyEntry;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/trinadhthatakula/wadb/AdbIdentity;->Companion:Lcom/trinadhthatakula/wadb/AdbIdentity$Companion;

    .line 56
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "[A-Za-z0-9_.-]{1,64}"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/trinadhthatakula/wadb/AdbIdentity;->allowedIdentityName:Lkotlin/text/Regex;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/security/KeyStore$PrivateKeyEntry;)V
    .locals 1
    .param p1, "alias"    # Ljava/lang/String;
    .param p2, "entry"    # Ljava/security/KeyStore$PrivateKeyEntry;

    const-string v0, "alias"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "entry"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/trinadhthatakula/wadb/AdbIdentity;->alias:Ljava/lang/String;

    iput-object p2, p0, Lcom/trinadhthatakula/wadb/AdbIdentity;->entry:Ljava/security/KeyStore$PrivateKeyEntry;

    return-void
.end method

.method public static final synthetic access$getAllowedIdentityName$cp()Lkotlin/text/Regex;
    .locals 1

    .line 17
    sget-object v0, Lcom/trinadhthatakula/wadb/AdbIdentity;->allowedIdentityName:Lkotlin/text/Regex;

    return-object v0
.end method


# virtual methods
.method public final getEntry()Ljava/security/KeyStore$PrivateKeyEntry;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/trinadhthatakula/wadb/AdbIdentity;->entry:Ljava/security/KeyStore$PrivateKeyEntry;

    return-object v0
.end method

.method public final tls(Ljavax/net/ssl/X509TrustManager;)Ljavax/net/ssl/SSLContext;
    .locals 7
    .param p1, "trust"    # Ljavax/net/ssl/X509TrustManager;

    const-string v0, "trust"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    const-string v0, "TLSv1.3"

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$tls_u24lambda_u240":Ljavax/net/ssl/SSLContext;
    const/4 v2, 0x0

    .line 19
    .local v2, "$i$a$-apply-AdbIdentity$tls$1":I
    const/4 v3, 0x1

    new-array v3, v3, [Lcom/trinadhthatakula/wadb/AdbIdentity$IdentityKeyManager;

    new-instance v4, Lcom/trinadhthatakula/wadb/AdbIdentity$IdentityKeyManager;

    iget-object v5, p0, Lcom/trinadhthatakula/wadb/AdbIdentity;->alias:Ljava/lang/String;

    iget-object v6, p0, Lcom/trinadhthatakula/wadb/AdbIdentity;->entry:Ljava/security/KeyStore$PrivateKeyEntry;

    invoke-direct {v4, v5, v6}, Lcom/trinadhthatakula/wadb/AdbIdentity$IdentityKeyManager;-><init>(Ljava/lang/String;Ljava/security/KeyStore$PrivateKeyEntry;)V

    const/4 v5, 0x0

    aput-object v4, v3, v5

    check-cast v3, [Ljavax/net/ssl/KeyManager;

    filled-new-array {p1}, [Ljavax/net/ssl/X509TrustManager;

    move-result-object v4

    check-cast v4, [Ljavax/net/ssl/TrustManager;

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v4, v5}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 20
    nop

    .line 18
    .end local v1    # "$this$tls_u24lambda_u240":Ljavax/net/ssl/SSLContext;
    .end local v2    # "$i$a$-apply-AdbIdentity$tls$1":I
    const-string v1, "apply(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    return-object v0
.end method
