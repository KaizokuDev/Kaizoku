.class final Lcom/kaizo/lol/Gen;
.super Ljava/lang/Object;
.source "Gen.java"


# static fields
.field static final PROFILES:[Ljava/lang/String;

.field static final WRAP:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 5
    const-string v0, "p1"

    const-string v1, "p2"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/kaizo/lol/Gen;->PROFILES:[Ljava/lang/String;

    .line 6
    const/16 v0, 0x20

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/kaizo/lol/Gen;->WRAP:[B

    return-void

    :array_0
    .array-data 1
        0x52t
        -0x45t
        0x7dt
        -0x1bt
        -0x24t
        -0x21t
        -0x68t
        0x3dt
        -0x14t
        -0x10t
        0x23t
        0x3dt
        -0x6t
        0x34t
        -0x48t
        0x1bt
        -0x7t
        -0x1at
        0x5ct
        -0x3ct
        -0x4bt
        -0x77t
        0x68t
        0x4ct
        0x16t
        -0x5dt
        -0x6at
        0x1dt
        0x6ft
        0x70t
        0x41t
        -0x63t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    return-void
.end method
