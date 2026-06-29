.class Lio/dcloud/js/map/amap/adapter/DHMapView$3;
.super Ljava/lang/Object;
.source "DHMapView.java"

# interfaces
.implements Lcom/amap/api/maps/LocationSource;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/js/map/amap/adapter/DHMapView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;


# direct methods
.method constructor <init>(Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 394
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public activate(Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 409
    iput-object p1, v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mChangedListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 410
    new-instance v0, Lcom/amap/api/location/AMapLocationClient;

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    invoke-virtual {v1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lio/dcloud/js/map/amap/adapter/DHMapView;->mSULClient:Lcom/amap/api/location/AMapLocationClient;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 411
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p1, Lio/dcloud/js/map/amap/adapter/DHMapView;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 412
    iget-object p1, p1, Lio/dcloud/js/map/amap/adapter/DHMapView;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setNoLocReqCgiEnable(Z)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 414
    iget-object p1, p1, Lio/dcloud/js/map/amap/adapter/DHMapView;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 416
    iget-object p1, p1, Lio/dcloud/js/map/amap/adapter/DHMapView;->mSULClient:Lcom/amap/api/location/AMapLocationClient;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    iget-object v0, v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 417
    iget-object p1, p1, Lio/dcloud/js/map/amap/adapter/DHMapView;->mSULClient:Lcom/amap/api/location/AMapLocationClient;

    new-instance v0, Lio/dcloud/js/map/amap/adapter/DHMapView$3$1;

    invoke-direct {v0, p0}, Lio/dcloud/js/map/amap/adapter/DHMapView$3$1;-><init>(Lio/dcloud/js/map/amap/adapter/DHMapView$3;)V

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 430
    iget-object p1, p1, Lio/dcloud/js/map/amap/adapter/DHMapView;->mSULClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 432
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public deactivate()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 399
    iget-object v0, v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mChangedListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    const/4 v1, 0x0

    .line 400
    iput-object v1, v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mChangedListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$3;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 402
    iget-object v1, v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mSULClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-static {v0, v1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->access$000(Lio/dcloud/js/map/amap/adapter/DHMapView;Lcom/amap/api/location/AMapLocationClient;)V

    return-void
.end method
