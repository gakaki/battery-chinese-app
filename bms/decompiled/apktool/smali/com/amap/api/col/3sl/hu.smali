.class public final Lcom/amap/api/col/3sl/hu;
.super Ljava/lang/Object;
.source "RouteSearchCore.java"

# interfaces
.implements Lcom/amap/api/services/interfaces/IRouteSearch;


# instance fields
.field private a:Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;

.field private b:Lcom/amap/api/services/route/RouteSearch$OnTruckRouteSearchListener;

.field private c:Lcom/amap/api/services/route/RouteSearch$OnRoutePlanSearchListener;

.field private d:Landroid/content/Context;

.field private e:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 58
    invoke-static {v0}, Lcom/amap/api/col/3sl/fp;->a(Z)Lcom/amap/api/col/3sl/it;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/iq;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/ir;

    move-result-object v0

    .line 59
    iget-object v1, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    sget-object v2, Lcom/amap/api/col/3sl/iq$c;->a:Lcom/amap/api/col/3sl/iq$c;

    if-ne v1, v2, :cond_0

    .line 64
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    .line 65
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hu;->e:Landroid/os/Handler;

    return-void

    .line 60
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    iget-object v1, v0, Lcom/amap/api/col/3sl/ir;->b:Ljava/lang/String;

    iget-object v2, v0, Lcom/amap/api/col/3sl/ir;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/iq$c;->a()I

    move-result v0

    const/4 v3, 0x1

    invoke-direct {p1, v1, v3, v2, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/hu;)Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/amap/api/col/3sl/hu;->a:Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;

    return-object p0
.end method

.method private static a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 295
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 296
    invoke-virtual {p0}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/hu;)Landroid/os/Handler;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/amap/api/col/3sl/hu;->e:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/hu;)Lcom/amap/api/services/route/RouteSearch$OnTruckRouteSearchListener;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/amap/api/col/3sl/hu;->b:Lcom/amap/api/services/route/RouteSearch$OnTruckRouteSearchListener;

    return-object p0
.end method

.method static synthetic d(Lcom/amap/api/col/3sl/hu;)Lcom/amap/api/services/route/RouteSearch$OnRoutePlanSearchListener;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/amap/api/col/3sl/hu;->c:Lcom/amap/api/services/route/RouteSearch$OnRoutePlanSearchListener;

    return-object p0
.end method


# virtual methods
.method public final calculateBusRoute(Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;)Lcom/amap/api/services/route/BusRouteResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    .line 167
    invoke-static {v0}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    if-eqz p1, :cond_2

    .line 171
    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/hu;->a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 174
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;->clone()Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;

    move-result-object p1

    .line 175
    new-instance v0, Lcom/amap/api/col/3sl/fj;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/amap/api/col/3sl/fj;-><init>(Landroid/content/Context;Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;)V

    .line 177
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/fj;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/route/BusRouteResult;

    if-eqz v0, :cond_0

    .line 179
    invoke-virtual {v0, p1}, Lcom/amap/api/services/route/BusRouteResult;->setBusQuery(Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;)V

    :cond_0
    return-object v0

    .line 172
    :cond_1
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 169
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateBusRoute"

    .line 183
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    throw p1
.end method

