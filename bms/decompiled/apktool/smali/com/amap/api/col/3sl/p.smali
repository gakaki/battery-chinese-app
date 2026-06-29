.class public final Lcom/amap/api/col/3sl/p;
.super Lcom/amap/api/col/3sl/z;
.source "AMapGLTextureView.java"

# interfaces
.implements Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;


# instance fields
.field protected a:Z

.field private b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private c:Lcom/autonavi/base/ae/gmap/GLMapRender;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    .line 32
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/z;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/p;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iput-object v0, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/p;->a:Z

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    const/16 v0, 0x8

    .line 35
    invoke-static {p0, v0, v0, v0}, Lcom/amap/api/col/3sl/dk;->a(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;III)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    const/4 v1, 0x5

    .line 37
    invoke-static {p0, v1, v0, v1}, Lcom/amap/api/col/3sl/dk;->a(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;III)V

    .line 39
    :goto_0
    new-instance v0, Lcom/amap/api/col/3sl/m;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/col/3sl/m;-><init>(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;Landroid/content/Context;Z)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/p;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/p;)Lcom/autonavi/base/ae/gmap/GLMapRender;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    return-object p0
.end method


# virtual methods
.method public final a()Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/p;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-object v0
.end method

.method public final b()V
    .locals 4

    .line 103
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AMapGLTextureView onPause mMapRender.mSurfacedestoryed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    iget-boolean v2, v2, Lcom/autonavi/base/ae/gmap/GLMapRender;->mSurfacedestoryed:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    .line 104
    iget-boolean v0, v0, Lcom/autonavi/base/ae/gmap/GLMapRender;->mSurfacedestoryed:Z

    if-nez v0, :cond_0

    .line 105
    new-instance v0, Lcom/amap/api/col/3sl/p$1;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/p$1;-><init>(Lcom/amap/api/col/3sl/p;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/p;->queueEvent(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    .line 123
    iget-boolean v1, v1, Lcom/autonavi/base/ae/gmap/GLMapRender;->mSurfacedestoryed:Z

    if-nez v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0x32

    if-ge v0, v2, :cond_0

    const-wide/16 v2, 0x14

    .line 125
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :goto_1
    move v0, v1

    goto :goto_0

    .line 132
    :cond_0
    invoke-super {p0}, Lcom/amap/api/col/3sl/z;->b()V

    return-void
.end method

.method public final c()V
    .locals 2

    .line 139
    invoke-super {p0}, Lcom/amap/api/col/3sl/z;->c()V

    .line 140
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v1, "AMapGLTextureView onResume"

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final getHolder()Landroid/view/SurfaceHolder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected final onAttachedToWindow()V
    .locals 2

    .line 184
    invoke-super {p0}, Lcom/amap/api/col/3sl/z;->onAttachedToWindow()V

    .line 185
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v1, "AMapGLTextureView onAttachedToWindow"

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->onAttachedToWindow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 192
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 194
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/p;->c()V

    return-void
.end method

.method protected final onDetachedFromWindow()V
    .locals 3

    .line 200
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AMapGLTextureView onDetachedFromWindow MapsInitializer.isSupportRecycleView() "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isSupportRecycleView()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isSupportRecycleView()Z

    move-result v0

    if-nez v0, :cond_1

    .line 202
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/p;->b()V

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    .line 206
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->onDetachedFromWindow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 209
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 211
    :cond_0
    :goto_0
    invoke-super {p0}, Lcom/amap/api/col/3sl/z;->onDetachedFromWindow()V

    :cond_1
    return-void
.end method

.method public final onDetachedGLThread()V
    .locals 3

    .line 80
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AMapGLTextureView onDetachedGLThread MapsInitializer.isSupportRecycleView() "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isSupportRecycleView()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isSupportRecycleView()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 82
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/p;->b()V

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    .line 86
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->onDetachedFromWindow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 89
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 91
    :cond_0
    :goto_0
    invoke-super {p0}, Lcom/amap/api/col/3sl/z;->onDetachedFromWindow()V

    :cond_1
    return-void
.end method

.method public final onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 2

    .line 145
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v1, "AMapGLTextureView onSurfaceTextureDestroyed"

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/p;->requestRender()V

    .line 149
    :try_start_0
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getTextureDestroyRender()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x64

    .line 150
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 153
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 154
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 156
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Lcom/amap/api/col/3sl/z;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z

    move-result p1

    return p1
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 49
    invoke-super {p0, p1}, Lcom/amap/api/col/3sl/z;->onTouchEvent(Landroid/view/MotionEvent;)Z

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/p;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 51
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 53
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method protected final onWindowVisibilityChanged(I)V
    .locals 3

    .line 161
    invoke-super {p0, p1}, Lcom/amap/api/col/3sl/z;->onWindowVisibilityChanged(I)V

    .line 162
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v1, "AMapGLTextureView onWindowVisibilityChanged visibility "

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x8

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz p1, :cond_1

    .line 173
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->renderResume()V

    :cond_1
    return-void

    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz p1, :cond_3

    .line 167
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->renderPause()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/p;->a:Z

    .line 170
    :cond_3
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/p;->requestRender()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 177
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 178
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setEGLConfigChooser(Lcom/amap/api/col/3sl/di;)V
    .locals 0

    .line 70
    invoke-super {p0, p1}, Lcom/amap/api/col/3sl/z;->a(Lcom/amap/api/col/3sl/z$e;)V

    return-void
.end method

.method public final setEGLContextFactory(Lcom/amap/api/col/3sl/dj;)V
    .locals 0

    .line 75
    invoke-super {p0, p1}, Lcom/amap/api/col/3sl/z;->a(Lcom/amap/api/col/3sl/z$f;)V

    return-void
.end method

.method public final setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V
    .locals 1

    .line 97
    move-object v0, p1

    check-cast v0, Lcom/autonavi/base/ae/gmap/GLMapRender;

    iput-object v0, p0, Lcom/amap/api/col/3sl/p;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    .line 98
    invoke-super {p0, p1}, Lcom/amap/api/col/3sl/z;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    return-void
.end method

.method public final setZOrderOnTop(Z)V
    .locals 0

    return-void
.end method
