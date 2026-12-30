.class Lcom/kaizo/lol/MainActivity$5;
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


# direct methods
.method constructor <init>(Lcom/kaizo/lol/MainActivity;)V
    .locals 0

    .line 2315
    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$5;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 2323
    iget-object v0, p0, Lcom/kaizo/lol/MainActivity$5;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$fputpairPortText(Lcom/kaizo/lol/MainActivity;Ljava/lang/String;)V

    .line 2324
    iget-object p1, p0, Lcom/kaizo/lol/MainActivity$5;->this$0:Lcom/kaizo/lol/MainActivity;

    invoke-static {p1}, Lcom/kaizo/lol/MainActivity;->-$$Nest$mpaintPairLine(Lcom/kaizo/lol/MainActivity;)V

    .line 2325
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 2317
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 2320
    return-void
.end method
