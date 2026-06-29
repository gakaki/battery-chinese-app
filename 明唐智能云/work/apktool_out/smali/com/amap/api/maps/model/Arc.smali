.class public final Lcom/amap/api/maps/model/Arc;
.super Lcom/amap/api/maps/model/BaseOverlay;
.source "Arc.java"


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

.field private options:Lcom/amap/api/maps/model/ArcOptions;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/ArcOptions;Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BaseOverlay;-><init>(Ljava/lang/String;)V

    .line 37
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/amap/api/maps/model/Arc;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 38
    iput-object p2, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    return-void
.end method

.method private a()V
    .locals 3

    .line 249
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 250
    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 251
    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->overlayName:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    invoke-interface {v0, v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 221
    instance-of v1, p1, Lcom/amap/api/maps/model/Arc;

    if-nez v1, :cond_0

    goto :goto_1

    .line 226
    :cond_0
    :try_start_0
    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    check-cast p1, Lcom/amap/api/maps/model/Arc;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Arc;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/amap/api/maps/model/Arc;->getId()Ljava/lang/String;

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

    .line 230
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_1
    return v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 68
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->overlayName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 72
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getStrokeColor()I
    .locals 2

    const/4 v0, 0x0

    .line 145
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/ArcOptions;->getStrokeColor()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 148
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final getStrokeWidth()F
    .locals 2

    const/4 v0, 0x0

    .line 108
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/ArcOptions;->getStrokeWidth()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 112
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final getZIndex()F
    .locals 2

    const/4 v0, 0x0

    .line 180
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/ArcOptions;->getZIndex()F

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

.method public final hashCode()I
    .locals 1

    .line 239
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 242
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final isVisible()Z
    .locals 2

    const/4 v0, 0x0

    .line 212
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/ArcOptions;->isVisible()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 214
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final remove()V
    .locals 2

    .line 49
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 51
    iget-object v1, p0, Lcom/amap/api/maps/model/Arc;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 55
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setStrokeColor(I)V
    .locals 1

    .line 126
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/ArcOptions;->strokeColor(I)Lcom/amap/api/maps/model/ArcOptions;

    .line 128
    invoke-direct {p0}, Lcom/amap/api/maps/model/Arc;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 132
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setStrokeWidth(F)V
    .locals 1

    .line 88
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/ArcOptions;->strokeWidth(F)Lcom/amap/api/maps/model/ArcOptions;

    .line 90
    invoke-direct {p0}, Lcom/amap/api/maps/model/Arc;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 95
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setVisible(Z)V
    .locals 1

    .line 195
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    if-eqz v0, :cond_0

    .line 196
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/ArcOptions;->visible(Z)Lcom/amap/api/maps/model/ArcOptions;

    .line 197
    invoke-direct {p0}, Lcom/amap/api/maps/model/Arc;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 200
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setZIndex(F)V
    .locals 1

    .line 162
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    if-eqz v0, :cond_0

    .line 163
    iget-object v0, p0, Lcom/amap/api/maps/model/Arc;->options:Lcom/amap/api/maps/model/ArcOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/ArcOptions;->zIndex(F)Lcom/amap/api/maps/model/ArcOptions;

    .line 164
    invoke-direct {p0}, Lcom/amap/api/maps/model/Arc;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 168
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
