.class public Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;
.super Ljava/lang/Object;
.source "RouteSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/route/RouteSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SlopeCost"
.end annotation


# instance fields
.field private a:F

.field private b:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 726
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDown()F
    .locals 1

    .line 764
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;->b:F

    return v0
.end method

.method public getUp()F
    .locals 1

    .line 744
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;->a:F

    return v0
.end method

.method public setDown(F)V
    .locals 0

    .line 774
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;->b:F

    return-void
.end method

.method public setUp(F)V
    .locals 0

    .line 754
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$SlopeCost;->a:F

    return-void
.end method
