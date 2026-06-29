.class public Lcom/amap/api/services/route/RouteSearchV2$CurveCost;
.super Ljava/lang/Object;
.source "RouteSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/route/RouteSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CurveCost"
.end annotation


# instance fields
.field private a:F

.field private b:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 669
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAccess()F
    .locals 1

    .line 687
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$CurveCost;->a:F

    return v0
.end method

.method public getValue()F
    .locals 1

    .line 707
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$CurveCost;->b:F

    return v0
.end method

.method public setAccess(F)V
    .locals 0

    .line 697
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$CurveCost;->a:F

    return-void
.end method

.method public setValue(F)V
    .locals 0

    .line 717
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$CurveCost;->b:F

    return-void
.end method
