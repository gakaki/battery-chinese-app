.class public Lcom/amap/api/maps/model/HeatMapGridLayerOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "HeatMapGridLayerOptions.java"


# static fields
.field public static final TYPE_GRID:I = 0x1

.field public static final TYPE_HEXAGON:I = 0x2

.field public static final TYPE_NORMAL:I


# instance fields
.field private isPointsUpdated:Z

.field private isVisible:Z

.field private mData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/ColorLatLng;",
            ">;"
        }
    .end annotation
.end field

.field private mType:I

.field private maxZoom:F

.field private minZoom:F

.field private zIndex:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/high16 v0, 0x41a00000    # 20.0f

    .line 43
    iput v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->maxZoom:F

    const/high16 v0, 0x40400000    # 3.0f

    .line 44
    iput v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->minZoom:F

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->zIndex:F

    const/4 v0, 0x1

    .line 47
    iput-boolean v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->isVisible:Z

    const/4 v0, 0x2

    .line 49
    iput v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->mType:I

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->isPointsUpdated:Z

    const-string v0, "HeatMapGridLayerOptions"

    .line 55
    iput-object v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public data(Ljava/util/List;)Lcom/amap/api/maps/model/HeatMapGridLayerOptions;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/ColorLatLng;",
            ">;)",
            "Lcom/amap/api/maps/model/HeatMapGridLayerOptions;"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->mData:Ljava/util/List;

    const/4 p1, 0x1

    .line 68
    iput-boolean p1, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->isPointsUpdated:Z

    return-object p0
.end method

.method public getData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/ColorLatLng;",
            ">;"
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->mData:Ljava/util/List;

    return-object v0
.end method

.method public getMaxZoom()F
    .locals 1

    .line 140
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->maxZoom:F

    return v0
.end method

.method public getMinZoom()F
    .locals 1

    .line 148
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->minZoom:F

    return v0
.end method

.method public getType()I
    .locals 1

    .line 166
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->mType:I

    return v0
.end method

.method public getZIndex()F
    .locals 1

    .line 158
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->zIndex:F

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 176
    iget-boolean v0, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->isVisible:Z

    return v0
.end method

.method public maxZoom(F)Lcom/amap/api/maps/model/HeatMapGridLayerOptions;
    .locals 0

    .line 79
    iput p1, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->maxZoom:F

    return-object p0
.end method

.method public minZoom(F)Lcom/amap/api/maps/model/HeatMapGridLayerOptions;
    .locals 0

    .line 90
    iput p1, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->minZoom:F

    return-object p0
.end method

.method public type(I)Lcom/amap/api/maps/model/HeatMapGridLayerOptions;
    .locals 0

    .line 112
    iput p1, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->mType:I

    return-object p0
.end method

.method public visible(Z)Lcom/amap/api/maps/model/HeatMapGridLayerOptions;
    .locals 0

    .line 123
    iput-boolean p1, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->isVisible:Z

    return-object p0
.end method

.method public zIndex(F)Lcom/amap/api/maps/model/HeatMapGridLayerOptions;
    .locals 0

    .line 102
    iput p1, p0, Lcom/amap/api/maps/model/HeatMapGridLayerOptions;->zIndex:F

    return-object p0
.end method
