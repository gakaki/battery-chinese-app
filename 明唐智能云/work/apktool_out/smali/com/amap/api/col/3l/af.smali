.class public final Lcom/amap/api/col/3l/af;
.super Ljava/lang/Object;
.source "TerrainTileSourceProvider.java"

# interfaces
.implements Lcom/autonavi/base/ae/gmap/bean/TileSourceProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/af$a;
    }
.end annotation


# instance fields
.field private a:I

.field private final b:Lcom/amap/api/maps/model/TileOverlaySource;

.field private final c:Lcom/amap/api/maps/model/TileOverlaySource;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/model/TileOverlaySource;Lcom/amap/api/maps/model/TileOverlaySource;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 27
    iput v0, p0, Lcom/amap/api/col/3l/af;->a:I

    .line 34
    iput-object p1, p0, Lcom/amap/api/col/3l/af;->b:Lcom/amap/api/maps/model/TileOverlaySource;

    .line 35
    iput-object p2, p0, Lcom/amap/api/col/3l/af;->c:Lcom/amap/api/maps/model/TileOverlaySource;

    return-void
.end method

.method private a(Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;)Lcom/amap/api/maps/model/Tile;
    .locals 7

    const-string v0, "/"

    .line 71
    sget-object v1, Lcom/amap/api/maps/MapsInitializer;->TERRAIN_LOCAL_DEM_SOURCE_PATH:Ljava/lang/String;

    const/4 v2, 0x1

    .line 74
    :try_start_0
    iget v3, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->x:I

    if-lez v3, :cond_0

    iget v3, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->x:I

    div-int/lit8 v3, v3, 0xa

    goto :goto_0

    :cond_0
    iget v3, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->x:I

    .line 75
    :goto_0
    iget v4, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->y:I

    if-lez v4, :cond_1

    iget v4, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->y:I

    div-int/lit8 v4, v4, 0xa

    goto :goto_1

    :cond_1
    iget v4, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->y:I

    .line 76
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->zoom:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->x:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->y:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ".png"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 77
    new-instance v3, Ljava/io/FileInputStream;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 78
    invoke-virtual {v3}, Ljava/io/FileInputStream;->available()I

    move-result v0

    new-array v0, v0, [B

    .line 79
    invoke-virtual {v3, v0}, Ljava/io/FileInputStream;->read([B)I

    .line 80
    new-instance v4, Lcom/amap/api/maps/model/Tile;

    iget v5, p0, Lcom/amap/api/col/3l/af;->a:I

    iget v6, p0, Lcom/amap/api/col/3l/af;->a:I

    invoke-direct {v4, v5, v6, v0, v2}, Lcom/amap/api/maps/model/Tile;-><init>(II[BZ)V

    .line 81
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    return-object v4

    :catch_0
    nop

    .line 85
    iget v0, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->x:I

    iget v3, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->zoom:I

    add-int/lit8 v3, v3, -0x6

    shr-int/2addr v0, v3

    .line 86
    iget v3, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->y:I

    iget p1, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->zoom:I

    add-int/lit8 p1, p1, -0x6

    shr-int p1, v3, p1

    const/16 v3, 0x33

    if-lt v0, v3, :cond_2

    const/16 v3, 0x35

    if-gt v0, v3, :cond_2

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_2

    const/16 v0, 0x1f

    if-gt p1, v0, :cond_2

    .line 92
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "default.png"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 93
    new-instance v0, Ljava/io/FileInputStream;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 94
    invoke-virtual {v0}, Ljava/io/FileInputStream;->available()I

    move-result p1

    new-array p1, p1, [B

    .line 95
    invoke-virtual {v0, p1}, Ljava/io/FileInputStream;->read([B)I

    .line 96
    new-instance v1, Lcom/amap/api/maps/model/Tile;

    iget v3, p0, Lcom/amap/api/col/3l/af;->a:I

    iget v4, p0, Lcom/amap/api/col/3l/af;->a:I

    invoke-direct {v1, v3, v4, p1, v2}, Lcom/amap/api/maps/model/Tile;-><init>(II[BZ)V

    .line 97
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v1

    :catch_1
    move-exception p1

    .line 100
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 110
    :catch_2
    :cond_2
    sget-object p1, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    return-object p1
.end method

.method private a(IIILjava/lang/String;)[B
    .locals 7

    .line 141
    :try_start_0
    new-instance v6, Lcom/amap/api/col/3l/af$a;

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/amap/api/col/3l/af$a;-><init>(Lcom/amap/api/col/3l/af;IIILjava/lang/String;)V

    .line 142
    invoke-virtual {v6}, Lcom/amap/api/col/3l/df;->makeHttpRequestWithInterrupted()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 144
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public final cancel(Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;)V
    .locals 0

    return-void
.end method

.method public final getTile(III)Lcom/amap/api/maps/model/Tile;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getTile(Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;)Lcom/amap/api/maps/model/Tile;
    .locals 6

    if-nez p1, :cond_0

    .line 41
    sget-object p1, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    return-object p1

    .line 43
    :cond_0
    sget-object v0, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    .line 46
    :try_start_0
    iget v1, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->sourceType:I

    iget-object v2, p0, Lcom/amap/api/col/3l/af;->c:Lcom/amap/api/maps/model/TileOverlaySource;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/TileOverlaySource;->getId()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 47
    iget-object v1, p0, Lcom/amap/api/col/3l/af;->c:Lcom/amap/api/maps/model/TileOverlaySource;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/TileOverlaySource;->getUrl()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 49
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3l/af;->b:Lcom/amap/api/maps/model/TileOverlaySource;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/TileOverlaySource;->getUrl()Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_2

    .line 52
    sget-object p1, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    return-object p1

    .line 55
    :cond_2
    sget-object v2, Lcom/amap/api/maps/MapsInitializer;->TERRAIN_LOCAL_DEM_SOURCE_PATH:Ljava/lang/String;

    if-eqz v2, :cond_3

    .line 56
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/af;->a(Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;)Lcom/amap/api/maps/model/Tile;

    move-result-object v0

    .line 59
    :cond_3
    sget-object v2, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    if-ne v0, v2, :cond_4

    .line 61
    new-instance v0, Lcom/amap/api/maps/model/Tile;

    iget v2, p0, Lcom/amap/api/col/3l/af;->a:I

    iget v3, p0, Lcom/amap/api/col/3l/af;->a:I

    iget v4, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->x:I

    iget v5, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->y:I

    iget p1, p1, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->zoom:I

    invoke-direct {p0, v4, v5, p1, v1}, Lcom/amap/api/col/3l/af;->a(IIILjava/lang/String;)[B

    move-result-object p1

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, p1, v1}, Lcom/amap/api/maps/model/Tile;-><init>(II[BZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 64
    sget-object v0, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    .line 65
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_1
    return-object v0
.end method

.method public final getTileHeight()I
    .locals 1

    .line 130
    iget v0, p0, Lcom/amap/api/col/3l/af;->a:I

    return v0
.end method

.method public final getTileWidth()I
    .locals 1

    .line 125
    iget v0, p0, Lcom/amap/api/col/3l/af;->a:I

    return v0
.end method
