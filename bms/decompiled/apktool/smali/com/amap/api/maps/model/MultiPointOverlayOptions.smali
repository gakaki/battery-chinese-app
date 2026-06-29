.class public Lcom/amap/api/maps/model/MultiPointOverlayOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "MultiPointOverlayOptions.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private anchorU:F

.field private anchorV:F

.field private bitmapDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private enable:Z

.field private multiPointItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/MultiPointItem;",
            ">;"
        }
    .end annotation
.end field

.field private multiPointItemsUpdated:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchorU:F

    iput v0, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchorV:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->enable:Z

    const-string v0, "MultiPointOverlayOptions"

    .line 41
    iput-object v0, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public anchor(FF)Lcom/amap/api/maps/model/MultiPointOverlayOptions;
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchorU:F

    iput p2, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchorV:F

    return-object p0
.end method

.method public clone()Lcom/amap/api/maps/model/MultiPointOverlayOptions;
    .locals 2

    .line 148
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 150
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 152
    :goto_0
    new-instance v0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MultiPointOverlayOptions;-><init>()V

    iget-object v1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->bitmapDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    iput-object v1, v0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->bitmapDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    iget v1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchorU:F

    iput v1, v0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchorU:F

    iget v1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchorV:F

    iput v1, v0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchorV:F

    iget-boolean v1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->multiPointItemsUpdated:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->multiPointItemsUpdated:Z

    iget-object v1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->multiPointItems:Ljava/util/List;

    iput-object v1, v0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->multiPointItems:Ljava/util/List;

    iget-boolean v1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->enable:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->enable:Z

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 13
    invoke-virtual {p0}, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->clone()Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    move-result-object v0

    return-object v0
.end method

.method public getAnchorU()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchorU:F

    return v0
.end method

.method public getAnchorV()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchorV:F

    return v0
.end method

.method public getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->bitmapDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object v0
.end method

.method public getMultiPointItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/MultiPointItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->multiPointItems:Ljava/util/List;

    return-object v0
.end method

.method public icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MultiPointOverlayOptions;
    .locals 0

    iput-object p1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->bitmapDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object p0
.end method

.method public setEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->enable:Z

    return-void
.end method

.method public setMultiPointItems(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/MultiPointItem;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->multiPointItems:Ljava/util/List;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->multiPointItemsUpdated:Z

    return-void
.end method
