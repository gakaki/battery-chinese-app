.class public Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "AMap3DModelTileOverlayOptions.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private customBuildingColors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingColor;",
            ">;"
        }
    .end annotation
.end field

.field private customBuildingMaterialOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingMaterialOptions;",
            ">;"
        }
    .end annotation
.end field

.field private tileProvider:Lcom/amap/api/maps/model/TileProvider;

.field private tileProviderInner:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

.field private visible:Z

.field private zIndex:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    new-instance v0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions$1;

    invoke-direct {v0}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions$1;-><init>()V

    sput-object v0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->zIndex:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->visible:Z

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->customBuildingColors:Ljava/util/List;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->customBuildingMaterialOptions:Ljava/util/List;

    const-string v0, "AMap3DModelTileOverlayOptions"

    .line 44
    iput-object v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCustomBuildingColors()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingColor;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->customBuildingColors:Ljava/util/List;

    return-object v0
.end method

.method public getCustomBuildingMaterialOptions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingMaterialOptions;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->customBuildingMaterialOptions:Ljava/util/List;

    return-object v0
.end method

.method public getTileProviderInner()Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->tileProviderInner:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    return-object v0
.end method

.method public getZIndex()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->zIndex:F

    return v0
.end method

.method public setCustomBuildingColors(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingColor;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->customBuildingColors:Ljava/util/List;

    return-void
.end method

.method public setCustomBuildingMaterialOptions(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingMaterialOptions;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->customBuildingMaterialOptions:Ljava/util/List;

    return-void
.end method

.method public setTileProvider(Lcom/amap/api/maps/model/TileProvider;)V
    .locals 1

    iput-object p1, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->tileProvider:Lcom/amap/api/maps/model/TileProvider;

    .line 96
    new-instance v0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    invoke-direct {v0, p1}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;-><init>(Lcom/amap/api/maps/model/TileProvider;)V

    iput-object v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->tileProviderInner:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    return-void
.end method

.method public setVisible(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->visible:Z

    return-void
.end method

.method public setZIndex(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->zIndex:F

    return-void
.end method

.method public visible()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->visible:Z

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    iget-object p2, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->tileProviderInner:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 81
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    const/4 p2, 0x1

    new-array p2, p2, [Z

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->visible:Z

    aput-boolean v1, p2, v0

    .line 82
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    iget p2, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->zIndex:F

    .line 83
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget-object p2, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->customBuildingColors:Ljava/util/List;

    .line 84
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    iget-object p2, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->customBuildingMaterialOptions:Ljava/util/List;

    .line 85
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    return-void
.end method
