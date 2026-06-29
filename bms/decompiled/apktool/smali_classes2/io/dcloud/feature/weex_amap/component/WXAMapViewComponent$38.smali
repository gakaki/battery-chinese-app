.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$38;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->initMarkerCluster(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

.field final synthetic val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

.field final synthetic val$data:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$data",
            "val$callback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$38;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$38;->val$data:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$38;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 1320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapView"
        }
    .end annotation

    .line 1323
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1324
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterOverlay()Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    move-result-object v1

    const-string v2, "success"

    const-string v3, "type"

    if-nez v1, :cond_0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$38;->val$data:Lcom/alibaba/fastjson/JSONObject;

    .line 1325
    invoke-virtual {p1, v1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->createClusterOverlay(Lcom/alibaba/fastjson/JSONObject;)V

    .line 1326
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$38;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    if-eqz p1, :cond_1

    .line 1328
    invoke-interface {p1, v0}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    goto :goto_0

    .line 1331
    :cond_0
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$38;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    if-eqz p1, :cond_1

    .line 1333
    invoke-interface {p1, v0}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method
