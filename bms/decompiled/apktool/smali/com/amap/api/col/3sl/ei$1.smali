.class final Lcom/amap/api/col/3sl/ei$1;
.super Ljava/lang/Object;
.source "MapOverlayViewGroup.java"

# interfaces
.implements Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/ei;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ei;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/ei;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ei$1;->a:Lcom/amap/api/col/3sl/ei;

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invalidateCompassView()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$1;->a:Lcom/amap/api/col/3sl/ei;

    .line 160
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->b(Lcom/amap/api/col/3sl/ei;)Lcom/amap/api/col/3sl/ef;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$1;->a:Lcom/amap/api/col/3sl/ei;

    .line 164
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->b(Lcom/amap/api/col/3sl/ei;)Lcom/amap/api/col/3sl/ef;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/ei$1$2;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/ei$1$2;-><init>(Lcom/amap/api/col/3sl/ei$1;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ef;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final invalidateScaleView()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$1;->a:Lcom/amap/api/col/3sl/ei;

    .line 146
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->a(Lcom/amap/api/col/3sl/ei;)Lcom/amap/api/col/3sl/el;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$1;->a:Lcom/amap/api/col/3sl/ei;

    .line 150
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->a(Lcom/amap/api/col/3sl/ei;)Lcom/amap/api/col/3sl/el;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/ei$1$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/ei$1$1;-><init>(Lcom/amap/api/col/3sl/ei$1;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/el;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final invalidateZoomController(F)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$1;->a:Lcom/amap/api/col/3sl/ei;

    .line 174
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->c(Lcom/amap/api/col/3sl/ei;)Lcom/amap/api/col/3sl/en;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$1;->a:Lcom/amap/api/col/3sl/ei;

    .line 178
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->c(Lcom/amap/api/col/3sl/ei;)Lcom/amap/api/col/3sl/en;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/ei$1$3;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/ei$1$3;-><init>(Lcom/amap/api/col/3sl/ei$1;F)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/en;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setFrontViewVisibility(Z)V
    .locals 0

    return-void
.end method
