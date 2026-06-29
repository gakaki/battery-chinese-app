.class public Lcom/amap/api/maps/model/particle/ParticleEmissionModule;
.super Ljava/lang/Object;
.source "ParticleEmissionModule.java"


# instance fields
.field private final rate:I

.field private final rateTime:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/amap/api/maps/model/particle/ParticleEmissionModule;->rate:I

    iput p2, p0, Lcom/amap/api/maps/model/particle/ParticleEmissionModule;->rateTime:I

    return-void
.end method
