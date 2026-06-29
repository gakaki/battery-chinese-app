.class public final Lcom/amap/api/col/3l/cm;
.super Ljava/lang/Object;
.source "NativeBaseTileOverlay.java"


# instance fields
.field private final a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private b:Lcom/amap/api/maps/model/TileOverlay;

.field private c:Lcom/amap/api/maps/model/TileOverlay;

.field private d:Z

.field private e:Z


# direct methods
.method public constructor <init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cm;->d:Z

    .line 26
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cm;->e:Z

    .line 29
    iput-object p1, p0, Lcom/amap/api/col/3l/cm;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-void
.end method

.method private b()V
    .locals 2

    .line 33
    iget-object v0, p0, Lcom/amap/api/col/3l/cm;->b:Lcom/amap/api/maps/model/TileOverlay;

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Lcom/amap/api/col/3l/de;

    iget-object v1, p0, Lcom/amap/api/col/3l/cm;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/col/3l/de;-><init>(Lcom/autonavi/base/amap/mapcore/MapConfig;)V

    .line 35
    new-instance v1, Lcom/amap/api/maps/model/TileOverlayOptions;

    invoke-direct {v1}, Lcom/amap/api/maps/model/TileOverlayOptions;-><init>()V

    .line 36
    invoke-virtual {v1, v0}, Lcom/amap/api/maps/model/TileOverlayOptions;->tileProvider(Lcom/amap/api/maps/model/TileProvider;)Lcom/amap/api/maps/model/TileOverlayOptions;

    move-result-object v0

    const/high16 v1, 0xa00000

    .line 37
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/TileOverlayOptions;->memCacheSize(I)Lcom/amap/api/maps/model/TileOverlayOptions;

    const/16 v1, 0x5000

    .line 39
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/TileOverlayOptions;->diskCacheSize(I)Lcom/amap/api/maps/model/TileOverlayOptions;

    .line 42
    iget-boolean v1, p0, Lcom/amap/api/col/3l/cm;->d:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/TileOverlayOptions;->visible(Z)Lcom/amap/api/maps/model/TileOverlayOptions;

    .line 46
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/cm;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->addTileOverlay(Lcom/amap/api/maps/model/TileOverlayOptions;)Lcom/amap/api/maps/model/TileOverlay;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/cm;->b:Lcom/amap/api/maps/model/TileOverlay;

    .line 47
    iget-object v1, p0, Lcom/amap/api/col/3l/cm;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->addTileOverlay(Lcom/amap/api/maps/model/TileOverlayOptions;)Lcom/amap/api/maps/model/TileOverlay;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/cm;->c:Lcom/amap/api/maps/model/TileOverlay;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 49
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    return-void
.end method

.method private c()V
    .locals 2

    .line 66
    invoke-direct {p0}, Lcom/amap/api/col/3l/cm;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    invoke-direct {p0}, Lcom/amap/api/col/3l/cm;->b()V

    .line 72
    :cond_0
    iget-boolean v1, p0, Lcom/amap/api/col/3l/cm;->d:Z

    if-eq v1, v0, :cond_1

    .line 73
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cm;->d:Z

    .line 74
    iget-object v1, p0, Lcom/amap/api/col/3l/cm;->b:Lcom/amap/api/maps/model/TileOverlay;

    if-eqz v1, :cond_1

    .line 75
    invoke-virtual {v1, v0}, Lcom/amap/api/maps/model/TileOverlay;->setVisible(Z)V

    :cond_1
    return-void
.end method

.method private d()V
    .locals 2

    .line 84
    invoke-static {}, Lcom/amap/api/col/3l/cm;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    invoke-direct {p0}, Lcom/amap/api/col/3l/cm;->b()V

    .line 90
    :cond_0
    iget-boolean v1, p0, Lcom/amap/api/col/3l/cm;->e:Z

    if-eq v1, v0, :cond_1

    .line 91
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cm;->e:Z

    .line 92
    iget-object v1, p0, Lcom/amap/api/col/3l/cm;->c:Lcom/amap/api/maps/model/TileOverlay;

    if-eqz v1, :cond_1

    .line 93
    invoke-virtual {v1, v0}, Lcom/amap/api/maps/model/TileOverlay;->setVisible(Z)V

    :cond_1
    return-void
.end method

.method private e()Z
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/amap/api/col/3l/cm;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 102
    :cond_0
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "en"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static f()Z
    .locals 1

    .line 107
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap()Z

    move-result v0

    return v0
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/amap/api/col/3l/cm;->c()V

    .line 59
    invoke-direct {p0}, Lcom/amap/api/col/3l/cm;->d()V

    return-void
.end method
