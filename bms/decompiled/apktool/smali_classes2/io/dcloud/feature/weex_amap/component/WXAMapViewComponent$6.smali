.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$OnMarkerClickListener;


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

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 310
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    if-eqz p1, :cond_8

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 316
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 319
    :cond_0
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 320
    invoke-static {v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object v2

    invoke-virtual {v2, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->getWXMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    move-result-object v2

    const-string v3, "markerId"

    if-eqz v2, :cond_5

    .line 322
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setToTop()V

    .line 323
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getId(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v3

    if-eqz v3, :cond_2

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 325
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->hideMarkerCallout()V

    .line 326
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->isAlwaysDisPlay()Z

    move-result p1

    if-nez p1, :cond_4

    .line 327
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->isCalloutShown()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 328
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->hideCallout()V

    goto :goto_0

    .line 330
    :cond_1
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->showCallout()V

    goto :goto_0

    .line 334
    :cond_2
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->isInfoWindowShown()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 335
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    goto :goto_0

    .line 337
    :cond_3
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->showInfoWindow()V

    :cond_4
    :goto_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v2, "markertap"

    .line 340
    invoke-static {p1, v2, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Ljava/lang/Object;)V

    return v1

    :cond_5
    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 343
    invoke-static {v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object v2

    invoke-virtual {v2, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->getCalloutToWXMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 345
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getId(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v3, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v2, "callouttap"

    .line 346
    invoke-static {p1, v2, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Ljava/lang/Object;)V

    return v1

    :cond_6
    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 349
    invoke-static {v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object v2

    invoke-virtual {v2, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->getLabelToWXMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 351
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getId(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v3, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v2, "labeltap"

    .line 352
    invoke-static {p1, v2, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Ljava/lang/Object;)V

    return v1

    :cond_7
    if-nez v2, :cond_8

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 358
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v2

    invoke-static {v0, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$700(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/amap/api/maps/model/LatLng;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 359
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 360
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v2

    iget-wide v2, v2, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-string v3, "longitude"

    invoke-virtual {v0, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iget-wide v2, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    const-string v2, "latitude"

    invoke-virtual {v0, v2, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v2, "anchorpointtap"

    .line 362
    invoke-static {p1, v2, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Ljava/lang/Object;)V

    return v1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method
