.class public final Lcom/amap/api/col/3l/o;
.super Lcom/amap/api/col/3l/y;
.source "AMapGLTextureView.java"

# interfaces
.implements Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;


# instance fields
.field protected a:Z

.field private b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private c:Lcom/autonavi/base/ae/gmap/GLMapRender;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    .line 31
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/y;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Lcom/amap/api/col/3l/o;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 211
    iput-object v0, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/4 v0, 0x0

    .line 213
    iput-boolean v0, p0, Lcom/amap/api/col/3l/o;->a:Z

    .line 32
    invoke-static {p0}, Lcom/amap/api/col/3l/dj;->a(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;)V

    .line 33
    new-instance v0, Lcom/amap/api/col/3l/l;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/col/3l/l;-><init>(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;Landroid/content/Context;Z)V

    iput-object v0, p0, Lcom/amap/api/col/3l/o;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/o;)Lcom/autonavi/base/ae/gmap/GLMapRender;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    return-object p0
.end method


# virtual methods
.method public final a()Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/amap/api/col/3l/o;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-object v0
.end method

.method public final b()V
    .locals 4

    .line 97
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AMapGLTextureView onPause mMapRender.mSurfacedestoryed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    iget-boolean v2, v2, Lcom/autonavi/base/ae/gmap/GLMapRender;->mSurfacedestoryed:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    iget-object v0, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    iget-boolean v0, v0, Lcom/autonavi/base/ae/gmap/GLMapRender;->mSurfacedestoryed:Z

    if-nez v0, :cond_0

    .line 99
    new-instance v0, Lcom/amap/api/col/3l/o$1;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/o$1;-><init>(Lcom/amap/api/col/3l/o;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/o;->queueEvent(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 117
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    iget-boolean v1, v1, Lcom/autonavi/base/ae/gmap/GLMapRender;->mSurfacedestoryed:Z

    if-nez v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0x32

    if-ge v0, v2, :cond_0

    const-wide/16 v2, 0x14

    .line 119
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move v0, v1

    goto :goto_0

    .line 126
    :cond_0
    invoke-super {p0}, Lcom/amap/api/col/3l/y;->b()V

    return-void
.end method

.method public final c()V
    .locals 2

    .line 133
    invoke-super {p0}, Lcom/amap/api/col/3l/y;->c()V

    .line 134
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v1, "AMapGLTextureView onResume"

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final getHolder()Landroid/view/SurfaceHolder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected final onAttachedToWindow()V
    .locals 2

    .line 178
    invoke-super {p0}, Lcom/amap/api/col/3l/y;->onAttachedToWindow()V

    .line 179
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v1, "AMapGLTextureView onAttachedToWindow"

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    .line 183
    iget-object v0, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->onAttachedToWindow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 186
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 188
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/o;->c()V

    return-void
.end method

.method protected final onDetachedFromWindow()V
    .locals 3

    .line 194
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AMapGLTextureView onDetachedFromWindow MapsInitializer.isSupportRecycleView() "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isSupportRecycleView()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isSupportRecycleView()Z

    move-result v0

    if-nez v0, :cond_1

    .line 196
    invoke-virtual {p0}, Lcom/amap/api/col/3l/o;->b()V

    .line 199
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->onDetachedFromWindow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 203
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 205
    :cond_0
    :goto_0
    invoke-super {p0}, Lcom/amap/api/col/3l/y;->onDetachedFromWindow()V

    :cond_1
    return-void
.end method

.method public final onDetachedGLThread()V
    .locals 3

    .line 74
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AMapGLTextureView onDetachedGLThread MapsInitializer.isSupportRecycleView() "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isSupportRecycleView()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isSupportRecycleView()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 76
    invoke-virtual {p0}, Lcom/amap/api/col/3l/o;->b()V

    .line 79
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->onDetachedFromWindow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 83
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 85
    :cond_0
    :goto_0
    invoke-super {p0}, Lcom/amap/api/col/3l/y;->onDetachedFromWindow()V

    :cond_1
    return-void
.end method

.method public final onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 2

    .line 139
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v1, "AMapGLTextureView onSurfaceTextureDestroyed"

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    invoke-virtual {p0}, Lcom/amap/api/col/3l/o;->requestRender()V

    .line 143
    :try_start_0
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getTextureDestroyRender()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x64

    .line 144
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 147
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 148
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 150
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Lcom/amap/api/col/3l/y;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z

    move-result p1

    return p1
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 43
    invoke-super {p0, p1}, Lcom/amap/api/col/3l/y;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 45
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/o;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 47
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method protected final onWindowVisibilityChanged(I)V
    .locals 3

    .line 155
    invoke-super {p0, p1}, Lcom/amap/api/col/3l/y;->onWindowVisibilityChanged(I)V

    .line 156
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "AMapGLTextureView onWindowVisibilityChanged visibility "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x8

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    .line 166
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz p1, :cond_1

    .line 167
    iget-object p1, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->renderResume()V

    :cond_1
    return-void

    .line 160
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz p1, :cond_3

    .line 161
    iget-object p1, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->renderPause()V

    const/4 p1, 0x0

    .line 162
    iput-boolean p1, p0, Lcom/amap/api/col/3l/o;->a:Z

    .line 164
    :cond_3
    invoke-virtual {p0}, Lcom/amap/api/col/3l/o;->requestRender()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 171
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 172
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setEGLConfigChooser(Lcom/amap/api/col/3l/dh;)V
    .locals 0

    .line 64
    invoke-super {p0, p1}, Lcom/amap/api/col/3l/y;->a(Lcom/amap/api/col/3l/y$e;)V

    return-void
.end method

.method public final setEGLContextFactory(Lcom/amap/api/col/3l/di;)V
    .locals 0

    .line 69
    invoke-super {p0, p1}, Lcom/amap/api/col/3l/y;->a(Lcom/amap/api/col/3l/y$f;)V

    return-void
.end method

.method public final setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V
    .locals 1

    .line 91
    move-object v0, p1

    check-cast v0, Lcom/autonavi/base/ae/gmap/GLMapRender;

    iput-object v0, p0, Lcom/amap/api/col/3l/o;->c:Lcom/autonavi/base/ae/gmap/GLMapRender;

    .line 92
    invoke-super {p0, p1}, Lcom/amap/api/col/3l/y;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    return-void
.end method

.method public final setZOrderOnTop(Z)V
    .locals 0

    return-void
.end method
