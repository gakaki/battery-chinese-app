.class public Lcom/mtxny/ibms/AlarmDetails;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "AlarmDetails.java"

# interfaces
.implements Lcom/amap/api/maps/LocationSource;
.implements Lcom/amap/api/location/AMapLocationListener;


# instance fields
.field private aMap:Lcom/amap/api/maps/AMap;

.field private mGPSModeGroup:Landroid/widget/RadioGroup;

.field private mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

.field private mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

.field private mapView:Lcom/amap/api/maps/MapView;

.field private mlocationClient:Lcom/amap/api/location/AMapLocationClient;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method

.method private init()V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->aMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_0

    .line 51
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->aMap:Lcom/amap/api/maps/AMap;

    .line 52
    invoke-direct {p0}, Lcom/mtxny/ibms/AlarmDetails;->setUpMap()V

    :cond_0
    return-void
.end method

.method private setUpMap()V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setLocationSource(Lcom/amap/api/maps/LocationSource;)V

    .line 63
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getUiSettings()Lcom/amap/api/maps/UiSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setMyLocationButtonEnabled(Z)V

    .line 64
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationEnabled(Z)V

    .line 66
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationType(I)V

    .line 67
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "en_US"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->aMap:Lcom/amap/api/maps/AMap;

    const-string v1, "en"

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    goto :goto_0

    .line 70
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->aMap:Lcom/amap/api/maps/AMap;

    const-string v1, "zh_cn"

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public activate(Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;)V
    .locals 1

    .line 137
    iput-object p1, p0, Lcom/mtxny/ibms/AlarmDetails;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    .line 138
    iget-object p1, p0, Lcom/mtxny/ibms/AlarmDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-nez p1, :cond_0

    .line 140
    :try_start_0
    new-instance p1, Lcom/amap/api/location/AMapLocationClient;

    invoke-direct {p1, p0}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mtxny/ibms/AlarmDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 142
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 144
    :goto_0
    new-instance p1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/AlarmDetails;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 146
    iget-object p1, p0, Lcom/mtxny/ibms/AlarmDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1, p0}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    .line 148
    iget-object p1, p0, Lcom/mtxny/ibms/AlarmDetails;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    .line 150
    iget-object p1, p0, Lcom/mtxny/ibms/AlarmDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 155
    iget-object p1, p0, Lcom/mtxny/ibms/AlarmDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V

    :cond_0
    return-void
.end method

.method public deactivate()V
    .locals 2

    const/4 v0, 0x0

    .line 164
    iput-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    .line 165
    iget-object v1, p0, Lcom/mtxny/ibms/AlarmDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v1, :cond_0

    .line 166
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    .line 167
    iget-object v1, p0, Lcom/mtxny/ibms/AlarmDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    .line 169
    :cond_0
    iput-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 37
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    .line 38
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/AlarmDetails;->addActivity(Landroid/app/Activity;)V

    const/4 v0, 0x1

    .line 39
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/AlarmDetails;->requestWindowFeature(I)Z

    const v0, 0x7f0c0021

    .line 40
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/AlarmDetails;->setContentView(I)V

    const v0, 0x7f0901c9

    .line 41
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/AlarmDetails;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/MapView;

    iput-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mapView:Lcom/amap/api/maps/MapView;

    .line 42
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/MapView;->onCreate(Landroid/os/Bundle;)V

    .line 43
    invoke-direct {p0}, Lcom/mtxny/ibms/AlarmDetails;->init()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 107
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onDestroy()V

    .line 108
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onDestroy()V

    .line 109
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    :cond_0
    return-void
.end method

.method public onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    .line 119
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-eqz p1, :cond_0

    .line 121
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 123
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    invoke-interface {v0, p1}, Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;->onLocationChanged(Landroid/location/Location;)V

    goto :goto_0

    .line 125
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5b9a\u4f4d\u5931\u8d25,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorInfo()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AmapErr"

    .line 126
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 88
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onPause()V

    .line 89
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onPause()V

    .line 90
    invoke-virtual {p0}, Lcom/mtxny/ibms/AlarmDetails;->deactivate()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 79
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onResume()V

    .line 80
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 98
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 99
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmDetails;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/MapView;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
