.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/MainActivity;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/Button;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;->f$0:Lcom/kaizo/lol/MainActivity;

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;->f$2:Landroid/widget/Button;

    iput-object p4, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;->f$0:Lcom/kaizo/lol/MainActivity;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;->f$2:Landroid/widget/Button;

    iget-object v3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda19;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/kaizo/lol/MainActivity;->lambda$setupStep$92$lol-stripes-groot-MainActivity(Landroid/widget/EditText;Landroid/widget/Button;Landroid/widget/TextView;)V

    return-void
.end method
