.class final Lcom/amap/api/maps/AMap$b;
.super Ljava/lang/Object;
.source "AMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/AMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/maps/AMap;

.field private b:Landroid/util/SizeF;

.field private c:Landroid/graphics/RectF;

.field private d:D

.field private e:Lcom/amap/api/maps/model/LatLng;

.field private f:Lcom/amap/api/maps/model/LatLng;

.field private g:Lcom/autonavi/amap/mapcore/IPoint;

.field private h:Lcom/autonavi/amap/mapcore/IPoint;

.field private i:Lcom/autonavi/amap/mapcore/IPoint;

.field private j:I

.field private k:I

.field private l:I


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/AMap;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Landroid/util/Size;)V
    .locals 2

    iput-object p1, p0, Lcom/amap/api/maps/AMap$b;->a:Lcom/amap/api/maps/AMap;

    .line 1787
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1779
    new-instance p1, Lcom/autonavi/amap/mapcore/IPoint;

    invoke-direct {p1}, Lcom/autonavi/amap/mapcore/IPoint;-><init>()V

    iput-object p1, p0, Lcom/amap/api/maps/AMap$b;->g:Lcom/autonavi/amap/mapcore/IPoint;

    .line 1780
    new-instance p1, Lcom/autonavi/amap/mapcore/IPoint;

    invoke-direct {p1}, Lcom/autonavi/amap/mapcore/IPoint;-><init>()V

    iput-object p1, p0, Lcom/amap/api/maps/AMap$b;->h:Lcom/autonavi/amap/mapcore/IPoint;

    const/4 p1, 0x0

    iput p1, p0, Lcom/amap/api/maps/AMap$b;->j:I

    iput p1, p0, Lcom/amap/api/maps/AMap$b;->k:I

    iput p1, p0, Lcom/amap/api/maps/AMap$b;->l:I

    .line 1788
    new-instance p1, Landroid/util/SizeF;

    invoke-static {p4}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/Size;)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p4}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/Size;)I

    move-result p4

    int-to-float p4, p4

    invoke-direct {p1, v0, p4}, Landroid/util/SizeF;-><init>(FF)V

    iput-object p1, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    iput-object p2, p0, Lcom/amap/api/maps/AMap$b;->e:Lcom/amap/api/maps/model/LatLng;

    iput-object p3, p0, Lcom/amap/api/maps/AMap$b;->f:Lcom/amap/api/maps/model/LatLng;

    .line 1791
    iget-wide v0, p2, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide p1, p2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object p4, p0, Lcom/amap/api/maps/AMap$b;->g:Lcom/autonavi/amap/mapcore/IPoint;

    invoke-static {v0, v1, p1, p2, p4}, Lcom/autonavi/base/ae/gmap/GLMapState;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 1792
    iget-wide p1, p3, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide p3, p3, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object v0, p0, Lcom/amap/api/maps/AMap$b;->h:Lcom/autonavi/amap/mapcore/IPoint;

    invoke-static {p1, p2, p3, p4, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    iget-object p1, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    .line 1793
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/SizeF;)F

    move-result p1

    float-to-double p1, p1

    const-wide/16 p3, 0x0

    invoke-direct {p0, p3, p4, p1, p2}, Lcom/amap/api/maps/AMap$b;->a(DD)Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/maps/AMap$b;->i:Lcom/autonavi/amap/mapcore/IPoint;

    iget-object p1, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    .line 1795
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/SizeF;)F

    move-result p1

    float-to-int p1, p1

    div-int/lit16 p1, p1, 0x1000

    iput p1, p0, Lcom/amap/api/maps/AMap$b;->j:I

    iget-object p1, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    .line 1796
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/SizeF;)F

    move-result p1

    const/high16 p2, 0x45800000    # 4096.0f

    rem-float/2addr p1, p2

    const/4 p3, 0x0

    cmpl-float p1, p1, p3

    if-lez p1, :cond_0

    iget p1, p0, Lcom/amap/api/maps/AMap$b;->j:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/amap/api/maps/AMap$b;->j:I

    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    .line 1798
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/SizeF;)F

    move-result p1

    float-to-int p1, p1

    div-int/lit16 p1, p1, 0x1000

    iput p1, p0, Lcom/amap/api/maps/AMap$b;->k:I

    iget-object p1, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    .line 1799
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/SizeF;)F

    move-result p1

    rem-float/2addr p1, p2

    cmpl-float p1, p1, p3

    if-lez p1, :cond_1

    iget p1, p0, Lcom/amap/api/maps/AMap$b;->k:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/amap/api/maps/AMap$b;->k:I

    .line 1801
    :cond_1
    new-instance p1, Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    .line 1802
    invoke-static {p2}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/SizeF;)F

    move-result p2

    iget p4, p0, Lcom/amap/api/maps/AMap$b;->j:I

    int-to-float p4, p4

    div-float/2addr p2, p4

    iget-object p4, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    .line 1803
    invoke-static {p4}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/SizeF;)F

    move-result p4

    iget v0, p0, Lcom/amap/api/maps/AMap$b;->k:I

    int-to-float v0, v0

    div-float/2addr p4, v0

    invoke-direct {p1, p3, p3, p2, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    iget-object p1, p0, Lcom/amap/api/maps/AMap$b;->h:Lcom/autonavi/amap/mapcore/IPoint;

    .line 1805
    iget p1, p1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    iget-object p2, p0, Lcom/amap/api/maps/AMap$b;->g:Lcom/autonavi/amap/mapcore/IPoint;

    iget p2, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    sub-int/2addr p1, p2

    int-to-double p1, p1

    iget-object p3, p0, Lcom/amap/api/maps/AMap$b;->h:Lcom/autonavi/amap/mapcore/IPoint;

    iget p3, p3, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget-object p4, p0, Lcom/amap/api/maps/AMap$b;->g:Lcom/autonavi/amap/mapcore/IPoint;

    iget p4, p4, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    sub-int/2addr p3, p4

    int-to-double p3, p3

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->atan(D)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/amap/api/maps/AMap$b;->d:D

    return-void
.end method

.method private static a(JJ)Lcom/amap/api/maps/model/LatLng;
    .locals 2

    .line 1828
    new-instance v0, Lcom/autonavi/amap/mapcore/DPoint;

    invoke-direct {v0}, Lcom/autonavi/amap/mapcore/DPoint;-><init>()V

    .line 1829
    invoke-static {p0, p1, p2, p3, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->geo2LonLat(JJLcom/autonavi/amap/mapcore/DPoint;)V

    .line 1830
    new-instance p0, Lcom/amap/api/maps/model/LatLng;

    iget-wide p1, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v0, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    return-object p0
.end method

.method private a(DD)Lcom/autonavi/amap/mapcore/IPoint;
    .locals 11

    iget-wide v0, p0, Lcom/amap/api/maps/AMap$b;->d:D

    .line 1812
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    iget-wide v2, p0, Lcom/amap/api/maps/AMap$b;->d:D

    .line 1813
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    iget-object v4, p0, Lcom/amap/api/maps/AMap$b;->g:Lcom/autonavi/amap/mapcore/IPoint;

    iget-object v5, p0, Lcom/amap/api/maps/AMap$b;->h:Lcom/autonavi/amap/mapcore/IPoint;

    .line 1814
    invoke-virtual {v4, v5}, Lcom/autonavi/amap/mapcore/IPoint;->distance(Lcom/autonavi/amap/mapcore/IPoint;)D

    move-result-wide v4

    iget-object v6, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    invoke-static {v6}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/SizeF;)F

    move-result v6

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v6

    .line 1815
    new-instance v6, Lcom/autonavi/amap/mapcore/IPoint;

    mul-double v7, p1, v2

    mul-double v9, p3, v0

    sub-double/2addr v7, v9

    mul-double v7, v7, v4

    iget-object v9, p0, Lcom/amap/api/maps/AMap$b;->g:Lcom/autonavi/amap/mapcore/IPoint;

    iget v9, v9, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v7, v9

    double-to-int v7, v7

    mul-double p3, p3, v2

    mul-double p1, p1, v0

    add-double/2addr p3, p1

    mul-double v4, v4, p3

    iget-object p1, p0, Lcom/amap/api/maps/AMap$b;->g:Lcom/autonavi/amap/mapcore/IPoint;

    iget p1, p1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, p1

    double-to-int p1, v4

    invoke-direct {v6, v7, p1}, Lcom/autonavi/amap/mapcore/IPoint;-><init>(II)V

    return-object v6
.end method

.method private b(DD)Lcom/amap/api/maps/model/LatLng;
    .locals 2

    .line 1821
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/amap/api/maps/AMap$b;->a(DD)Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object p1

    .line 1822
    new-instance p2, Lcom/autonavi/amap/mapcore/DPoint;

    invoke-direct {p2}, Lcom/autonavi/amap/mapcore/DPoint;-><init>()V

    .line 1823
    iget p3, p1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-long p3, p3

    iget p1, p1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-long v0, p1

    invoke-static {p3, p4, v0, v1, p2}, Lcom/autonavi/base/ae/gmap/GLMapState;->geo2LonLat(JJLcom/autonavi/amap/mapcore/DPoint;)V

    .line 1824
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide p3, p2, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v0, p2, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, p3, p4, v0, v1}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    return-object p1
.end method


