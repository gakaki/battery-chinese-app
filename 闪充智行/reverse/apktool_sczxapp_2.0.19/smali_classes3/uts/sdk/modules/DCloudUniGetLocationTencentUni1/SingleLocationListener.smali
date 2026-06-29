.class public Luts/sdk/modules/DCloudUniGetLocationTencentUni1/SingleLocationListener;
.super Ljava/lang/Object;
.source "index.kt"

# interfaces
.implements Lcom/tencent/map/geolocation/TencentLocationListener;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0008\u0016\u0018\u00002\u00020\u0001B\u0011\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J \u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J \u0010\u0012\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0015\u001a\u00020\u0011H\u0016R\u001a\u0010\u0006\u001a\u00020\u0003X\u0096.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\u0005\u00a8\u0006\u0016"
    }
    d2 = {
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/SingleLocationListener;",
        "Lcom/tencent/map/geolocation/TencentLocationListener;",
        "option",
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;",
        "<init>",
        "(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;)V",
        "hostOptionWraper",
        "getHostOptionWraper",
        "()Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;",
        "setHostOptionWraper",
        "onLocationChanged",
        "",
        "location",
        "Lcom/tencent/map/geolocation/TencentLocation;",
        "error",
        "",
        "reason",
        "",
        "onStatusUpdate",
        "name",
        "status",
        "desc",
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
.field public hostOptionWraper:Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;


# direct methods
.method public constructor <init>(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;)V
    .locals 1

    const-string v0, "option"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    invoke-virtual {p0, p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/SingleLocationListener;->setHostOptionWraper(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;)V

    return-void
.end method


# virtual methods
.method public getHostOptionWraper()Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;
    .locals 1

    .line 183
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/SingleLocationListener;->hostOptionWraper:Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "hostOptionWraper"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public onLocationChanged(Lcom/tencent/map/geolocation/TencentLocation;ILjava/lang/String;)V
    .locals 1

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reason"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 188
    invoke-virtual {p0}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/SingleLocationListener;->getHostOptionWraper()Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;->onLocationChanged(Lcom/tencent/map/geolocation/TencentLocation;ILjava/lang/String;)V

    return-void
.end method

.method public onStatusUpdate(Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "desc"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 191
    invoke-virtual {p0}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/SingleLocationListener;->getHostOptionWraper()Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;->onStatusUpdate(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public setHostOptionWraper(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 183
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/SingleLocationListener;->hostOptionWraper:Luts/sdk/modules/DCloudUniGetLocationTencentUni1/LocationOptionsWapper;

    return-void
.end method
