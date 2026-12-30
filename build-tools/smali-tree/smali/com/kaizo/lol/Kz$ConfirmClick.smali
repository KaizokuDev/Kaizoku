.class Lcom/kaizo/lol/Kz$ConfirmClick;
.super Ljava/lang/Object;
.source "Kz.java"
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Kz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ConfirmClick"
.end annotation


# instance fields
.field final synthetic action:Ljava/lang/Runnable;

.field final synthetic dialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/kaizo/lol/Kz$ConfirmClick;->dialog:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/kaizo/lol/Kz$ConfirmClick;->action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/kaizo/lol/Kz$ConfirmClick;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, p0, Lcom/kaizo/lol/Kz$ConfirmClick;->action:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
