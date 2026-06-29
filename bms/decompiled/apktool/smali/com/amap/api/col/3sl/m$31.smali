.class final Lcom/amap/api/col/3sl/m$31;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->setCenterToPixel(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    .line 5312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    .line 5316
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->l(Lcom/amap/api/col/3sl/m;)I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    iget v2, v2, Lcom/amap/api/col/3sl/m;->g:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorX(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    .line 5317
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->m(Lcom/amap/api/col/3sl/m;)I

    move-result v1

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    iget v3, v3, Lcom/amap/api/col/3sl/m;->h:I

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorY(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    .line 5318
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->j(Lcom/amap/api/col/3sl/m;)I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    iget-object v2, v2, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$31;->a:Lcom/amap/api/col/3sl/m;

    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setProjectionCenter(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5320
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
