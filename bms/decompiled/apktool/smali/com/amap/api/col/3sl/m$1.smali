.class final Lcom/amap/api/col/3sl/m$1;
.super Landroid/os/Handler;
.source "AMapDelegateImp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 381
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 8

    const-string v0, "Key\u9a8c\u8bc1\u5931\u8d25\uff1a["

    if-eqz p1, :cond_20

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 384
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->a(Lcom/amap/api/col/3sl/m;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_12

    .line 391
    :cond_0
    :try_start_0
    iget v1, p1, Landroid/os/Message;->what:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_11

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1e

    const/16 v0, 0x1e

    if-eq v1, v0, :cond_1c

    const/4 v0, 0x0

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_10

    :pswitch_0
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 609
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v1

    const-class v2, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 610
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 611
    monitor-enter v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 612
    :goto_0
    :try_start_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 613
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/maps/model/Poi;

    invoke-interface {v2, v3}, Lcom/amap/api/maps/AMap$OnPOIClickListener;->onPOIClick(Lcom/amap/api/maps/model/Poi;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 615
    :cond_1
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_2
    return-void

    :catchall_1
    move-exception p1

    :try_start_4
    const-string v0, "AMapDelegateImp"

    const-string v1, "OnPOIClickListener.onPOIClick"

    .line 619
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 620
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 626
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v0

    const-class v1, Lcom/amap/api/maps/AMap$OnMapClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 628
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 629
    iget v3, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v2, v3, p1, v1}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_11

    .line 632
    :try_start_5
    monitor-enter v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 633
    :try_start_6
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/AMap$OnMapClickListener;

    .line 634
    new-instance v3, Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v6, v1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-interface {v2, v3}, Lcom/amap/api/maps/AMap$OnMapClickListener;->onMapClick(Lcom/amap/api/maps/model/LatLng;)V

    goto :goto_1

    .line 637
    :cond_3
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 640
    :try_start_7
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    return-void

    :catchall_2
    move-exception p1

    .line 637
    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :try_start_9
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    move-exception p1

    :try_start_a
    const-string v0, "AMapDelegateImp"

    const-string v1, "OnMapClickListener.onMapClick"

    .line 642
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 643
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    :pswitch_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 649
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->k(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/aw;

    move-result-object p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 650
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->k(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/aw;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/aw;->b()V

    return-void

    :pswitch_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 597
    iget-object p1, p1, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->j(Lcom/amap/api/col/3sl/m;)I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isInMapAnimation(I)Z

    move-result p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 599
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->g(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 600
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->g(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->setFlingState(Z)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_11

    return-void

    :pswitch_4
    :try_start_b
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 425
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object p1

    const-class v1, Lcom/amap/api/maps/AMap$OnMapLoadedListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 427
    monitor-enter p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 428
    :goto_2
    :try_start_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 429
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/AMap$OnMapLoadedListener;

    invoke-interface {v1}, Lcom/amap/api/maps/AMap$OnMapLoadedListener;->onMapLoaded()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 431
    :cond_4
    monitor-exit p1

    goto :goto_3

    :catchall_4
    move-exception v0

    monitor-exit p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :try_start_d
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_5
    move-exception p1

    :try_start_e
    const-string v0, "AMapDelegateImp"

    const-string v1, "onMapLoaded"

    .line 435
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 437
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 440
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 441
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object p1

    invoke-interface {p1}, Lcom/amap/api/col/3sl/ej;->i()V

    return-void

    .line 474
    :pswitch_5
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Bitmap;

    .line 476
    iget p1, p1, Landroid/os/Message;->arg1:I

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 477
    invoke-static {v3}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object v3

    if-eqz v3, :cond_d

    .line 478
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v4, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 479
    invoke-static {v4}, Lcom/amap/api/col/3sl/m;->d(Lcom/amap/api/col/3sl/m;)Z

    move-result v4

    if-eqz v4, :cond_6

    iget-object v4, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 480
    invoke-static {v4}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object v4

    invoke-interface {v4}, Lcom/amap/api/col/3sl/ej;->f()Lcom/amap/api/col/3sl/em;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 482
    invoke-virtual {v4, v3}, Lcom/amap/api/col/3sl/em;->onDraw(Landroid/graphics/Canvas;)V

    :cond_6
    iget-object v4, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 485
    invoke-static {v4}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/amap/api/col/3sl/ej;->a(Landroid/graphics/Canvas;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_11

    :try_start_f
    iget-object v3, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 487
    invoke-static {v3}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v3

    const-class v4, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 490
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_4

    :cond_7
    move-object v4, v2

    :goto_4
    iget-object v3, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 493
    invoke-static {v3}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v3

    const-class v5, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 496
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :cond_8
    iget-object v3, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 500
    invoke-static {v3}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v3

    const-class v5, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 501
    invoke-static {v3}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v3

    const-class v5, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;)V

    if-eqz v4, :cond_a

    .line 503
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_a

    .line 504
    monitor-enter v4
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    const/4 v3, 0x0

    .line 505
    :goto_5
    :try_start_10
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_9

    .line 506
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    new-instance v6, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v7, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    iget-object v7, v7, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 507
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-direct {v6, v7, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 506
    invoke-interface {v5, v6}, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;->onMapPrint(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 509
    :cond_9
    monitor-exit v4

    goto :goto_6

    :catchall_6
    move-exception p1

    monitor-exit v4
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    :try_start_11
    throw p1

    :cond_a
    :goto_6
    if-eqz v2, :cond_c

    .line 512
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_c

    .line 513
    monitor-enter v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .line 514
    :goto_7
    :try_start_12
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_b

    .line 515
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-interface {v3, v1}, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;->onMapScreenShot(Landroid/graphics/Bitmap;)V

    .line 516
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-interface {v3, v1, p1}, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;->onMapScreenShot(Landroid/graphics/Bitmap;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 518
    :cond_b
    monitor-exit v2

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_7

    :try_start_13
    throw p1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    :cond_c
    return-void

    :catchall_8
    move-exception p1

    .line 521
    :try_start_14
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_11

    return-void

    :cond_d
    :try_start_15
    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 526
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v1

    const-class v3, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_e

    .line 529
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_8

    :cond_e
    move-object v3, v2

    :goto_8
    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 532
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v1

    const-class v4, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 535
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_9

    :cond_f
    move-object v4, v2

    :goto_9
    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 538
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v1

    const-class v5, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 539
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v1

    const-class v5, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;)V

    if-eqz v3, :cond_11

    .line 541
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_11

    .line 542
    monitor-enter v3
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    const/4 v1, 0x0

    .line 543
    :goto_a
    :try_start_16
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_10

    .line 544
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-interface {v5, v2}, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;->onMapPrint(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 546
    :cond_10
    monitor-exit v3

    goto :goto_b

    :catchall_9
    move-exception p1

    monitor-exit v3
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    :try_start_17
    throw p1

    :cond_11
    :goto_b
    if-eqz v4, :cond_13

    .line 549
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_13

    .line 550
    monitor-enter v4
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_b

    .line 551
    :goto_c
    :try_start_18
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_12

    .line 552
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-interface {v1, v2}, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;->onMapScreenShot(Landroid/graphics/Bitmap;)V

    .line 553
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-interface {v1, v2, p1}, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;->onMapScreenShot(Landroid/graphics/Bitmap;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 555
    :cond_12
    monitor-exit v4

    return-void

    :catchall_a
    move-exception p1

    monitor-exit v4
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_a

    :try_start_19
    throw p1
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_b

    :cond_13
    return-void

    :catchall_b
    move-exception p1

    .line 558
    :try_start_1a
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_11

    return-void

    :pswitch_6
    :try_start_1b
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 447
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v0

    const-class v1, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 448
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_15

    .line 449
    monitor-enter v0
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_d

    .line 450
    :try_start_1c
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    .line 451
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/view/MotionEvent;

    invoke-interface {v2, v3}, Lcom/amap/api/maps/AMap$OnMapTouchListener;->onTouch(Landroid/view/MotionEvent;)V

    goto :goto_d

    .line 453
    :cond_14
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_c

    :try_start_1d
    throw p1
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_d

    :cond_15
    return-void

    :catchall_d
    move-exception p1

    :try_start_1e
    const-string v0, "AMapDelegateImp"

    const-string v1, "onTouchHandler"

    .line 456
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    :pswitch_7
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 468
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 469
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object p1

    invoke-interface {p1}, Lcom/amap/api/col/3sl/ej;->h()V

    return-void

    :pswitch_8
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 462
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 463
    invoke-static {p1}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/m;->getZoomLevel()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/amap/api/col/3sl/ej;->a(Ljava/lang/Float;)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_11

    return-void

    :pswitch_9
    :try_start_1f
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 566
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p1

    if-eqz p1, :cond_16

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 567
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object v1

    if-eqz v1, :cond_16

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 568
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/amap/api/col/3sl/ej;->a(Lcom/amap/api/maps/model/CameraPosition;)V

    :cond_16
    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 571
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/m;->a(Lcom/amap/api/col/3sl/m;Lcom/amap/api/maps/model/CameraPosition;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 573
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->e(Lcom/amap/api/col/3sl/m;)Z

    move-result v1

    if-eqz v1, :cond_18

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 575
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->f(Lcom/amap/api/col/3sl/m;)Z

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 578
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->g(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object v1

    if-eqz v1, :cond_17

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 579
    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->g(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->setFlingState(Z)V

    :cond_17
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 583
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/m;->b()V

    :cond_18
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 585
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->h(Lcom/amap/api/col/3sl/m;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 586
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/m;->redrawInfoWindow()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 587
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->i(Lcom/amap/api/col/3sl/m;)Z

    :cond_19
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 589
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/m;->a(Lcom/amap/api/maps/model/CameraPosition;)V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_e

    return-void

    :catchall_e
    move-exception p1

    :try_start_20
    const-string v0, "AMapDelegateImp"

    const-string v1, "CameraUpdateFinish"

    .line 591
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 592
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void

    .line 405
    :pswitch_a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/maps/model/CameraPosition;
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_11

    :try_start_21
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 408
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;

    move-result-object v0

    const-class v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz p1, :cond_1b

    if-eqz v0, :cond_1b

    .line 409
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1b

    .line 410
    monitor-enter v0
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_10

    .line 411
    :try_start_22
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    .line 412
    invoke-interface {v2, p1}, Lcom/amap/api/maps/AMap$OnCameraChangeListener;->onCameraChange(Lcom/amap/api/maps/model/CameraPosition;)V

    goto :goto_e

    .line 414
    :cond_1a
    monitor-exit v0

    goto :goto_f

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_f

    :try_start_23
    throw p1
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_10

    :catchall_10
    move-exception p1

    .line 417
    :try_start_24
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_1b
    :goto_f
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 419
    iget-object p1, p1, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->addChangedCounter()V

    return-void

    :cond_1c
    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 655
    iget-object p1, p1, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/amap/api/col/3sl/m$1;->a:Lcom/amap/api/col/3sl/m;

    .line 656
    iget-object p1, p1, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->triggerMainThread()V

    :cond_1d
    :goto_10
    return-void

    .line 393
    :cond_1e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 395
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_1f

    .line 396
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_11

    .line 398
    :cond_1f
    sget-object p1, Lcom/amap/api/col/3sl/ii;->b:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_11
    const-string p1, "]"

    .line 400
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "amapsdk"

    .line 401
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_11

    return-void

    :catchall_11
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "handleMessage"

    .line 666
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 667
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_20
    :goto_12
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
