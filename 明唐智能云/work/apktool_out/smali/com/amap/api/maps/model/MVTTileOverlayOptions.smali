.class public Lcom/amap/api/maps/model/MVTTileOverlayOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "MVTTileOverlayOptions.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/maps/model/MVTTileOverlayOptions$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/maps/model/MVTTileOverlayOptions;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private layerId:Ljava/lang/String;

.field private tileProvider:Lcom/amap/api/maps/model/TileProvider;

.field private tileProviderInner:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

.field private visible:Z

.field private zIndex:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    new-instance v0, Lcom/amap/api/maps/model/MVTTileOverlayOptions$1;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MVTTileOverlayOptions$1;-><init>()V

    sput-object v0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const-string v0, "MVTTileOverlayOptions"

    .line 32
    iput-object v0, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->type:Ljava/lang/String;

    .line 33
    new-instance v0, Lcom/amap/api/maps/model/MVTTileProvider;

    invoke-direct {v0, p1, p2, p3}, Lcom/amap/api/maps/model/MVTTileProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->tileProvider:Lcom/amap/api/maps/model/TileProvider;

    .line 34
    new-instance p1, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    invoke-direct {p1, v0}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;-><init>(Lcom/amap/api/maps/model/TileProvider;)V

    iput-object p1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->tileProviderInner:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 35
    iput-object p3, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->layerId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getTileProviderInner()Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->tileProviderInner:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    return-object v0
.end method

.method public getZIndex()F
    .locals 1

    .line 82
    iget v0, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->zIndex:F

    return v0
.end method

.method public setTileProvider(Lcom/amap/api/maps/model/TileProvider;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->tileProvider:Lcom/amap/api/maps/model/TileProvider;

    return-void
.end method

.method public setVisible(Z)V
    .locals 0

    .line 86
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->visible:Z

    return-void
.end method

.method public setZIndex(F)V
    .locals 0

    .line 78
    iput p1, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->zIndex:F

    return-void
.end method

.method public visible()Z
    .locals 1

    .line 90
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->visible:Z

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 66
    iget-object p2, p0, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->tileProviderInner:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    return-void
.end method
