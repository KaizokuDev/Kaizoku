.class final Lcom/kaizo/lol/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kaizo/lol/Ui$Switch;
    }
.end annotation


# static fields
.field static final C_BLUE:I

.field static final C_ORANGE:I

.field static final C_TEAL:I

.field static final C_RED:I

.field static final C_GREEN:I

.field static final C_STEEL:I

.field static final APP:I

.field static final BG:I

.field static final CLEAR:I

.field static final CODE_BG:I

.field static final CODE_TEXT:I

.field static final FAINT:I

.field static final INK:I

.field private static final KNOB:I

.field static final LEAF:I

.field static final LEAF_DARK:I

.field static final LEAF_SOFT:I

.field static final LINE:I

.field static final LINE2:I

.field static final LOGO_BG:I

.field static final MUTED:I

.field static final PRESS:I

.field static final SIDE:I

.field static final SURFACE:I

.field static final TEXT:I

.field private static final TRACK_OFF:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetKNOB()I
    .locals 1

    sget v0, Lcom/kaizo/lol/Ui;->KNOB:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetTRACK_OFF()I
    .locals 1

    sget v0, Lcom/kaizo/lol/Ui;->TRACK_OFF:I

    return v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-string v0, "#0b0b0c"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->BG:I

    .line 29
    const-string v0, "#0b0b0c"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->APP:I

    .line 30
    const-string v0, "#ee1a1a1e"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->SIDE:I

    .line 31
    const-string v0, "#161617"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->SURFACE:I

    .line 32
    const-string v0, "#14ffffff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->LINE:I

    .line 33
    const-string v0, "#22ffffff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->LINE2:I

    .line 34
    const-string v0, "#f2f2f3"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->TEXT:I

    .line 35
    const-string v0, "#8c8c93"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->MUTED:I

    .line 36
    const-string v0, "#55555c"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->FAINT:I

    .line 37
    const-string v0, "#ae4bfa"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->LEAF:I

    .line 38
    const-string v0, "#8f3dcd"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->LEAF_DARK:I

    .line 39
    const-string v0, "#2a2440"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->LEAF_SOFT:I

    .line 40
    const-string v0, "#130a1c"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->INK:I

    .line 41
    const-string v0, "#ded4f0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->LOGO_BG:I

    .line 42
    const-string v0, "#161617"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->CODE_BG:I

    .line 43
    const-string v0, "#a0a0a8"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->CODE_TEXT:I

    .line 44
    const-string v0, "#232325"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->PRESS:I

    .line 46
    const-string v0, "#303033"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->TRACK_OFF:I

    .line 47
    const-string v0, "#e6e6e8"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->KNOB:I

    const-string v0, "#4a9cf6"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->C_BLUE:I

    const-string v0, "#f0a63a"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->C_ORANGE:I

    const-string v0, "#2bb7a6"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->C_TEAL:I

    const-string v0, "#ef4a56"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->C_RED:I

    const-string v0, "#38c172"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->C_GREEN:I

    const-string v0, "#7b8794"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/kaizo/lol/Ui;->C_STEEL:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 336
    return-void
.end method

