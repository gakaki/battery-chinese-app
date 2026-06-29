.class public Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;
.super Ljava/lang/Object;
.source "RouteSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/route/RouteSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SpeedCost"
.end annotation


# instance fields
.field private a:I

.field private b:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 612
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSpeed()I
    .locals 1

    .line 630
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;->a:I

    return v0
.end method

.method public getValue()F
    .locals 1

    .line 650
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;->b:F

    return v0
.end method

.method public setSpeed(I)V
    .locals 0

    .line 640
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;->a:I

    return-void
.end method

.method public setValue(F)V
    .locals 0

    .line 660
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$SpeedCost;->b:F

    return-void
.end method
