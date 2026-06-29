.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->showMyLocation(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

.field final synthetic val$isShow:Z


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$isShow"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->val$isShow:Z

    .line 975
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

    iget-boolean v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->val$isShow:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 979
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMyLocationCallBack:Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    if-nez v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$2900(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 980
    new-instance v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34$1;

    invoke-direct {v1, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34$1;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;)V

    iput-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMyLocationCallBack:Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    .line 989
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationEnabled(Z)V

    .line 990
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v1, v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMyLocationCallBack:Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setOnMyLocationChangeListener(Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 991
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 992
    new-instance v1, Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-direct {v1}, Lcom/amap/api/maps/model/MyLocationStyle;-><init>()V

    invoke-static {v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3202(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/amap/api/maps/model/MyLocationStyle;)Lcom/amap/api/maps/model/MyLocationStyle;

    .line 994
    :cond_0
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MyLocationStyle;->myLocationType(I)Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setMyLocationStyle(Lcom/amap/api/maps/model/MyLocationStyle;)V

    goto :goto_0

    .line 997
    :cond_1
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationEnabled(Z)V

    .line 998
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setOnMyLocationChangeListener(Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;)V

    :cond_2
    :goto_0
    return-void
.end method
