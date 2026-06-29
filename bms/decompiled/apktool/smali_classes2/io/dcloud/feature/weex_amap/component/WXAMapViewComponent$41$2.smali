.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$2;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;->execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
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

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$2;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$2;->val$mapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 1441
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Lcom/amap/api/maps/model/Marker;Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "marker",
            "cluster"
        }
    .end annotation

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$2;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;

    .line 1444
    iget-object p1, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$2;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;

    .line 1445
    iget-object p1, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$2;->val$mapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0, p2}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterInfo(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invokeAndKeepAlive(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
