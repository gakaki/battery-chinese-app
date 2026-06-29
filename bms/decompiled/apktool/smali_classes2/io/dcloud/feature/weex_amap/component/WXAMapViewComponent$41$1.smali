.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterCreateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;->execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field mCreateCallBackData:Ljava/lang/String;

.field final synthetic this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;

.field final synthetic val$mapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$1",
            "val$mapView"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;->val$mapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 1411
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClusterCreate(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clusters"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;",
            ">;)V"
        }
    .end annotation

    .line 1415
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 1416
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 1417
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;->val$mapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 1418
    invoke-virtual {v2, v1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterInfo(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;->mCreateCallBackData:Ljava/lang/String;

    const-string v1, "clusters"

    if-eqz p1, :cond_1

    .line 1421
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;->mCreateCallBackData:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 1422
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 1423
    invoke-virtual {p1, v1, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;

    .line 1424
    iget-object v1, v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    invoke-interface {v1, p1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invokeAndKeepAlive(Ljava/lang/Object;)V

    .line 1425
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;->mCreateCallBackData:Ljava/lang/String;

    goto :goto_1

    .line 1428
    :cond_1
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 1429
    invoke-virtual {p1, v1, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;

    .line 1430
    iget-object v1, v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    invoke-interface {v1, p1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invokeAndKeepAlive(Ljava/lang/Object;)V

    .line 1431
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;->mCreateCallBackData:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;->mCreateCallBackData:Ljava/lang/String;

    :cond_3
    :goto_1
    return-void
.end method
