.class public Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/map/geolocation/TencentGeofence;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CircleFence"
.end annotation


# instance fields
.field public final a:Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

.field public final b:F


# direct methods
.method public constructor <init>(Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;F)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->a:Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    .line 3
    iput p2, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->b:F

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, p1, :cond_1

    return v1

    .line 1
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    if-eq v3, v2, :cond_2

    return v0

    .line 4
    :cond_2
    check-cast p1, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    .line 5
    iget-object v2, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->a:Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->getCenter()Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget v2, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->b:F

    .line 6
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->getRadius()F

    move-result p1

    invoke-static {v2, p1}, Lc/t/m/g/z4;->a(FF)Z

    move-result p1

    if-eqz p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getCenter()Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->a:Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    return-object v0
.end method

.method public getLatitude()D
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->a:Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v0

    return-wide v0
.end method

.method public getLongitude()D
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->a:Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v0

    return-wide v0
.end method

.method public getRadius()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->b:F

    return v0
.end method

.method public hashCode()I
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->a:Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    iget v1, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->b:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    invoke-static {v2}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CircleFence{mCenter="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->a:Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRadius="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->b:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
