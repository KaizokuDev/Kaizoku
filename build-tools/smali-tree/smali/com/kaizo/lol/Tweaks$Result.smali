.class final Lcom/kaizo/lol/Tweaks$Result;
.super Ljava/lang/Object;
.source "Tweaks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Tweaks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field final answered:Z

.field final ok:Z

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(ZZLjava/lang/String;)V
    .locals 0

    .line 488
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 489
    iput-boolean p1, p0, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    .line 490
    iput-boolean p2, p0, Lcom/kaizo/lol/Tweaks$Result;->answered:Z

    .line 491
    iput-object p3, p0, Lcom/kaizo/lol/Tweaks$Result;->text:Ljava/lang/String;

    .line 492
    return-void
.end method
