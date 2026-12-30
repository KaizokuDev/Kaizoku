.class final synthetic Lcom/trinadhthatakula/wadb/WadbSession$shell$3$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "WadbSession.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/trinadhthatakula/wadb/WadbSession;->shell(Ljava/lang/String;I)Lcom/trinadhthatakula/wadb/WadbShellResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1018
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function1<",
        "[B",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x530
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 7

    const-class v3, Lcom/trinadhthatakula/wadb/ShellOutput;

    const-string v5, "accept([B)V"

    const/4 v6, 0x0

    const/4 v1, 0x1

    const-string v4, "accept"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 75
    move-object v0, p1

    check-cast v0, [B

    invoke-virtual {p0, v0}, Lcom/trinadhthatakula/wadb/WadbSession$shell$3$1;->invoke([B)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke([B)V
    .locals 1
    .param p1, "p0"    # [B

    const-string v0, "p0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/trinadhthatakula/wadb/WadbSession$shell$3$1;->receiver:Ljava/lang/Object;

    check-cast v0, Lcom/trinadhthatakula/wadb/ShellOutput;

    .line 75
    invoke-virtual {v0, p1}, Lcom/trinadhthatakula/wadb/ShellOutput;->accept([B)V

    return-void
.end method
