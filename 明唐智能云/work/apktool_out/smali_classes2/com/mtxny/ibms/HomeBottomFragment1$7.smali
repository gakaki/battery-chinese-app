.class Lcom/mtxny/ibms/HomeBottomFragment1$7;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Lcom/amap/api/location/AMapLocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->setUpMap()V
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

    .line 622
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    .locals 5

    const-string v0, "maptest"

    const-string v1, "----onLocationChanged--"

    .line 625
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    const-string v1, "----onLocationChanged 111--"

    .line 627
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 628
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 631
    new-instance v0, Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MyLocationStyle;-><init>()V

    const/4 v1, 0x1

    .line 632
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MyLocationStyle;->myLocationType(I)Lcom/amap/api/maps/model/MyLocationStyle;

    .line 634
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v2, v2, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v2, v0}, Lcom/amap/api/maps/AMap;->setMyLocationStyle(Lcom/amap/api/maps/model/MyLocationStyle;)V

    .line 636
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationEnabled(Z)V

    goto :goto_0

    .line 638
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

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AmapErr"

    .line 639
    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 643
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v3

    invoke-static {v0, v1, v2, v3, v4}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$800(Lcom/mtxny/ibms/HomeBottomFragment1;DD)V

    return-void
.end method
