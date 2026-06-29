.class public final Lcom/amap/api/maps/model/Polygon;
.super Lcom/amap/api/maps/model/BaseOverlay;
.source "Polygon.java"


# instance fields
.field private glOverlayLayerRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/amap/api/maps/interfaces/IGlOverlayLayer;",
            ">;"
        }
    .end annotation
.end field

.field private options:Lcom/amap/api/maps/model/PolygonOptions;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/PolygonOptions;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BaseOverlay;-><init>(Ljava/lang/String;)V

    .line 42
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/amap/api/maps/model/Polygon;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 43
    iput-object p2, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    return-void
.end method

.method private a()V
    .locals 3

    .line 382
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 383
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 384
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->overlayName:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-interface {v0, v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


# virtual methods
.method public final contains(Lcom/amap/api/maps/model/LatLng;)Z
    .locals 3

    const/4 v0, 0x0

    .line 341
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v1, :cond_0

    .line 343
    iget-object v2, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-interface {v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->IsPolygonContainsPoint(Lcom/amap/api/maps/model/PolygonOptions;Lcom/amap/api/maps/model/LatLng;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :cond_0
    return v0

    :catchall_0
    move-exception p1

    .line 349
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 357
    instance-of v1, p1, Lcom/amap/api/maps/model/Polygon;

    if-nez v1, :cond_0

    goto :goto_1

    .line 361
    :cond_0
    :try_start_0
    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    check-cast p1, Lcom/amap/api/maps/model/Polygon;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Polygon;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/amap/api/maps/model/Polygon;->getId()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p1, v1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    .line 363
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_1
    return v0
.end method

.method public final getFillColor()I
    .locals 2

    const/4 v0, 0x0

    .line 251
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/PolygonOptions;->getFillColor()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 254
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final getHoleOptions()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/BaseHoleOptions;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 145
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/PolygonOptions;->getHoleOptions()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v1

    .line 148
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 73
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->overlayName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 76
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getPoints()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 107
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/PolygonOptions;->getPoints()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v1

    .line 110
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v0
.end method

.method public final getStrokeColor()I
    .locals 2

    const/4 v0, 0x0

    .line 215
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/PolygonOptions;->getStrokeColor()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 218
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final getStrokeWidth()F
    .locals 2

    const/4 v0, 0x0

    .line 179
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/PolygonOptions;->getStrokeWidth()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 182
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final getZIndex()F
    .locals 2

    const/4 v0, 0x0

    .line 287
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/PolygonOptions;->getZIndex()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 290
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final hashCode()I
    .locals 1

    .line 373
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 376
    :catchall_0
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final isVisible()Z
    .locals 2

    const/4 v0, 0x0

    .line 323
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/PolygonOptions;->isVisible()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 326
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final remove()V
    .locals 2

    .line 54
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 56
    iget-object v1, p0, Lcom/amap/api/maps/model/Polygon;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 60
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setFillColor(I)V
    .locals 1

    .line 232
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v0, :cond_0

    .line 233
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolygonOptions;->fillColor(I)Lcom/amap/api/maps/model/PolygonOptions;

    .line 234
    invoke-direct {p0}, Lcom/amap/api/maps/model/Polygon;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 238
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setHoleOptions(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/BaseHoleOptions;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 125
    :try_start_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolygonOptions;->setHoleOptions(Ljava/util/List;)V

    .line 128
    invoke-direct {p0}, Lcom/amap/api/maps/model/Polygon;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 131
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setPoints(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    .line 90
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolygonOptions;->setPoints(Ljava/util/List;)V

    .line 91
    invoke-direct {p0}, Lcom/amap/api/maps/model/Polygon;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 94
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setStrokeColor(I)V
    .locals 1

    .line 196
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolygonOptions;->strokeColor(I)Lcom/amap/api/maps/model/PolygonOptions;

    .line 198
    invoke-direct {p0}, Lcom/amap/api/maps/model/Polygon;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 202
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setStrokeWidth(F)V
    .locals 1

    .line 162
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolygonOptions;->strokeWidth(F)Lcom/amap/api/maps/model/PolygonOptions;

    .line 163
    invoke-direct {p0}, Lcom/amap/api/maps/model/Polygon;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 166
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setVisible(Z)V
    .locals 1

    .line 304
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v0, :cond_0

    .line 305
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolygonOptions;->visible(Z)Lcom/amap/api/maps/model/PolygonOptions;

    .line 306
    invoke-direct {p0}, Lcom/amap/api/maps/model/Polygon;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 310
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setZIndex(F)V
    .locals 1

    .line 268
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    if-eqz v0, :cond_0

    .line 269
    iget-object v0, p0, Lcom/amap/api/maps/model/Polygon;->options:Lcom/amap/api/maps/model/PolygonOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolygonOptions;->zIndex(F)Lcom/amap/api/maps/model/PolygonOptions;

    .line 270
    invoke-direct {p0}, Lcom/amap/api/maps/model/Polygon;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 274
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
