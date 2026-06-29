.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->updateGroundOverlay(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

.field final synthetic val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

.field final synthetic val$ops:Lcom/alibaba/fastjson/JSONObject;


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
            "val$ops",
            "val$callback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;->val$ops:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 1578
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

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1581
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1582
    new-instance v1, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    invoke-static {v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3502(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;)Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 1584
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;->val$ops:Lcom/alibaba/fastjson/JSONObject;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    invoke-virtual {p1, v0, v1}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->updateGroundOverlay(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    return-void
.end method
