.class public final Lcom/amap/api/maps/MapsInitializer;
.super Ljava/lang/Object;
.source "MapsInitializer.java"


# static fields
.field public static final HTTP:I = 0x1

.field public static final HTTPS:I = 0x2

.field public static TERRAIN_LOCAL_DEM_SOURCE_PATH:Ljava/lang/String; = null

.field private static closeTileOverlay:Z = false

.field private static exceptionLogger:Lcom/amap/api/maps/ExceptionLogger; = null

.field private static isContourLineEnable:Z = false

.field private static isLoadWorldGridMap:Z = false

.field private static isNeedDownloadCoordinateConvertLibrary:Z = true

.field private static isNetWorkEnable:Z = true

.field private static isPolyline2Enable:Z = true

.field private static isSupportRecycleView:Z = true

.field private static isTerrainEnable:Z = false

.field private static isTextureDestroyedRender:Z = false

.field private static isTextureSizeChangedInvoked:Z = false

.field private static isTextureViewDestorySync:Z = true

.field private static isloadWorldVectorMap:Z = true

.field private static mProtocol:I = 0x1

.field private static mWorldVectorOfflineMapStyleAssetsPath:Ljava/lang/String; = ""

.field private static mWorldVectorOfflineMapStyleFilePath:Ljava/lang/String; = ""

.field public static sdcardDir:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static disableCachedMapDataUpdate(Z)V
    .locals 0

    return-void
.end method

