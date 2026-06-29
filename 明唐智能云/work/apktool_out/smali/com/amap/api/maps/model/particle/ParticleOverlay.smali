.class public Lcom/amap/api/maps/model/particle/ParticleOverlay;
.super Lcom/amap/api/maps/model/BaseOverlay;
.source "ParticleOverlay.java"


# instance fields
.field private glOverlayLayerRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/amap/api/maps/interfaces/IGlOverlayLayer;",
            ">;"
        }
    .end annotation
.end field

.field private options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BaseOverlay;-><init>(Ljava/lang/String;)V

    .line 31
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 32
    iput-object p2, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    return-void
.end method

.method private a()V
    .locals 3

    .line 291
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 292
    iget-object v1, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 293
    iget-object v1, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->overlayName:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-interface {v0, v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    .line 103
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 105
    iget-object v1, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 109
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public getCurrentParticleNum()I
    .locals 3

    const/4 v0, 0x0

    .line 248
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v1, :cond_0

    .line 249
    iget-object v2, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->overlayName:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getCurrentParticleNum(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 252
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public setDuration(J)V
    .locals 1

    .line 151
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1, p2}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setDuration(J)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 153
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 157
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setLoop(Z)V
    .locals 1

    .line 199
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setLoop(Z)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 201
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 205
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setMaxParticles(I)V
    .locals 1

    .line 135
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setMaxParticles(I)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 137
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 141
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setParticleEmission(Lcom/amap/api/maps/model/particle/ParticleEmissionModule;)V
    .locals 1

    .line 231
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 232
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setParticleEmissionModule(Lcom/amap/api/maps/model/particle/ParticleEmissionModule;)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 233
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 237
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setParticleLifeTime(J)V
    .locals 1

    .line 167
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1, p2}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setParticleLifeTime(J)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 169
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 173
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setParticleOverLifeModule(Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;)V
    .locals 1

    .line 263
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 264
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setParticleOverLifeModule(Lcom/amap/api/maps/model/particle/ParticleOverLifeModule;)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 265
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 269
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setParticleShapeModule(Lcom/amap/api/maps/model/particle/ParticleShapeModule;)V
    .locals 1

    .line 215
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setParticleShapeModule(Lcom/amap/api/maps/model/particle/ParticleShapeModule;)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 217
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 221
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setParticleStartSpeed(Lcom/amap/api/maps/model/particle/VelocityGenerate;)V
    .locals 1

    .line 183
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 184
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setParticleStartSpeed(Lcom/amap/api/maps/model/particle/VelocityGenerate;)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 185
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 189
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setStartColor(Lcom/amap/api/maps/model/particle/ColorGenerate;)V
    .locals 1

    .line 280
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 281
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setParticleStartColor(Lcom/amap/api/maps/model/particle/ColorGenerate;)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 282
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 286
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setStartParticleSize(II)V
    .locals 1

    .line 119
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1, p2}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setStartParticleSize(II)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 121
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 125
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setVisible(Z)V
    .locals 1

    .line 43
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/amap/api/maps/model/particle/ParticleOverlay;->options:Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;->setVisible(Z)Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;

    .line 45
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/ParticleOverlay;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 49
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