# virtual methods
.method public final a()Lcom/amap/api/maps/CameraUpdate;
    .locals 10

    iget v0, p0, Lcom/amap/api/maps/AMap$b;->l:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    .line 1848
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    float-to-double v2, v0

    iget-object v0, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    float-to-double v4, v0

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/amap/api/maps/AMap$b;->b(DD)Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    iget-object v2, p0, Lcom/amap/api/maps/AMap$b;->g:Lcom/autonavi/amap/mapcore/IPoint;

    iget-object v3, p0, Lcom/amap/api/maps/AMap$b;->h:Lcom/autonavi/amap/mapcore/IPoint;

    .line 1851
    invoke-virtual {v2, v3}, Lcom/autonavi/amap/mapcore/IPoint;->distance(Lcom/autonavi/amap/mapcore/IPoint;)D

    move-result-wide v2

    double-to-long v2, v2

    iget v4, p0, Lcom/amap/api/maps/AMap$b;->j:I

    int-to-long v4, v4

    div-long/2addr v2, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Lcom/amap/api/maps/AMap$b;->a(JJ)Lcom/amap/api/maps/model/LatLng;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/maps/AMap$b;->i:Lcom/autonavi/amap/mapcore/IPoint;

    iget-object v6, p0, Lcom/amap/api/maps/AMap$b;->g:Lcom/autonavi/amap/mapcore/IPoint;

    .line 1852
    invoke-virtual {v3, v6}, Lcom/autonavi/amap/mapcore/IPoint;->distance(Lcom/autonavi/amap/mapcore/IPoint;)D

    move-result-wide v6

    double-to-long v6, v6

    iget v3, p0, Lcom/amap/api/maps/AMap$b;->k:I

    int-to-long v8, v3

    div-long/2addr v6, v8

    invoke-static {v6, v7, v4, v5}, Lcom/amap/api/maps/AMap$b;->a(JJ)Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    iget-object v4, p0, Lcom/amap/api/maps/AMap$b;->a:Lcom/amap/api/maps/AMap;

    .line 1853
    invoke-virtual {v4, v2, v3}, Lcom/amap/api/maps/AMap;->getZoomToSpanLevel(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)F

    move-result v2

    iget-wide v3, p0, Lcom/amap/api/maps/AMap$b;->d:D

    const-wide v5, 0x4066800000000000L    # 180.0

    mul-double v3, v3, v5

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v3, v5

    double-to-float v3, v3

    .line 1858
    new-instance v4, Lcom/amap/api/maps/model/CameraPosition;

    invoke-direct {v4, v0, v2, v1, v3}, Lcom/amap/api/maps/model/CameraPosition;-><init>(Lcom/amap/api/maps/model/LatLng;FFF)V

    .line 1859
    invoke-static {v4}, Lcom/amap/api/maps/CameraUpdateFactory;->newCameraPosition(Lcom/amap/api/maps/model/CameraPosition;)Lcom/amap/api/maps/CameraUpdate;

    move-result-object v0

    return-object v0

    :cond_0
    add-int/lit8 v2, v0, -0x1

    iget v3, p0, Lcom/amap/api/maps/AMap$b;->j:I

    .line 1862
    div-int/2addr v2, v3

    div-int/2addr v0, v3

    if-ge v2, v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    .line 1864
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    neg-float v0, v0

    iget v1, p0, Lcom/amap/api/maps/AMap$b;->j:I

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    mul-float v0, v0, v1

    iget-object v1, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    .line 1865
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 1863
    invoke-static {v0, v1}, Lcom/amap/api/maps/CameraUpdateFactory;->scrollBy(FF)Lcom/amap/api/maps/CameraUpdate;

    move-result-object v0

    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    .line 1867
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-static {v0, v1}, Lcom/amap/api/maps/CameraUpdateFactory;->scrollBy(FF)Lcom/amap/api/maps/CameraUpdate;

    move-result-object v0

    return-object v0
