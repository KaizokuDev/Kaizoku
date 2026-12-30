.class final Lcom/kaizo/lol/Hider$Status;
.super Ljava/lang/Object;
.source "Hider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Hider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Status"
.end annotation


# instance fields
.field engineSetting:Ljava/lang/String;

.field engineState:Ljava/lang/String;

.field hidden:I

.field hideList:Ljava/lang/String;

.field hideOn:Z

.field ok:Z

.field raw:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    const-string v0, ""

    iput-object v0, p0, Lcom/kaizo/lol/Hider$Status;->engineSetting:Ljava/lang/String;

    .line 45
    iput-object v0, p0, Lcom/kaizo/lol/Hider$Status;->engineState:Ljava/lang/String;

    .line 46
    iput-object v0, p0, Lcom/kaizo/lol/Hider$Status;->hideList:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lcom/kaizo/lol/Hider$Status;->raw:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method engineActive()Z
    .locals 2

    .line 51
    const-string v0, "active"

    iget-object v1, p0, Lcom/kaizo/lol/Hider$Status;->engineState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method engineArmed()Z
    .locals 2

    .line 55
    const-string v0, "armed"

    iget-object v1, p0, Lcom/kaizo/lol/Hider$Status;->engineState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
