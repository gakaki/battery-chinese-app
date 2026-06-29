.class public Lcom/amap/api/services/route/ChargeStationInfo;
.super Ljava/lang/Object;
.source "ChargeStationInfo.java"


# instance fields
.field private a:I

.field private b:Lcom/amap/api/services/core/LatLonPoint;

.field private c:Lcom/amap/api/services/core/LatLonPoint;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:I

.field private h:I

.field private i:I

.field private j:I

.field private k:I

.field private l:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAmperage()I
    .locals 1

    .line 299
    iget v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->l:I

    return v0
.end method

.method public getBrandName()Ljava/lang/String;
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getChargePercent()I
    .locals 1

    .line 218
    iget v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->h:I

    return v0
.end method

.method public getChargeTime()I
    .locals 1

    .line 238
    iget v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->i:I

    return v0
.end method

.method public getMaxPower()I
    .locals 1

    .line 198
    iget v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->g:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getPoiId()Ljava/lang/String;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getProjectivePoint()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->c:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getRemainingCapacity()I
    .locals 1

    .line 259
    iget v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->j:I

    return v0
.end method

.method public getShowPoint()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->b:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getStepIndex()I
    .locals 1

    .line 78
    iget v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->a:I

    return v0
.end method

.method public getVoltage()I
    .locals 1

    .line 279
    iget v0, p0, Lcom/amap/api/services/route/ChargeStationInfo;->k:I

    return v0
.end method

.method public setAmperage(I)V
    .locals 0

    .line 309
    iput p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->l:I

    return-void
.end method

.method public setBrandName(Ljava/lang/String;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->f:Ljava/lang/String;

    return-void
.end method

.method public setChargePercent(I)V
    .locals 0

    .line 228
    iput p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->h:I

    return-void
.end method

.method public setChargeTime(I)V
    .locals 0

    .line 249
    iput p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->i:I

    return-void
.end method

.method public setMaxPower(I)V
    .locals 0

    .line 208
    iput p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->g:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->e:Ljava/lang/String;

    return-void
.end method

.method public setPoiId(Ljava/lang/String;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->d:Ljava/lang/String;

    return-void
.end method

.method public setProjectivePoint(Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->c:Lcom/amap/api/services/core/LatLonPoint;

    return-void
.end method

.method public setRemainingCapacity(I)V
    .locals 0

    .line 269
    iput p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->j:I

    return-void
.end method

.method public setShowPoint(Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->b:Lcom/amap/api/services/core/LatLonPoint;

    return-void
.end method

.method public setStepIndex(I)V
    .locals 0

    .line 88
    iput p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->a:I

    return-void
.end method

.method public setVoltage(I)V
    .locals 0

    .line 289
    iput p1, p0, Lcom/amap/api/services/route/ChargeStationInfo;->k:I

    return-void
.end method