.method static badge(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;
    .locals 2

    .line 182
    const/16 v0, 0xc

    invoke-static {p0, p1, v0, p2}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p1

    .line 183
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 184
    const/high16 p2, 0x42c60000    # 99.0f

    invoke-static {p0, p2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    const/4 v0, 0x0

    invoke-static {p3, v0, p2}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 185
    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p0, p2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p3

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, p3, v1, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 186
    return-object p1
.end method

.method static box(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 92
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/kaizo/lol/Ui;->box(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static box(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 96
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 97
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 98
    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 99
    if-eqz p1, :cond_1

    .line 100
    if-lez p3, :cond_0

    goto :goto_0

    :cond_0
    div-int/lit8 p2, p2, 0xa

    const/4 p0, 0x1

    invoke-static {p0, p2}, Ljava/lang/Math;->max(II)I

    move-result p3

    :goto_0
    invoke-virtual {v0, p3, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 102
    :cond_1
    return-object v0
.end method

.method static button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;
    .locals 5

    .line 116
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 117
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 118
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 119
    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/Button;->setTextSize(IF)V

    .line 120
    sget p1, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 121
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setGravity(I)V

    .line 122
    sget p1, Lcom/kaizo/lol/Ui;->SURFACE:I

    sget v1, Lcom/kaizo/lol/Ui;->LINE2:I

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v1, v3}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    sget v1, Lcom/kaizo/lol/Ui;->PRESS:I

    sget v3, Lcom/kaizo/lol/Ui;->LINE2:I

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v1, v3, v4}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/kaizo/lol/Ui;->press(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 123
    const/high16 p1, 0x41800000    # 16.0f

    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 124
    const/high16 p1, 0x42280000    # 42.0f

    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 125
    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 126
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 127
    return-object v0
.end method

.method static confirm(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)V
    .locals 8

    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    sget v5, Lcom/kaizo/lol/Ui;->SURFACE:I

    sget v6, Lcom/kaizo/lol/Ui;->LINE2:I

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {p0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v5, v6, v7}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, p2}, Lcom/kaizo/lol/Ui;->subtitle(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p4, :cond_single

    invoke-static {p0, p4}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lcom/kaizo/lol/Kz$DismissClick;

    invoke-direct {v6, v0}, Lcom/kaizo/lol/Kz$DismissClick;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_single
    invoke-static {p0, p3}, Lcom/kaizo/lol/Ui;->primary(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-eqz p4, :cond_nomargin

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_nomargin
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lcom/kaizo/lol/Kz$ConfirmClick;

    invoke-direct {v6, v0, p5}, Lcom/kaizo/lol/Kz$ConfirmClick;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    const/high16 v5, 0x43960000    # 300.0f

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, -0x2

    invoke-virtual {v3, v5, v6}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method static card(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 5

    .line 191
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 192
    sget v1, Lcom/kaizo/lol/Ui;->CLEAR:I

    sget v2, Lcom/kaizo/lol/Ui;->CLEAR:I

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 193
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v2, v3, v4, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 194
    return-object v0
.end method

.method static codePanel(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 5

    .line 207
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 208
    sget v1, Lcom/kaizo/lol/Ui;->CODE_BG:I

    sget v2, Lcom/kaizo/lol/Ui;->LINE:I

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 209
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v2, v4, v1, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 210
    return-object v0
.end method

.method static column(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 55
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 56
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 57
    return-object v0
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 1

    .line 50
    nop

    .line 51
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 50
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static field(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 8

    .line 153
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 154
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 155
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 158
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 159
    const/4 v1, 0x2

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 160
    sget v1, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 161
    sget v1, Lcom/kaizo/lol/Ui;->FAINT:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 162
    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 163
    const v2, 0x101009c

    filled-new-array {v2}, [I

    move-result-object v2

    sget v3, Lcom/kaizo/lol/Ui;->SURFACE:I

    sget v4, Lcom/kaizo/lol/Ui;->LEAF:I

    .line 164
    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {p0, v7}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v3, v4, v6, v7}, Lcom/kaizo/lol/Ui;->box(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 163
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 165
    const/4 v2, 0x0

    new-array v2, v2, [I

    sget v3, Lcom/kaizo/lol/Ui;->SURFACE:I

    sget v4, Lcom/kaizo/lol/Ui;->LINE2:I

    invoke-static {p0, v5}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {p0, v6}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p1, v6}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v3, v4, v5, p1}, Lcom/kaizo/lol/Ui;->box(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 166
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 167
    const/high16 p1, 0x41500000    # 13.0f

    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v1, v3, p1, p0}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 168
    return-object v0
.end method

.method static icon(Landroid/content/Context;III)Landroid/widget/ImageView;
    .locals 1

    .line 173
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 174
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 175
    sget-object p1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, p3, p1}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 176
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p2, p2

    invoke-static {p0, p2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, p2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-direct {p1, p3, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    return-object v0
.end method

.method static iconRow(Landroid/content/Context;ILjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;
    .locals 4

    .line 253
    const/4 v0, 0x0

    invoke-static {p0, v0, p2, p3, p4}, Lcom/kaizo/lol/Ui;->listRow(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object p2

    .line 254
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 255
    const/4 v1, 0x0

    .line 256
    const/16 p4, 0x12

    invoke-static {p1}, Lcom/kaizo/lol/Ui;->tintFor(I)I

    move-result v0

    invoke-static {p0, p1, p4, v0}, Lcom/kaizo/lol/Ui;->icon(Landroid/content/Context;III)Landroid/widget/ImageView;

    move-result-object p1

    .line 257
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/16 v3, 0x11

    invoke-direct {p4, v2, v0, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p3, p1, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x41b00000    # 22.0f

    invoke-static {p0, p4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, p4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p4

    invoke-direct {p1, v0, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 259
    const/high16 p4, 0x41500000    # 13.0f

    invoke-static {p0, p4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 260
    invoke-virtual {p2, p3, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 261
    return-object p2
.end method

.method static listRow(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View;)Landroid/widget/LinearLayout;
    .locals 7

    .line 216
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 217
    const/high16 v1, 0x42400000    # 48.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 218
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 219
    if-eqz p1, :cond_0

    .line 220
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 221
    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 222
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42100000    # 36.0f

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {p1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 223
    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 224
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    :cond_0
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 227
    const/16 v2, 0xe

    sget v3, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-static {p0, p2, v2, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 228
    const-string v2, "sans-serif-medium"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 229
    const/4 v2, 0x1

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 230
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 231
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    if-eqz p3, :cond_1

    .line 233
    const/16 p2, 0xc

    sget v3, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {p0, p3, p2, v3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p2

    .line 234
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 235
    sget-object p3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 236
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 238
    :cond_1
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    invoke-direct {p2, p3, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 240
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    if-eqz p4, :cond_2

    .line 242
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 244
    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 245
    invoke-virtual {v0, p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    :cond_2
    return-object v0
.end method

.method static mono(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;
    .locals 0

    .line 86
    invoke-static {p0, p1, p2, p3}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p0

    .line 87
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 88
    return-object p0
.end method

.method static panel(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 5

    .line 199
    invoke-static {p0}, Lcom/kaizo/lol/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 200
    sget v1, Lcom/kaizo/lol/Ui;->CLEAR:I

    sget v2, Lcom/kaizo/lol/Ui;->CLEAR:I

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 201
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v2, v4, v1, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 202
    return-object v0
.end method

.method static pill(Landroid/content/Context;Landroid/widget/Button;Z)V
    .locals 3

    .line 145
    if-eqz p2, :cond_0

    sget v0, Lcom/kaizo/lol/Ui;->INK:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/kaizo/lol/Ui;->TEXT:I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 146
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0, p2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 147
    const/high16 v0, 0x41100000    # 9.0f

    if-eqz p2, :cond_1

    .line 148
    sget p2, Lcom/kaizo/lol/Ui;->LEAF:I

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {p2, v2, v1}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    sget v1, Lcom/kaizo/lol/Ui;->LEAF_DARK:I

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v1, v2, p0}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/kaizo/lol/Ui;->press(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    goto :goto_1

    .line 149
    :cond_1
    sget p2, Lcom/kaizo/lol/Ui;->SURFACE:I

    sget v1, Lcom/kaizo/lol/Ui;->LINE2:I

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p2, v1, v2}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    sget v1, Lcom/kaizo/lol/Ui;->PRESS:I

    sget v2, Lcom/kaizo/lol/Ui;->LINE2:I

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v1, v2, p0}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/kaizo/lol/Ui;->press(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    .line 147
    :goto_1
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 150
    return-void
.end method

.method static press(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;
    .locals 2

    .line 107
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 108
    const v1, 0x10100a7

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 109
    const v1, 0x101009c

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 110
    const/4 p1, 0x0

    new-array p1, p1, [I

    invoke-virtual {v0, p1, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 111
    return-object v0
.end method

.method static primary(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;
    .locals 4

    .line 132
    invoke-static {p0, p1}, Lcom/kaizo/lol/Ui;->button(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/Button;

    move-result-object p1

    .line 133
    sget v0, Lcom/kaizo/lol/Ui;->INK:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 134
    const/4 v0, 0x2

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p1, v0, v1}, Landroid/widget/Button;->setTextSize(IF)V

    .line 135
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 136
    sget v0, Lcom/kaizo/lol/Ui;->LEAF:I

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v2}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    sget v2, Lcom/kaizo/lol/Ui;->LEAF_DARK:I

    invoke-static {p0, v1}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v2, v3, v1}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/kaizo/lol/Ui;->press(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 137
    const/high16 v0, 0x41d00000    # 26.0f

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 138
    const/high16 v0, 0x42400000    # 48.0f

    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 139
    invoke-static {p0, v0}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 140
    return-object p1
.end method

.method static ripple(Landroid/view/View;)V
    .locals 1

    .line 266
    const v0, 0x7f020019

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 267
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 268
    return-void
.end method

.method static rowBox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 61
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 62
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 63
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 64
    return-object v0
.end method

.method static rule(Landroid/content/Context;)Landroid/view/View;
    .locals 3

    .line 283
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 284
    sget v1, Lcom/kaizo/lol/Ui;->LINE:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 285
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 286
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v2, 0x1

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 v2, -0x1

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 285
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    return-object v0
.end method

.method static subtitle(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .locals 2

    .line 82
    const/16 v0, 0xc

    sget v1, Lcom/kaizo/lol/Ui;->MUTED:I

    invoke-static {p0, p1, v0, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static tabBg(Landroid/content/Context;Z)Landroid/graphics/drawable/Drawable;
    .locals 3

    if-eqz p1, :cond_0

    const-string v0, "#24ffffff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sget v1, Lcom/kaizo/lol/Ui;->CLEAR:I

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {p0, v2}, Lcom/kaizo/lol/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/kaizo/lol/Ui;->box(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0

    :cond_0
    const p1, 0x7f020019

    invoke-virtual {p0, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static tintFor(I)I
    .locals 1

    const v0, 0x7f020011

    if-ne p0, v0, :t_7f020011

    sget v0, Lcom/kaizo/lol/Ui;->LEAF:I

    return v0

    :t_7f020011
    const v0, 0x7f020018

    if-ne p0, v0, :t_7f020018

    sget v0, Lcom/kaizo/lol/Ui;->LEAF:I

    return v0

    :t_7f020018
    const v0, 0x7f020007

    if-ne p0, v0, :t_7f020007

    sget v0, Lcom/kaizo/lol/Ui;->C_BLUE:I

    return v0

    :t_7f020007
    const v0, 0x7f02000f

    if-ne p0, v0, :t_7f02000f

    sget v0, Lcom/kaizo/lol/Ui;->C_BLUE:I

    return v0

    :t_7f02000f
    const v0, 0x7f020010

    if-ne p0, v0, :t_7f020010

    sget v0, Lcom/kaizo/lol/Ui;->C_BLUE:I

    return v0

    :t_7f020010
    const v0, 0x7f020017

    if-ne p0, v0, :t_7f020017

    sget v0, Lcom/kaizo/lol/Ui;->C_BLUE:I

    return v0

    :t_7f020017
    const v0, 0x7f02000b

    if-ne p0, v0, :t_7f02000b

    sget v0, Lcom/kaizo/lol/Ui;->C_TEAL:I

    return v0

    :t_7f02000b
    const v0, 0x7f020005

    if-ne p0, v0, :t_7f020005

    sget v0, Lcom/kaizo/lol/Ui;->C_TEAL:I

    return v0

    :t_7f020005
    const v0, 0x7f020014

    if-ne p0, v0, :t_7f020014

    sget v0, Lcom/kaizo/lol/Ui;->C_ORANGE:I

    return v0

    :t_7f020014
    const v0, 0x7f020015

    if-ne p0, v0, :t_7f020015

    sget v0, Lcom/kaizo/lol/Ui;->C_ORANGE:I

    return v0

    :t_7f020015
    sget v0, Lcom/kaizo/lol/Ui;->C_STEEL:I

    return v0
.end method

.method static text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;
    .locals 1

    .line 68
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 69
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    const/4 p0, 0x2

    int-to-float p1, p2

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 71
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    return-object v0
.end method

.method static title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .locals 2

    .line 76
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x15

    sget v1, Lcom/kaizo/lol/Ui;->TEXT:I

    invoke-static {p0, p1, v0, v1}, Lcom/kaizo/lol/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;II)Landroid/widget/TextView;

    move-result-object p0

    .line 77
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 78
    return-object p0
.end method
