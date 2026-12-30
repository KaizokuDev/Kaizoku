.class final Lcom/kaizo/lol/Ui$Switch;
.super Landroid/view/View;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Switch"
.end annotation


# instance fields
.field private on:Z

.field pos:F

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    .line 296
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 293
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/kaizo/lol/Ui$Switch;->paint:Landroid/graphics/Paint;

    .line 297
    iput-boolean p2, p0, Lcom/kaizo/lol/Ui$Switch;->on:Z

    const/4 v0, 0x0

    if-eqz p2, :cond_init

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_init
    iput v0, p0, Lcom/kaizo/lol/Ui$Switch;->pos:F

    const/4 v0, 0x1

    .line 298
    invoke-virtual {p0, v0}, Lcom/kaizo/lol/Ui$Switch;->setClickable(Z)V

    .line 299
    invoke-virtual {p0, v0}, Lcom/kaizo/lol/Ui$Switch;->setFocusable(Z)V

    .line 300
    return-void
.end method


# virtual methods
.method isOn()Z
    .locals 1

    .line 303
    iget-boolean v0, p0, Lcom/kaizo/lol/Ui$Switch;->on:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 324
    invoke-virtual {p0}, Lcom/kaizo/lol/Ui$Switch;->getHeight()I

    move-result v0

    int-to-float v5, v0

    .line 325
    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v5, v0

    .line 326
    iget-object v1, p0, Lcom/kaizo/lol/Ui$Switch;->paint:Landroid/graphics/Paint;

    invoke-static {}, Landroid/animation/ArgbEvaluator;->getInstance()Landroid/animation/ArgbEvaluator;

    move-result-object v2

    iget v3, p0, Lcom/kaizo/lol/Ui$Switch;->pos:F

    invoke-static {}, Lcom/kaizo/lol/Ui;->-$$Nest$sfgetTRACK_OFF()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sget v7, Lcom/kaizo/lol/Ui;->LEAF:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v3, v6, v7}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 327
    invoke-virtual {p0}, Lcom/kaizo/lol/Ui$Switch;->getWidth()I

    move-result v1

    int-to-float v4, v1

    iget-object v8, p0, Lcom/kaizo/lol/Ui$Switch;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move v6, v0

    move v7, v0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 328
    iget-object v1, p0, Lcom/kaizo/lol/Ui$Switch;->paint:Landroid/graphics/Paint;

    invoke-static {}, Lcom/kaizo/lol/Ui;->-$$Nest$sfgetKNOB()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 329
    invoke-virtual {p0}, Lcom/kaizo/lol/Ui$Switch;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v0, v1

    .line 330
    invoke-virtual {p0}, Lcom/kaizo/lol/Ui$Switch;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v6, v0, v6

    sub-float/2addr v2, v6

    iget v6, p0, Lcom/kaizo/lol/Ui$Switch;->pos:F

    mul-float/2addr v2, v6

    add-float/2addr v2, v0

    .line 331
    iget-object v3, p0, Lcom/kaizo/lol/Ui$Switch;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 332
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 319
    invoke-virtual {p0}, Lcom/kaizo/lol/Ui$Switch;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x42180000    # 38.0f

    invoke-static {p1, p2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0}, Lcom/kaizo/lol/Ui$Switch;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {p2, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/kaizo/lol/Ui$Switch;->setMeasuredDimension(II)V

    .line 320
    return-void
.end method

.method setOn(Z)V
    .locals 6

    .line 307
    iget-boolean v0, p0, Lcom/kaizo/lol/Ui$Switch;->on:Z

    if-eq v0, p1, :cond_0

    .line 308
    iput-boolean p1, p0, Lcom/kaizo/lol/Ui$Switch;->on:Z

    iget v0, p0, Lcom/kaizo/lol/Ui$Switch;->pos:F

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    :cond_1
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v3, 0x1

    aput v1, v2, v3

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    const-wide/16 v4, 0xa0

    invoke-virtual {v3, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v3

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v3, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v0, Lcom/kaizo/lol/Ui$Switch$1;

    invoke-direct {v0, p0}, Lcom/kaizo/lol/Ui$Switch$1;-><init>(Lcom/kaizo/lol/Ui$Switch;)V

    invoke-virtual {v3, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->start()V

    .line 311
    :cond_0
    return-void
.end method

.method toggle()V
    .locals 1

    .line 314
    iget-boolean v0, p0, Lcom/kaizo/lol/Ui$Switch;->on:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/kaizo/lol/Ui$Switch;->setOn(Z)V

    .line 315
    return-void
.end method
