.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda67;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/Sys$App;

.field public final synthetic f$1:Landroid/graphics/drawable/Drawable;

.field public final synthetic f$2:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/Sys$App;Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda67;->f$0:Lcom/kaizo/lol/Sys$App;

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda67;->f$1:Landroid/graphics/drawable/Drawable;

    iput-object p3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda67;->f$2:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda67;->f$0:Lcom/kaizo/lol/Sys$App;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda67;->f$1:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda67;->f$2:Landroid/widget/ImageView;

    invoke-static {v0, v1, v2}, Lcom/kaizo/lol/MainActivity;->lambda$fillAppList$37(Lcom/kaizo/lol/Sys$App;Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView;)V

    return-void
.end method
