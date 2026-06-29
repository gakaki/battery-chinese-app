.class public final Lcom/amap/api/col/3l/aa;
.super Ljava/lang/Object;
.source "GlOverlayLayer.java"

# interfaces
.implements Lcom/amap/api/maps/interfaces/IGlOverlayLayer;
.implements Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer$NativeFunCallListener;


# instance fields
.field a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field b:Z

.field c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private d:Landroid/content/Context;

.field private e:I

.field private final f:Ljava/lang/Object;

.field private g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

.field private final h:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/amap/api/maps/model/BaseOverlay;",
            ">;"
        }
    .end annotation
.end field

.field private i:Lcom/amap/api/col/3l/cm;

.field private j:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private k:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private l:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private m:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private n:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private o:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private p:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private q:Lcom/amap/api/maps/model/BitmapDescriptor;


# direct methods
.method public constructor <init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V
    .locals 2

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 73
    iput v0, p0, Lcom/amap/api/col/3l/aa;->e:I

    .line 74
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/aa;->f:Ljava/lang/Object;

    .line 77
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    const/4 v1, 0x0

    .line 94
    iput-object v1, p0, Lcom/amap/api/col/3l/aa;->j:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 95
    iput-object v1, p0, Lcom/amap/api/col/3l/aa;->k:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 96
    iput-object v1, p0, Lcom/amap/api/col/3l/aa;->l:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 97
    iput-object v1, p0, Lcom/amap/api/col/3l/aa;->m:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 98
    iput-object v1, p0, Lcom/amap/api/col/3l/aa;->n:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 99
    iput-object v1, p0, Lcom/amap/api/col/3l/aa;->o:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 100
    iput-object v1, p0, Lcom/amap/api/col/3l/aa;->p:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 101
    iput-object v1, p0, Lcom/amap/api/col/3l/aa;->q:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 195
    iput-boolean v0, p0, Lcom/amap/api/col/3l/aa;->b:Z

    .line 857
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/aa;->c:Ljava/util/List;

    .line 105
    iput-object p1, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 106
    iput-object p2, p0, Lcom/amap/api/col/3l/aa;->d:Landroid/content/Context;

    .line 107
    new-instance p2, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    invoke-direct {p2}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;-><init>()V

    iput-object p2, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    .line 109
    new-instance p2, Lcom/amap/api/col/3l/cm;

    invoke-direct {p2, p1}, Lcom/amap/api/col/3l/cm;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p2, p0, Lcom/amap/api/col/3l/aa;->i:Lcom/amap/api/col/3l/cm;

    return-void
.end method

