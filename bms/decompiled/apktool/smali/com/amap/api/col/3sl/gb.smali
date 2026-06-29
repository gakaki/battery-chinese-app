.class public final Lcom/amap/api/col/3sl/gb;
.super Landroid/os/Handler;
.source "MessageHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/gb$m;,
        Lcom/amap/api/col/3sl/gb$n;,
        Lcom/amap/api/col/3sl/gb$o;,
        Lcom/amap/api/col/3sl/gb$d;,
        Lcom/amap/api/col/3sl/gb$e;,
        Lcom/amap/api/col/3sl/gb$g;,
        Lcom/amap/api/col/3sl/gb$l;,
        Lcom/amap/api/col/3sl/gb$f;,
        Lcom/amap/api/col/3sl/gb$a;,
        Lcom/amap/api/col/3sl/gb$k;,
        Lcom/amap/api/col/3sl/gb$j;,
        Lcom/amap/api/col/3sl/gb$i;,
        Lcom/amap/api/col/3sl/gb$h;,
        Lcom/amap/api/col/3sl/gb$c;,
        Lcom/amap/api/col/3sl/gb$b;
    }
.end annotation


# static fields
.field private static a:Lcom/amap/api/col/3sl/gb;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 243
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method private constructor <init>(Landroid/os/Looper;)V
    .locals 0

    .line 247
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method

.method public static declared-synchronized a()Lcom/amap/api/col/3sl/gb;
    .locals 3

    const-class v0, Lcom/amap/api/col/3sl/gb;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/gb;->a:Lcom/amap/api/col/3sl/gb;

    if-nez v1, :cond_2

    .line 233
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 234
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 237
    :cond_0
    new-instance v1, Lcom/amap/api/col/3sl/gb;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/gb;-><init>()V

    sput-object v1, Lcom/amap/api/col/3sl/gb;->a:Lcom/amap/api/col/3sl/gb;

    goto :goto_1

    .line 235
    :cond_1
    :goto_0
    new-instance v1, Lcom/amap/api/col/3sl/gb;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/amap/api/col/3sl/gb;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/amap/api/col/3sl/gb;->a:Lcom/amap/api/col/3sl/gb;

    :cond_2
    :goto_1
    sget-object v1, Lcom/amap/api/col/3sl/gb;->a:Lcom/amap/api/col/3sl/gb;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 240
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static a(Landroid/os/Message;)V
    .locals 4

    .line 324
    iget v0, p0, Landroid/os/Message;->arg2:I

    .line 325
    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/share/ShareSearch$OnShareSearchListener;

    .line 326
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "shareurlkey"

    .line 327
    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v1, :cond_0

    return-void

    .line 331
    :cond_0
    iget p0, p0, Landroid/os/Message;->what:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    .line 343
    :pswitch_0
    invoke-interface {v1, v2, v0}, Lcom/amap/api/services/share/ShareSearch$OnShareSearchListener;->onWalkRouteShareUrlSearched(Ljava/lang/String;I)V

    return-void

    .line 340
    :pswitch_1
    invoke-interface {v1, v2, v0}, Lcom/amap/api/services/share/ShareSearch$OnShareSearchListener;->onDrivingRouteShareUrlSearched(Ljava/lang/String;I)V

    return-void

    .line 336
    :pswitch_2
    invoke-interface {v1, v2, v0}, Lcom/amap/api/services/share/ShareSearch$OnShareSearchListener;->onBusRouteShareUrlSearched(Ljava/lang/String;I)V

    return-void

    .line 349
    :pswitch_3
    invoke-interface {v1, v2, v0}, Lcom/amap/api/services/share/ShareSearch$OnShareSearchListener;->onNaviShareUrlSearched(Ljava/lang/String;I)V

    goto :goto_0

    .line 346
    :pswitch_4
    invoke-interface {v1, v2, v0}, Lcom/amap/api/services/share/ShareSearch$OnShareSearchListener;->onLocationShareUrlSearched(Ljava/lang/String;I)V

    return-void

    .line 333
    :pswitch_5
    invoke-interface {v1, v2, v0}, Lcom/amap/api/services/share/ShareSearch$OnShareSearchListener;->onPoiShareUrlSearched(Ljava/lang/String;I)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x44c
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static b(Landroid/os/Message;)V
    .locals 3

    .line 355
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_1

    .line 356
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 359
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/nearby/NearbySearch$NearbyListener;

    .line 360
    iget v2, p0, Landroid/os/Message;->what:I

    invoke-interface {v1, v2}, Lcom/amap/api/services/nearby/NearbySearch$NearbyListener;->onNearbyInfoUploaded(I)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private static c(Landroid/os/Message;)V
    .locals 4

    .line 365
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$g;

    if-nez v0, :cond_0

    return-void

    .line 369
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$g;->a:Ljava/util/List;

    if-eqz v1, :cond_3

    .line 370
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_2

    .line 374
    :cond_1
    iget v2, p0, Landroid/os/Message;->what:I

    const/16 v3, 0x3e8

    if-ne v2, v3, :cond_2

    .line 375
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$g;->b:Lcom/amap/api/services/nearby/NearbySearchResult;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 377
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/nearby/NearbySearch$NearbyListener;

    .line 378
    iget v3, p0, Landroid/os/Message;->what:I

    invoke-interface {v2, v0, v3}, Lcom/amap/api/services/nearby/NearbySearch$NearbyListener;->onNearbyInfoSearched(Lcom/amap/api/services/nearby/NearbySearchResult;I)V

    goto :goto_1

    :cond_3
    :goto_2
    return-void
