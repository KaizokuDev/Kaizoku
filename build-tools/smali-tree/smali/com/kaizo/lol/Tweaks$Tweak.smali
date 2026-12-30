.class final Lcom/kaizo/lol/Tweaks$Tweak;
.super Ljava/lang/Object;
.source "Tweaks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Tweaks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tweak"
.end annotation


# instance fields
.field final action:Z

.field final defaultOn:Z

.field final desc:Ljava/lang/String;

.field final group:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field final off:Ljava/lang/String;

.field final on:Ljava/lang/String;

.field final run:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 243
    iput-object p1, p0, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    .line 244
    iput-object p2, p0, Lcom/kaizo/lol/Tweaks$Tweak;->label:Ljava/lang/String;

    .line 245
    iput-object p3, p0, Lcom/kaizo/lol/Tweaks$Tweak;->desc:Ljava/lang/String;

    .line 246
    iput-object p4, p0, Lcom/kaizo/lol/Tweaks$Tweak;->group:Ljava/lang/String;

    .line 247
    iput-boolean p5, p0, Lcom/kaizo/lol/Tweaks$Tweak;->action:Z

    .line 248
    iput-boolean p6, p0, Lcom/kaizo/lol/Tweaks$Tweak;->defaultOn:Z

    .line 249
    iput-object p7, p0, Lcom/kaizo/lol/Tweaks$Tweak;->on:Ljava/lang/String;

    .line 250
    iput-object p8, p0, Lcom/kaizo/lol/Tweaks$Tweak;->off:Ljava/lang/String;

    .line 251
    iput-object p9, p0, Lcom/kaizo/lol/Tweaks$Tweak;->run:Ljava/lang/String;

    .line 252
    return-void
.end method
