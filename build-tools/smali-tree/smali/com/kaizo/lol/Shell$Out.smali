.class final Lcom/kaizo/lol/Shell$Out;
.super Ljava/lang/Object;
.source "Shell.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Shell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Out"
.end annotation


# instance fields
.field final code:I

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/kaizo/lol/Shell$Out;->text:Ljava/lang/String;

    .line 23
    iput p2, p0, Lcom/kaizo/lol/Shell$Out;->code:I

    .line 24
    return-void
.end method


# virtual methods
.method ok()Z
    .locals 1

    .line 27
    iget v0, p0, Lcom/kaizo/lol/Shell$Out;->code:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
