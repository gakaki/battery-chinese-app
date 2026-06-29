.class public final Lcom/amap/api/col/3sl/al;
.super Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;
.source "AbstractCameraZoomMessage.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;-><init>()V

    return-void
.end method


# virtual methods
.method public final mergeCameraUpdateDelegate(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    .locals 2

    .line 23
    iget v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->zoom:F

    iget v1, p0, Lcom/amap/api/col/3sl/al;->amount:F

    add-float/2addr v0, v1

    iput v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->zoom:F

    return-void
.end method

.method public final runCameraUpdate(Lcom/autonavi/amap/api/mapcore/IGLMapState;)V
    .locals 2

    .line 16
    invoke-interface {p1}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->getMapZoomer()F

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3sl/al;->amount:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/amap/api/col/3sl/al;->zoom:F

    .line 17
    iget-object v0, p0, Lcom/amap/api/col/3sl/al;->mapConfig:Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;

    iget v1, p0, Lcom/amap/api/col/3sl/al;->zoom:F

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/dy;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;F)F

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/al;->zoom:F

    .line 18
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/al;->normalChange(Lcom/autonavi/amap/api/mapcore/IGLMapState;)V

    return-void
.end method
