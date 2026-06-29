.class public Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;
.super Ljava/lang/Object;
.source "RouteSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/route/RouteSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CustomCostMode"
.end annotation


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;",
            ">;"
        }
    .end annotation
.end field

.field private b:Lcom/amap/api/services/route/RouteSearchV2$CurveCost;

.field private c:Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;

.field private d:F

.field private e:Lcom/amap/api/services/route/RouteSearchV2$TransCost;

.field private f:F

.field private g:Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 941
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAuxCost()F
    .locals 1

    .line 1042
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->d:F

    return v0
.end method

.method public getCurveCost()Lcom/amap/api/services/route/RouteSearchV2$CurveCost;
    .locals 1

    .line 1002
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->b:Lcom/amap/api/services/route/RouteSearchV2$CurveCost;

    return-object v0
.end method

.method public getFerryCost()F
    .locals 1

    .line 1083
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->f:F

    return v0
.end method

.method public getPowerTrainLosses()Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;
    .locals 1

    .line 1103
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->g:Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;

    return-object v0
.end method

.method public getSlopeCost()Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;
    .locals 1

    .line 1022
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->c:Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;

    return-object v0
.end method

.method public getSpeedCosts()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;",
            ">;"
        }
    .end annotation

    .line 982
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->a:Ljava/util/List;

    return-object v0
.end method

.method public getTransCost()Lcom/amap/api/services/route/RouteSearchV2$TransCost;
    .locals 1

    .line 1062
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->e:Lcom/amap/api/services/route/RouteSearchV2$TransCost;

    return-object v0
.end method

.method public setAuxCost(F)V
    .locals 0

    .line 1052
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->d:F

    return-void
.end method

.method public setCurveCost(Lcom/amap/api/services/route/RouteSearchV2$CurveCost;)V
    .locals 0

    .line 1012
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->b:Lcom/amap/api/services/route/RouteSearchV2$CurveCost;

    return-void
.end method

.method public setFerryCost(F)V
    .locals 0

    .line 1093
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->f:F

    return-void
.end method

.method public setPowerTrainLosses(Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;)V
    .locals 0

    .line 1113
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->g:Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;

    return-void
.end method

.method public setSlopeCost(Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;)V
    .locals 0

    .line 1032
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->c:Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;

    return-void
.end method

.method public setSpeedCosts(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;",
            ">;)V"
        }
    .end annotation

    .line 992
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->a:Ljava/util/List;

    return-void
.end method

.method public setTransCost(Lcom/amap/api/services/route/RouteSearchV2$TransCost;)V
    .locals 0

    .line 1072
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->e:Lcom/amap/api/services/route/RouteSearchV2$TransCost;

    return-void
.end method

.method public toJson()Ljava/lang/String;
    .locals 9

    .line 1118
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1120
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 1121
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->a:Ljava/util/List;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "speed"

    const-string v4, "value"

    if-eqz v2, :cond_1

    .line 1122
    :try_start_1
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->a:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;

    .line 1123
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 1124
    invoke-virtual {v5}, Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;->getSpeed()I

    move-result v7

    invoke-virtual {v6, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1125
    invoke-virtual {v5}, Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;->getValue()F

    move-result v5

    float-to-double v7, v5

    invoke-virtual {v6, v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1126
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    const-string v2, "speed_cost"

    .line 1128
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1131
    :cond_1
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->b:Lcom/amap/api/services/route/RouteSearchV2$CurveCost;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v2, "access"

    if-eqz v1, :cond_2

    .line 1132
    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1133
    iget-object v5, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->b:Lcom/amap/api/services/route/RouteSearchV2$CurveCost;

    invoke-virtual {v5}, Lcom/amap/api/services/route/RouteSearchV2$CurveCost;->getAccess()F

    move-result v5

    float-to-double v5, v5

    invoke-virtual {v1, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1134
    iget-object v5, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->b:Lcom/amap/api/services/route/RouteSearchV2$CurveCost;

    invoke-virtual {v5}, Lcom/amap/api/services/route/RouteSearchV2$CurveCost;->getValue()F

    move-result v5

    float-to-double v5, v5

    invoke-virtual {v1, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v5, "curve_cost"

    .line 1135
    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1138
    :cond_2
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->c:Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;

    if-eqz v1, :cond_3

    .line 1139
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "up"

    .line 1140
    iget-object v6, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->c:Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;

    invoke-virtual {v6}, Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;->getUp()F

    move-result v6

    float-to-double v6, v6

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v5, "down"

    .line 1141
    iget-object v6, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->c:Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;

    invoke-virtual {v6}, Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;->getDown()F

    move-result v6

    float-to-double v6, v6

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v5, "slope_cost"

    .line 1142
    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    const-string v1, "aux_cost"

    .line 1145
    iget v5, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->d:F

    float-to-double v5, v5

    invoke-virtual {v0, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1147
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->e:Lcom/amap/api/services/route/RouteSearchV2$TransCost;

    if-eqz v1, :cond_4

    .line 1148
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1149
    iget-object v5, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->e:Lcom/amap/api/services/route/RouteSearchV2$TransCost;

    invoke-virtual {v5}, Lcom/amap/api/services/route/RouteSearchV2$TransCost;->getAccess()F

    move-result v5

    float-to-double v5, v5

    invoke-virtual {v1, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "decess"

    .line 1150
    iget-object v5, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->e:Lcom/amap/api/services/route/RouteSearchV2$TransCost;

    invoke-virtual {v5}, Lcom/amap/api/services/route/RouteSearchV2$TransCost;->getDecess()F

    move-result v5

    float-to-double v5, v5

    invoke-virtual {v1, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "trans_cost"

    .line 1151
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    const-string v1, "ferry_cost"

    .line 1154
    iget v2, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->f:F

    float-to-double v5, v2

    invoke-virtual {v0, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1156
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->g:Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;

    if-eqz v1, :cond_5

    .line 1157
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 1158
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "powerdemand"

    .line 1159
    iget-object v6, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->g:Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;

    invoke-virtual {v6}, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->getPowerDemand()I

    move-result v6

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1160
    iget-object v5, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->g:Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;

    invoke-virtual {v5}, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->getPowerDemandValue()F

    move-result v5

    float-to-double v5, v5

    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1161
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 1162
    iget-object v6, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->g:Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;

    invoke-virtual {v6}, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->getSpeed()I

    move-result v6

    invoke-virtual {v5, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1163
    iget-object v3, p0, Lcom/amap/api/services/route/RouteSearchV2$CustomCostMode;->g:Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;

    invoke-virtual {v3}, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->getSpeedValue()I

    move-result v3

    invoke-virtual {v5, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1164
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1165
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v2, "powertrain_loss"

    .line 1166
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1169
    :cond_5
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 1171
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method
