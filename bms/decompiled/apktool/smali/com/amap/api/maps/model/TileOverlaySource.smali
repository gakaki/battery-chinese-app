.class public Lcom/amap/api/maps/model/TileOverlaySource;
.super Ljava/lang/Object;
.source "TileOverlaySource.java"


# static fields
.field public static TILESOURCE_TYPE_FBO_TEXTURE:I = 0x4

.field public static TILESOURCE_TYPE_IMAGE:I = 0x1

.field public static TILESOURCE_TYPE_IMAGE_DEM:I = 0x3

.field public static TILESOURCE_TYPE_VECTOR:I = 0x2


# instance fields
.field private attribute:Ljava/lang/String;

.field private cacheEnabled:Z

.field private final id:I

.field private maxZoom:I

.field private minZoom:I

.field private final type:I

.field private final url:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    iput v0, p0, Lcom/amap/api/maps/model/TileOverlaySource;->minZoom:I

    const/16 v0, 0x14

    iput v0, p0, Lcom/amap/api/maps/model/TileOverlaySource;->maxZoom:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/maps/model/TileOverlaySource;->cacheEnabled:Z

    iput-object p3, p0, Lcom/amap/api/maps/model/TileOverlaySource;->url:Ljava/lang/String;

    iput p2, p0, Lcom/amap/api/maps/model/TileOverlaySource;->type:I

    iput p1, p0, Lcom/amap/api/maps/model/TileOverlaySource;->id:I

    return-void
.end method


# virtual methods
.method public getId()I
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/TileOverlaySource;->id:I

    return v0
.end method

.method public getMaxZoom()I
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/TileOverlaySource;->maxZoom:I

    return v0
.end method

.method public getMinZoom()I
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/TileOverlaySource;->minZoom:I

    return v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/TileOverlaySource;->type:I

    return v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlaySource;->url:Ljava/lang/String;

    return-object v0
.end method

.method public isCacheEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/TileOverlaySource;->cacheEnabled:Z

    return v0
.end method

.method public setCacheEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/maps/model/TileOverlaySource;->cacheEnabled:Z

    return-void
.end method

.method public setMaxZoom(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/TileOverlaySource;->maxZoom:I

    return-void
.end method

.method public setMinZoom(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/TileOverlaySource;->minZoom:I

    return-void
.end method
