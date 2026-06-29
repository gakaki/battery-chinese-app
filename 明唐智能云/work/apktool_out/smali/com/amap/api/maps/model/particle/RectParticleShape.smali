.class public Lcom/amap/api/maps/model/particle/RectParticleShape;
.super Lcom/amap/api/maps/model/particle/ParticleShapeModule;
.source "RectParticleShape.java"


# instance fields
.field private final bottom:F

.field private final left:F

.field private final right:F

.field private final top:F


# direct methods
.method public constructor <init>(FFFFZ)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleShapeModule;-><init>()V

    .line 33
    iput p1, p0, Lcom/amap/api/maps/model/particle/RectParticleShape;->left:F

    .line 34
    iput p2, p0, Lcom/amap/api/maps/model/particle/RectParticleShape;->top:F

    .line 35
    iput p3, p0, Lcom/amap/api/maps/model/particle/RectParticleShape;->right:F

    .line 36
    iput p4, p0, Lcom/amap/api/maps/model/particle/RectParticleShape;->bottom:F

    .line 37
    iput-boolean p5, p0, Lcom/amap/api/maps/model/particle/RectParticleShape;->isUseRatio:Z

    const/4 p1, 0x1

    .line 38
    iput p1, p0, Lcom/amap/api/maps/model/particle/RectParticleShape;->type:I

    return-void
.end method


# virtual methods
.method public getPoint()[F
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
