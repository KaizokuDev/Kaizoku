.class final Lcom/kaizo/lol/MainActivity$Tool;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Tool"
.end annotation


# instance fields
.field final desc:Ljava/lang/String;

.field final icon:I

.field final id:Ljava/lang/String;

.field final label:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 1314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1315
    iput-object p1, p0, Lcom/kaizo/lol/MainActivity$Tool;->id:Ljava/lang/String;

    .line 1316
    iput-object p2, p0, Lcom/kaizo/lol/MainActivity$Tool;->label:Ljava/lang/String;

    .line 1317
    iput-object p3, p0, Lcom/kaizo/lol/MainActivity$Tool;->desc:Ljava/lang/String;

    .line 1318
    iput p4, p0, Lcom/kaizo/lol/MainActivity$Tool;->icon:I

    .line 1319
    return-void
.end method
