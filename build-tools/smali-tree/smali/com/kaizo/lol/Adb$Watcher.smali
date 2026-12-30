.class interface abstract Lcom/kaizo/lol/Adb$Watcher;
.super Ljava/lang/Object;
.source "Adb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kaizo/lol/Adb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Watcher"
.end annotation


# virtual methods
.method public abstract onConnected(Z)V
.end method

.method public abstract onConnectionPort(Ljava/lang/Integer;)V
.end method

.method public abstract onLog(Ljava/lang/String;)V
.end method

.method public abstract onPairingError(Ljava/lang/String;)V
.end method

.method public abstract onPairingPort(Ljava/lang/Integer;)V
.end method
