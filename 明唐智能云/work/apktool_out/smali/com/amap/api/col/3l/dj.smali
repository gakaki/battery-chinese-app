.class public final Lcom/amap/api/col/3l/dj;
.super Ljava/lang/Object;
.source "GlesUtility.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/dj$a;,
        Lcom/amap/api/col/3l/dj$c;,
        Lcom/amap/api/col/3l/dj$b;
    }
.end annotation


# direct methods
.method public static a(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;)V
    .locals 1

    .line 56
    new-instance v0, Lcom/amap/api/col/3l/dj$b;

    invoke-direct {v0}, Lcom/amap/api/col/3l/dj$b;-><init>()V

    invoke-interface {p0, v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setEGLContextFactory(Lcom/amap/api/col/3l/di;)V

    .line 63
    new-instance v0, Lcom/amap/api/col/3l/dj$a;

    invoke-direct {v0}, Lcom/amap/api/col/3l/dj$a;-><init>()V

    invoke-interface {p0, v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setEGLConfigChooser(Lcom/amap/api/col/3l/dh;)V

    return-void
.end method
