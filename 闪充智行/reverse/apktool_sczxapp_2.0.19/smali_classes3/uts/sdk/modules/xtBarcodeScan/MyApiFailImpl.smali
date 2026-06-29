.class public Luts/sdk/modules/xtBarcodeScan/MyApiFailImpl;
.super Lio/dcloud/uniapp/UniError;
.source "index.kt"

# interfaces
.implements Luts/sdk/modules/xtBarcodeScan/MyApiFail;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0016\u0018\u00002\u00020\u00012\u00020\u0002B\u0015\u0008\u0016\u0012\n\u0010\u0003\u001a\u00060\u0004j\u0002`\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Luts/sdk/modules/xtBarcodeScan/MyApiFailImpl;",
        "Lio/dcloud/uniapp/UniError;",
        "Luts/sdk/modules/xtBarcodeScan/MyApiFail;",
        "errCode",
        "",
        "Luts/sdk/modules/xtBarcodeScan/MyApiErrorCode;",
        "<init>",
        "(Ljava/lang/Number;)V",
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


# direct methods
.method public constructor <init>(Ljava/lang/Number;)V
    .locals 1

    const-string v0, "errCode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    invoke-direct {p0}, Lio/dcloud/uniapp/UniError;-><init>()V

    .line 56
    invoke-static {}, Luts/sdk/modules/xtBarcodeScan/IndexKt;->getUniErrorSubject()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Luts/sdk/modules/xtBarcodeScan/MyApiFailImpl;->setErrSubject(Ljava/lang/String;)V

    .line 57
    invoke-virtual {p0, p1}, Luts/sdk/modules/xtBarcodeScan/MyApiFailImpl;->setErrCode(Ljava/lang/Number;)V

    .line 58
    invoke-static {}, Luts/sdk/modules/xtBarcodeScan/IndexKt;->getMyAPIErrors()Lio/dcloud/uts/Map;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/dcloud/uts/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {p0, p1}, Luts/sdk/modules/xtBarcodeScan/MyApiFailImpl;->setErrMsg(Ljava/lang/String;)V

    return-void
.end method
