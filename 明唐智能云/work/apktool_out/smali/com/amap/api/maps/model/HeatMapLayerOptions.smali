.class public Lcom/amap/api/maps/model/HeatMapLayerOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "HeatMapLayerOptions.java"


# static fields
.field public static final DEFAULT_GRADIENT:Lcom/amap/api/maps/model/Gradient;

.field private static final DEFAULT_GRADIENT_COLORS:[I

.field private static final DEFAULT_GRADIENT_START_POINTS:[F

.field public static final DEFAULT_OPACITY:D = 0.6

.field public static final DEFAULT_RADIUS:I = 0xc

.field public static final TYPE_GRID:I = 0x1

.field public static final TYPE_HEXAGON:I = 0x2

.field public static final TYPE_NORMAL:I


# instance fields
.field private isPointsUpdated:Z

.field private isVisible:Z

.field private mColors:[I

.field private mData:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lcom/amap/api/maps/model/WeightedLatLng;",
            ">;"
        }
    .end annotation
.end field

.field private mGap:F

.field private mGradient:Lcom/amap/api/maps/model/Gradient;

.field private mLatitude:D

.field private mOpacity:F

.field private mSize:F

.field private mStartPoints:[F

.field private mType:I

.field private maxIntensity:D

.field private maxZoom:F

.field private minZoom:F

.field private pointList:[D

.field private zIndex:F


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/16 v3, 0x66

    const/16 v4, 0xe1

    .line 45
    invoke-static {v3, v4, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    aput v3, v1, v2

    const/16 v3, 0xff

    .line 46
    invoke-static {v3, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    const/4 v3, 0x1

    aput v2, v1, v3

    sput-object v1, Lcom/amap/api/maps/model/HeatMapLayerOptions;->DEFAULT_GRADIENT_COLORS:[I

    new-array v0, v0, [F

    .line 51
    fill-array-data v0, :array_0

    sput-object v0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->DEFAULT_GRADIENT_START_POINTS:[F

    .line 85
    new-instance v2, Lcom/amap/api/maps/model/Gradient;

    invoke-direct {v2, v1, v0}, Lcom/amap/api/maps/model/Gradient;-><init>([I[F)V

    sput-object v2, Lcom/amap/api/maps/model/HeatMapLayerOptions;->DEFAULT_GRADIENT:Lcom/amap/api/maps/model/Gradient;

    return-void

    :array_0
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 111
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    .line 87
    sget-object v0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->DEFAULT_GRADIENT:Lcom/amap/api/maps/model/Gradient;

    iput-object v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mGradient:Lcom/amap/api/maps/model/Gradient;

    const/high16 v0, 0x44fa0000    # 2000.0f

    .line 93
    iput v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mSize:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 94
    iput v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mOpacity:F

    const-wide/16 v0, 0x0

    .line 95
    iput-wide v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->maxIntensity:D

    const/high16 v0, 0x41a00000    # 20.0f

    .line 96
    iput v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->maxZoom:F

    const/high16 v0, 0x40400000    # 3.0f

    .line 97
    iput v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->minZoom:F

    const/4 v0, 0x0

    .line 98
    iput v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mGap:F

    const/4 v1, 0x2

    .line 99
    iput v1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mType:I

    .line 101
    iput v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->zIndex:F

    const/4 v0, 0x1

    .line 102
    iput-boolean v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->isVisible:Z

    const/4 v0, 0x0

    .line 105
    iput-boolean v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->isPointsUpdated:Z

    const-string v0, "HeatMapLayerOptions"

    .line 112
    iput-object v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->type:Ljava/lang/String;

    return-void
.end method

.method private static a(Ljava/util/Collection;)Ljava/util/Collection;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)",
            "Ljava/util/Collection<",
            "Lcom/amap/api/maps/model/WeightedLatLng;",
            ">;"
        }
    .end annotation

    .line 376
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 378
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/LatLng;

    .line 379
    new-instance v2, Lcom/amap/api/maps/model/WeightedLatLng;

    invoke-direct {v2, v1}, Lcom/amap/api/maps/model/WeightedLatLng;-><init>(Lcom/amap/api/maps/model/LatLng;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private a()V
    .locals 14

    .line 387
    iget-boolean v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->isPointsUpdated:Z

    if-eqz v0, :cond_8

    const-wide/16 v0, 0x0

    .line 393
    invoke-virtual {p0}, Lcom/amap/api/maps/model/HeatMapLayerOptions;->getData()Ljava/util/Collection;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 397
    :cond_0
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    mul-int/lit8 v3, v3, 0x3

    .line 401
    new-array v3, v3, [D

    iput-object v3, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->pointList:[D

    const/4 v3, 0x0

    .line 404
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    move-wide v6, v4

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/amap/api/maps/model/WeightedLatLng;

    if-eqz v8, :cond_5

    .line 405
    iget-object v9, v8, Lcom/amap/api/maps/model/WeightedLatLng;->latLng:Lcom/amap/api/maps/model/LatLng;

    if-eqz v9, :cond_5

    .line 408
    iget-object v9, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->pointList:[D

    mul-int/lit8 v10, v3, 0x3

    iget-object v11, v8, Lcom/amap/api/maps/model/WeightedLatLng;->latLng:Lcom/amap/api/maps/model/LatLng;

    iget-wide v11, v11, Lcom/amap/api/maps/model/LatLng;->latitude:D

    aput-wide v11, v9, v10

    .line 409
    iget-object v9, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->pointList:[D

    add-int/lit8 v11, v10, 0x1

    iget-object v12, v8, Lcom/amap/api/maps/model/WeightedLatLng;->latLng:Lcom/amap/api/maps/model/LatLng;

    iget-wide v12, v12, Lcom/amap/api/maps/model/LatLng;->longitude:D

    aput-wide v12, v9, v11

    .line 410
    iget-object v9, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->pointList:[D

    add-int/lit8 v10, v10, 0x2

    iget-wide v11, v8, Lcom/amap/api/maps/model/WeightedLatLng;->intensity:D

    aput-wide v11, v9, v10

    add-int/lit8 v3, v3, 0x1

    .line 413
    iget-object v8, v8, Lcom/amap/api/maps/model/WeightedLatLng;->latLng:Lcom/amap/api/maps/model/LatLng;

    iget-wide v8, v8, Lcom/amap/api/maps/model/LatLng;->latitude:D

    .line 414
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v10

    if-eqz v10, :cond_2

    move-wide v4, v8

    .line 417
    :cond_2
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v10

    if-eqz v10, :cond_3

    move-wide v6, v8

    :cond_3
    cmpl-double v10, v8, v6

    if-lez v10, :cond_4

    move-wide v6, v8

    :cond_4
    cmpg-double v10, v8, v4

    if-gez v10, :cond_1

    move-wide v4, v8

    goto :goto_0

    :cond_5
    const-string v8, "mapcore"

    const-string v9, "read file failed"

    .line 429
    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 434
    :cond_6
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_7

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_7

    add-double/2addr v4, v6

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    div-double v0, v4, v0

    .line 439
    :cond_7
    iput-wide v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mLatitude:D

    :cond_8
    return-void
.end method


# virtual methods
.method public data(Ljava/util/Collection;)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)",
            "Lcom/amap/api/maps/model/HeatMapLayerOptions;"
        }
    .end annotation

    .line 124
    invoke-static {p1}, Lcom/amap/api/maps/model/HeatMapLayerOptions;->a(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/maps/model/HeatMapLayerOptions;->weightedData(Ljava/util/Collection;)Lcom/amap/api/maps/model/HeatMapLayerOptions;

    move-result-object p1

    return-object p1
.end method

.method public gap(F)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0

    .line 243
    iput p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mGap:F

    return-object p0
.end method

.method public getData()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/amap/api/maps/model/WeightedLatLng;",
            ">;"
        }
    .end annotation

    .line 295
    iget-object v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mData:Ljava/util/Collection;

    return-object v0
.end method

.method public getGap()F
    .locals 1

    .line 343
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mGap:F

    return v0
.end method

.method public getGradient()Lcom/amap/api/maps/model/Gradient;
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mGradient:Lcom/amap/api/maps/model/Gradient;

    return-object v0
.end method

.method public getMaxIntensity()D
    .locals 2

    .line 319
    iget-wide v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->maxIntensity:D

    return-wide v0
.end method

.method public getMaxZoom()F
    .locals 1

    .line 327
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->maxZoom:F

    return v0
.end method

.method public getMinZoom()F
    .locals 1

    .line 335
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->minZoom:F

    return v0
.end method

.method public getOpacity()F
    .locals 1

    .line 311
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mOpacity:F

    return v0
.end method

.method public getSize()F
    .locals 1

    .line 303
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mSize:F

    return v0
.end method

.method public getType()I
    .locals 1

    .line 351
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mType:I

    return v0
.end method

.method public getZIndex()F
    .locals 1

    .line 361
    iget v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->zIndex:F

    return v0
.end method

.method public gradient(Lcom/amap/api/maps/model/Gradient;)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mGradient:Lcom/amap/api/maps/model/Gradient;

    if-eqz p1, :cond_0

    .line 174
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Gradient;->getColors()[I

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mColors:[I

    .line 175
    iget-object p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mGradient:Lcom/amap/api/maps/model/Gradient;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Gradient;->getStartPoints()[F

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mStartPoints:[F

    :cond_0
    return-object p0
.end method

.method public isVisible()Z
    .locals 1

    .line 371
    iget-boolean v0, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->isVisible:Z

    return v0
.end method

.method public maxIntensity(D)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0

    .line 201
    iput-wide p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->maxIntensity:D

    return-object p0
.end method

.method public maxZoom(F)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0

    .line 212
    iput p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->maxZoom:F

    return-object p0
.end method

.method public minZoom(F)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0

    .line 223
    iput p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->minZoom:F

    return-object p0
.end method

.method public opacity(F)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 189
    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mOpacity:F

    return-object p0
.end method

.method public size(F)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0

    .line 159
    iput p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mSize:F

    return-object p0
.end method

.method public type(I)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0

    .line 254
    iput p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mType:I

    return-object p0
.end method

.method public visible(Z)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0

    .line 278
    iput-boolean p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->isVisible:Z

    return-object p0
.end method

.method public weightedData(Ljava/util/Collection;)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/amap/api/maps/model/WeightedLatLng;",
            ">;)",
            "Lcom/amap/api/maps/model/HeatMapLayerOptions;"
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->mData:Ljava/util/Collection;

    const/4 p1, 0x1

    .line 136
    iput-boolean p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->isPointsUpdated:Z

    .line 137
    invoke-direct {p0}, Lcom/amap/api/maps/model/HeatMapLayerOptions;->a()V

    return-object p0
.end method

.method public zIndex(F)Lcom/amap/api/maps/model/HeatMapLayerOptions;
    .locals 0

    .line 266
    iput p1, p0, Lcom/amap/api/maps/model/HeatMapLayerOptions;->zIndex:F

    return-object p0
.end method
