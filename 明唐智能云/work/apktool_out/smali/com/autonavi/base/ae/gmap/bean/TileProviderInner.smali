.class public Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;
.super Ljava/lang/Object;
.source "TileProviderInner.java"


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

.field private mTileSource:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/TileOverlaySource;",
            ">;"
        }
    .end annotation
.end field

.field private overlayName:Ljava/lang/String;

.field private final reqTaskHandleHashMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/amap/api/col/3l/je;",
            ">;"
        }
    .end annotation
.end field

.field private final tileProvider:Lcom/amap/api/maps/model/TileProvider;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/model/TileProvider;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->reqTaskHandleHashMap:Ljava/util/HashMap;

    .line 53
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->tileProvider:Lcom/amap/api/maps/model/TileProvider;

    return-void
.end method

.method static synthetic access$000(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Ljava/util/HashMap;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->reqTaskHandleHashMap:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$100(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Lcom/amap/api/maps/model/TileProvider;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->tileProvider:Lcom/amap/api/maps/model/TileProvider;

    return-object p0
.end method

.method static synthetic access$200(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;Lcom/amap/api/maps/model/Tile;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->finishDownload(Lcom/amap/api/maps/model/Tile;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->callNativeFunction(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private callNativeFunction(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 212
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 213
    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 214
    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 217
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private createKey(IIIJ)Ljava/lang/String;
    .locals 1

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "-"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private finishDownload(Lcom/amap/api/maps/model/Tile;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;Ljava/lang/String;)V
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-nez v0, :cond_0

    return-void

    .line 120
    :cond_0
    invoke-interface {v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getMap()Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object v0

    new-instance v1, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;-><init>(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;Ljava/lang/String;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;Lcom/amap/api/maps/model/Tile;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public cancelTile(Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;)V
    .locals 6

    .line 146
    iget v1, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->x:I

    iget v2, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->y:I

    iget v3, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->zoom:I

    iget-wide v4, p2, Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;->nativeObj:J

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->createKey(IIIJ)Ljava/lang/String;

    move-result-object v0

    .line 147
    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->reqTaskHandleHashMap:Ljava/util/HashMap;

    monitor-enter v1

    .line 148
    :try_start_0
    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->reqTaskHandleHashMap:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 149
    monitor-exit v1

    return-void

    .line 151
    :cond_0
    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->reqTaskHandleHashMap:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3l/je;

    .line 152
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_1

    .line 156
    invoke-static {}, Lcom/amap/api/col/3l/dv;->a()Lcom/amap/api/col/3l/dv;

    invoke-static {v2}, Lcom/amap/api/col/3l/dv;->b(Lcom/amap/api/col/3l/je;)V

    :cond_1
    if-eqz p2, :cond_2

    const/4 v1, 0x1

    .line 160
    iput v1, p2, Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;->status:I

    .line 161
    sget-object v1, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    invoke-direct {p0, v1, p2, v0}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->finishDownload(Lcom/amap/api/maps/model/Tile;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;Ljava/lang/String;)V

    .line 165
    :cond_2
    :try_start_1
    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->tileProvider:Lcom/amap/api/maps/model/TileProvider;

    instance-of p2, p2, Lcom/autonavi/base/ae/gmap/bean/TileSourceProvider;

    if-eqz p2, :cond_3

    .line 166
    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->tileProvider:Lcom/amap/api/maps/model/TileProvider;

    check-cast p2, Lcom/autonavi/base/ae/gmap/bean/TileSourceProvider;

    invoke-interface {p2, p1}, Lcom/autonavi/base/ae/gmap/bean/TileSourceProvider;->cancel(Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    .line 169
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    :catchall_1
    move-exception p1

    .line 152
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public getTile(Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;)V
    .locals 6

    .line 68
    iget v1, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->x:I

    iget v2, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->y:I

    iget v3, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->zoom:I

    iget-wide v4, p2, Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;->nativeObj:J

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->createKey(IIIJ)Ljava/lang/String;

    move-result-object v0

    .line 69
    new-instance v1, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;

    invoke-direct {v1, p0, v0, p1, p2}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;-><init>(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;Ljava/lang/String;Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;)V

    .line 100
    iget-object p1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->reqTaskHandleHashMap:Ljava/util/HashMap;

    monitor-enter p1

    .line 101
    :try_start_0
    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->reqTaskHandleHashMap:Ljava/util/HashMap;

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 102
    monitor-exit p1

    return-void

    .line 105
    :cond_0
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x5

    if-lt p2, v2, :cond_1

    .line 106
    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->reqTaskHandleHashMap:Ljava/util/HashMap;

    invoke-virtual {p2, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    :cond_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
    invoke-static {}, Lcom/amap/api/col/3l/dv;->a()Lcom/amap/api/col/3l/dv;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3l/dv;->a(Lcom/amap/api/col/3l/je;)V

    return-void

    :catchall_0
    move-exception p2

    .line 108
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2
.end method

.method public getTileHeight()I
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->tileProvider:Lcom/amap/api/maps/model/TileProvider;

    if-eqz v0, :cond_0

    .line 198
    invoke-interface {v0}, Lcom/amap/api/maps/model/TileProvider;->getTileHeight()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getTileWidth()I
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->tileProvider:Lcom/amap/api/maps/model/TileProvider;

    if-eqz v0, :cond_0

    .line 184
    invoke-interface {v0}, Lcom/amap/api/maps/model/TileProvider;->getTileWidth()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public init(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Ljava/lang/String;)V
    .locals 1

    .line 205
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 206
    iput-object p2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->overlayName:Ljava/lang/String;

    return-void
.end method

.method public setTileSource(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/TileOverlaySource;",
            ">;)V"
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->mTileSource:Ljava/util/List;

    return-void
.end method
