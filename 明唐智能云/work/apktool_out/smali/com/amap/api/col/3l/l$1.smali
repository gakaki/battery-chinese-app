.class final Lcom/amap/api/col/3l/l$1;
.super Landroid/os/Handler;
.source "AMapDelegateImp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/l;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/l;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l;Landroid/os/Looper;)V
    .locals 0

    .line 380
    iput-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 8

    if-eqz p1, :cond_1f

    .line 383
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->a(Lcom/amap/api/col/3l/l;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_12

    .line 390
    :cond_0
    :try_start_0
    iget v0, p1, Landroid/os/Message;->what:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_11

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1d

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_e

    .line 608
    :pswitch_0
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v0

    const-class v2, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 609
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 610
    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 611
    :goto_0
    :try_start_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 612
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/maps/model/Poi;

    invoke-interface {v2, v3}, Lcom/amap/api/maps/AMap$OnPOIClickListener;->onPOIClick(Lcom/amap/api/maps/model/Poi;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 614
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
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

    .line 618
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 625
    :pswitch_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v0

    const-class v1, Lcom/amap/api/maps/AMap$OnMapClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 627
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v1

    .line 628
    iget-object v2, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    iget v3, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v2, v3, p1, v1}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_11

    .line 631
    :try_start_5
    monitor-enter v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 632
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

    .line 633
    new-instance v3, Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v6, v1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-interface {v2, v3}, Lcom/amap/api/maps/AMap$OnMapClickListener;->onMapClick(Lcom/amap/api/maps/model/LatLng;)V

    goto :goto_1

    .line 636
    :cond_3
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 639
    :try_start_7
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    return-void

    :catchall_2
    move-exception p1

    .line 636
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

    .line 641
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 642
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 648
    :pswitch_2
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->k(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/av;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 649
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->k(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/av;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3l/av;->b()V

    goto/16 :goto_e

    .line 596
    :pswitch_3
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    iget-object p1, p1, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->j(Lcom/amap/api/col/3l/l;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isInMapAnimation(I)Z

    move-result p1

    if-eqz p1, :cond_16

    .line 598
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->g(Lcom/amap/api/col/3l/l;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 599
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->g(Lcom/amap/api/col/3l/l;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object p1

    invoke-interface {p1, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->setFlingState(Z)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_11

    return-void

    .line 424
    :pswitch_4
    :try_start_b
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object p1

    const-class v0, Lcom/amap/api/maps/AMap$OnMapLoadedListener;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 426
    monitor-enter p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 427
    :goto_2
    :try_start_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_4

    .line 428
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/AMap$OnMapLoadedListener;

    invoke-interface {v0}, Lcom/amap/api/maps/AMap$OnMapLoadedListener;->onMapLoaded()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 430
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

    .line 434
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 436
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 439
    :cond_5
    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 440
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object p1

    invoke-interface {p1}, Lcom/amap/api/col/3l/ei;->i()V

    return-void

    .line 473
    :pswitch_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    .line 475
    iget p1, p1, Landroid/os/Message;->arg1:I

    const/4 v2, 0x0

    if-eqz v0, :cond_d

    .line 476
    iget-object v3, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v3}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object v3

    if-eqz v3, :cond_d

    .line 477
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 478
    iget-object v4, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v4}, Lcom/amap/api/col/3l/l;->d(Lcom/amap/api/col/3l/l;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 479
    iget-object v4, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v4}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object v4

    invoke-interface {v4}, Lcom/amap/api/col/3l/ei;->f()Lcom/amap/api/col/3l/el;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 481
    invoke-virtual {v4, v3}, Lcom/amap/api/col/3l/el;->onDraw(Landroid/graphics/Canvas;)V

    .line 484
    :cond_6
    iget-object v4, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v4}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/amap/api/col/3l/ei;->a(Landroid/graphics/Canvas;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_11

    .line 486
    :try_start_f
    iget-object v3, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v3}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v3

    const-class v4, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 489
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_4

    :cond_7
    move-object v4, v2

    .line 492
    :goto_4
    iget-object v3, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v3}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v3

    const-class v5, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 495
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 499
    :cond_8
    iget-object v3, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v3}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v3

    const-class v5, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;)V

    .line 500
    iget-object v3, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v3}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v3

    const-class v5, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;)V

    if-eqz v4, :cond_a

    .line 502
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_a

    .line 503
    monitor-enter v4
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    const/4 v3, 0x0

    .line 504
    :goto_5
    :try_start_10
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_9

    .line 505
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    new-instance v6, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v7, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    iget-object v7, v7, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    .line 506
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-direct {v6, v7, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 505
    invoke-interface {v5, v6}, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;->onMapPrint(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 508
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

    .line 511
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_c

    .line 512
    monitor-enter v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .line 513
    :goto_7
    :try_start_12
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_b

    .line 514
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-interface {v3, v0}, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;->onMapScreenShot(Landroid/graphics/Bitmap;)V

    .line 515
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-interface {v3, v0, p1}, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;->onMapScreenShot(Landroid/graphics/Bitmap;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 517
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

    .line 520
    :try_start_14
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_11

    return-void

    .line 525
    :cond_d
    :try_start_15
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v0

    const-class v3, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 528
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_8

    :cond_e
    move-object v3, v2

    .line 531
    :goto_8
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v0

    const-class v4, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 534
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_9

    :cond_f
    move-object v4, v2

    .line 537
    :goto_9
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v0

    const-class v5, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;)V

    .line 538
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v0

    const-class v5, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;)V

    if-eqz v3, :cond_11

    .line 540
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_11

    .line 541
    monitor-enter v3
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    const/4 v0, 0x0

    .line 542
    :goto_a
    :try_start_16
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_10

    .line 543
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-interface {v5, v2}, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;->onMapPrint(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 545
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

    .line 548
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_13

    .line 549
    monitor-enter v4
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_b

    .line 550
    :goto_c
    :try_start_18
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_12

    .line 551
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-interface {v0, v2}, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;->onMapScreenShot(Landroid/graphics/Bitmap;)V

    .line 552
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-interface {v0, v2, p1}, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;->onMapScreenShot(Landroid/graphics/Bitmap;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 554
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

    .line 557
    :try_start_1a
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_11

    return-void

    .line 446
    :pswitch_6
    :try_start_1b
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v0

    const-class v1, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 447
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_15

    .line 448
    monitor-enter v0
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_d

    .line 449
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

    .line 450
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/view/MotionEvent;

    invoke-interface {v2, v3}, Lcom/amap/api/maps/AMap$OnMapTouchListener;->onTouch(Landroid/view/MotionEvent;)V

    goto :goto_d

    .line 452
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

    .line 455
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 456
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 467
    :pswitch_7
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 468
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object p1

    invoke-interface {p1}, Lcom/amap/api/col/3l/ei;->h()V

    return-void

    .line 461
    :pswitch_8
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 462
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {p1}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/l;->getZoomLevel()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/amap/api/col/3l/ei;->a(Ljava/lang/Float;)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_11

    :cond_16
    :goto_e
    return-void

    .line 565
    :pswitch_9
    :try_start_1f
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p1

    if-eqz p1, :cond_17

    .line 566
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 567
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->a(Lcom/amap/api/maps/model/CameraPosition;)V

    .line 570
    :cond_17
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0, p1}, Lcom/amap/api/col/3l/l;->a(Lcom/amap/api/col/3l/l;Lcom/amap/api/maps/model/CameraPosition;)V

    .line 572
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->e(Lcom/amap/api/col/3l/l;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 574
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->f(Lcom/amap/api/col/3l/l;)Z

    .line 577
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->g(Lcom/amap/api/col/3l/l;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 578
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->g(Lcom/amap/api/col/3l/l;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->setFlingState(Z)V

    .line 582
    :cond_18
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/l;->b()V

    .line 584
    :cond_19
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->h(Lcom/amap/api/col/3l/l;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 585
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/l;->redrawInfoWindow()V

    .line 586
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->i(Lcom/amap/api/col/3l/l;)Z

    .line 588
    :cond_1a
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/l;->a(Lcom/amap/api/maps/model/CameraPosition;)V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_e

    return-void

    :catchall_e
    move-exception p1

    :try_start_20
    const-string v0, "AMapDelegateImp"

    const-string v1, "CameraUpdateFinish"

    .line 590
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 591
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void

    .line 404
    :pswitch_a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/maps/model/CameraPosition;
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_11

    .line 407
    :try_start_21
    iget-object v0, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;

    move-result-object v0

    const-class v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz p1, :cond_1c

    if-eqz v0, :cond_1c

    .line 408
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1c

    .line 409
    monitor-enter v0
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_10

    .line 410
    :try_start_22
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    .line 411
    invoke-interface {v2, p1}, Lcom/amap/api/maps/AMap$OnCameraChangeListener;->onCameraChange(Lcom/amap/api/maps/model/CameraPosition;)V

    goto :goto_f

    .line 413
    :cond_1b
    monitor-exit v0

    goto :goto_10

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

    .line 416
    :try_start_24
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 418
    :cond_1c
    :goto_10
    iget-object p1, p0, Lcom/amap/api/col/3l/l$1;->a:Lcom/amap/api/col/3l/l;

    iget-object p1, p1, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->addChangedCounter()V

    return-void

    .line 392
    :cond_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Key\u9a8c\u8bc1\u5931\u8d25\uff1a["

    .line 393
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 394
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_1e

    .line 395
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_11

    .line 397
    :cond_1e
    sget-object p1, Lcom/amap/api/col/3l/fk;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_11
    const-string p1, "]"

    .line 399
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "amapsdk"

    .line 400
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_11

    return-void

    :catchall_11
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "handleMessage"

    .line 659
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 660
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1f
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
