.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/MainActivity;ZLjava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;->f$0:Lcom/kaizo/lol/MainActivity;

    iput-boolean p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;->f$1:Z

    iput-object p3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;->f$0:Lcom/kaizo/lol/MainActivity;

    iget-boolean v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;->f$1:Z

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda40;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/kaizo/lol/MainActivity;->lambda$outputTool$49$lol-stripes-groot-MainActivity(ZLjava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method
