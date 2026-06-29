.class public Lcom/amap/api/services/route/RouteSearchV2;
.super Ljava/lang/Object;
.source "RouteSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;,
        Lcom/amap/api/services/route/RouteSearchV2$BusMode;,
        Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;,
        Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;,
        Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;,
        Lcom/amap/api/services/route/RouteSearchV2$AlternativeRoute;,
        Lcom/amap/api/services/route/RouteSearchV2$OnTruckRouteSearchListener;,
        Lcom/amap/api/services/route/RouteSearchV2$OnRoutePlanSearchListener;,
        Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;,
        Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;,
        Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;,
        Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;,
        Lcom/amap/api/services/route/RouteSearchV2$TransCost;,
        Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;,
        Lcom/amap/api/services/route/RouteSearchV2$CurveCost;,
        Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;,
        Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;,
        Lcom/amap/api/services/route/RouteSearchV2$ShowFields;,
        Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;
    }
.end annotation


# instance fields
.field private a:Lcom/amap/api/services/interfaces/IRouteSearchV2;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 175
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;

    if-nez v0, :cond_1

    .line 178
    :try_start_0
    new-instance v0, Lcom/amap/api/col/s/bs;

    invoke-direct {v0, p1}, Lcom/amap/api/col/s/bs;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 180
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 181
    instance-of v0, p1, Lcom/amap/api/services/core/AMapException;

    if-nez v0, :cond_0

    goto :goto_0

    .line 182
    :cond_0
    check-cast p1, Lcom/amap/api/services/core/AMapException;

    throw p1

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public calculateBusRoute(Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;)Lcom/amap/api/services/route/BusRouteResultV2;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 286
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;

    if-eqz v0, :cond_0

    .line 287
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IRouteSearchV2;->calculateBusRoute(Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;)Lcom/amap/api/services/route/BusRouteResultV2;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public calculateBusRouteAsyn(Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;)V
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;

    if-eqz v0, :cond_0

    .line 300
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IRouteSearchV2;->calculateBusRouteAsyn(Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;)V

    :cond_0
    return-void
.end method

.method public calculateDriveRoute(Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;)Lcom/amap/api/services/route/DriveRouteResultV2;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;

    if-eqz v0, :cond_0

    .line 209
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IRouteSearchV2;->calculateDriveRoute(Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;)Lcom/amap/api/services/route/DriveRouteResultV2;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public calculateDriveRouteAsyn(Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;)V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;

    if-eqz v0, :cond_0

    .line 222
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IRouteSearchV2;->calculateDriveRouteAsyn(Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;)V

    :cond_0
    return-void
.end method

.method public calculateRideRoute(Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;)Lcom/amap/api/services/route/RideRouteResultV2;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 272
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;

    if-eqz v0, :cond_0

    .line 273
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IRouteSearchV2;->calculateRideRoute(Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;)Lcom/amap/api/services/route/RideRouteResultV2;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public calculateRideRouteAsyn(Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;)V
    .locals 1

    .line 259
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;

    if-eqz v0, :cond_0

    .line 260
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IRouteSearchV2;->calculateRideRouteAsyn(Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;)V

    :cond_0
    return-void
.end method

.method public calculateWalkRoute(Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;)Lcom/amap/api/services/route/WalkRouteResultV2;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 234
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;

    if-eqz v0, :cond_0

    .line 235
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IRouteSearchV2;->calculateWalkRoute(Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;)Lcom/amap/api/services/route/WalkRouteResultV2;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public calculateWalkRouteAsyn(Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;)V
    .locals 1

    .line 247
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;

    if-eqz v0, :cond_0

    .line 248
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IRouteSearchV2;->calculateWalkRouteAsyn(Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;)V

    :cond_0
    return-void
.end method

.method public setRouteSearchListener(Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;)V
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2;->a:Lcom/amap/api/services/interfaces/IRouteSearchV2;

    if-eqz v0, :cond_0

    .line 196
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IRouteSearchV2;->setRouteSearchListener(Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;)V

    :cond_0
    return-void
.end method
