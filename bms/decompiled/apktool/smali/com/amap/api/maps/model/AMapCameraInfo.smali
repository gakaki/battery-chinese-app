.class public Lcom/amap/api/maps/model/AMapCameraInfo;
.super Ljava/lang/Object;
.source "AMapCameraInfo.java"


# instance fields
.field private aspectRatio:F

.field private fov:F

.field private positionX:F

.field private positionY:F

.field private positionZ:F

.field private rotate:F


# direct methods
.method public constructor <init>(FFFFFF)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->fov:F

    iput p2, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->aspectRatio:F

    iput p3, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->rotate:F

    iput p4, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->positionX:F

    iput p5, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->positionY:F

    iput p6, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->positionZ:F

    return-void
.end method


# virtual methods
.method public getAspectRatio()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->aspectRatio:F

    return v0
.end method

.method public getFov()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->fov:F

    return v0
.end method

.method public getRotate()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->rotate:F

    return v0
.end method

.method public getX()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->positionX:F

    return v0
.end method

.method public getY()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->positionY:F

    return v0
.end method

.method public getZ()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->positionZ:F

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[fov:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->fov:F

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " aspectRatio:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->aspectRatio:F

    .line 93
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " rotate:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->rotate:F

    .line 94
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " pos_x:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->positionX:F

    .line 95
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " pos_y:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->positionY:F

    .line 96
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " pos_z:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/maps/model/AMapCameraInfo;->positionZ:F

    .line 97
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
