.class public Lcom/tencent/map/geolocation/TencentGeofence;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/map/geolocation/TencentGeofence$Builder;,
        Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;,
        Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;,
        Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;
    }
.end annotation


# static fields
.field public static final GEOFENCE_TYPE_CIRCLE:I = 0x0

.field public static final GEOFENCE_TYPE_POLYGON:I = 0x1


# instance fields
.field public final a:I

.field public final b:J

.field public final c:Ljava/lang/String;

.field public final d:J

.field public final e:Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

.field public final f:Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;


# direct methods
.method public constructor <init>(Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;FJLjava/lang/String;)V
    .locals 2

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 4
    iput v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    .line 5
    iput-wide p3, p0, Lcom/tencent/map/geolocation/TencentGeofence;->d:J

    .line 6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p3

    iput-wide v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->b:J

    .line 7
    iput-object p5, p0, Lcom/tencent/map/geolocation/TencentGeofence;->c:Ljava/lang/String;

    .line 8
    new-instance p3, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    invoke-direct {p3, p1, p2}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;-><init>(Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;F)V

    iput-object p3, p0, Lcom/tencent/map/geolocation/TencentGeofence;->e:Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    .line 9
    new-instance p1, Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p1, p2}, Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;-><init>(Ljava/util/List;)V

    iput-object p1, p0, Lcom/tencent/map/geolocation/TencentGeofence;->f:Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;FJLjava/lang/String;Lcom/tencent/map/geolocation/TencentGeofence$1;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/tencent/map/geolocation/TencentGeofence;-><init>(Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;FJLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;JLjava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;",
            ">;J",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 11
    iput v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    .line 12
    iput-wide p2, p0, Lcom/tencent/map/geolocation/TencentGeofence;->d:J

    .line 13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p2

    iput-wide v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->b:J

    .line 14
    iput-object p4, p0, Lcom/tencent/map/geolocation/TencentGeofence;->c:Ljava/lang/String;

    .line 15
    new-instance p2, Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    invoke-direct {p2, p1}, Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;-><init>(Ljava/util/List;)V

    iput-object p2, p0, Lcom/tencent/map/geolocation/TencentGeofence;->f:Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    .line 16
    new-instance p1, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    new-instance p2, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    const-wide/16 p3, 0x0

    invoke-direct {p2, p3, p4, p3, p4}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;-><init>(DD)V

    const/4 p3, 0x0

    invoke-direct {p1, p2, p3}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;-><init>(Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;F)V

    iput-object p1, p0, Lcom/tencent/map/geolocation/TencentGeofence;->e:Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;JLjava/lang/String;Lcom/tencent/map/geolocation/TencentGeofence$1;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/map/geolocation/TencentGeofence;-><init>(Ljava/util/List;JLjava/lang/String;)V

    return-void
.end method

.method public static a(I)V
    .locals 3

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invalid type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method public static b(I)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    .line 1
    invoke-static {p0}, Lcom/tencent/map/geolocation/TencentGeofence;->a(I)V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string p0, "POLYGON"

    return-object p0

    :cond_1
    const-string p0, "CIRCLE"

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 1
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/tencent/map/geolocation/TencentGeofence;

    if-eq v3, v2, :cond_2

    return v1

    .line 3
    :cond_2
    check-cast p1, Lcom/tencent/map/geolocation/TencentGeofence;

    .line 4
    iget-object v2, p0, Lcom/tencent/map/geolocation/TencentGeofence;->c:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    .line 6
    :cond_3
    iget v2, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getType()I

    move-result v3

    if-eq v2, v3, :cond_4

    return v1

    .line 8
    :cond_4
    iget v2, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    if-nez v2, :cond_5

    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence;->getCircleFence()Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    move-result-object v2

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getCircleFence()Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    return v1

    .line 10
    :cond_5
    iget v2, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    if-ne v2, v0, :cond_6

    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence;->getPolygonFence()Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    move-result-object v2

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getPolygonFence()Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method public getCircleFence()Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->e:Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    return-object v0
.end method

.method public getDuration()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->d:J

    return-wide v0
.end method

.method public getExpireAt()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->b:J

    return-wide v0
.end method

.method public getLatitude()D
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->e:Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->getLatitude()D

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getLongitude()D
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->e:Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->getLongitude()D

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getPolygonFence()Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->f:Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    return-object v0
.end method

.method public getRadius()F
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->e:Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->getRadius()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    return v0
.end method

.method public hashCode()I
    .locals 8

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-wide v1, p0, Lcom/tencent/map/geolocation/TencentGeofence;->b:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lcom/tencent/map/geolocation/TencentGeofence;->c:Ljava/lang/String;

    iget-wide v3, p0, Lcom/tencent/map/geolocation/TencentGeofence;->d:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-object v4, p0, Lcom/tencent/map/geolocation/TencentGeofence;->e:Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    iget-object v5, p0, Lcom/tencent/map/geolocation/TencentGeofence;->f:Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    const/4 v6, 0x6

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v0, v6, v7

    const/4 v0, 0x1

    aput-object v1, v6, v0

    const/4 v0, 0x2

    aput-object v2, v6, v0

    const/4 v0, 0x3

    aput-object v3, v6, v0

    const/4 v0, 0x4

    aput-object v4, v6, v0

    const/4 v0, 0x5

    aput-object v5, v6, v0

    invoke-static {v6}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TencentGeofence{mType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/tencent/map/geolocation/TencentGeofence;->a:I

    .line 2
    invoke-static {v1}, Lcom/tencent/map/geolocation/TencentGeofence;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mExpireAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/tencent/map/geolocation/TencentGeofence;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mTag=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tencent/map/geolocation/TencentGeofence;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mDuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/tencent/map/geolocation/TencentGeofence;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mCircleFence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tencent/map/geolocation/TencentGeofence;->e:Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPolygonFence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tencent/map/geolocation/TencentGeofence;->f:Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
