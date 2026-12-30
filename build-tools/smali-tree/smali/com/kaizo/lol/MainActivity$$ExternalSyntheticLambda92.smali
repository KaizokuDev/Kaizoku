.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/MainActivity;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lcom/kaizo/lol/Sys$App;

.field public final synthetic f$3:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/MainActivity;Landroid/content/Context;Lcom/kaizo/lol/Sys$App;Landroid/widget/ImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;->f$0:Lcom/kaizo/lol/MainActivity;

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;->f$2:Lcom/kaizo/lol/Sys$App;

    iput-object p4, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;->f$3:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;->f$0:Lcom/kaizo/lol/MainActivity;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;->f$2:Lcom/kaizo/lol/Sys$App;

    iget-object v3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda92;->f$3:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/kaizo/lol/MainActivity;->lambda$fillAppList$38$lol-stripes-groot-MainActivity(Landroid/content/Context;Lcom/kaizo/lol/Sys$App;Landroid/widget/ImageView;)V

    return-void
.end method
