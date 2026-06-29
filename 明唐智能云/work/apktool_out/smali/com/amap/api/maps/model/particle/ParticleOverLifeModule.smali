.class public Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;
.super Ljava/lang/Object;
.source "ParticleOverLifeModule.java"


# static fields
.field private static final TYPE_COLOR:I = 0x3

.field private static final TYPE_ROTATE:I = 0x1

.field private static final TYPE_SCALE:I = 0x2

.field private static final TYPE_VEL:I


# instance fields
.field private colorGenerate:Lcom/amap/api/maps/model/particle/ColorGenerate;

.field private colorGenerateObject:Ljava/lang/Object;

.field private isNeedReloadColorGenerate:Z

.field private isNeedReloadRotationOverLife:Z

.field private isNeedReloadSizeOverLife:Z

.field private isNeedReloadVelocityGenerate:Z

.field private overLife:Lcom/amap/api/maps/model/particle/VelocityGenerate;

.field private rotateOverLife:Lcom/amap/api/maps/model/particle/RotationOverLife;

.field private rotateOverLifeObject:Ljava/lang/Object;

.field private sizeOverLife:Lcom/amap/api/maps/model/particle/SizeOverLife;

.field private sizeOverLifeObject:Ljava/lang/Object;

.field private velocityOverLife:Lcom/amap/api/maps/model/particle/VelocityGenerate;

.field private velocityOverLifeObject:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->overLife:Lcom/amap/api/maps/model/particle/VelocityGenerate;

    .line 41
    iput-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->velocityOverLife:Lcom/amap/api/maps/model/particle/VelocityGenerate;

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->isNeedReloadVelocityGenerate:Z

    .line 56
    iput-boolean v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->isNeedReloadRotationOverLife:Z

    .line 59
    iput-boolean v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->isNeedReloadSizeOverLife:Z

    .line 62
    iput-boolean v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->isNeedReloadColorGenerate:Z

    return-void
.end method


# virtual methods
.method public setColorGenerate(Lcom/amap/api/maps/model/particle/ColorGenerate;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->colorGenerate:Lcom/amap/api/maps/model/particle/ColorGenerate;

    .line 116
    iput-object p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->colorGenerateObject:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 117
    iput-boolean p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->isNeedReloadColorGenerate:Z

    return-void
.end method

.method public setRotateOverLife(Lcom/amap/api/maps/model/particle/RotationOverLife;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->rotateOverLife:Lcom/amap/api/maps/model/particle/RotationOverLife;

    .line 93
    iput-object p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->rotateOverLifeObject:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 94
    iput-boolean p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->isNeedReloadRotationOverLife:Z

    return-void
.end method

.method public setSizeOverLife(Lcom/amap/api/maps/model/particle/SizeOverLife;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->sizeOverLife:Lcom/amap/api/maps/model/particle/SizeOverLife;

    .line 104
    iput-object p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->sizeOverLifeObject:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 105
    iput-boolean p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->isNeedReloadSizeOverLife:Z

    return-void
.end method

.method public setVelocityOverLife(Lcom/amap/api/maps/model/particle/VelocityGenerate;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->overLife:Lcom/amap/api/maps/model/particle/VelocityGenerate;

    .line 81
    iput-object p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->velocityOverLife:Lcom/amap/api/maps/model/particle/VelocityGenerate;

    .line 82
    iput-object p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->velocityOverLifeObject:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 83
    iput-boolean p1, p0, Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;->isNeedReloadVelocityGenerate:Z

    return-void
.end method
