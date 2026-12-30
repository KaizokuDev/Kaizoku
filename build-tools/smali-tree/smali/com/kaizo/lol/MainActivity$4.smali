.class Lcom/kaizo/lol/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kaizo/lol/MainActivity;->setupStep(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kaizo/lol/MainActivity;

.field final synthetic val$paintPair:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/kaizo/lol/MainActivity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2303
    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$4;->this$0:Lcom/kaizo/lol/MainActivity;

    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$4;->val$paintPair:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 2311
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$4;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputpairCode(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V

    .line 2312
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$4;->val$paintPair:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 2313
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 2305
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 2308
    return-void
.end method
