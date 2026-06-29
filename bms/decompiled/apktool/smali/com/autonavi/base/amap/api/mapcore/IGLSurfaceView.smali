.class public interface abstract Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;
.super Ljava/lang/Object;
.source "IGLSurfaceView.java"


# virtual methods
.method public abstract getHeight()I
.end method

.method public abstract getHolder()Landroid/view/SurfaceHolder;
.end method

.method public abstract getParent()Landroid/view/ViewParent;
.end method

.method public abstract getRenderMode()I
.end method

.method public abstract getWidth()I
.end method

.method public abstract isEnabled()Z
.end method

.method public abstract onDetachedGLThread()V
.end method

.method public abstract post(Ljava/lang/Runnable;)Z
.end method

.method public abstract postDelayed(Ljava/lang/Runnable;J)Z
.end method

.method public abstract queueEvent(Ljava/lang/Runnable;)V
.end method

.method public abstract requestRender()V
.end method

.method public abstract setBackgroundColor(I)V
.end method

.method public abstract setEGLConfigChooser(Lcom/amap/api/col/3sl/di;)V
.end method

.method public abstract setEGLContextFactory(Lcom/amap/api/col/3sl/dj;)V
.end method

.method public abstract setRenderMode(I)V
.end method

.method public abstract setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V
.end method

.method public abstract setVisibility(I)V
.end method

.method public abstract setZOrderOnTop(Z)V
.end method
