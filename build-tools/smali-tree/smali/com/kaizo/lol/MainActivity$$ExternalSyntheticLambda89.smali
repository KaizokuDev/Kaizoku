.class public final synthetic Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda89;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kaizo/lol/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda89;->f$0:Lcom/kaizo/lol/MainActivity;

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda89;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda89;->f$2:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda89;->f$0:Lcom/kaizo/lol/MainActivity;

    iget-object v1, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda89;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/kaizo/lol/MainActivity$$ExternalSyntheticLambda89;->f$2:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v2, p1}, Lcom/kaizo/lol/MainActivity;->lambda$onRootTool$61$lol-stripes-groot-MainActivity(Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
