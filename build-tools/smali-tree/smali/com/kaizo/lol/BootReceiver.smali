.class public final Lcom/kaizo/lol/BootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BootReceiver.java"


# static fields
.field static final EXTRA_AUTOROOT:Ljava/lang/String; = "com.kaizo.lol.AUTOROOT"

.field static final EXTRA_BOOT:Ljava/lang/String; = "com.kaizo.lol.BOOT"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 22
    if-eqz p2, :cond_2

    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_2

    .line 25
    :cond_0
    new-instance p2, Lcom/kaizo/lol/Policy;

    invoke-direct {p2, p1}, Lcom/kaizo/lol/Policy;-><init>(Landroid/content/Context;)V

    .line 26
    invoke-virtual {p2}, Lcom/kaizo/lol/Policy;->autoRoot()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/kaizo/lol/Policy;->setupDone()Z

    move-result p2

    if-eqz p2, :cond_1

    move p2, v1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    .line 31
    :goto_0
    invoke-static {p1}, Lcom/kaizo/lol/Sys;->enableWirelessDebugging(Landroid/content/Context;)I

    .line 33
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/kaizo/lol/MainActivity;

    invoke-direct {v0, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 34
    const/high16 v2, 0x14000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 35
    const-string v2, "com.kaizo.lol.AUTOROOT"

    invoke-virtual {v0, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 36
    const-string p2, "com.kaizo.lol.BOOT"

    invoke-virtual {v0, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 37
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    goto :goto_1

    .line 38
    :catch_0
    move-exception p1

    .line 39
    const-string p2, "Kaizoku"

    const-string v0, "could not open Kaizoku at start"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 41
    :goto_1
    return-void

    .line 23
    :cond_2
    :goto_2
    return-void
.end method
