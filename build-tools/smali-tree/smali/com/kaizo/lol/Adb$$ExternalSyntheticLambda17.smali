.class public final synthetic Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/Adb$Watcher;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/Adb$Watcher;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda17;->f$0:Lcom/kaizo/lol/Adb$Watcher;

    iput-boolean p2, p0, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda17;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda17;->f$0:Lcom/kaizo/lol/Adb$Watcher;

    iget-boolean v1, p0, Lcom/kaizo/lol/Adb$$ExternalSyntheticLambda17;->f$1:Z

    invoke-static {v0, v1}, Lcom/kaizo/lol/Adb;->lambda$postConnected$2(Lcom/kaizo/lol/Adb$Watcher;Z)V

    return-void
.end method