.method private a(Landroid/view/View;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 389
    :cond_0
    instance-of v0, p1, Landroid/widget/RelativeLayout;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->d:Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 390
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/amap/api/col/3l/aa;->d:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 391
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 392
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object p1, v0

    .line 396
    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    const/4 v0, 0x0

    .line 397
    invoke-virtual {p1, v0}, Landroid/view/View;->setDrawingCacheQuality(I)V

    .line 398
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    return-object p1
.end method

.method private a(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    .locals 1

    .line 322
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    invoke-virtual {v0, p1, p2}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->createOverlay(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GlOverlayLayer"

    const-string v0, "addOverlay"

    .line 325
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 327
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "GlOverlayLayer addOverlay error:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "amapApi"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)V
    .locals 1

    .line 753
    invoke-direct {p0, p1, p3}, Lcom/amap/api/col/3l/aa;->a(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V

    .line 755
    iget-object p3, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    monitor-enter p3

    .line 756
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 757
    monitor-exit p3

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public final IsCircleContainPoint(Lcom/amap/api/maps/model/CircleOptions;Lcom/amap/api/maps/model/LatLng;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p2, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    .line 706
    :cond_0
    :try_start_0
    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 707
    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CircleOptions;->getHoleOptions()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 708
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 709
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/BaseHoleOptions;

    .line 711
    invoke-static {v2, p2}, Lcom/amap/api/col/3l/dx;->a(Lcom/amap/api/maps/model/BaseHoleOptions;Lcom/amap/api/maps/model/LatLng;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 712
    monitor-exit p1

    return v0

    .line 717
    :cond_2
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CircleOptions;->getRadius()D

    move-result-wide v1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CircleOptions;->getCenter()Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    invoke-static {v3, p2}, Lcom/amap/api/maps/AMapUtils;->calculateLineDistance(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)F

    move-result p2

    float-to-double v3, p2

    cmpl-double p2, v1, v3

    if-ltz p2, :cond_3

    const/4 p2, 0x1

    .line 718
    monitor-exit p1

    return p2

    .line 720
    :cond_3
    monitor-exit p1

    return v0

    :catchall_0
    move-exception p2

    .line 721
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    .line 723
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_4
    :goto_0
    return v0
.end method

.method public final IsPolygonContainsPoint(Lcom/amap/api/maps/model/PolygonOptions;Lcom/amap/api/maps/model/LatLng;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 684
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/maps/model/PolygonOptions;->getHoleOptions()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 685
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 687
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/BaseHoleOptions;

    .line 688
    invoke-static {v2, p2}, Lcom/amap/api/col/3l/dx;->a(Lcom/amap/api/maps/model/BaseHoleOptions;Lcom/amap/api/maps/model/LatLng;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v0

    .line 693
    :cond_2
    invoke-virtual {p1}, Lcom/amap/api/maps/model/PolygonOptions;->getPoints()Ljava/util/List;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/amap/api/col/3l/dx;->a(Lcom/amap/api/maps/model/LatLng;Ljava/util/List;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 695
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    .locals 0

    .line 638
    invoke-direct {p0, p1, p2, p3}, Lcom/amap/api/col/3l/aa;->a(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)V

    return-object p2
.end method

.method public final changeOverlayIndex()V
    .locals 0

    return-void
.end method

.method public final checkInBounds(Ljava/lang/String;)Z
    .locals 4

    .line 788
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string v3, "checkInBounds"

    .line 789
    invoke-virtual {v0, p1, v3, v2}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 790
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 791
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    return v1
.end method

.method public final varargs declared-synchronized clear([Ljava/lang/String;)V
    .locals 8

    monitor-enter p0

    .line 116
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 117
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->clear([Ljava/lang/String;)V

    .line 120
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_4

    .line 122
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 123
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 124
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 126
    array-length v3, p1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v3, :cond_3

    aget-object v6, p1, v5

    if-eqz v6, :cond_2

    .line 127
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    if-nez v4, :cond_1

    .line 134
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 139
    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 141
    :cond_5
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_4
    const-string v0, "GlOverlayLayer"

    const-string v1, "clear"

    .line 143
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 146
    monitor-exit p0

    return-void

    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final clearOverlayByType(Ljava/lang/String;)V
    .locals 5

    .line 150
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    monitor-enter v0

    .line 151
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 153
    iget-object v2, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 154
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 155
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 156
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 157
    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 158
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 159
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 163
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 164
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/aa;->removeOverlay(Ljava/lang/String;)Z

    goto :goto_1

    .line 166
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final clearTileCache()V
    .locals 4

    .line 885
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const-string v2, ""

    const-string v3, "clearTileCache"

    .line 886
    invoke-virtual {v0, v2, v3, v1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final createId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->f:Ljava/lang/Object;

    monitor-enter v0

    .line 84
    :try_start_0
    iget v1, p0, Lcom/amap/api/col/3l/aa;->e:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/amap/api/col/3l/aa;->e:I

    .line 85
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/amap/api/col/3l/aa;->e:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 86
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final declared-synchronized destroy()V
    .locals 3

    monitor-enter p0

    .line 173
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    .line 174
    monitor-exit p0

    return-void

    .line 177
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 178
    :try_start_2
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 179
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 181
    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    const-string v1, ""

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->clear([Ljava/lang/String;)V

    .line 182
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->destroy()V

    const/4 v0, 0x0

    .line 183
    iput-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 188
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v1

    .line 179
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_6
    const-string v1, "GlOverlayLayer"

    const-string v2, "destroy"

    .line 186
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 189
    monitor-exit p0

    return-void

    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized draw(IIZ)Z
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 205
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->i:Lcom/amap/api/col/3l/cm;

    if-eqz v1, :cond_0

    .line 206
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->i:Lcom/amap/api/col/3l/cm;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/cm;->a()V

    .line 209
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    .line 211
    monitor-exit p0

    return v0

    .line 214
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v1, :cond_2

    .line 215
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    invoke-virtual {v1, p1, p2, p3}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->render(IIZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    const-string p2, "GlOverlayLayer"

    const-string p3, "draw"

    .line 219
    invoke-static {p1, p2, p3}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 222
    :goto_0
    monitor-exit p0

    return v0

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final getAMapResource(Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;)V
    .locals 2

    .line 611
    invoke-static {}, Lcom/amap/api/col/3l/dv;->a()Lcom/amap/api/col/3l/dv;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3l/aa$1;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3l/aa$1;-><init>(Lcom/amap/api/col/3l/aa;Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/dv;->a(Lcom/amap/api/col/3l/je;)V

    return-void
.end method

.method public final getBuildInImageData(I)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 2

    const-string v0, "amap_sdk_lineTexture.png"

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 508
    :pswitch_0
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->q:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->q:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const-string p1, "arrow/arrow_line_shadow.png"

    .line 509
    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromAsset(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aa;->q:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 511
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->q:Lcom/amap/api/maps/model/BitmapDescriptor;

    goto/16 :goto_0

    .line 502
    :pswitch_1
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->p:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->p:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    const-string p1, "arrow/arrow_line_outer.png"

    .line 503
    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromAsset(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aa;->p:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 505
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->p:Lcom/amap/api/maps/model/BitmapDescriptor;

    goto/16 :goto_0

    .line 496
    :pswitch_2
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->o:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->o:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    const-string p1, "arrow/arrow_line_inner.png"

    .line 497
    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromAsset(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aa;->o:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 499
    :cond_5
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->o:Lcom/amap/api/maps/model/BitmapDescriptor;

    goto/16 :goto_0

    .line 490
    :pswitch_3
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->n:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->n:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 491
    :cond_6
    invoke-static {}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->defaultMarker()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aa;->n:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 493
    :cond_7
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->n:Lcom/amap/api/maps/model/BitmapDescriptor;

    goto/16 :goto_0

    .line 484
    :pswitch_4
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->k:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->k:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 485
    :cond_8
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->d:Landroid/content/Context;

    const-string v0, "amap_sdk_lineDashTexture_square.png"

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/dx;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aa;->k:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 487
    :cond_9
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->k:Lcom/amap/api/maps/model/BitmapDescriptor;

    goto :goto_0

    .line 478
    :pswitch_5
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->l:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->l:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_b

    .line 479
    :cond_a
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->d:Landroid/content/Context;

    const-string v0, "amap_sdk_lineDashTexture_circle.png"

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/dx;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aa;->l:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 481
    :cond_b
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->l:Lcom/amap/api/maps/model/BitmapDescriptor;

    goto :goto_0

    .line 472
    :pswitch_6
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->m:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->m:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_d

    .line 473
    :cond_c
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->d:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/dx;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aa;->m:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 475
    :cond_d
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->m:Lcom/amap/api/maps/model/BitmapDescriptor;

    goto :goto_0

    .line 466
    :pswitch_7
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->j:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->j:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 467
    :cond_e
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->d:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/dx;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aa;->j:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 469
    :cond_f
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->j:Lcom/amap/api/maps/model/BitmapDescriptor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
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

.method public final getCurrentParticleNum(Ljava/lang/String;)I
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getCurrentParticleNum(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final getCustomImageData(Lcom/amap/api/maps/model/ImageOptions;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 533
    :cond_0
    iget v3, v1, Lcom/amap/api/maps/model/ImageOptions;->type:I

    sget-object v4, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->CIRCLE:Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->value()I

    move-result v4

    const/4 v5, 0x2

    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ne v3, v4, :cond_2

    .line 534
    iget v3, v1, Lcom/amap/api/maps/model/ImageOptions;->radius:F

    float-to-double v3, v3

    cmpl-double v10, v3, v6

    if-nez v10, :cond_1

    return-object v2

    .line 537
    :cond_1
    iget v2, v1, Lcom/amap/api/maps/model/ImageOptions;->radius:F

    float-to-int v2, v2

    .line 539
    iget-object v3, v0, Lcom/amap/api/col/3l/aa;->d:Landroid/content/Context;

    int-to-float v2, v2

    invoke-static {v3, v2}, Lcom/amap/api/col/3l/dr;->a(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    float-to-int v3, v2

    mul-int/lit8 v3, v3, 0x2

    .line 542
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 543
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 544
    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 545
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 546
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 547
    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v2, v2, v2, v7}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 548
    invoke-virtual {v5, v6}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 549
    iget v1, v1, Lcom/amap/api/maps/model/ImageOptions;->color:I

    invoke-virtual {v5, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 550
    invoke-virtual {v5, v3, v9, v9, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 552
    invoke-static {v3}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    return-object v1

    .line 553
    :cond_2
    iget v3, v1, Lcom/amap/api/maps/model/ImageOptions;->type:I

    sget-object v4, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->TEXT:Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->value()I

    move-result v4

    const/4 v10, 0x0

    if-ne v3, v4, :cond_4

    .line 554
    iget-object v3, v1, Lcom/amap/api/maps/model/ImageOptions;->content:Ljava/lang/String;

    .line 555
    iget v4, v1, Lcom/amap/api/maps/model/ImageOptions;->fontSize:I

    .line 557
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    return-object v2

    .line 561
    :cond_3
    iget-object v2, v0, Lcom/amap/api/col/3l/aa;->d:Landroid/content/Context;

    int-to-float v4, v4

    invoke-static {v2, v4}, Lcom/amap/api/col/3l/dr;->a(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    .line 563
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 564
    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 565
    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 566
    iget v1, v1, Lcom/amap/api/maps/model/ImageOptions;->color:I

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 568
    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 569
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 570
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v3, v10, v5, v2}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 571
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v5

    float-to-int v1, v1

    .line 573
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 574
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 575
    invoke-virtual {v5}, Landroid/graphics/Canvas;->save()I

    .line 576
    invoke-virtual {v5, v10}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 577
    iget v2, v2, Landroid/graphics/Rect;->top:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v5, v3, v9, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 578
    invoke-virtual {v5}, Landroid/graphics/Canvas;->restore()V

    .line 580
    invoke-static {v1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    return-object v1

    .line 581
    :cond_4
    iget v3, v1, Lcom/amap/api/maps/model/ImageOptions;->type:I

    sget-object v4, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->DEFAULT:Lcom/amap/api/maps/model/ImageOptions$ShapeType;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/ImageOptions$ShapeType;->value()I

    move-result v4

    if-ne v3, v4, :cond_6

    .line 582
    iget v3, v1, Lcom/amap/api/maps/model/ImageOptions;->radius:F

    float-to-double v3, v3

    cmpl-double v11, v3, v6

    if-nez v11, :cond_5

    return-object v2

    .line 585
    :cond_5
    iget v2, v1, Lcom/amap/api/maps/model/ImageOptions;->radius:F

    float-to-int v2, v2

    .line 587
    iget-object v3, v0, Lcom/amap/api/col/3l/aa;->d:Landroid/content/Context;

    int-to-float v2, v2

    invoke-static {v3, v2}, Lcom/amap/api/col/3l/dr;->a(Landroid/content/Context;F)I

    move-result v2

    int-to-float v15, v2

    float-to-int v2, v15

    .line 589
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 590
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 591
    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 592
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 593
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 594
    sget-object v16, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v11, v6

    move v14, v15

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 595
    invoke-virtual {v4, v6}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 596
    iget-object v6, v1, Lcom/amap/api/maps/model/ImageOptions;->rgba:[D

    aget-wide v10, v6, v10

    .line 597
    iget-object v6, v1, Lcom/amap/api/maps/model/ImageOptions;->rgba:[D

    aget-wide v7, v6, v8

    .line 598
    iget-object v6, v1, Lcom/amap/api/maps/model/ImageOptions;->rgba:[D

    aget-wide v5, v6, v5

    .line 599
    iget-object v1, v1, Lcom/amap/api/maps/model/ImageOptions;->rgba:[D

    const/4 v12, 0x3

    aget-wide v12, v1, v12

    double-to-float v1, v12

    double-to-float v10, v10

    double-to-float v7, v7

    double-to-float v5, v5

    .line 600
    invoke-static {v1, v10, v7, v5}, Landroid/graphics/Color;->argb(FFFF)I

    move-result v1

    .line 601
    invoke-virtual {v4, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 602
    invoke-virtual {v4, v2, v9, v9, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 604
    invoke-static {v2}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    return-object v1

    :cond_6
    return-object v2
.end method

.method public final getHitBaseOverlay(Landroid/view/MotionEvent;I)Lcom/amap/api/maps/model/BaseOverlay;
    .locals 5

    .line 248
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 249
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    .line 250
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-interface {v1, v2, p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 251
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v3, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 252
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 254
    invoke-virtual {p0, p1, p2}, Lcom/amap/api/col/3l/aa;->getHitBaseOverlay(Lcom/amap/api/maps/model/LatLng;I)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final declared-synchronized getHitBaseOverlay(Lcom/amap/api/maps/model/LatLng;I)Lcom/amap/api/maps/model/BaseOverlay;
    .locals 2

    monitor-enter p0

    .line 234
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 235
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    invoke-virtual {v0, p1, p2}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->contain(Lcom/amap/api/maps/model/LatLng;I)Ljava/lang/String;

    move-result-object p1

    .line 236
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p2, :cond_0

    .line 237
    monitor-exit p0

    return-object v1

    .line 239
    :cond_0
    :try_start_1
    iget-object p2, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    monitor-enter p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 240
    :try_start_2
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/BaseOverlay;

    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 241
    :try_start_3
    monitor-exit p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 243
    :cond_1
    monitor-exit p0

    return-object v1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized getHitOverlay(Lcom/amap/api/maps/model/LatLng;I)Lcom/amap/api/maps/model/Polyline;
    .locals 2

    monitor-enter p0

    .line 262
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 263
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    invoke-virtual {v0, p1, p2}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->contain(Lcom/amap/api/maps/model/LatLng;I)Ljava/lang/String;

    move-result-object p1

    .line 264
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p2, :cond_0

    .line 265
    monitor-exit p0

    return-object v1

    .line 267
    :cond_0
    :try_start_1
    iget-object p2, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    monitor-enter p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 268
    :try_start_2
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/BaseOverlay;

    .line 269
    instance-of v0, p1, Lcom/amap/api/maps/model/Polyline;

    if-eqz v0, :cond_1

    .line 270
    check-cast p1, Lcom/amap/api/maps/model/Polyline;

    move-object v1, p1

    .line 272
    :cond_1
    monitor-exit p2

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 275
    :cond_2
    :goto_0
    monitor-exit p0

    return-object v1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final getInfoContents(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 2

    .line 418
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 419
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getInfoWindowDelegate()Lcom/amap/api/col/3l/av;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 421
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/BaseOverlay;

    .line 422
    instance-of v1, p1, Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v1, :cond_0

    .line 423
    check-cast p1, Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/av;->b(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/aa;->a(Landroid/view/View;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getInfoWindow(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 2

    .line 404
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 405
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getInfoWindowDelegate()Lcom/amap/api/col/3l/av;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 407
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/BaseOverlay;

    .line 408
    instance-of v1, p1, Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v1, :cond_0

    .line 409
    check-cast p1, Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/av;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/aa;->a(Landroid/view/View;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getInfoWindowClick(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getInfoWindowUpdateOffsetTime(Ljava/lang/String;)J
    .locals 2

    .line 432
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 433
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getInfoWindowDelegate()Lcom/amap/api/col/3l/av;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 435
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/BaseOverlay;

    .line 436
    instance-of v1, p1, Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v1, :cond_0

    .line 437
    check-cast p1, Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/av;->c(Lcom/amap/api/maps/model/BasePointOverlay;)J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final getMap()Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;
    .locals 1

    .line 279
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-object v0
.end method

.method public final getMapScreenMarkers()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/Marker;",
            ">;"
        }
    .end annotation

    .line 860
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_2

    .line 861
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 862
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/amap/api/col/3l/aa;->c:Ljava/util/List;

    aput-object v3, v1, v2

    const-string v2, ""

    const-string v3, "getMapScreenOverlays"

    invoke-virtual {v0, v2, v3, v1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 863
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 864
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 865
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    const-string v3, "MARKER"

    .line 866
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 867
    iget-object v3, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/Marker;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getMarkerInfoWindowOffset(Ljava/lang/String;Lcom/autonavi/base/amap/mapcore/FPoint;)V
    .locals 3

    .line 799
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const-string v2, "getMarkerInfoWindowOffset"

    .line 800
    invoke-virtual {v0, p1, v2, v1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 801
    instance-of v0, p1, Landroid/graphics/Point;

    if-eqz v0, :cond_0

    .line 802
    check-cast p1, Landroid/graphics/Point;

    iget v0, p1, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iput v0, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    .line 803
    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float p1, p1

    iput p1, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    :cond_0
    return-void
.end method

.method public final getMultiPointItem(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MultiPointItem;
    .locals 3

    .line 823
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/amap/api/maps/model/LatLng;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 826
    iget-object p1, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    const-string v1, ""

    const-string v2, "getMultiPointItem"

    invoke-virtual {p1, v1, v2, v0}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 827
    instance-of v0, p1, Lcom/autonavi/base/ae/gmap/bean/MultiPointItemHitTest;

    if-eqz v0, :cond_0

    .line 829
    check-cast p1, Lcom/autonavi/base/ae/gmap/bean/MultiPointItemHitTest;

    .line 830
    iget v0, p1, Lcom/autonavi/base/ae/gmap/bean/MultiPointItemHitTest;->index:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 831
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    iget-object v1, p1, Lcom/autonavi/base/ae/gmap/bean/MultiPointItemHitTest;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/BaseOverlay;

    .line 832
    instance-of v1, v0, Lcom/amap/api/maps/model/MultiPointOverlay;

    if-eqz v1, :cond_0

    .line 833
    check-cast v0, Lcom/amap/api/maps/model/MultiPointOverlay;

    .line 834
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MultiPointOverlay;->getItems()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 835
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p1, Lcom/autonavi/base/ae/gmap/bean/MultiPointItemHitTest;->index:I

    if-le v1, v2, :cond_0

    .line 836
    iget p1, p1, Lcom/autonavi/base/ae/gmap/bean/MultiPointItemHitTest;->index:I

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/MultiPointItem;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 844
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 744
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getNearestLatLng(Lcom/amap/api/maps/model/PolylineOptions;Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLng;
    .locals 6

    const/4 v0, 0x0

    if-eqz p2, :cond_5

    if-nez p1, :cond_0

    goto :goto_2

    .line 648
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/maps/model/PolylineOptions;->getPoints()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 649
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 656
    :goto_0
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_4

    if-nez v2, :cond_2

    .line 659
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/LatLng;

    .line 658
    invoke-static {p2, v1}, Lcom/amap/api/maps/AMapUtils;->calculateLineDistance(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)F

    move-result v1

    goto :goto_1

    .line 662
    :cond_2
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/amap/api/maps/model/LatLng;

    .line 661
    invoke-static {p2, v4}, Lcom/amap/api/maps/AMapUtils;->calculateLineDistance(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)F

    move-result v4

    cmpl-float v5, v1, v4

    if-lez v5, :cond_3

    move v3, v2

    move v1, v4

    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 669
    :cond_4
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/LatLng;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    const-string p2, "PolylineDelegate"

    const-string v1, "getNearestLatLng"

    .line 671
    invoke-static {p1, p2, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 673
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_5
    :goto_2
    return-object v0
.end method

.method public final getOverlayScreenPos(Ljava/lang/String;Lcom/autonavi/base/amap/mapcore/FPoint;)V
    .locals 3

    .line 810
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/BaseOverlay;

    .line 811
    instance-of v0, v0, Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_0

    .line 812
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    const/4 v1, 0x0

    const-string v2, "getMarkerScreenPos"

    invoke-virtual {v0, p1, v2, v1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 813
    instance-of v0, p1, Landroid/graphics/Point;

    if-eqz v0, :cond_0

    .line 814
    check-cast p1, Landroid/graphics/Point;

    iget v0, p1, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iput v0, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    .line 815
    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float p1, p1

    iput p1, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    :cond_0
    return-void
.end method

.method public final getOverturnInfoWindow(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getOverturnInfoWindowClick(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public final hideInfoWindow(Ljava/lang/String;)V
    .locals 4

    .line 777
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 778
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->hideInfoWindow()V

    .line 779
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v3, v2, v1

    const-string v3, "setInfoWindowShown"

    invoke-virtual {v0, p1, v3, v2}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 783
    :cond_0
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/aa;->setRunLowFrame(Z)V

    return-void
.end method

.method public final isGLTFAnimated()Z
    .locals 5

    .line 894
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    monitor-enter v0

    .line 895
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 896
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 897
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 898
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 899
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/BaseOverlay;

    const-string v4, "GLTFOVERLAY"

    .line 900
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 901
    check-cast v2, Lcom/amap/api/maps/model/GLTFOverlay;

    .line 902
    invoke-virtual {v2}, Lcom/amap/api/maps/model/GLTFOverlay;->isAnimated()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 908
    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final onCreateAMapInstance()V
    .locals 3

    .line 298
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-nez v0, :cond_0

    .line 299
    new-instance v0, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    invoke-direct {v0}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    .line 301
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getNativeEngineID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->setEngineId(I)V

    .line 302
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->createNative(J)V

    .line 303
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    invoke-virtual {v0, p0}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->setNativeFunCallListener(Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer$NativeFunCallListener;)V

    return-void
.end method

.method public final onRedrawInfowindow()V
    .locals 1

    .line 374
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 375
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->redrawInfoWindow()V

    :cond_0
    return-void
.end method

.method public final onSetRunLowFrame(Z)V
    .locals 0

    .line 369
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/aa;->setRunLowFrame(Z)V

    return-void
.end method

.method public final removeOverlay(Ljava/lang/String;)Z
    .locals 3

    .line 350
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 351
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->removeOverlay(Ljava/lang/String;)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 355
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    monitor-enter v1

    .line 356
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    monitor-exit v1

    return v0

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final removeOverlay(Ljava/lang/String;Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public final set2Top(Ljava/lang/String;)V
    .locals 3

    .line 852
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const-string v2, "set2Top"

    .line 853
    invoke-virtual {v0, p1, v2, v1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final setFlingState(Z)V
    .locals 3

    .line 878
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 879
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v1, v2

    const-string p1, ""

    const-string v2, "setFlingState"

    invoke-virtual {v0, p1, v2, v1}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final setRunLowFrame(Z)V
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 289
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setRunLowFrame(Z)V

    :cond_0
    return-void
.end method

.method public final showInfoWindow(Ljava/lang/String;)V
    .locals 2

    .line 762
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 763
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->h:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 765
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/BaseOverlay;

    invoke-interface {v1, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->showInfoWindow(Lcom/amap/api/maps/model/BaseOverlay;)V

    const/4 p1, 0x0

    .line 767
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/aa;->setRunLowFrame(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 769
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    return-void
.end method

.method public final updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    .locals 1

    .line 334
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 337
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/aa;->setRunLowFrame(Z)V

    .line 338
    iget-object v0, p0, Lcom/amap/api/col/3l/aa;->g:Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;

    invoke-virtual {v0, p1, p2}, Lcom/autonavi/base/amap/mapcore/AMapNativeGlOverlayLayer;->updateOptions(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GlOverlayLayer"

    const-string v0, "updateOption"

    .line 341
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
