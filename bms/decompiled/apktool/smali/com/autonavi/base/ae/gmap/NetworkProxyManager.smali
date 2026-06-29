.class public Lcom/autonavi/base/ae/gmap/NetworkProxyManager;
.super Ljava/lang/Object;
.source "NetworkProxyManager.java"


# static fields
.field private static sInstance:Lcom/autonavi/base/ae/gmap/NetworkProxyManager;


# instance fields
.field private aMapLoaderHashtable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private engines:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/autonavi/base/ae/gmap/GLMapEngine;",
            ">;"
        }
    .end annotation
.end field

.field private isNetworkConnected:Z

.field private networkChangeListener:Lcom/autonavi/base/amap/mapcore/maploader/NetworkState$NetworkChangeListener;

.field private networkProxy:Lcom/autonavi/base/ae/gmap/NetworkProxy;

.field private networkState:Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;

.field private userAgent:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->isNetworkConnected:Z

    .line 31
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 33
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->engines:Ljava/util/Map;

    .line 40
    new-instance v0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager$1;

    invoke-direct {v0, p0}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager$1;-><init>(Lcom/autonavi/base/ae/gmap/NetworkProxyManager;)V

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkChangeListener:Lcom/autonavi/base/amap/mapcore/maploader/NetworkState$NetworkChangeListener;

    return-void
.end method

