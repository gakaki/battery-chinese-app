.class public Lcom/amap/api/maps/model/BuildingOverlayOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "BuildingOverlayOptions.java"


# instance fields
.field private buildingHeight:I

.field private buildingHeightScale:I

.field private buildingLatlngs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation
.end field

.field private buildingLatlngsPoints:[I

.field private buildingSideColor:I

.field private buildingTopColor:I

.field private isVisible:Z

.field private zindex:F


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 38
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/4 v0, -0x1

    .line 27
    iput v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingHeight:I

    const/4 v0, 0x1

    .line 28
    iput v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingHeightScale:I

    const v1, -0x777778

    .line 29
    iput v1, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingTopColor:I

    .line 30
    iput v1, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingSideColor:I

    .line 31
    iput-boolean v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->isVisible:Z

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getBuildingHeight()I
    .locals 1

    .line 164
    iget v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingHeight:I

    return v0
.end method

.method public getBuildingHeightScale()I
    .locals 1

    .line 101
    iget v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingHeightScale:I

    return v0
.end method

.method public getBuildingLatlngs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 174
    iget-object v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngs:Ljava/util/List;

    return-object v0
.end method

.method public getBuildingSideColor()I
    .locals 1

    .line 133
    iget v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingSideColor:I

    return v0
.end method

.method public getBuildingTopColor()I
    .locals 1

    .line 143
    iget v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingTopColor:I

    return v0
.end method

.method public declared-synchronized getPoints()[I
    .locals 8

    monitor-enter p0

    .line 182
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngs:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 183
    iget-object v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [I

    const/4 v2, 0x0

    .line 185
    :goto_0
    iget-object v3, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 186
    iget-object v3, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngs:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/model/LatLng;

    if-eqz v3, :cond_0

    .line 190
    iget-wide v4, v3, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v6, v3, Lcom/amap/api/maps/model/LatLng;->longitude:D

    const/16 v3, 0x14

    invoke-static {v4, v5, v6, v7, v3}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->latLongToPixels(DDI)Landroid/graphics/Point;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    .line 191
    iget v5, v3, Landroid/graphics/Point;->x:I

    aput v5, v0, v2

    add-int/lit8 v2, v4, 0x1

    .line 192
    iget v3, v3, Landroid/graphics/Point;->y:I

    aput v3, v0, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 194
    :cond_1
    monitor-exit p0

    return-object v0

    :cond_2
    :try_start_1
    new-array v0, v1, [I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 196
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getZIndex()F
    .locals 1

    .line 48
    iget v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->zindex:F

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 79
    iget-boolean v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->isVisible:Z

    return v0
.end method

.method public setBuildingHeight(I)Lcom/amap/api/maps/model/BuildingOverlayOptions;
    .locals 0

    .line 153
    iput p1, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingHeight:I

    return-object p0
.end method

.method public setBuildingHeightScale(I)Lcom/amap/api/maps/model/BuildingOverlayOptions;
    .locals 0

    .line 90
    iput p1, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingHeightScale:I

    return-object p0
.end method

.method public declared-synchronized setBuildingLatlngs(Ljava/util/List;)Lcom/amap/api/maps/model/BuildingOverlayOptions;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)",
            "Lcom/amap/api/maps/model/BuildingOverlayOptions;"
        }
    .end annotation

    monitor-enter p0

    .line 207
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngs:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 208
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 209
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngsPoints:[I

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 211
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 212
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/LatLng;

    .line 213
    iget-wide v3, v2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v5, v2, Lcom/amap/api/maps/model/LatLng;->longitude:D

    const/16 v2, 0x14

    invoke-static {v3, v4, v5, v6, v2}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->latLongToPixels(DDI)Landroid/graphics/Point;

    move-result-object v2

    .line 214
    iget-object v3, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngsPoints:[I

    add-int/lit8 v4, v1, 0x1

    iget v5, v2, Landroid/graphics/Point;->x:I

    aput v5, v3, v1

    .line 215
    iget-object v1, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingLatlngsPoints:[I

    add-int/lit8 v3, v4, 0x1

    iget v2, v2, Landroid/graphics/Point;->y:I

    aput v2, v1, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v0, v0, 0x1

    move v1, v3

    goto :goto_0

    .line 218
    :cond_0
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setBuildingSideColor(I)Lcom/amap/api/maps/model/BuildingOverlayOptions;
    .locals 0

    .line 122
    iput p1, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingSideColor:I

    return-object p0
.end method

.method public setBuildingTopColor(I)Lcom/amap/api/maps/model/BuildingOverlayOptions;
    .locals 0

    .line 111
    iput p1, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->buildingTopColor:I

    return-object p0
.end method

.method public setVisible(Z)V
    .locals 0

    .line 69
    iput-boolean p1, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->isVisible:Z

    return-void
.end method

.method public setZIndex(F)V
    .locals 0

    .line 59
    iput p1, p0, Lcom/amap/api/maps/model/BuildingOverlayOptions;->zindex:F

    return-void
.end method
