.class final Lcom/kaizo/lol/Pvm$Image;
.super Ljava/lang/Object;
.source "Pvm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Pvm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Image"
.end annotation


# instance fields
.field final canon:[I

.field final program:[B

.field final salt:[B


# direct methods
.method constructor <init>([B[I[B)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/kaizo/lol/Pvm$Image;->program:[B

    .line 39
    iput-object p2, p0, Lcom/kaizo/lol/Pvm$Image;->canon:[I

    .line 40
    iput-object p3, p0, Lcom/kaizo/lol/Pvm$Image;->salt:[B

    .line 41
    return-void
.end method
