.class Lcom/kaizo/lol/Ui$Switch$1;
.super Ljava/lang/Object;
.source "Ui.java"
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Ui$Switch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kaizo/lol/Ui$Switch;


# direct methods
.method constructor <init>(Lcom/kaizo/lol/Ui$Switch;)V
    .locals 0

    iput-object p1, p0, Lcom/kaizo/lol/Ui$Switch$1;->this$0:Lcom/kaizo/lol/Ui$Switch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object v1, p0, Lcom/kaizo/lol/Ui$Switch$1;->this$0:Lcom/kaizo/lol/Ui$Switch;

    iput v0, v1, Lcom/kaizo/lol/Ui$Switch;->pos:F

    iget-object v0, p0, Lcom/kaizo/lol/Ui$Switch$1;->this$0:Lcom/kaizo/lol/Ui$Switch;

    invoke-virtual {v0}, Lcom/kaizo/lol/Ui$Switch;->invalidate()V

    return-void
.end method
