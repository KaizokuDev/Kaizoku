.class final Lcom/kaizo/lol/Sys$App;
.super Ljava/lang/Object;
.source "Sys.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Sys;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "App"
.end annotation


# instance fields
.field icon:Landroid/graphics/drawable/Drawable;

.field final name:Ljava/lang/String;

.field final pkg:Ljava/lang/String;

.field final system:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/kaizo/lol/Sys$App;->name:Ljava/lang/String;

    .line 43
    iput-object p2, p0, Lcom/kaizo/lol/Sys$App;->pkg:Ljava/lang/String;

    .line 44
    iput-boolean p3, p0, Lcom/kaizo/lol/Sys$App;->system:Z

    .line 45
    return-void
.end method
