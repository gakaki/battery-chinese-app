.class public Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationFailImpl;
.super Lio/dcloud/uniapp/UniError;
.source "index.kt"

# interfaces
.implements Luts/sdk/modules/DCloudUniGetLocationTencentUni1/IGetLocationFail;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0016\u0018\u00002\u00020\u00012\u00020\u0002B\u0015\u0008\u0016\u0012\n\u0010\u0003\u001a\u00060\u0004j\u0002`\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationFailImpl;",
        "Lio/dcloud/uniapp/UniError;",
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/IGetLocationFail;",
        "errCode",
        "",
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationErrorCode;",
        "<init>",
        "(Ljava/lang/Number;)V",
        "uni-getLocation-tencent-uni1_release"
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

    .line 118
    invoke-direct {p0}, Lio/dcloud/uniapp/UniError;-><init>()V

    .line 119
    invoke-static {}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/IndexKt;->getLocationUniErrorSubject()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationFailImpl;->setErrSubject(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p0, p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationFailImpl;->setErrCode(Ljava/lang/Number;)V

    .line 121
    invoke-static {}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/IndexKt;->getLocationUniErrors()Lio/dcloud/uts/Map;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/dcloud/uts/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {p0, p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationFailImpl;->setErrMsg(Ljava/lang/String;)V

    return-void
.end method