.end method

.method public final b()Landroid/graphics/Rect;
    .locals 5

    .line 1873
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    float-to-int v1, v1

    iget-object v2, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    float-to-int v2, v2

    iget-object v3, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    float-to-int v3, v3

    iget-object v4, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    float-to-int v4, v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public final c()Landroid/util/Size;
    .locals 3

    .line 1881
    new-instance v0, Landroid/util/Size;

    iget-object v1, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    iget-object v2, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    float-to-int v2, v2

    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V

    return-object v0
.end method

.method public final d()Z
    .locals 3

    iget-object v0, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    .line 1885
    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    invoke-static {v1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/SizeF;)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    .line 1886
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    .line 1887
    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/amap/api/maps/AMap$b;->b:Landroid/util/SizeF;

    invoke-static {v1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/SizeF;)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    .line 1888
    iget v1, v0, Landroid/graphics/RectF;->left:F

    neg-float v1, v1

    iget-object v2, p0, Lcom/amap/api/maps/AMap$b;->c:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    :goto_0
    iget v0, p0, Lcom/amap/api/maps/AMap$b;->l:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/amap/api/maps/AMap$b;->l:I

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public final e()Z
    .locals 3

    iget v0, p0, Lcom/amap/api/maps/AMap$b;->l:I

    iget v1, p0, Lcom/amap/api/maps/AMap$b;->j:I

    iget v2, p0, Lcom/amap/api/maps/AMap$b;->k:I

    mul-int v1, v1, v2

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_0

    return v2

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
