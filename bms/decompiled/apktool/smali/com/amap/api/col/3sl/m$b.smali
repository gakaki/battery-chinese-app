.class final Lcom/amap/api/col/3sl/m$b;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 5962
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3sl/av;)V
    .locals 7

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 5966
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isIndoorEnable()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_a

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 5970
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object v0

    .line 5971
    invoke-interface {v0}, Lcom/amap/api/col/3sl/ej;->e()Lcom/amap/api/col/3sl/eg;

    move-result-object v0

    const/high16 v1, 0x41a00000    # 20.0f

    const/4 v2, 0x0

    if-nez p1, :cond_8

    :try_start_0
    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 5975
    invoke-static {v3}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v3

    const-class v4, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 5976
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_2

    .line 5977
    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x0

    .line 5978
    :goto_0
    :try_start_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 5979
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;

    invoke-interface {v5, p1}, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;->OnIndoorBuilding(Lcom/amap/api/maps/model/IndoorBuildingInfo;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 5981
    :cond_1
    monitor-exit v3

    goto :goto_1

    :catchall_0
    move-exception v4

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v3

    .line 5984
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_1
    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 5986
    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 5987
    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    const/4 v4, 0x0

    iput-object v4, v3, Lcom/amap/api/col/3sl/av;->g:Landroid/graphics/Point;

    .line 5989
    :cond_3
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/eg;->b()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 5991
    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    new-instance v4, Lcom/amap/api/col/3sl/m$b$1;

    invoke-direct {v4, p0, v0}, Lcom/amap/api/col/3sl/m$b$1;-><init>(Lcom/amap/api/col/3sl/m$b;Lcom/amap/api/col/3sl/eg;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6001
    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget-object v4, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v4, v4, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isSetLimitZoomLevel()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v4, v4, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v4

    goto :goto_2

    :cond_5
    const/high16 v4, 0x41a00000    # 20.0f

    :goto_2
    iput v4, v3, Lcom/autonavi/base/amap/mapcore/MapConfig;->maxZoomLevel:F

    :try_start_3
    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6003
    invoke-static {v3}, Lcom/amap/api/col/3sl/m;->s(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ah;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/col/3sl/ah;->isZoomControlsEnabled()Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6004
    invoke-static {v3}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v3

    const-class v4, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 6005
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_7

    .line 6006
    monitor-enter v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    const/4 v4, 0x0

    .line 6007
    :goto_3
    :try_start_4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_6

    .line 6008
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    iget-object v6, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v6, v6, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v6}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v6

    invoke-interface {v5, v6}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateZoomController(F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 6010
    :cond_6
    monitor-exit v3

    return-void

    :catchall_2
    move-exception v4

    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    throw v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :cond_7
    return-void

    :catchall_3
    move-exception v3

    .line 6015
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_8
    if-eqz p1, :cond_a

    .line 6020
    iget-object v3, p1, Lcom/amap/api/col/3sl/av;->floor_indexs:[I

    if-eqz v3, :cond_a

    iget-object v3, p1, Lcom/amap/api/col/3sl/av;->floor_names:[Ljava/lang/String;

    if-eqz v3, :cond_a

    .line 6022
    iget-object v3, p1, Lcom/amap/api/col/3sl/av;->floor_indexs:[I

    array-length v3, v3

    iget-object v4, p1, Lcom/amap/api/col/3sl/av;->floor_names:[Ljava/lang/String;

    array-length v4, v4

    if-ne v3, v4, :cond_a

    const/4 v3, 0x0

    .line 6023
    :goto_4
    iget-object v4, p1, Lcom/amap/api/col/3sl/av;->floor_indexs:[I

    array-length v4, v4

    if-ge v3, v4, :cond_a

    .line 6024
    iget v4, p1, Lcom/amap/api/col/3sl/av;->activeFloorIndex:I

    iget-object v5, p1, Lcom/amap/api/col/3sl/av;->floor_indexs:[I

    aget v5, v5, v3

    if-ne v4, v5, :cond_9

    .line 6025
    iget-object v4, p1, Lcom/amap/api/col/3sl/av;->floor_names:[Ljava/lang/String;

    aget-object v3, v4, v3

    iput-object v3, p1, Lcom/amap/api/col/3sl/av;->activeFloorName:Ljava/lang/String;

    goto :goto_5

    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_a
    :goto_5
    if-eqz p1, :cond_b

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6033
    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    if-eqz v3, :cond_b

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget v3, v3, Lcom/amap/api/col/3sl/av;->activeFloorIndex:I

    iget v4, p1, Lcom/amap/api/col/3sl/av;->activeFloorIndex:I

    if-eq v3, v4, :cond_b

    .line 6036
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/eg;->b()Z

    move-result v3

    if-eqz v3, :cond_b

    return-void

    :cond_b
    if-eqz p1, :cond_e

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6039
    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    if-eqz v3, :cond_c

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v3, v3, Lcom/amap/api/col/3sl/av;->poiid:Ljava/lang/String;

    iget-object v4, p1, Lcom/amap/api/col/3sl/av;->poiid:Ljava/lang/String;

    .line 6040
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v3, v3, Lcom/amap/api/col/3sl/av;->g:Landroid/graphics/Point;

    if-nez v3, :cond_e

    :cond_c
    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6042
    iput-object p1, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6043
    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v3, :cond_e

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6044
    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v3, v3, Lcom/amap/api/col/3sl/av;->g:Landroid/graphics/Point;

    if-nez v3, :cond_d

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6045
    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    iput-object v4, v3, Lcom/amap/api/col/3sl/av;->g:Landroid/graphics/Point;

    :cond_d
    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6047
    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapGeoCenter()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v3

    if-eqz v3, :cond_e

    iget-object v4, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6049
    iget-object v4, v4, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v4, v4, Lcom/amap/api/col/3sl/av;->g:Landroid/graphics/Point;

    iget-wide v5, v3, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    double-to-int v5, v5

    iput v5, v4, Landroid/graphics/Point;->x:I

    iget-object v4, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6050
    iget-object v4, v4, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v4, v4, Lcom/amap/api/col/3sl/av;->g:Landroid/graphics/Point;

    iget-wide v5, v3, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    double-to-int v3, v5

    iput v3, v4, Landroid/graphics/Point;->y:I

    :cond_e
    :try_start_6
    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6058
    invoke-static {v3}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v3

    const-class v4, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_10

    .line 6059
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_10

    .line 6060
    monitor-enter v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    const/4 v4, 0x0

    .line 6061
    :goto_6
    :try_start_7
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_f

    .line 6062
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;

    invoke-interface {v5, p1}, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;->OnIndoorBuilding(Lcom/amap/api/maps/model/IndoorBuildingInfo;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 6064
    :cond_f
    monitor-exit v3

    goto :goto_7

    :catchall_4
    move-exception p1

    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :try_start_8
    throw p1

    :cond_10
    :goto_7
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6068
    iget-object p1, p1, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isSetLimitZoomLevel()Z

    move-result v3

    if-eqz v3, :cond_11

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v1, v1, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v1

    :cond_11
    iput v1, p1, Lcom/autonavi/base/amap/mapcore/MapConfig;->maxZoomLevel:F

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6069
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->s(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ah;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ah;->isZoomControlsEnabled()Z

    move-result p1

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6070
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object p1

    const-class v1, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_13

    .line 6071
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_13

    .line 6072
    monitor-enter p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    const/4 v1, 0x0

    .line 6073
    :goto_8
    :try_start_9
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_12

    .line 6074
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    iget-object v4, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v4, v4, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v4

    invoke-interface {v3, v4}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateZoomController(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 6076
    :cond_12
    monitor-exit p1

    goto :goto_9

    :catchall_5
    move-exception v0

    monitor-exit p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :try_start_a
    throw v0

    :cond_13
    :goto_9
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6080
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->s(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ah;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ah;->isIndoorSwitchEnabled()Z

    move-result p1

    if-eqz p1, :cond_15

    .line 6081
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/eg;->b()Z

    move-result p1

    if-nez p1, :cond_14

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6082
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->s(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ah;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/ah;->setIndoorSwitchEnabled(Z)V

    :cond_14
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6084
    iget-object p1, p1, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    new-instance v1, Lcom/amap/api/col/3sl/m$b$2;

    invoke-direct {v1, p0, v0}, Lcom/amap/api/col/3sl/m$b$2;-><init>(Lcom/amap/api/col/3sl/m$b;Lcom/amap/api/col/3sl/eg;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_15
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6101
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->s(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ah;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ah;->isIndoorSwitchEnabled()Z

    move-result p1

    if-nez p1, :cond_16

    .line 6102
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/eg;->b()Z

    move-result p1

    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    .line 6103
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->s(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ah;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/ah;->setIndoorSwitchEnabled(Z)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :cond_16
    return-void

    :catchall_6
    move-exception p1

    .line 6107
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_17
    :goto_a
    return-void
.end method
