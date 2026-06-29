.class final Lcom/amap/api/col/3sl/m$22;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->setTrafficEnabled(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Z

.field final synthetic c:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;ZZ)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$22;->c:Lcom/amap/api/col/3sl/m;

    iput-boolean p2, p0, Lcom/amap/api/col/3sl/m$22;->a:Z

    iput-boolean p3, p0, Lcom/amap/api/col/3sl/m$22;->b:Z

    .line 4450
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$22;->c:Lcom/amap/api/col/3sl/m;

    .line 4455
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isTrafficEnabled()Z

    move-result v0

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m$22;->a:Z

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$22;->c:Lcom/amap/api/col/3sl/m;

    .line 4458
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m$22;->b:Z

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setTrafficEnabled(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$22;->c:Lcom/amap/api/col/3sl/m;

    .line 4460
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->p(Lcom/amap/api/col/3sl/m;)Lcom/autonavi/base/ae/gmap/GLMapRender;

    move-result-object v0

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m$22;->a:Z

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setTrafficMode(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$22;->c:Lcom/amap/api/col/3sl/m;

    .line 4464
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$22;->c:Lcom/amap/api/col/3sl/m;

    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->j(Lcom/amap/api/col/3sl/m;)I

    move-result v1

    iget-boolean v2, p0, Lcom/amap/api/col/3sl/m$22;->a:Z

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setTrafficEnable(IZ)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$22;->c:Lcom/amap/api/col/3sl/m;

    .line 4465
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 4468
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 4469
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method
