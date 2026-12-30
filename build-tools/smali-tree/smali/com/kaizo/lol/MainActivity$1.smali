.class Lcom/kaizo/lol/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/kaizo/lol/Adb$Watcher;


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

    .line 198
    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onPairingError$0(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    .line 211
    invoke-static {p0}, Lcom/kaizo/lol/MainActivity;->-$$Nest$mretryPairWatch(Lcom/kaizo/lol/MainActivity;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onConnected$1$lol-stripes-groot-MainActivity$1()V
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {v0}, Lcom/kaizo/lol/MainActivity;->-$$Nest$mgrantStartPermissions(Lcom/kaizo/lol/MainActivity;)V

    return-void
.end method

.method public onConnected(Z)V
    .locals 2

    .line 223
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputconnBusy(Lcom/kaizo/lol/MainActivity;Z)V

    .line 224
    if-eqz p1, :cond_2

    .line 225
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputpairDone(Lcom/kaizo/lol/MainActivity;Z)V

    .line 226
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetpolicy(Lcom/kaizo/lol/MainActivity;)Lcom/kaizo/lol/Policy;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/kaizo/lol/Policy;->paired(Z)V

    .line 227
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    const-string v0, ""

    invoke-static {p1, v0}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputpairNote(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V

    .line 228
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetpairWatchOn(Lcom/kaizo/lol/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 229
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1, v1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputpairWatchOn(Lcom/kaizo/lol/MainActivity;Z)V

    .line 230
    invoke-static {}, Lcom/kaizo/lol/Adb;->stopPairingWatch()V

    .line 232
    :cond_0
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetpolicy(Lcom/kaizo/lol/MainActivity;)Lcom/kaizo/lol/Policy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/kaizo/lol/Policy;->setupDone()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 233
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1, v1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$mcheckRoot(Lcom/kaizo/lol/MainActivity;Z)V

    .line 236
    :cond_1
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetio(Lcom/kaizo/lol/MainActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/kaizo/lol/MainActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/kaizo/lol/MainActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/kaizo/lol/MainActivity$1;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 237
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$mmaybeAutoRoot(Lcom/kaizo/lol/MainActivity;)V

    goto :goto_0

    .line 238
    :cond_2
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetpairDone(Lcom/kaizo/lol/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 239
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    const-string v0, "The ADB link closed. Kaizoku reconnects by itself while Wireless debugging is on."

    invoke-static {p1, v0}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputpairNote(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V

    .line 241
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetinSetup(Lcom/kaizo/lol/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 242
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {v0}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetsetupAt(Lcom/kaizo/lol/MainActivity;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/kaizo/lol/MainActivity;->-$$Nest$msetupStep(Lcom/kaizo/lol/MainActivity;I)V

    .line 244
    :cond_4
    return-void
.end method

.method public onConnectionPort(Ljava/lang/Integer;)V
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {v0, p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputconnBusy(Lcom/kaizo/lol/MainActivity;Z)V

    .line 218
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$mpairChanged(Lcom/kaizo/lol/MainActivity;)V

    .line 219
    return-void
.end method

.method public onLog(Ljava/lang/String;)V
    .locals 0

    .line 250
    return-void
.end method

.method public onPairingError(Ljava/lang/String;)V
    .locals 4

    .line 207
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {v0, p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputpairSearchError(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V

    .line 208
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputpairWatchOn(Lcom/kaizo/lol/MainActivity;Z)V

    .line 209
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetinSetup(Lcom/kaizo/lol/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetsetupAt(Lcom/kaizo/lol/MainActivity;)I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetpairPortLine(Lcom/kaizo/lol/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 210
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$mpaintPairLine(Lcom/kaizo/lol/MainActivity;)V

    .line 211
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fgetui(Lcom/kaizo/lol/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    new-instance v1, Lcom/kaizo/lol/MainActivity$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/kaizo/lol/MainActivity$1$$ExternalSyntheticLambda1;-><init>(Lcom/kaizo/lol/MainActivity;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 213
    :cond_0
    return-void
.end method

.method public onPairingPort(Ljava/lang/Integer;)V
    .locals 1

    .line 201
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    const-string v0, ""

    invoke-static {p1, v0}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputpairSearchError(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V

    .line 202
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$1;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$mpairChanged(Lcom/kaizo/lol/MainActivity;)V

    .line 203
    return-void
.end method
