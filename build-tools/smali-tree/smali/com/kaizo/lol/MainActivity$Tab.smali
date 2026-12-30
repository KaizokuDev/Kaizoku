.class final Lcom/kaizo/lol/MainActivity$Tab;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Tab"
.end annotation


# instance fields
.field bar:Landroid/view/View;

.field sel:Z

.field icon:Landroid/widget/ImageView;

.field id:Ljava/lang/String;

.field label:Landroid/widget/TextView;

.field view:Landroid/widget/LinearLayout;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/kaizo/lol/MainActivity$Tab-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/kaizo/lol/MainActivity$Tab;-><init>()V

    return-void
.end method
