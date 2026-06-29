.class public final Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;
.super Ljava/lang/Object;
.source "AMap3DModelTileProvider.java"

# interfaces
.implements Lcom/amap/api/maps/model/TileProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider$AMap3DModelRequest;
    }
.end annotation


# static fields
.field private static final DEFAULT_URL:Ljava/lang/String; = "https://lbs-3dtiles-service.amap.com/basemap/tiles/staging?compose=building@1669011850923&compose=tree@1668678765481&z=%d&x=%d&y=%d"


# instance fields
.field private tileSize:I

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 23
    iput v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;->tileSize:I

    return-void
.end method

.method private a(III)[B
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;->b(III)Ljava/lang/String;

    move-result-object p1

    .line 69
    :try_start_0
    new-instance p2, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider$AMap3DModelRequest;

    invoke-direct {p2, p1}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider$AMap3DModelRequest;-><init>(Ljava/lang/String;)V

    .line 70
    invoke-virtual {p2}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider$AMap3DModelRequest;->makeHttpRequestWithInterrupted()[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 72
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method private b(III)Ljava/lang/String;
    .locals 3

    .line 78
    iget-object v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;->url:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "https://lbs-3dtiles-service.amap.com/basemap/tiles/staging?compose=building@1669011850923&compose=tree@1668678765481&z=%d&x=%d&y=%d"

    :goto_0
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v2

    const/4 p1, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, p1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public final getTile(III)Lcom/amap/api/maps/model/Tile;
    .locals 1

    .line 47
    invoke-direct {p0, p3, p1, p2}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;->a(III)[B

    move-result-object p1

    if-nez p1, :cond_0

    .line 49
    sget-object p1, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    return-object p1

    .line 52
    :cond_0
    new-instance p2, Lcom/amap/api/maps/model/Tile;

    iget p3, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;->tileSize:I

    const/4 v0, 0x0

    invoke-direct {p2, p3, p3, p1, v0}, Lcom/amap/api/maps/model/Tile;-><init>(II[BZ)V

    return-object p2
.end method

.method public final getTileHeight()I
    .locals 1

    .line 63
    iget v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;->tileSize:I

    return v0
.end method

.method public final getTileWidth()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;->tileSize:I

    return v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final setUrl(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;->url:Ljava/lang/String;

    return-void
.end method
