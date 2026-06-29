.class public final Lcom/amap/api/maps/model/MVTTileProvider;
.super Ljava/lang/Object;
.source "MVTTileProvider.java"

# interfaces
.implements Lcom/amap/api/maps/model/TileProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/maps/model/MVTTileProvider$a;
    }
.end annotation


# instance fields
.field private id:Ljava/lang/String;

.field private key:Ljava/lang/String;

.field private tileSize:I

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/amap/api/maps/model/MVTTileProvider;->url:Ljava/lang/String;

    .line 18
    iput-object p2, p0, Lcom/amap/api/maps/model/MVTTileProvider;->key:Ljava/lang/String;

    .line 19
    iput-object p3, p0, Lcom/amap/api/maps/model/MVTTileProvider;->id:Ljava/lang/String;

    const/16 p1, 0x100

    .line 20
    iput p1, p0, Lcom/amap/api/maps/model/MVTTileProvider;->tileSize:I

    return-void
.end method

.method private a(IIII)Ljava/lang/String;
    .locals 3

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/amap/api/maps/model/MVTTileProvider;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?z=%d&x=%d&y=%d&size=%d&key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/maps/model/MVTTileProvider;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/maps/model/MVTTileProvider;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    .line 74
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private a(III)[B
    .locals 1

    .line 57
    iget v0, p0, Lcom/amap/api/maps/model/MVTTileProvider;->tileSize:I

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/amap/api/maps/model/MVTTileProvider;->a(IIII)Ljava/lang/String;

    move-result-object p1

    .line 59
    :try_start_0
    new-instance p2, Lcom/amap/api/maps/model/MVTTileProvider$a;

    invoke-direct {p2, p0, p1}, Lcom/amap/api/maps/model/MVTTileProvider$a;-><init>(Lcom/amap/api/maps/model/MVTTileProvider;Ljava/lang/String;)V

    .line 60
    invoke-virtual {p2}, Lcom/amap/api/maps/model/MVTTileProvider$a;->makeHttpRequestWithInterrupted()[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public final getId()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileProvider;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getKey()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileProvider;->key:Ljava/lang/String;

    return-object v0
.end method

.method public final getTile(III)Lcom/amap/api/maps/model/Tile;
    .locals 1

    .line 37
    invoke-direct {p0, p3, p1, p2}, Lcom/amap/api/maps/model/MVTTileProvider;->a(III)[B

    move-result-object p1

    if-nez p1, :cond_0

    .line 39
    sget-object p1, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    return-object p1

    .line 42
    :cond_0
    new-instance p2, Lcom/amap/api/maps/model/Tile;

    iget p3, p0, Lcom/amap/api/maps/model/MVTTileProvider;->tileSize:I

    const/4 v0, 0x0

    invoke-direct {p2, p3, p3, p1, v0}, Lcom/amap/api/maps/model/Tile;-><init>(II[BZ)V

    return-object p2
.end method

.method public final getTileHeight()I
    .locals 1

    .line 53
    iget v0, p0, Lcom/amap/api/maps/model/MVTTileProvider;->tileSize:I

    return v0
.end method

.method public final getTileWidth()I
    .locals 1

    .line 48
    iget v0, p0, Lcom/amap/api/maps/model/MVTTileProvider;->tileSize:I

    return v0
.end method

.method public final getUrl()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileProvider;->url:Ljava/lang/String;

    return-object v0
.end method
