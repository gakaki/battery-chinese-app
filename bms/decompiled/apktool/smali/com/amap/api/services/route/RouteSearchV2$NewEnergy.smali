.class public Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;
.super Ljava/lang/Object;
.source "RouteSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/route/RouteSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NewEnergy"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;

.field private c:F

.field private d:F

.field private e:F

.field private f:F

.field private g:F

.field private h:F

.field private i:Ljava/lang/String;

.field private j:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->c:F

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->d:F

    const/high16 v0, 0x3fc00000    # 1.5f

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->e:F

    const/high16 v0, 0x42c80000    # 100.0f

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->f:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->g:F

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->h:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->j:I

    return-void
.end method


# virtual methods
.method public buildParam()Ljava/lang/String;
    .locals 3

    .line 1446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->a:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v1, "&key="

    .line 1448
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->b:Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;

    if-eqz v1, :cond_1

    const-string v1, "&custom_cost_mode="

    .line 1451
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->b:Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->toJson()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->c:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    const-string v1, "&max_vehicle_charge="

    .line 1454
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->c:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    :cond_2
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->d:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    const-string v1, "&vehicle_charge="

    .line 1457
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->d:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    :cond_3
    const-string v1, "&load="

    .line 1460
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->e:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "&leaving_percent="

    .line 1461
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->f:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "&arriving_percent="

    .line 1462
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->g:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "&destination_arriving_percent="

    .line 1463
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->h:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->i:Ljava/lang/String;

    if-eqz v1, :cond_4

    const-string v1, "&custom_charging_arguments="

    .line 1465
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->j:I

    if-lez v1, :cond_5

    const-string v1, "&waypoints_arriving_percent="

    .line 1468
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->j:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1470
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getArrivingPercent()F
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->g:F

    return v0
.end method

.method public getCustomChargingArguments()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getCustomCostMode()Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->b:Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;

    return-object v0
.end method

.method public getDestinationArrivingPercent()F
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->h:F

    return v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getLeavingPercent()F
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->f:F

    return v0
.end method

.method public getLoad()F
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->e:F

    return v0
.end method

.method public getMaxVehicleCharge()F
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->c:F

    return v0
.end method

.method public getVehicleCharge()F
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->d:F

    return v0
.end method

.method public getWaypointsArrivingPercent()I
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->j:I

    return v0
.end method

.method public setArrivingPercent(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->g:F

    return-void
.end method

.method public setCustomChargingArguments(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->i:Ljava/lang/String;

    return-void
.end method

.method public setCustomCostMode(Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->b:Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;

    return-void
.end method

.method public setDestinationArrivingPercent(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->h:F

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->a:Ljava/lang/String;

    return-void
.end method

.method public setLeavingPercent(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->f:F

    return-void
.end method

.method public setLoad(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->e:F

    return-void
.end method

.method public setMaxVehicleCharge(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->c:F

    return-void
.end method

.method public setVehicleCharge(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->d:F

    return-void
.end method

.method public setWaypointsArrivingPercent(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->j:I

    return-void
.end method
