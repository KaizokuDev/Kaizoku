.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/MainActivity;

.field public final synthetic f$1:Landroid/widget/Button;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Lcom/kaizo/lol/Tweaks$Tweak;

.field public final synthetic f$4:Lcom/kaizo/lol/Tweaks$Result;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/MainActivity;Landroid/widget/Button;Landroid/widget/TextView;Lcom/kaizo/lol/Tweaks$Tweak;Lcom/kaizo/lol/Tweaks$Result;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;->f$0:Lcom/kaizo/lol/MainActivity;

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;->f$1:Landroid/widget/Button;

    iput-object p3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;->f$3:Lcom/kaizo/lol/Tweaks$Tweak;

    iput-object p5, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;->f$4:Lcom/kaizo/lol/Tweaks$Result;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;->f$0:Lcom/kaizo/lol/MainActivity;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;->f$1:Landroid/widget/Button;

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;->f$3:Lcom/kaizo/lol/Tweaks$Tweak;

    iget-object v4, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda34;->f$4:Lcom/kaizo/lol/Tweaks$Result;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/kaizo/lol/MainActivity;->lambda$tweaksTool$72$lol-stripes-groot-MainActivity(Landroid/widget/Button;Landroid/widget/TextView;Lcom/kaizo/lol/Tweaks$Tweak;Lcom/kaizo/lol/Tweaks$Result;)V

    return-void
.end method
