.class public Lcom/autonavi/base/ae/gmap/MapPoi;
.super Ljava/lang/Object;
.source "MapPoi.java"


# instance fields
.field private extendInfo:Ljava/lang/String;

.field private iconXMax:J

.field private iconXMin:J

.field private iconYMax:J

.field private iconYMin:J

.field private isFocus:Z

.field private latitude:D

.field private longitude:D

.field private mainKey:J

.field private name:Ljava/lang/String;

.field private poiType:J

.field private poiid:Ljava/lang/String;

.field private screenX:F

.field private screenY:F

.field private subKey:J

.field private subType:J

.field private timestamp:J

.field private z:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getExtendInfo()Ljava/lang/String;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->extendInfo:Ljava/lang/String;

    return-object v0
.end method

.method public getIconXMax()J
    .locals 2

    .line 182
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->iconXMax:J

    return-wide v0
.end method

.method public getIconXMin()J
    .locals 2

    .line 172
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->iconXMin:J

    return-wide v0
.end method

.method public getIconYMax()J
    .locals 2

    .line 202
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->iconYMax:J

    return-wide v0
.end method

.method public getIconYMin()J
    .locals 2

    .line 192
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->iconYMin:J

    return-wide v0
.end method

.method public getLatitude()D
    .locals 2

    .line 152
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->latitude:D

    return-wide v0
.end method

.method public getLongitude()D
    .locals 2

    .line 142
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->longitude:D

    return-wide v0
.end method

.method public getMainKey()J
    .locals 2

    .line 52
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->mainKey:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPoiType()J
    .locals 2

    .line 72
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->poiType:J

    return-wide v0
.end method

.method public getPoiid()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->poiid:Ljava/lang/String;

    return-object v0
.end method

.method public getScreenX()F
    .locals 1

    .line 122
    iget v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->screenX:F

    return v0
.end method

.method public getScreenY()F
    .locals 1

    .line 132
    iget v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->screenY:F

    return v0
.end method

.method public getSubKey()J
    .locals 2

    .line 62
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->subKey:J

    return-wide v0
.end method

.method public getSubType()J
    .locals 2

    .line 82
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->subType:J

    return-wide v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 102
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->timestamp:J

    return-wide v0
.end method

.method public getZ()D
    .locals 2

    .line 162
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->z:D

    return-wide v0
.end method

.method public isFocus()Z
    .locals 1

    .line 92
    iget-boolean v0, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->isFocus:Z

    return v0
.end method

.method public setExtendInfo(Ljava/lang/String;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->extendInfo:Ljava/lang/String;

    return-void
.end method

.method public setFocus(Z)V
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->isFocus:Z

    return-void
.end method

.method public setIconXMax(J)V
    .locals 0

    .line 187
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->iconXMax:J

    return-void
.end method

.method public setIconXMin(J)V
    .locals 0

    .line 177
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->iconXMin:J

    return-void
.end method

.method public setIconYMax(J)V
    .locals 0

    .line 207
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->iconYMax:J

    return-void
.end method

.method public setIconYMin(J)V
    .locals 0

    .line 197
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->iconYMin:J

    return-void
.end method

.method public setLatitude(D)V
    .locals 0

    .line 157
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->latitude:D

    return-void
.end method

.method public setLongitude(D)V
    .locals 0

    .line 147
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->longitude:D

    return-void
.end method

.method public setMainKey(J)V
    .locals 0

    .line 57
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->mainKey:J

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->name:Ljava/lang/String;

    return-void
.end method

.method public setPoiType(J)V
    .locals 0

    .line 77
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->poiType:J

    return-void
.end method

.method public setPoiid(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->poiid:Ljava/lang/String;

    return-void
.end method

.method public setScreenX(F)V
    .locals 0

    .line 127
    iput p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->screenX:F

    return-void
.end method

.method public setScreenY(F)V
    .locals 0

    .line 137
    iput p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->screenY:F

    return-void
.end method

.method public setSubKey(J)V
    .locals 0

    .line 67
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->subKey:J

    return-void
.end method

.method public setSubType(J)V
    .locals 0

    .line 87
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->subType:J

    return-void
.end method

.method public setTimestamp(J)V
    .locals 0

    .line 107
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->timestamp:J

    return-void
.end method

.method public setZ(D)V
    .locals 0

    .line 167
    iput-wide p1, p0, Lcom/autonavi/base/ae/gmap/MapPoi;->z:D

    return-void
.end method
