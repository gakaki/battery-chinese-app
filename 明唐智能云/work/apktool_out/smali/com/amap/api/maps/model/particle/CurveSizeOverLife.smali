.class public Lcom/amap/api/maps/model/particle/CurveSizeOverLife;
.super Lcom/amap/api/maps/model/particle/SizeOverLife;
.source "CurveSizeOverLife.java"


# instance fields
.field private x:F

.field private y:F

.field private z:F


# direct methods
.method public constructor <init>(FFF)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/SizeOverLife;-><init>()V

    .line 24
    iput p1, p0, Lcom/amap/api/maps/model/particle/CurveSizeOverLife;->x:F

    .line 25
    iput p2, p0, Lcom/amap/api/maps/model/particle/CurveSizeOverLife;->y:F

    .line 26
    iput p3, p0, Lcom/amap/api/maps/model/particle/CurveSizeOverLife;->z:F

    const/4 p1, 0x0

    .line 27
    iput p1, p0, Lcom/amap/api/maps/model/particle/CurveSizeOverLife;->type:I

    return-void
.end method


# virtual methods
.method public getSizeX(F)F
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getSizeY(F)F
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getSizeZ(F)F
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
