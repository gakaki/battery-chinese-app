.class final Lcom/amap/api/col/3l/eh$1;
.super Ljava/lang/Object;
.source "MapOverlayViewGroup.java"

# interfaces
.implements Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/eh;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/eh;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/eh;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/amap/api/col/3l/eh$1;->a:Lcom/amap/api/col/3l/eh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invalidateCompassView()V
    .locals 2

    .line 160
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$1;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->b(Lcom/amap/api/col/3l/eh;)Lcom/amap/api/col/3l/ee;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 164
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$1;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->b(Lcom/amap/api/col/3l/eh;)Lcom/amap/api/col/3l/ee;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3l/eh$1$2;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3l/eh$1$2;-><init>(Lcom/amap/api/col/3l/eh$1;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ee;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final invalidateScaleView()V
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$1;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->a(Lcom/amap/api/col/3l/eh;)Lcom/amap/api/col/3l/ek;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 150
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$1;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->a(Lcom/amap/api/col/3l/eh;)Lcom/amap/api/col/3l/ek;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3l/eh$1$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3l/eh$1$1;-><init>(Lcom/amap/api/col/3l/eh$1;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ek;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final invalidateZoomController(F)V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$1;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->c(Lcom/amap/api/col/3l/eh;)Lcom/amap/api/col/3l/em;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 178
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$1;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->c(Lcom/amap/api/col/3l/eh;)Lcom/amap/api/col/3l/em;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3l/eh$1$3;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3l/eh$1$3;-><init>(Lcom/amap/api/col/3l/eh$1;F)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/em;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setFrontViewVisibility(Z)V
    .locals 0

    return-void
.end method