.method public final calculateBusRouteAsyn(Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;)V
    .locals 2

    .line 196
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hu$2;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/hu$2;-><init>(Lcom/amap/api/col/3sl/hu;Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateBusRouteAsyn"

    .line 218
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final calculateDrivePlan(Lcom/amap/api/services/route/RouteSearch$DrivePlanQuery;)Lcom/amap/api/services/route/DriveRoutePlanResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    .line 431
    invoke-static {v0}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    if-eqz p1, :cond_2

    .line 435
    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$DrivePlanQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/hu;->a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 439
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$DrivePlanQuery;->clone()Lcom/amap/api/services/route/RouteSearch$DrivePlanQuery;

    move-result-object v0

    .line 440
    new-instance v1, Lcom/amap/api/col/3sl/ft;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/amap/api/col/3sl/ft;-><init>(Landroid/content/Context;Lcom/amap/api/services/route/RouteSearch$DrivePlanQuery;)V

    .line 442
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/ft;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/route/DriveRoutePlanResult;

    if-eqz v0, :cond_0

    .line 444
    invoke-virtual {v0, p1}, Lcom/amap/api/services/route/DriveRoutePlanResult;->setDrivePlanQuery(Lcom/amap/api/services/route/RouteSearch$DrivePlanQuery;)V

    :cond_0
    return-object v0

    .line 436
    :cond_1
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 433
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateDrivePlan"

    .line 448
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 449
    throw p1
.end method

.method public final calculateDrivePlanAsyn(Lcom/amap/api/services/route/RouteSearch$DrivePlanQuery;)V
    .locals 2

    .line 455
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hu$6;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/hu$6;-><init>(Lcom/amap/api/col/3sl/hu;Lcom/amap/api/services/route/RouteSearch$DrivePlanQuery;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateTruckRouteAsyn"

    .line 477
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final calculateDriveRoute(Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;)Lcom/amap/api/services/route/DriveRouteResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    .line 232
    invoke-static {v0}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    if-eqz p1, :cond_2

    .line 236
    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/hu;->a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 240
    invoke-static {}, Lcom/amap/api/col/3sl/gs;->a()Lcom/amap/api/col/3sl/gs;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;->getPassedByPoints()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/gs;->a(Ljava/util/List;)V

    .line 241
    invoke-static {}, Lcom/amap/api/col/3sl/gs;->a()Lcom/amap/api/col/3sl/gs;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;->getAvoidpolygons()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/gs;->c(Ljava/util/List;)V

    .line 243
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;->clone()Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;

    move-result-object p1

    .line 244
    new-instance v0, Lcom/amap/api/col/3sl/fu;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/amap/api/col/3sl/fu;-><init>(Landroid/content/Context;Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;)V

    .line 246
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/fu;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/route/DriveRouteResult;

    if-eqz v0, :cond_0

    .line 248
    invoke-virtual {v0, p1}, Lcom/amap/api/services/route/DriveRouteResult;->setDriveQuery(Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;)V

    :cond_0
    return-object v0

    .line 237
    :cond_1
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 234
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateDriveRoute"

    .line 252
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    throw p1
.end method

.method public final calculateDriveRouteAsyn(Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;)V
    .locals 2

    .line 265
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hu$3;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/hu$3;-><init>(Lcom/amap/api/col/3sl/hu;Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateDriveRouteAsyn"

    .line 287
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final calculateRideRoute(Lcom/amap/api/services/route/RouteSearch$RideRouteQuery;)Lcom/amap/api/services/route/RideRouteResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    .line 343
    invoke-static {v0}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    if-eqz p1, :cond_2

    .line 347
    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$RideRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/hu;->a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 352
    invoke-static {}, Lcom/amap/api/col/3sl/gs;->a()Lcom/amap/api/col/3sl/gs;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$RideRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/gs;->a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)V

    .line 354
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$RideRouteQuery;->clone()Lcom/amap/api/services/route/RouteSearch$RideRouteQuery;

    move-result-object p1

    .line 355
    new-instance v0, Lcom/amap/api/col/3sl/gu;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/amap/api/col/3sl/gu;-><init>(Landroid/content/Context;Lcom/amap/api/services/route/RouteSearch$RideRouteQuery;)V

    .line 357
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/gu;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/route/RideRouteResult;

    if-eqz v0, :cond_0

    .line 359
    invoke-virtual {v0, p1}, Lcom/amap/api/services/route/RideRouteResult;->setRideQuery(Lcom/amap/api/services/route/RouteSearch$RideRouteQuery;)V

    :cond_0
    return-object v0

    .line 348
    :cond_1
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 345
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculaterideRoute"

    .line 363
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    throw p1
.end method

.method public final calculateRideRouteAsyn(Lcom/amap/api/services/route/RouteSearch$RideRouteQuery;)V
    .locals 2

    .line 307
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hu$4;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/hu$4;-><init>(Lcom/amap/api/col/3sl/hu;Lcom/amap/api/services/route/RouteSearch$RideRouteQuery;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateRideRouteAsyn"

    .line 329
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final calculateTruckRoute(Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;)Lcom/amap/api/services/route/TruckRouteRestult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    .line 372
    invoke-static {v0}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    if-eqz p1, :cond_2

    .line 376
    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/hu;->a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 381
    invoke-static {}, Lcom/amap/api/col/3sl/gs;->a()Lcom/amap/api/col/3sl/gs;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getPassedByPoints()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3sl/gs;->a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;Ljava/util/List;)V

    .line 382
    invoke-static {}, Lcom/amap/api/col/3sl/gs;->a()Lcom/amap/api/col/3sl/gs;

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getPassedByPoints()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/gs;->b(Ljava/util/List;)V

    .line 384
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->clone()Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    move-result-object p1

    .line 385
    new-instance v0, Lcom/amap/api/col/3sl/hb;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/amap/api/col/3sl/hb;-><init>(Landroid/content/Context;Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;)V

    .line 387
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/hb;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/route/TruckRouteRestult;

    if-eqz v0, :cond_0

    .line 389
    invoke-virtual {v0, p1}, Lcom/amap/api/services/route/TruckRouteRestult;->setTruckQuery(Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;)V

    :cond_0
    return-object v0

    .line 377
    :cond_1
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 374
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateDriveRoute"

    .line 393
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    throw p1
.end method

.method public final calculateTruckRouteAsyn(Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;)V
    .locals 2

    .line 401
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hu$5;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/hu$5;-><init>(Lcom/amap/api/col/3sl/hu;Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateTruckRouteAsyn"

    .line 423
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final calculateWalkRoute(Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;)Lcom/amap/api/services/route/WalkRouteResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    .line 98
    invoke-static {v0}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    if-eqz p1, :cond_2

    .line 102
    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/hu;->a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 107
    invoke-static {}, Lcom/amap/api/col/3sl/gs;->a()Lcom/amap/api/col/3sl/gs;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/gs;->b(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)V

    .line 109
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;->clone()Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;

    move-result-object p1

    .line 110
    new-instance v0, Lcom/amap/api/col/3sl/hc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hu;->d:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/amap/api/col/3sl/hc;-><init>(Landroid/content/Context;Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;)V

    .line 112
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/hc;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/route/WalkRouteResult;

    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {v0, p1}, Lcom/amap/api/services/route/WalkRouteResult;->setWalkQuery(Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;)V

    :cond_0
    return-object v0

    .line 103
    :cond_1
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 100
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateWalkRoute"

    .line 118
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    throw p1
.end method

.method public final calculateWalkRouteAsyn(Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;)V
    .locals 2

    .line 131
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hu$1;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/hu$1;-><init>(Lcom/amap/api/col/3sl/hu;Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "RouteSearch"

    const-string v1, "calculateWalkRouteAsyn"

    .line 153
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setOnRoutePlanSearchListener(Lcom/amap/api/services/route/RouteSearch$OnRoutePlanSearchListener;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hu;->c:Lcom/amap/api/services/route/RouteSearch$OnRoutePlanSearchListener;

    return-void
.end method

.method public final setOnTruckRouteSearchListener(Lcom/amap/api/services/route/RouteSearch$OnTruckRouteSearchListener;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hu;->b:Lcom/amap/api/services/route/RouteSearch$OnTruckRouteSearchListener;

    return-void
.end method

.method public final setRouteSearchListener(Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hu;->a:Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;

    return-void
.end method
