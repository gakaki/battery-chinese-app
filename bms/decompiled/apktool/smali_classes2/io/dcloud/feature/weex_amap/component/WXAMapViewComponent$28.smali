.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$28;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setCircles(Lcom/alibaba/fastjson/JSONArray;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

.field final synthetic val$circles:Lcom/alibaba/fastjson/JSONArray;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$circles"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$28;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$28;->val$circles:Lcom/alibaba/fastjson/JSONArray;

    .line 814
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

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$28;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 817
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$2600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;

    move-result-object p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$28;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 818
    new-instance v0, Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$28;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    invoke-static {p1, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$2602(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;)Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$28;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 820
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$2600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$28;->val$circles:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {p1, v0}, Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;->setCircles(Lcom/alibaba/fastjson/JSONArray;)V

    return-void
.end method
