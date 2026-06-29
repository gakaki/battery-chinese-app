.class public Luts/sdk/modules/xtBarcodeScan/UTSScanResultCallback;
.super Ljava/lang/Object;
.source "index.kt"

# interfaces
.implements Lcom/xtao/barcodescan/module/ScanResultCallback;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0016\u0018\u00002\u00020\u0001B\u0011\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0012\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0016R\u001a\u0010\u0006\u001a\u00020\u0003X\u0096.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\u0005\u00a8\u0006\u000e"
    }
    d2 = {
        "Luts/sdk/modules/xtBarcodeScan/UTSScanResultCallback;",
        "Lcom/xtao/barcodescan/module/ScanResultCallback;",
        "option",
        "Luts/sdk/modules/xtBarcodeScan/ScanOptions;",
        "<init>",
        "(Luts/sdk/modules/xtBarcodeScan/ScanOptions;)V",
        "op",
        "getOp",
        "()Luts/sdk/modules/xtBarcodeScan/ScanOptions;",
        "setOp",
        "onResult",
        "",
        "result",
        "",
        "xt-barcode-scan_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field public op:Luts/sdk/modules/xtBarcodeScan/ScanOptions;


# direct methods
.method public constructor <init>(Luts/sdk/modules/xtBarcodeScan/ScanOptions;)V
    .locals 1

    const-string v0, "option"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    invoke-virtual {p0, p1}, Luts/sdk/modules/xtBarcodeScan/UTSScanResultCallback;->setOp(Luts/sdk/modules/xtBarcodeScan/ScanOptions;)V

    return-void
.end method


# virtual methods
.method public getOp()Luts/sdk/modules/xtBarcodeScan/ScanOptions;
    .locals 1

    .line 77
    iget-object v0, p0, Luts/sdk/modules/xtBarcodeScan/UTSScanResultCallback;->op:Luts/sdk/modules/xtBarcodeScan/ScanOptions;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "op"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public onResult(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 83
    :cond_0
    const-string p1, "no data"

    .line 86
    :goto_0
    invoke-virtual {p0}, Luts/sdk/modules/xtBarcodeScan/UTSScanResultCallback;->getOp()Luts/sdk/modules/xtBarcodeScan/ScanOptions;

    move-result-object v0

    invoke-virtual {v0}, Luts/sdk/modules/xtBarcodeScan/ScanOptions;->getComplete()Lkotlin/jvm/functions/Function1;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public setOp(Luts/sdk/modules/xtBarcodeScan/ScanOptions;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    iput-object p1, p0, Luts/sdk/modules/xtBarcodeScan/UTSScanResultCallback;->op:Luts/sdk/modules/xtBarcodeScan/ScanOptions;

    return-void
.end method
