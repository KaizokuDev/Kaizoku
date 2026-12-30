.class public Lcom/kaizo/lol/Kz$Click;
.super Ljava/lang/Object;
.source "Kz.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final a:Lcom/kaizo/lol/MainActivity;

.field final id:I


# direct methods
.method constructor <init>(Lcom/kaizo/lol/MainActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/Kz$Click;->a:Lcom/kaizo/lol/MainActivity;

    iput p2, p0, Lcom/kaizo/lol/Kz$Click;->id:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/kaizo/lol/Kz$Click;->a:Lcom/kaizo/lol/MainActivity;

    iget v1, p0, Lcom/kaizo/lol/Kz$Click;->id:I

    invoke-virtual {v0, v1, p1}, Lcom/kaizo/lol/MainActivity;->kzClick(ILandroid/view/View;)V

    return-void
.end method
