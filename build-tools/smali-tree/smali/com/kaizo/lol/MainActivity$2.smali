.class Lcom/kaizo/lol/MainActivity$2;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kaizo/lol/MainActivity;->startMain()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kaizo/lol/MainActivity;


# direct methods
.method constructor <init>(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$2;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 273
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$2;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetui(Lcom/kaizo/lol/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/kaizo/lol/MainActivity$2;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p2}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetappsReload(Lcom/kaizo/lol/MainActivity;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 274
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$2;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetui(Lcom/kaizo/lol/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/kaizo/lol/MainActivity$2;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p2}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetappsReload(Lcom/kaizo/lol/MainActivity;)Ljava/lang/Runnable;

    move-result-object p2

    const-wide/16 v0, 0x15e

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 275
    return-void
.end method
