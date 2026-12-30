.class public Lcom/kaizo/lol/Kz$Hover;
.super Ljava/lang/Object;
.source "Kz.java"

# interfaces
.implements Landroid/view/View$OnHoverListener;


# instance fields
.field final a:Lcom/kaizo/lol/MainActivity;

.field final id:I


# direct methods
.method constructor <init>(Lcom/kaizo/lol/MainActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kaizo/lol/Kz$Hover;->a:Lcom/kaizo/lol/MainActivity;

    iput p2, p0, Lcom/kaizo/lol/Kz$Hover;->id:I

    return-void
.end method


# virtual methods
.method public onHover(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    iget-object v0, p0, Lcom/kaizo/lol/Kz$Hover;->a:Lcom/kaizo/lol/MainActivity;

    iget v1, p0, Lcom/kaizo/lol/Kz$Hover;->id:I

    invoke-virtual {v0, v1, p2}, Lcom/kaizo/lol/MainActivity;->kzHover(ILandroid/view/MotionEvent;)V

    const/4 p1, 0x0

    return p1
.end method
