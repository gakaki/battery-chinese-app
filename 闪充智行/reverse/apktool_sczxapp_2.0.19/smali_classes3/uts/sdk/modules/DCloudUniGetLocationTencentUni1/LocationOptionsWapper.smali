.class public Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;
.super Ljava/lang/Object;
.source "index.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0008\u0016\u0018\u00002\u00020\u0001B\u0011\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J \u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J \u0010\u0012\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0015\u001a\u00020\u0011H\u0016R\u001a\u0010\u0006\u001a\u00020\u0003X\u0096.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\u0005\u00a8\u0006\u0016"
    }
    d2 = {
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;",
        "",
        "option",
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;",
        "<init>",
        "(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;)V",
        "hostOption",
        "getHostOption",
        "()Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;",
        "setHostOption",
        "onLocationChanged",
        "",
        "location",
        "Lcom/tencent/map/geolocation/TencentLocation;",
        "_error",
        "",
        "_reason",
        "",
        "onStatusUpdate",
        "_name",
        "_status",
        "_desc",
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


# instance fields
.field public hostOption:Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;


# direct methods
.method public constructor <init>(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;)V
    .locals 1

    const-string v0, "option"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    invoke-virtual {p0, p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;->setHostOption(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;)V

    return-void
.end method


# virtual methods
.method public getHostOption()Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;
    .locals 1

    .line 171
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;->hostOption:Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "hostOption"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public onLocationChanged(Lcom/tencent/map/geolocation/TencentLocation;ILjava/lang/String;)V
    .locals 9

    const-string p2, "location"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "_reason"

    invoke-static {p3, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 176
    new-instance v0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getLatitude()D

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getLongitude()D

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Ljava/lang/Number;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    move-object v3, p2

    check-cast v3, Ljava/lang/Number;

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getAccuracy()F

    move-result p3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    move-object v4, p3

    check-cast v4, Ljava/lang/Number;

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getAltitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    move-object v5, p3

    check-cast v5, Ljava/lang/Number;

    move-object v6, p2

    check-cast v6, Ljava/lang/Number;

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getAccuracy()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    move-object v7, p2

    check-cast v7, Ljava/lang/Number;

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getAddress()Ljava/lang/String;

    move-result-object v8

    invoke-direct/range {v0 .. v8}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;-><init>(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/String;)V

    .line 177
    invoke-virtual {p0}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;->getHostOption()Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;

    move-result-object p1

    invoke-virtual {p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;->getSuccess()Lkotlin/jvm/functions/Function1;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    :cond_0
    invoke-virtual {p0}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;->getHostOption()Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;

    move-result-object p1

    invoke-virtual {p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;->getComplete()Lkotlin/jvm/functions/Function1;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public onStatusUpdate(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    const-string p2, "_name"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "_desc"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public setHostOption(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 171
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;->hostOption:Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;

    return-void
.end method
