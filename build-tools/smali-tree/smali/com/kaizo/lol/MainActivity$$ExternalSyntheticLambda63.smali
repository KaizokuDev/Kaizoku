.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda63;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/MainActivity;

.field public final synthetic f$1:Lcom/kaizo/lol/Ui$Switch;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Ui$Switch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda63;->f$0:Lcom/kaizo/lol/MainActivity;

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda63;->f$1:Lcom/kaizo/lol/Ui$Switch;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda63;->f$0:Lcom/kaizo/lol/MainActivity;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda63;->f$1:Lcom/kaizo/lol/Ui$Switch;

    invoke-virtual {v0, v1, p1}, Lcom/kaizo/lol/MainActivity;->lambda$hideTool$64$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Ui$Switch;Landroid/view/View;)V

    return-void
.end method
