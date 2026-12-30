.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/MainActivity;ZZLjava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;->f$0:Lcom/kaizo/lol/MainActivity;

    iput-boolean p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;->f$1:Z

    iput-boolean p3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;->f$2:Z

    iput-object p4, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;->f$0:Lcom/kaizo/lol/MainActivity;

    iget-boolean v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;->f$1:Z

    iget-boolean v2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;->f$2:Z

    iget-object v3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda27;->f$3:Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3}, Lcom/kaizo/lol/MainActivity;->lambda$checkRoot$11$lol-stripes-groot-MainActivity(ZZLjava/util/List;)V

    return-void
.end method
