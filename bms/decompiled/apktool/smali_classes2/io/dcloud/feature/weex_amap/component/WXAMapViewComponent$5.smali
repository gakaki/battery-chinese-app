.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$5;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$OnMapClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->initMap()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$5;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMapClick(Lcom/amap/api/maps/model/LatLng;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "latLng"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$5;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 301
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->hideMarkerCallout()V

    .line 302
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 303
    iget-wide v1, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v2, "longitude"

    invoke-virtual {v0, v2, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    iget-wide v1, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    const-string v1, "latitude"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$5;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v1, "tap"

    .line 305
    invoke-static {p1, v1, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
