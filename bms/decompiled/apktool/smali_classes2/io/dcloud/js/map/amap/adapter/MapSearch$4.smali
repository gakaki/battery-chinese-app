.class Lio/dcloud/js/map/amap/adapter/MapSearch$4;
.super Ljava/lang/Object;
.source "MapSearch.java"

# interfaces
.implements Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/js/map/amap/adapter/MapSearch;->getGeocodeLatLon(Lcom/amap/api/services/geocoder/GeocodeQuery;Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

.field final synthetic val$data:Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;

.field final synthetic val$pointType:I


# direct methods
.method constructor <init>(Lio/dcloud/js/map/amap/adapter/MapSearch;ILio/dcloud/js/map/amap/adapter/AMapSearchResultData;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$pointType",
            "val$data"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$4;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    iput p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$4;->val$pointType:I

    iput-object p3, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$4;->val$data:Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;

    .line 426
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGeocodeSearched(Lcom/amap/api/services/geocoder/GeocodeResult;I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "geocodeResult",
            "i"
        }
    .end annotation

    const/16 v0, 0x3e8

    if-ne p2, v0, :cond_1

    .line 432
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/GeocodeResult;->getGeocodeAddressList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 434
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/geocoder/GeocodeAddress;

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$4;->val$pointType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$4;->val$data:Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;

    .line 436
    invoke-virtual {v0}, Lcom/amap/api/services/geocoder/GeocodeAddress;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    iput-object v0, v1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pStart:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$4;->val$data:Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;

    .line 438
    invoke-virtual {v0}, Lcom/amap/api/services/geocoder/GeocodeAddress;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    iput-object v0, v1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pEnd:Ljava/lang/Object;

    .line 440
    :goto_0
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/16 v1, 0x2710

    .line 441
    iput v1, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$4;->val$data:Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;

    .line 442
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$4;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 443
    invoke-static {v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$300(Lio/dcloud/js/map/amap/adapter/MapSearch;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$4;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 446
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lio/dcloud/common/constant/DOMException;->MSG_PARAMETER_ERROR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(\u539f\u9519\u8bef\u53f7"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", \u76f8\u5173SDK\u5b98\u7f51\u67e5\u8be2\u5177\u4f53\u9519\u8bef\u539f\u56e0)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-static {v0, v2, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    .line 448
    :cond_2
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onGeocodeSearched"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/GeocodeResult;->getGeocodeAddressList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "   code="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "map"

    invoke-static {p2, p1}, Lio/dcloud/common/adapter/util/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onRegeocodeSearched(Lcom/amap/api/services/geocoder/RegeocodeResult;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "regeocodeResult",
            "i"
        }
    .end annotation

    return-void
.end method
