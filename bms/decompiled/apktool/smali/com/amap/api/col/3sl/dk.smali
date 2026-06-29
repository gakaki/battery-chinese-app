.class public final Lcom/amap/api/col/3sl/dk;
.super Ljava/lang/Object;
.source "GlesUtility.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/dk$a;,
        Lcom/amap/api/col/3sl/dk$c;,
        Lcom/amap/api/col/3sl/dk$b;
    }
.end annotation


# direct methods
.method public static a(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;III)V
    .locals 1

    .line 56
    new-instance v0, Lcom/amap/api/col/3sl/dk$b;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/dk$b;-><init>()V

    invoke-interface {p0, v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setEGLContextFactory(Lcom/amap/api/col/3sl/dj;)V

    .line 63
    new-instance v0, Lcom/amap/api/col/3sl/dk$a;

    invoke-direct {v0, p1, p2, p3}, Lcom/amap/api/col/3sl/dk$a;-><init>(III)V

    invoke-interface {p0, v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setEGLConfigChooser(Lcom/amap/api/col/3sl/di;)V

    return-void
.end method
