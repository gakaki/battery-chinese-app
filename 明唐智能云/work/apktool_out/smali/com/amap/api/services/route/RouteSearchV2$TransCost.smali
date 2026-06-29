.class public Lcom/amap/api/services/route/RouteSearchV2$TransCost;
.super Ljava/lang/Object;
.source "RouteSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/route/RouteSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TransCost"
.end annotation


# instance fields
.field private a:F

.field private b:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 783
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAccess()F
    .locals 1

    .line 801
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$TransCost;->a:F

    return v0
.end method

.method public getDecess()F
    .locals 1

    .line 821
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$TransCost;->b:F

    return v0
.end method

.method public setAccess(F)V
    .locals 0

    .line 811
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$TransCost;->a:F

    return-void
.end method

.method public setDecess(F)V
    .locals 0

    .line 831
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$TransCost;->b:F

    return-void
.end method
