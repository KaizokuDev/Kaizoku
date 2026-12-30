.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/MainActivity;

.field public final synthetic f$1:Lcom/kaizo/lol/Shell$Out;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Lcom/kaizo/lol/Shell$Out;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Shell$Out;Landroid/widget/TextView;Lcom/kaizo/lol/Shell$Out;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;->f$0:Lcom/kaizo/lol/MainActivity;

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;->f$1:Lcom/kaizo/lol/Shell$Out;

    iput-object p3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;->f$3:Lcom/kaizo/lol/Shell$Out;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;->f$0:Lcom/kaizo/lol/MainActivity;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;->f$1:Lcom/kaizo/lol/Shell$Out;

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda60;->f$3:Lcom/kaizo/lol/Shell$Out;

    invoke-virtual {v0, v1, v2, v3}, Lcom/kaizo/lol/MainActivity;->lambda$pcTool$80$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Shell$Out;Landroid/widget/TextView;Lcom/kaizo/lol/Shell$Out;)V

    return-void
.end method
