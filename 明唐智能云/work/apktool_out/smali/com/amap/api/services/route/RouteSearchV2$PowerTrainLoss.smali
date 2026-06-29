.class public Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;
.super Ljava/lang/Object;
.source "RouteSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/route/RouteSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PowerTrainLoss"
.end annotation


# instance fields
.field private a:I

.field private b:F

.field private c:I

.field private d:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 840
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPowerDemand()I
    .locals 1

    .line 862
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->a:I

    return v0
.end method

.method public getPowerDemandValue()F
    .locals 1

    .line 882
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->b:F

    return v0
.end method

.method public getSpeed()I
    .locals 1

    .line 902
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->c:I

    return v0
.end method

.method public getSpeedValue()I
    .locals 1

    .line 922
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->d:I

    return v0
.end method

.method public setPowerDemand(I)V
    .locals 0

    .line 872
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->a:I

    return-void
.end method

.method public setPowerDemandValue(F)V
    .locals 0

    .line 892
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->b:F

    return-void
.end method

.method public setSpeed(I)V
    .locals 0

    .line 912
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->c:I

    return-void
.end method

.method public setSpeedValue(I)V
    .locals 0

    .line 932
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$PowerTrainLoss;->d:I

    return-void
.end method
