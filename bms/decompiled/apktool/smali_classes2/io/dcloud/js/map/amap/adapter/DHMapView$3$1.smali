.class Lio/dcloud/js/map/amap/adapter/DHMapView$3$1;
.super Ljava/lang/Object;
.source "DHMapView.java"

# interfaces
.implements Lcom/amap/api/location/AMapLocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/js/map/amap/adapter/DHMapView$3;->activate(Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/dcloud/js/map/amap/adapter/DHMapView$3;


# direct methods
.method constructor <init>(Lio/dcloud/js/map/amap/adapter/DHMapView$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3$1;->this$1:Lio/dcloud/js/map/amap/adapter/DHMapView$3;

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "aMapLocation"
        }
    .end annotation

    .line 420
    invoke-static {p1}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3$1;->this$1:Lio/dcloud/js/map/amap/adapter/DHMapView$3;

    .line 421
    iget-object v0, v0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    iget-object v0, v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mChangedListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3$1;->this$1:Lio/dcloud/js/map/amap/adapter/DHMapView$3;

    .line 423
    iget-object v0, v0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    iget-object v0, v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mChangedListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    invoke-interface {v0, p1}, Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;->onLocationChanged(Landroid/location/Location;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3$1;->this$1:Lio/dcloud/js/map/amap/adapter/DHMapView$3;

    .line 426
    iget-object p1, p1, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3$1;->this$1:Lio/dcloud/js/map/amap/adapter/DHMapView$3;

    iget-object v0, v0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    iget-object v0, v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mSULClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-static {p1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->access$000(Lio/dcloud/js/map/amap/adapter/DHMapView;Lcom/amap/api/location/AMapLocationClient;)V

    :cond_1
    :goto_0
    return-void
.end method
