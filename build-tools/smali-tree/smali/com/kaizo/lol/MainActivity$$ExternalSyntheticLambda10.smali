.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/MainActivity;

.field public final synthetic f$1:Lcom/kaizo/lol/Tweaks$Result;

.field public final synthetic f$2:Lcom/kaizo/lol/Tweaks$Tweak;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/MainActivity;Lcom/kaizo/lol/Tweaks$Result;Lcom/kaizo/lol/Tweaks$Tweak;ZLandroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;->f$0:Lcom/kaizo/lol/MainActivity;

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;->f$1:Lcom/kaizo/lol/Tweaks$Result;

    iput-object p3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;->f$2:Lcom/kaizo/lol/Tweaks$Tweak;

    iput-boolean p4, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;->f$3:Z

    iput-object p5, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;->f$4:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;->f$0:Lcom/kaizo/lol/MainActivity;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;->f$1:Lcom/kaizo/lol/Tweaks$Result;

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;->f$2:Lcom/kaizo/lol/Tweaks$Tweak;

    iget-boolean v3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;->f$3:Z

    iget-object v4, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda10;->f$4:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/kaizo/lol/MainActivity;->lambda$tweaksTool$76$lol-stripes-groot-MainActivity(Lcom/kaizo/lol/Tweaks$Result;Lcom/kaizo/lol/Tweaks$Tweak;ZLandroid/widget/TextView;)V

    return-void
.end method
