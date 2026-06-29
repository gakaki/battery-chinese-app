.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setcontrols(Lcom/alibaba/fastjson/JSONArray;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

.field final synthetic val$controls:Lcom/alibaba/fastjson/JSONArray;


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
            "val$controls"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;->val$controls:Lcom/alibaba/fastjson/JSONArray;

    .line 827
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapView"
        }
    .end annotation

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 830
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$2700(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;

    move-result-object p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 831
    new-instance v0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getRef()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v3}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v3

    iget-object v4, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v4}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$2800(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Landroid/widget/FrameLayout;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;-><init>(Lcom/taobao/weex/WXSDKInstance;Ljava/lang/String;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Landroid/widget/FrameLayout;)V

    invoke-static {p1, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$2702(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;)Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 833
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$2700(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;->val$controls:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {p1, v0}, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->setControls(Lcom/alibaba/fastjson/JSONArray;)V

    return-void
.end method