.method public static getDeviceId(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 493
    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->q(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getExceptionLogger()Lcom/amap/api/maps/ExceptionLogger;
    .locals 1

    .line 421
    sget-object v0, Lcom/amap/api/maps/MapsInitializer;->exceptionLogger:Lcom/amap/api/maps/ExceptionLogger;

    return-object v0
.end method

.method public static getNetWorkEnable()Z
    .locals 1

    .line 149
    sget-boolean v0, Lcom/amap/api/maps/MapsInitializer;->isNetWorkEnable:Z

    return v0
.end method

.method public static getPolyline2Enable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static getProtocol()I
    .locals 1

    .line 304
    sget v0, Lcom/amap/api/maps/MapsInitializer;->mProtocol:I

    return v0
.end method

.method public static getTextureDestroyRender()Z
    .locals 1

    .line 382
    sget-boolean v0, Lcom/amap/api/maps/MapsInitializer;->isTextureDestroyedRender:Z

    return v0
.end method

.method public static getTextureSizeChangedInvoked()Z
    .locals 1

    .line 403
    sget-boolean v0, Lcom/amap/api/maps/MapsInitializer;->isTextureSizeChangedInvoked:Z

    return v0
.end method

.method public static getTextureViewDestorySync()Z
    .locals 1

    .line 322
    sget-boolean v0, Lcom/amap/api/maps/MapsInitializer;->isTextureViewDestorySync:Z

    return v0
.end method

.method public static getVersion()Ljava/lang/String;
    .locals 1

    const-string v0, "9.7.0"

    return-object v0
.end method

.method public static getWorldVectorOfflineMapStyleAssetsPath()Ljava/lang/String;
    .locals 1

    .line 361
    sget-object v0, Lcom/amap/api/maps/MapsInitializer;->mWorldVectorOfflineMapStyleAssetsPath:Ljava/lang/String;

    return-object v0
.end method

.method public static getWorldVectorOfflineMapStyleFilePath()Ljava/lang/String;
    .locals 1

    .line 343
    sget-object v0, Lcom/amap/api/maps/MapsInitializer;->mWorldVectorOfflineMapStyleFilePath:Ljava/lang/String;

    return-object v0
.end method

.method public static initialize(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 35
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/amap/api/col/3l/ab;->a:Landroid/content/Context;

    return-void

    :cond_0
    const-string p0, "MapsInitializer"

    const-string v0, "the context is null"

    .line 37
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static isContourLineEnable()Z
    .locals 1

    .line 508
    sget-boolean v0, Lcom/amap/api/maps/MapsInitializer;->isContourLineEnable:Z

    return v0
.end method

.method public static isDisableCachedMapDataUpdate()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static isDownloadCoordinateConvertLibrary()Z
    .locals 1

    .line 244
    sget-boolean v0, Lcom/amap/api/maps/MapsInitializer;->isNeedDownloadCoordinateConvertLibrary:Z

    return v0
.end method

.method public static isLoadWorldGridMap()Z
    .locals 1

    .line 193
    sget-boolean v0, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap:Z

    return v0
.end method

.method public static isLoadWorldVectorMap()Z
    .locals 1

    .line 215
    sget-boolean v0, Lcom/amap/api/maps/MapsInitializer;->isloadWorldVectorMap:Z

    return v0
.end method

.method public static isSupportRecycleView()Z
    .locals 1

    .line 451
    sget-boolean v0, Lcom/amap/api/maps/MapsInitializer;->isSupportRecycleView:Z

    return v0
.end method

.method public static isTerrainEnable()Z
    .locals 1

    .line 504
    sget-boolean v0, Lcom/amap/api/maps/MapsInitializer;->isTerrainEnable:Z

    return v0
.end method

.method public static loadWorldVectorMap(Z)V
    .locals 0

    .line 205
    sput-boolean p0, Lcom/amap/api/maps/MapsInitializer;->isloadWorldVectorMap:Z

    return-void
.end method

.method public static setApiKey(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 159
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 160
    sget-object v0, Lcom/amap/api/col/3l/ab;->a:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setBuildingHeight(I)V
    .locals 0

    return-void
.end method

.method public static setContourLIneEnable(Z)V
    .locals 0

    .line 525
    sput-boolean p0, Lcom/amap/api/maps/MapsInitializer;->isContourLineEnable:Z

    return-void
.end method

.method public static setDownloadCoordinateConvertLibrary(Z)V
    .locals 0

    .line 235
    sput-boolean p0, Lcom/amap/api/maps/MapsInitializer;->isNeedDownloadCoordinateConvertLibrary:Z

    return-void
.end method

.method public static setExceptionLogger(Lcom/amap/api/maps/ExceptionLogger;)V
    .locals 0

    .line 412
    sput-object p0, Lcom/amap/api/maps/MapsInitializer;->exceptionLogger:Lcom/amap/api/maps/ExceptionLogger;

    return-void
.end method

.method public static setHost(Ljava/lang/String;)V
    .locals 1

    .line 254
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, -0x1

    .line 255
    sput p0, Lcom/amap/api/col/3l/hw;->a:I

    const-string p0, ""

    .line 256
    sput-object p0, Lcom/amap/api/col/3l/hw;->b:Ljava/lang/String;

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 258
    sput v0, Lcom/amap/api/col/3l/hw;->a:I

    .line 259
    sput-object p0, Lcom/amap/api/col/3l/hw;->b:Ljava/lang/String;

    return-void
.end method

.method public static setNetWorkEnable(Z)V
    .locals 0

    .line 138
    sput-boolean p0, Lcom/amap/api/maps/MapsInitializer;->isNetWorkEnable:Z

    return-void
.end method

.method public static setPolyline2Enable(Z)V
    .locals 0

    return-void
.end method

.method public static setProtocol(I)V
    .locals 0

    .line 294
    sput p0, Lcom/amap/api/maps/MapsInitializer;->mProtocol:I

    return-void
.end method

.method public static setSupportRecycleView(Z)V
    .locals 0

    .line 460
    sput-boolean p0, Lcom/amap/api/maps/MapsInitializer;->isSupportRecycleView:Z

    return-void
.end method

.method public static setTerrainEnable(Z)V
    .locals 0

    .line 521
    sput-boolean p0, Lcom/amap/api/maps/MapsInitializer;->isTerrainEnable:Z

    return-void
.end method

.method public static setTextureDestroyedRender(Z)V
    .locals 0

    .line 373
    sput-boolean p0, Lcom/amap/api/maps/MapsInitializer;->isTextureDestroyedRender:Z

    return-void
.end method

.method public static setTextureSizeChangedInvoked(Z)V
    .locals 0

    .line 394
    sput-boolean p0, Lcom/amap/api/maps/MapsInitializer;->isTextureSizeChangedInvoked:Z

    return-void
.end method

.method public static setTextureViewDestorySync(Z)V
    .locals 0

    .line 313
    sput-boolean p0, Lcom/amap/api/maps/MapsInitializer;->isTextureViewDestorySync:Z

    return-void
.end method

.method public static setWorldVectorOfflineMapStyleAssetsPath(Ljava/lang/String;)V
    .locals 0

    .line 357
    sput-object p0, Lcom/amap/api/maps/MapsInitializer;->mWorldVectorOfflineMapStyleAssetsPath:Ljava/lang/String;

    return-void
.end method

.method public static setWorldVectorOfflineMapStyleFilePath(Ljava/lang/String;)V
    .locals 0

    .line 333
    sput-object p0, Lcom/amap/api/maps/MapsInitializer;->mWorldVectorOfflineMapStyleFilePath:Ljava/lang/String;

    return-void
.end method

.method public static declared-synchronized updatePrivacyAgree(Landroid/content/Context;Z)V
    .locals 2

    const-class v0, Lcom/amap/api/maps/MapsInitializer;

    monitor-enter v0

    .line 552
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v1

    .line 550
    invoke-static {p0, p1, v1}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;ZLcom/amap/api/col/3l/fu;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 553
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized updatePrivacyShow(Landroid/content/Context;ZZ)V
    .locals 2

    const-class v0, Lcom/amap/api/maps/MapsInitializer;

    monitor-enter v0

    .line 540
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v1

    .line 537
    invoke-static {p0, p1, p2, v1}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;ZZLcom/amap/api/col/3l/fu;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 541
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
