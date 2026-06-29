.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->addMarkers(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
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

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->val$data:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 1342
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapView"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1345
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1346
    new-instance v1, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    invoke-static {v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$602(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    .line 1348
    :cond_0
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1349
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->val$data:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "clear"

    .line 1350
    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->val$data:Lcom/alibaba/fastjson/JSONObject;

    .line 1351
    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1352
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->destroy()V

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->val$data:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "markers"

    .line 1355
    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :try_start_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1357
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    move-result-object v0

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->val$data:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v2, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->setMarkers(Lcom/alibaba/fastjson/JSONArray;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1359
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    const-string v0, "type"

    const-string v1, "success"

    .line 1362
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    if-eqz v0, :cond_3

    .line 1364
    invoke-interface {v0, p1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_3
    return-void
.end method