.end method

.method private static d(Landroid/os/Message;)V
    .locals 3

    .line 384
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_1

    .line 385
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 388
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/nearby/NearbySearch$NearbyListener;

    .line 389
    iget v2, p0, Landroid/os/Message;->what:I

    invoke-interface {v1, v2}, Lcom/amap/api/services/nearby/NearbySearch$NearbyListener;->onUserInfoCleared(I)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private static e(Landroid/os/Message;)V
    .locals 4

    .line 395
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$c;

    if-nez v0, :cond_0

    return-void

    .line 399
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$c;->b:Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;

    if-nez v1, :cond_1

    return-void

    .line 404
    :cond_1
    iget v2, p0, Landroid/os/Message;->what:I

    const/16 v3, 0x3e8

    if-ne v2, v3, :cond_2

    .line 405
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$c;->a:Lcom/amap/api/services/busline/BusStationResult;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 407
    :goto_0
    iget p0, p0, Landroid/os/Message;->what:I

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;->onBusStationSearched(Lcom/amap/api/services/busline/BusStationResult;I)V

    return-void
.end method

.method private static f(Landroid/os/Message;)V
    .locals 3

    .line 413
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x258

    const-string v2, "errorCode"

    if-ne v0, v1, :cond_3

    .line 414
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$j;

    if-nez v0, :cond_0

    return-void

    .line 419
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$j;->b:Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;

    if-nez v1, :cond_1

    return-void

    .line 423
    :cond_1
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 425
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 427
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$j;->a:Lcom/amap/api/services/poisearch/PoiResult;

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;->onPoiSearched(Lcom/amap/api/services/poisearch/PoiResult;I)V

    :cond_2
    return-void

    .line 429
    :cond_3
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x25a

    if-ne v0, v1, :cond_5

    .line 430
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$h;

    if-nez v0, :cond_4

    return-void

    .line 434
    :cond_4
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$h;->b:Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;

    .line 435
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 437
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 438
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$h;->a:Lcom/amap/api/services/core/PoiItem;

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;->onPoiItemSearched(Lcom/amap/api/services/core/PoiItem;I)V

    :cond_5
    return-void
.end method

