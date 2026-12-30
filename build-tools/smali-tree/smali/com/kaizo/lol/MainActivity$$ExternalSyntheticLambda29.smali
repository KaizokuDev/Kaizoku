.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/MainActivity;

.field public final synthetic f$1:Lcom/kaizo/lol/Shell$Out;

.field public final synthetic f$2:Lcom/kaizo/lol/Hider$Status;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Shell$Out;Lcom/kaizo/lol/Hider$Status;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda29;->f$0:Lcom/kaizo/lol/MainActivity;

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda29;->f$1:Lcom/kaizo/lol/Shell$Out;

    iput-object p3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda29;->f$2:Lcom/kaizo/lol/Hider$Status;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda29;->f$0:Lcom/kaizo/lol/MainActivity;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda29;->f$1:Lcom/kaizo/lol/Shell$Out;

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda29;->f$2:Lcom/kaizo/lol/Hider$Status;

    invoke-virtual {v0, v1, v2}, Lcom/kaizo/lol/MainActivity;->lambda$refreshRootStatus$13$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Shell$Out;Lcom/kaizo/lol/Hider$Status;)V

    return-void
.end method
