.class public final Lcom/amap/api/col/3sl/df;
.super Ljava/lang/Object;
.source "BaseTileProvider.java"

# interfaces
.implements Lcom/amap/api/maps/model/TileProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/df$a;
    }
.end annotation


# instance fields
.field private final a:I

.field private final b:I

.field private c:Lcom/autonavi/base/amap/mapcore/MapConfig;

.field private final d:Z


# direct methods
.method public constructor <init>(Lcom/autonavi/base/amap/mapcore/MapConfig;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    iput v0, p0, Lcom/amap/api/col/3sl/df;->a:I

    iput v0, p0, Lcom/amap/api/col/3sl/df;->b:I

    iput-object p1, p0, Lcom/amap/api/col/3sl/df;->c:Lcom/autonavi/base/amap/mapcore/MapConfig;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/df;->d:Z

    return-void
.end method

.method private a(IIILjava/lang/String;)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    :try_start_0
    new-instance v6, Lcom/amap/api/col/3sl/df$a;

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/amap/api/col/3sl/df$a;-><init>(Lcom/amap/api/col/3sl/df;IIILjava/lang/String;)V

    .line 107
    invoke-virtual {v6}, Lcom/amap/api/col/3sl/dg;->makeHttpRequestWithInterrupted()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public final getTile(III)Lcom/amap/api/maps/model/Tile;
    .locals 3

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/df;->d:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "zh_cn"

    if-nez v0, :cond_3

    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/df;->c:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 71
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x6

    if-eqz v0, :cond_2

    .line 72
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap()Z

    move-result v0

    if-nez v0, :cond_0

    .line 73
    sget-object p1, Lcom/amap/api/col/3sl/df;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    return-object p1

    :cond_0
    if-lt p3, v2, :cond_1

    .line 76
    invoke-static {p1, p2, p3}, Lcom/amap/api/col/3sl/dr;->a(III)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 77
    :cond_1
    sget-object p1, Lcom/amap/api/col/3sl/df;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    return-object p1

    .line 81
    :cond_2
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap()Z

    move-result v0

    if-nez v0, :cond_3

    if-lt p3, v2, :cond_3

    .line 83
    invoke-static {p1, p2, p3}, Lcom/amap/api/col/3sl/dr;->a(III)Z

    move-result v0

    if-nez v0, :cond_3

    .line 84
    sget-object p1, Lcom/amap/api/col/3sl/df;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    return-object p1

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/df;->c:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_4

    .line 90
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapLanguage()Ljava/lang/String;

    move-result-object v1

    .line 91
    :cond_4
    invoke-direct {p0, p1, p2, p3, v1}, Lcom/amap/api/col/3sl/df;->a(IIILjava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_5

    .line 93
    sget-object p1, Lcom/amap/api/col/3sl/df;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    return-object p1

    :cond_5
    iget p2, p0, Lcom/amap/api/col/3sl/df;->a:I

    iget p3, p0, Lcom/amap/api/col/3sl/df;->b:I

    .line 96
    invoke-static {p2, p3, p1}, Lcom/amap/api/maps/model/Tile;->obtain(II[B)Lcom/amap/api/maps/model/Tile;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 98
    :catch_0
    sget-object p1, Lcom/amap/api/col/3sl/df;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    :goto_0
    return-object p1
.end method

.method public final getTileHeight()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/df;->b:I

    return v0
.end method

.method public final getTileWidth()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/df;->a:I

    return v0
.end method