.method static synthetic access$000(Lcom/autonavi/base/ae/gmap/NetworkProxyManager;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->isNetworkConnected:Z

    return p0
.end method

.method static synthetic access$002(Lcom/autonavi/base/ae/gmap/NetworkProxyManager;Z)Z
    .locals 0

    .line 21
    iput-boolean p1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->isNetworkConnected:Z

    return p1
.end method

.method static synthetic access$100(Lcom/autonavi/base/ae/gmap/NetworkProxyManager;)Ljava/util/Map;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->engines:Ljava/util/Map;

    return-object p0
.end method

.method private declared-synchronized cancelAllAMapDownload()V
    .locals 2

    monitor-enter p0

    .line 142
    :try_start_0
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(Ljava/util/Map;)V

    .line 143
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 144
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 145
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 146
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader;

    .line 147
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader;->doCancelAndNotify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 151
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 150
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 152
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public static getInstance()Lcom/autonavi/base/ae/gmap/NetworkProxyManager;
    .locals 1

    sget-object v0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->sInstance:Lcom/autonavi/base/ae/gmap/NetworkProxyManager;

    if-nez v0, :cond_0

    .line 52
    new-instance v0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;

    invoke-direct {v0}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;-><init>()V

    sput-object v0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->sInstance:Lcom/autonavi/base/ae/gmap/NetworkProxyManager;

    :cond_0
    sget-object v0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->sInstance:Lcom/autonavi/base/ae/gmap/NetworkProxyManager;

    return-object v0
.end method

.method private initNetworkState()V
    .locals 3

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http.agent"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " amap/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/autonavi/amap/mapcore/tools/GlMapUtil;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->userAgent:Ljava/lang/String;

    .line 114
    new-instance v0, Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;

    invoke-direct {v0}, Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;-><init>()V

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkState:Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkChangeListener:Lcom/autonavi/base/amap/mapcore/maploader/NetworkState$NetworkChangeListener;

    .line 115
    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;->setNetworkListener(Lcom/autonavi/base/amap/mapcore/maploader/NetworkState$NetworkChangeListener;)V

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkState:Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->context:Landroid/content/Context;

    .line 116
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;->registerNetChangeReceiver(Landroid/content/Context;Z)V

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->context:Landroid/content/Context;

    .line 117
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->isNetworkConnected:Z

    return-void
.end method

.method private static native nativeCancelDownLoad(J)V
.end method

.method private static native nativeCreateNetworkProxy(Ljava/lang/Object;)J
.end method

.method private static native nativeDestroyNetworkProxy(J)V
.end method

.method private static native nativeFailedDownLoad(JI)V
.end method

.method private static native nativeFinishDownLoad(J)V
.end method

.method private static native nativeInitNetworkProxy(J)V
.end method

.method private static native nativeReceiveNetData([BJI)V
.end method

.method private releaseNetworkState()V
    .locals 3

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkState:Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->context:Landroid/content/Context;

    .line 126
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;->registerNetChangeReceiver(Landroid/content/Context;Z)V

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkState:Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;

    const/4 v1, 0x0

    .line 127
    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;->setNetworkListener(Lcom/autonavi/base/amap/mapcore/maploader/NetworkState$NetworkChangeListener;)V

    iput-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkState:Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;

    :cond_0
    return-void
.end method


# virtual methods
.method public createNetworkProxy()Lcom/autonavi/base/ae/gmap/NetworkProxy;
    .locals 3

    .line 91
    invoke-static {p0}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->nativeCreateNetworkProxy(Ljava/lang/Object;)J

    move-result-wide v0

    .line 92
    new-instance v2, Lcom/autonavi/base/ae/gmap/NetworkProxy;

    invoke-direct {v2, v0, v1}, Lcom/autonavi/base/ae/gmap/NetworkProxy;-><init>(J)V

    return-object v2
.end method

.method public destroy()V
    .locals 2

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkProxy:Lcom/autonavi/base/ae/gmap/NetworkProxy;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {p0, v0}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->destroyNetworkProxy(Lcom/autonavi/base/ae/gmap/NetworkProxy;)V

    iput-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkProxy:Lcom/autonavi/base/ae/gmap/NetworkProxy;

    .line 77
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->releaseNetworkState()V

    iput-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->context:Landroid/content/Context;

    return-void
.end method

.method public destroyNetworkProxy(Lcom/autonavi/base/ae/gmap/NetworkProxy;)V
    .locals 2

    .line 100
    iget-wide v0, p1, Lcom/autonavi/base/ae/gmap/NetworkProxy;->networkProxyInstance:J

    invoke-static {v0, v1}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->nativeDestroyNetworkProxy(J)V

    return-void
.end method

.method public declared-synchronized finishDownLoad(J)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 229
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 230
    monitor-exit p0

    return-void

    .line 232
    :cond_0
    :try_start_1
    invoke-static {p1, p2}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->nativeFinishDownLoad(J)V

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 235
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 236
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getUserAgent()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->userAgent:Ljava/lang/String;

    return-object v0
.end method

.method public init()V
    .locals 1

    .line 61
    invoke-virtual {p0}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->createNetworkProxy()Lcom/autonavi/base/ae/gmap/NetworkProxy;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkProxy:Lcom/autonavi/base/ae/gmap/NetworkProxy;

    .line 62
    invoke-virtual {p0, v0}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->initNetworkProxy(Lcom/autonavi/base/ae/gmap/NetworkProxy;)V

    .line 64
    invoke-direct {p0}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->initNetworkState()V

    return-void
.end method

.method public initContext(Landroid/content/Context;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 87
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->context:Landroid/content/Context;

    return-void
.end method

.method public initNetworkProxy(Lcom/autonavi/base/ae/gmap/NetworkProxy;)V
    .locals 2

    .line 96
    iget-wide v0, p1, Lcom/autonavi/base/ae/gmap/NetworkProxy;->networkProxyInstance:J

    invoke-static {v0, v1}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->nativeInitNetworkProxy(J)V

    return-void
.end method

.method public isNetworkConnected()Z
    .locals 1

    iget-boolean v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->isNetworkConnected:Z

    return v0
.end method

.method public isReady()Z
    .locals 1

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->context:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkProxy:Lcom/autonavi/base/ae/gmap/NetworkProxy;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->networkState:Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public declared-synchronized netCancel(JI)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object p3, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 251
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p3, :cond_0

    .line 252
    monitor-exit p0

    return-void

    :cond_0
    const/4 p3, -0x1

    .line 256
    :try_start_1
    invoke-static {p1, p2, p3}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->nativeFailedDownLoad(JI)V

    iget-object p3, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 258
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 259
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized netError(JII)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 263
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    .line 264
    monitor-exit p0

    return-void

    .line 267
    :cond_0
    :try_start_1
    invoke-static {p1, p2, p4}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->nativeFailedDownLoad(JI)V

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 269
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 272
    :try_start_2
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getExceptionLogger()Lcom/amap/api/maps/ExceptionLogger;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 273
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getExceptionLogger()Lcom/amap/api/maps/ExceptionLogger;

    move-result-object p1

    invoke-interface {p1, p3, p4}, Lcom/amap/api/maps/ExceptionLogger;->onDownloaderException(II)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 277
    :cond_1
    monitor-exit p0

    return-void

    .line 279
    :catchall_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized netStop(JI)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object p3, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 240
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p3, :cond_0

    .line 241
    monitor-exit p0

    return-void

    :cond_0
    const/4 p3, -0x1

    .line 244
    :try_start_1
    invoke-static {p1, p2, p3}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->nativeFailedDownLoad(JI)V

    iget-object p3, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 246
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 247
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public notifyMapEngineCreated(JLcom/autonavi/base/ae/gmap/GLMapEngine;)V
    .locals 1

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->engines:Ljava/util/Map;

    .line 133
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public notifyMapEngineDestroyed(J)V
    .locals 1

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->engines:Ljava/util/Map;

    .line 155
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    invoke-direct {p0}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->cancelAllAMapDownload()V

    return-void
.end method

.method public declared-synchronized receiveNetData(J[BI)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 220
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 221
    monitor-exit p0

    return-void

    .line 224
    :cond_0
    :try_start_1
    invoke-static {p3, p1, p2, p4}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->nativeReceiveNetData([BJI)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 225
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized requireMapDataAsyn(I[B)I
    .locals 4

    monitor-enter p0

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    .line 166
    :try_start_0
    new-instance v0, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader$ADataRequestParam;

    invoke-direct {v0}, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader$ADataRequestParam;-><init>()V

    .line 169
    invoke-static {p2, p1}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v1

    const/4 v2, 0x4

    .line 171
    invoke-static {p2, v2, v1}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getString([BII)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader$ADataRequestParam;->requestBaseUrl:Ljava/lang/String;

    add-int/lit8 v2, v1, 0x4

    .line 173
    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    add-int/lit8 v1, v1, 0x8

    .line 175
    invoke-static {p2, v1, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getString([BII)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader$ADataRequestParam;->requestUrl:Ljava/lang/String;

    add-int/2addr v1, v2

    .line 177
    invoke-static {p2, v1}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getLong([BI)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader$ADataRequestParam;->handler:J

    add-int/lit8 v2, v1, 0x8

    .line 180
    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    iput v2, v0, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader$ADataRequestParam;->nRequestType:I

    add-int/lit8 v2, v1, 0xc

    .line 182
    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    add-int/lit8 v1, v1, 0x10

    .line 184
    invoke-static {p2, v1, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getSubBytes([BII)[B

    move-result-object v3

    iput-object v3, v0, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader$ADataRequestParam;->enCodeString:[B

    add-int/2addr v1, v2

    .line 186
    invoke-static {p2, v1}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result p2

    iput p2, v0, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader$ADataRequestParam;->nCompress:I

    .line 189
    new-instance p2, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader;

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->context:Landroid/content/Context;

    invoke-direct {p2, v1, v0}, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader$ADataRequestParam;)V

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->aMapLoaderHashtable:Ljava/util/Map;

    .line 192
    iget-wide v2, v0, Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader$ADataRequestParam;->handler:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 195
    :try_start_1
    invoke-static {}, Lcom/amap/api/col/3sl/dw;->a()Lcom/amap/api/col/3sl/dw;

    move-result-object v0

    new-instance v1, Lcom/autonavi/base/ae/gmap/NetworkProxyManager$2;

    invoke-direct {v1, p0, p2}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager$2;-><init>(Lcom/autonavi/base/ae/gmap/NetworkProxyManager;Lcom/autonavi/base/amap/mapcore/maploader/AMapLoader;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/dw;->a(Lcom/amap/api/col/3sl/me;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    :try_start_2
    const-string v0, "download Thread"

    const-string v1, "requireMapData"

    .line 210
    invoke-static {p2, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    invoke-static {p2}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1

    .line 216
    :cond_0
    :goto_0
    monitor-exit p0

    return p1
.end method
