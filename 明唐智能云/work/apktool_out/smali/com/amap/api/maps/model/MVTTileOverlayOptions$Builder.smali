.class public Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;
.super Ljava/lang/Object;
.source "MVTTileOverlayOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/model/MVTTileOverlayOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private id:Ljava/lang/String;

.field private key:Ljava/lang/String;

.field private url:Ljava/lang/String;

.field private visible:Z

.field private zIndex:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 97
    iput v0, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->zIndex:F

    const/4 v0, 0x1

    .line 98
    iput-boolean v0, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->visible:Z

    return-void
.end method


# virtual methods
.method public build()Lcom/amap/api/maps/model/MVTTileOverlayOptions;
    .locals 4

    .line 166
    new-instance v0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;

    iget-object v1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->url:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->key:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->id:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/amap/api/maps/model/MVTTileOverlayOptions;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    iget v1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->zIndex:F

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->setZIndex(F)V

    .line 168
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->visible:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->setVisible(Z)V

    return-object v0
.end method

.method public id(Ljava/lang/String;)Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->id:Ljava/lang/String;

    return-object p0
.end method

.method public key(Ljava/lang/String;)Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->key:Ljava/lang/String;

    return-object p0
.end method

.method public url(Ljava/lang/String;)Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->url:Ljava/lang/String;

    return-object p0
.end method

.method public visible(Z)Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;
    .locals 0

    .line 156
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->visible:Z

    return-object p0
.end method

.method public zIndex(F)Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;
    .locals 0

    .line 145
    iput p1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;->zIndex:F

    return-object p0
.end method
