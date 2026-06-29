.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->moveAlong(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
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

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;->val$data:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 1458
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapView"
        }
    .end annotation

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1461
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1462
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;->val$data:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "markerId"

    .line 1463
    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1464
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;->val$data:Lcom/alibaba/fastjson/JSONObject;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    invoke-virtual {p1, v0, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->moveAlongMarker(Lcom/alibaba/fastjson/JSONObject;Lcom/taobao/weex/bridge/JSCallback;)V

    goto :goto_0

    :cond_0
    const-string v0, "type"

    const-string v1, "fail"

    .line 1466
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    if-eqz v0, :cond_1

    .line 1468
    invoke-interface {v0, p1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method
