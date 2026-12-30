.class final Lcom/kaizo/lol/Rooter$Warn;
.super Ljava/lang/Object;
.source "Rooter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Rooter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Warn"
.end annotation


# instance fields
.field blocks:I

.field stamp:Ljava/lang/String;

.field x28:J


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1143
    const-string v0, ""

    iput-object v0, p0, Lcom/kaizo/lol/Rooter$Warn;->stamp:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/kaizo/lol/Rooter$Warn-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/kaizo/lol/Rooter$Warn;-><init>()V

    return-void
.end method
