.class Lcom/mtxny/ibms/HomeBottomFragment1$3;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 398
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 401
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setMyLocationType(I)V

    .line 402
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    new-instance v1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 404
    :try_start_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    new-instance v1, Lcom/amap/api/location/AMapLocationClient;

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object v1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    .line 406
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v1, v1, Lcom/mtxny/ibms/HomeBottomFragment1;->mLocationListener:Lcom/amap/api/location/AMapLocationListener;

    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    .line 407
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    .line 408
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 409
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocationLatest(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 410
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setNeedAddress(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 411
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationCacheEnable(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 412
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 413
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 415
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