.method private static g(Landroid/os/Message;)V
    .locals 3

    .line 458
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x25b

    const-string v2, "errorCode"

    if-ne v0, v1, :cond_3

    .line 459
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$k;

    if-nez v0, :cond_0

    return-void

    .line 464
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$k;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$OnPoiSearchListener;

    if-nez v1, :cond_1

    return-void

    .line 468
    :cond_1
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 470
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 472
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$k;->a:Lcom/amap/api/services/poisearch/PoiResultV2;

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/poisearch/PoiSearchV2$OnPoiSearchListener;->onPoiSearched(Lcom/amap/api/services/poisearch/PoiResultV2;I)V

    :cond_2
    return-void

    .line 474
    :cond_3
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x25c

    if-ne v0, v1, :cond_5

    .line 475
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$i;

    if-nez v0, :cond_4

    return-void

    .line 479
    :cond_4
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$i;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$OnPoiSearchListener;

    .line 480
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 482
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 483
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$i;->a:Lcom/amap/api/services/core/PoiItemV2;

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/poisearch/PoiSearchV2$OnPoiSearchListener;->onPoiItemSearched(Lcom/amap/api/services/core/PoiItemV2;I)V

    :cond_5
    return-void
.end method

.method private static h(Landroid/os/Message;)V
    .locals 3

    .line 502
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x258

    if-ne v0, v1, :cond_1

    .line 503
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$a;

    if-nez v0, :cond_0

    return-void

    .line 508
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$a;->b:Lcom/amap/api/services/auto/AutoTSearch$OnChargeStationListener;

    .line 509
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v2, "errorCode"

    .line 511
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    if-eqz v1, :cond_1

    .line 514
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$a;->a:Lcom/amap/api/services/auto/AutoTChargeStationResult;

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/auto/AutoTSearch$OnChargeStationListener;->onChargeStationSearched(Lcom/amap/api/services/auto/AutoTChargeStationResult;I)V

    :cond_1
    return-void
.end method

.method private static i(Landroid/os/Message;)V
    .locals 3

    .line 522
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/help/Inputtips$InputtipsListener;

    if-nez v0, :cond_0

    return-void

    .line 527
    :cond_0
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x3e8

    if-ne v1, v2, :cond_1

    .line 528
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "result"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 530
    :goto_0
    iget p0, p0, Landroid/os/Message;->what:I

    invoke-interface {v0, v1, p0}, Lcom/amap/api/services/help/Inputtips$InputtipsListener;->onGetInputtips(Ljava/util/List;I)V

    return-void
.end method

.method private static j(Landroid/os/Message;)V
    .locals 2

    .line 535
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0xc9

    if-ne v0, v1, :cond_2

    .line 536
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$l;

    if-nez v0, :cond_0

    return-void

    .line 540
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$l;->b:Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;

    if-nez v1, :cond_1

    return-void

    .line 546
    :cond_1
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$l;->a:Lcom/amap/api/services/geocoder/RegeocodeResult;

    .line 547
    iget p0, p0, Landroid/os/Message;->arg2:I

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;->onRegeocodeSearched(Lcom/amap/api/services/geocoder/RegeocodeResult;I)V

    return-void

    .line 549
    :cond_2
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_5

    .line 550
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$f;

    if-nez v0, :cond_3

    return-void

    .line 554
    :cond_3
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$f;->b:Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;

    if-nez v1, :cond_4

    return-void

    .line 560
    :cond_4
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$f;->a:Lcom/amap/api/services/geocoder/GeocodeResult;

    .line 561
    iget p0, p0, Landroid/os/Message;->arg2:I

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;->onGeocodeSearched(Lcom/amap/api/services/geocoder/GeocodeResult;I)V

    :cond_5
    return-void
.end method

.method private static k(Landroid/os/Message;)V
    .locals 2

    .line 566
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/district/DistrictSearch$OnDistrictSearchListener;

    if-nez v0, :cond_0

    return-void

    .line 571
    :cond_0
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    const-string v1, "result"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/district/DistrictResult;

    .line 572
    invoke-interface {v0, p0}, Lcom/amap/api/services/district/DistrictSearch$OnDistrictSearchListener;->onDistrictSearched(Lcom/amap/api/services/district/DistrictResult;)V

    return-void
