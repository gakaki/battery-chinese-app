.class public Lcom/amap/api/maps/model/particle/SinglePointParticleShape;
.super Lcom/amap/api/maps/model/particle/ParticleShapeModule;
.source "SinglePointParticleShape.java"


# instance fields
.field private point_3:[F


# direct methods
.method public constructor <init>(FFF)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/amap/api/maps/model/particle/SinglePointParticleShape;-><init>(FFFZ)V

    return-void
.end method

.method public constructor <init>(FFFZ)V
    .locals 2

    .line 25
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleShapeModule;-><init>()V

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 15
    iput-object v0, p0, Lcom/amap/api/maps/model/particle/SinglePointParticleShape;->point_3:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    const/4 p1, 0x2

    aput p3, v0, p1

    .line 29
    iput-boolean p4, p0, Lcom/amap/api/maps/model/particle/SinglePointParticleShape;->isUseRatio:Z

    .line 31
    iput v1, p0, Lcom/amap/api/maps/model/particle/SinglePointParticleShape;->type:I

    return-void
.end method


# virtual methods
.method public getPoint()[F
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/SinglePointParticleShape;->point_3:[F

    return-object v0
.end method
