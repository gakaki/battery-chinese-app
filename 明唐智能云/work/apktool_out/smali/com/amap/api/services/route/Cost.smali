.class public Lcom/amap/api/services/route/Cost;
.super Ljava/lang/Object;
.source "Cost.java"


# instance fields
.field private a:F

.field private b:F

.field private c:Ljava/lang/String;

.field private d:F

.field private e:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDuration()F
    .locals 1

    .line 22
    iget v0, p0, Lcom/amap/api/services/route/Cost;->a:F

    return v0
.end method

.method public getTollDistance()F
    .locals 1

    .line 40
    iget v0, p0, Lcom/amap/api/services/route/Cost;->b:F

    return v0
.end method

.method public getTollRoad()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/amap/api/services/route/Cost;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getTolls()F
    .locals 1

    .line 76
    iget v0, p0, Lcom/amap/api/services/route/Cost;->d:F

    return v0
.end method

.method public getTrafficLights()I
    .locals 1

    .line 94
    iget v0, p0, Lcom/amap/api/services/route/Cost;->e:I

    return v0
.end method

.method public setDuration(F)V
    .locals 0

    .line 31
    iput p1, p0, Lcom/amap/api/services/route/Cost;->a:F

    return-void
.end method

.method public setTollDistance(F)V
    .locals 0

    .line 49
    iput p1, p0, Lcom/amap/api/services/route/Cost;->b:F

    return-void
.end method

.method public setTollRoad(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/amap/api/services/route/Cost;->c:Ljava/lang/String;

    return-void
.end method

.method public setTolls(F)V
    .locals 0

    .line 85
    iput p1, p0, Lcom/amap/api/services/route/Cost;->d:F

    return-void
.end method

.method public setTrafficLights(I)V
    .locals 0

    .line 103
    iput p1, p0, Lcom/amap/api/services/route/Cost;->e:I

    return-void
.end method
