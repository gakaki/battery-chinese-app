.class final Lcom/amap/api/col/3l/n$1;
.super Ljava/lang/Object;
.source "AMapGLSurfaceView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/n;->onPause()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/n;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/n;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/amap/api/col/3l/n$1;->a:Lcom/amap/api/col/3l/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/amap/api/col/3l/n$1;->a:Lcom/amap/api/col/3l/n;

    invoke-static {v0}, Lcom/amap/api/col/3l/n;->a(Lcom/amap/api/col/3l/n;)Lcom/autonavi/base/ae/gmap/GLMapRender;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 100
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/n$1;->a:Lcom/amap/api/col/3l/n;

    invoke-static {v0}, Lcom/amap/api/col/3l/n;->a(Lcom/amap/api/col/3l/n;)Lcom/autonavi/base/ae/gmap/GLMapRender;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->onSurfaceDestory()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 102
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 103
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