.end method

.method private static l(Landroid/os/Message;)V
    .locals 4

    .line 576
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$b;

    if-nez v0, :cond_0

    return-void

    .line 580
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$b;->b:Lcom/amap/api/services/busline/BusLineSearch$OnBusLineSearchListener;

    if-nez v1, :cond_1

    return-void

    .line 586
    :cond_1
    iget v2, p0, Landroid/os/Message;->what:I

    const/16 v3, 0x3e8

    if-ne v2, v3, :cond_2

    .line 587
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$b;->a:Lcom/amap/api/services/busline/BusLineResult;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 589
    :goto_0
    iget p0, p0, Landroid/os/Message;->what:I

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/busline/BusLineSearch$OnBusLineSearchListener;->onBusLineSearched(Lcom/amap/api/services/busline/BusLineResult;I)V

    return-void
.end method

.method private static m(Landroid/os/Message;)V
    .locals 5

    .line 594
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;

    if-nez v0, :cond_0

    return-void

    .line 599
    :cond_0
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x64

    const-string v3, "result"

    const-string v4, "errorCode"

    if-ne v1, v2, :cond_2

    .line 600
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 602
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 603
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/BusRouteResult;

    .line 604
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;->onBusRouteSearched(Lcom/amap/api/services/route/BusRouteResult;I)V

    :cond_1
    return-void

    .line 606
    :cond_2
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x65

    if-ne v1, v2, :cond_4

    .line 607
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 609
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 610
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/DriveRouteResult;

    .line 612
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;->onDriveRouteSearched(Lcom/amap/api/services/route/DriveRouteResult;I)V

    :cond_3
    return-void

    .line 614
    :cond_4
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x66

    if-ne v1, v2, :cond_6

    .line 615
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 617
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 618
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    .line 619
    invoke-virtual {p0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/WalkRouteResult;

    .line 620
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;->onWalkRouteSearched(Lcom/amap/api/services/route/WalkRouteResult;I)V

    :cond_5
    return-void

    .line 622
    :cond_6
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x67

    if-ne v1, v2, :cond_8

    .line 623
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 625
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 626
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/RideRouteResult;

    .line 627
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;->onRideRouteSearched(Lcom/amap/api/services/route/RideRouteResult;I)V

    :cond_7
    return-void

    .line 629
    :cond_8
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x68

    if-ne v1, v2, :cond_9

    .line 630
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 632
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 633
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/RideRouteResult;

    .line 634
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;->onRideRouteSearched(Lcom/amap/api/services/route/RideRouteResult;I)V

    :cond_9
    return-void
.end method

.method private static n(Landroid/os/Message;)V
    .locals 5

    .line 641
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;

    if-nez v0, :cond_0

    return-void

    .line 646
    :cond_0
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x65

    const-string v3, "result"

    const-string v4, "errorCode"

    if-ne v1, v2, :cond_2

    .line 647
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 649
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 650
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/DriveRouteResultV2;

    .line 652
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;->onDriveRouteSearched(Lcom/amap/api/services/route/DriveRouteResultV2;I)V

    :cond_1
    return-void

    .line 654
    :cond_2
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x64

    if-ne v1, v2, :cond_4

    .line 655
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 657
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 658
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/BusRouteResultV2;

    .line 659
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;->onBusRouteSearched(Lcom/amap/api/services/route/BusRouteResultV2;I)V

    :cond_3
    return-void

    .line 661
    :cond_4
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x66

    if-ne v1, v2, :cond_6

    .line 662
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 664
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 665
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    .line 666
    invoke-virtual {p0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/WalkRouteResultV2;

    .line 667
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;->onWalkRouteSearched(Lcom/amap/api/services/route/WalkRouteResultV2;I)V

    :cond_5
    return-void

    .line 669
    :cond_6
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x67

    if-ne v1, v2, :cond_7

    .line 670
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 672
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 673
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/RideRouteResultV2;

    .line 674
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;->onRideRouteSearched(Lcom/amap/api/services/route/RideRouteResultV2;I)V

    :cond_7
    return-void
.end method

.method private static o(Landroid/os/Message;)V
    .locals 3

    .line 681
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/route/RouteSearch$OnTruckRouteSearchListener;

    if-nez v0, :cond_0

    return-void

    .line 686
    :cond_0
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x68

    if-ne v1, v2, :cond_1

    .line 687
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "errorCode"

    .line 689
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 690
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    const-string v2, "result"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/TruckRouteRestult;

    .line 691
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearch$OnTruckRouteSearchListener;->onTruckRouteSearched(Lcom/amap/api/services/route/TruckRouteRestult;I)V

    :cond_1
    return-void
.end method

.method private static p(Landroid/os/Message;)V
    .locals 3

    .line 698
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/route/RouteSearch$OnRoutePlanSearchListener;

    if-nez v0, :cond_0

    return-void

    .line 704
    :cond_0
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x69

    if-ne v1, v2, :cond_1

    .line 705
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "errorCode"

    .line 707
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 708
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    const-string v2, "result"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/DriveRoutePlanResult;

    if-eqz v0, :cond_1

    .line 710
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/RouteSearch$OnRoutePlanSearchListener;->onDriveRoutePlanSearched(Lcom/amap/api/services/route/DriveRoutePlanResult;I)V

    :cond_1
    return-void
.end method

.method private static q(Landroid/os/Message;)V
    .locals 2

    .line 718
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x2bc

    if-ne v0, v1, :cond_1

    .line 719
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$e;

    if-nez v0, :cond_0

    return-void

    .line 723
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$e;->b:Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;

    .line 724
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$e;->a:Lcom/amap/api/services/cloud/CloudResult;

    .line 725
    iget p0, p0, Landroid/os/Message;->arg2:I

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;->onCloudSearched(Lcom/amap/api/services/cloud/CloudResult;I)V

    return-void

    .line 726
    :cond_1
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x2bd

    if-ne v0, v1, :cond_3

    .line 727
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$d;

    if-nez v0, :cond_2

    return-void

    .line 731
    :cond_2
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$d;->b:Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;

    .line 732
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$d;->a:Lcom/amap/api/services/cloud/CloudItemDetail;

    .line 733
    iget p0, p0, Landroid/os/Message;->arg2:I

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;->onCloudItemDetailSearched(Lcom/amap/api/services/cloud/CloudItemDetail;I)V

    :cond_3
    return-void
.end method

.method private static r(Landroid/os/Message;)V
    .locals 3

    .line 738
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x515

    const-string v2, "errorCode"

    if-ne v0, v1, :cond_3

    .line 739
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$o;

    if-nez v0, :cond_0

    return-void

    .line 743
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$o;->b:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    if-nez v1, :cond_1

    return-void

    .line 747
    :cond_1
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 749
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 750
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$o;->a:Lcom/amap/api/services/weather/LocalWeatherLiveResult;

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;->onWeatherLiveSearched(Lcom/amap/api/services/weather/LocalWeatherLiveResult;I)V

    :cond_2
    return-void

    .line 752
    :cond_3
    iget v0, p0, Landroid/os/Message;->what:I

    const/16 v1, 0x516

    if-ne v0, v1, :cond_6

    .line 753
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$n;

    if-nez v0, :cond_4

    return-void

    .line 757
    :cond_4
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$n;->b:Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;

    if-nez v1, :cond_5

    return-void

    .line 761
    :cond_5
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 763
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 764
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$n;->a:Lcom/amap/api/services/weather/LocalWeatherForecastResult;

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/weather/WeatherSearch$OnWeatherSearchListener;->onWeatherForecastSearched(Lcom/amap/api/services/weather/LocalWeatherForecastResult;I)V

    :cond_6
    return-void
.end method

.method private static s(Landroid/os/Message;)V
    .locals 3

    .line 770
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gb$m;

    if-nez v0, :cond_0

    return-void

    .line 774
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/gb$m;->b:Lcom/amap/api/services/routepoisearch/RoutePOISearch$OnRoutePOISearchListener;

    if-nez v1, :cond_1

    return-void

    .line 778
    :cond_1
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v2, "errorCode"

    .line 780
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 781
    iget-object v0, v0, Lcom/amap/api/col/3sl/gb$m;->a:Lcom/amap/api/services/routepoisearch/RoutePOISearchResult;

    invoke-interface {v1, v0, p0}, Lcom/amap/api/services/routepoisearch/RoutePOISearch$OnRoutePOISearchListener;->onRoutePoiSearched(Lcom/amap/api/services/routepoisearch/RoutePOISearchResult;I)V

    :cond_2
    return-void
.end method

.method private static t(Landroid/os/Message;)V
    .locals 3

    .line 787
    iget-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/route/DistanceSearch$OnDistanceSearchListener;

    if-nez v0, :cond_0

    return-void

    .line 792
    :cond_0
    iget v1, p0, Landroid/os/Message;->what:I

    const/16 v2, 0x190

    if-ne v1, v2, :cond_1

    .line 793
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "errorCode"

    .line 795
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 796
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    const-string v2, "result"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/DistanceResult;

    .line 797
    invoke-interface {v0, p0, v1}, Lcom/amap/api/services/route/DistanceSearch$OnDistanceSearchListener;->onDistanceSearched(Lcom/amap/api/services/route/DistanceResult;I)V

    :cond_1
    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 254
    :try_start_0
    iget v0, p1, Landroid/os/Message;->arg1:I

    const/16 v1, 0x65

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto :goto_0

    .line 313
    :pswitch_0
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->h(Landroid/os/Message;)V

    :goto_0
    return-void

    .line 277
    :pswitch_1
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->g(Landroid/os/Message;)V

    return-void

    .line 307
    :pswitch_2
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->p(Landroid/os/Message;)V

    return-void

    .line 259
    :pswitch_3
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->o(Landroid/os/Message;)V

    return-void

    .line 304
    :pswitch_4
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->t(Landroid/os/Message;)V

    return-void

    .line 301
    :pswitch_5
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->s(Landroid/os/Message;)V

    return-void

    .line 298
    :pswitch_6
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->r(Landroid/os/Message;)V

    return-void

    .line 295
    :pswitch_7
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->q(Landroid/os/Message;)V

    return-void

    .line 292
    :pswitch_8
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->a(Landroid/os/Message;)V

    return-void

    .line 289
    :pswitch_9
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->b(Landroid/os/Message;)V

    return-void

    .line 286
    :pswitch_a
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->c(Landroid/os/Message;)V

    return-void

    .line 283
    :pswitch_b
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->d(Landroid/os/Message;)V

    return-void

    .line 280
    :pswitch_c
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->e(Landroid/os/Message;)V

    return-void

    .line 274
    :pswitch_d
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->f(Landroid/os/Message;)V

    return-void

    .line 271
    :pswitch_e
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->i(Landroid/os/Message;)V

    return-void

    .line 265
    :pswitch_f
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->k(Landroid/os/Message;)V

    return-void

    .line 262
    :pswitch_10
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->l(Landroid/os/Message;)V

    return-void

    .line 268
    :pswitch_11
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->j(Landroid/os/Message;)V

    return-void

    .line 256
    :pswitch_12
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->m(Landroid/os/Message;)V

    return-void

    .line 310
    :cond_0
    invoke-static {p1}, Lcom/amap/api/col/3sl/gb;->n(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "MessageHandler"

    const-string v1, "handleMessage"

    .line 318
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x10
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
