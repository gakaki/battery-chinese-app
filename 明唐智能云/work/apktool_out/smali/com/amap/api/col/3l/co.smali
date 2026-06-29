.class public final Lcom/amap/api/col/3l/co;
.super Ljava/lang/Object;
.source "OverlayFormatter.java"


# static fields
.field private static a:Landroid/graphics/Paint;

.field private static b:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    .line 21
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/co;->b:Landroid/graphics/Rect;

    return-void
.end method

.method public static a(IZ)F
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    if-eq p0, p1, :cond_0

    const/4 p1, 0x2

    if-eq p0, p1, :cond_1

    const/4 p1, 0x4

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0

    :cond_2
    const/16 p1, 0x8

    if-eq p0, p1, :cond_3

    const/16 p1, 0x10

    if-eq p0, p1, :cond_4

    const/16 p1, 0x20

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :cond_4
    :goto_1
    return v0
.end method

.method public static a(Lcom/amap/api/maps/model/TextOptions;)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 28
    :cond_0
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    .line 29
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 30
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->isVisible()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    .line 31
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getZIndex()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->zIndex(F)Lcom/amap/api/maps/model/MarkerOptions;

    .line 32
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getRotate()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->rotateAngle(F)Lcom/amap/api/maps/model/MarkerOptions;

    .line 33
    invoke-static {p0}, Lcom/amap/api/col/3l/co;->b(Lcom/amap/api/maps/model/TextOptions;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 35
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getAlignX()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/co;->a(IZ)F

    move-result v1

    .line 36
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getAlignY()I

    move-result p0

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/amap/api/col/3l/co;->a(IZ)F

    move-result p0

    .line 34
    invoke-virtual {v0, v1, p0}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    return-object v0
.end method

.method public static b(Lcom/amap/api/maps/model/TextOptions;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 7

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 84
    :cond_0
    sget-object v0, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 85
    sget-object v0, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    .line 87
    sget-object v0, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 88
    sget-object v0, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 89
    sget-object v0, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 90
    sget-object v0, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getFontSize()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 91
    sget-object v0, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 92
    sget-object v0, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getFontColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    sget-object v0, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 94
    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    int-to-float v2, v1

    .line 95
    iget v3, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    sub-float/2addr v2, v3

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr v2, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v2, v0

    float-to-int v0, v2

    .line 96
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getText()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 97
    sget-object v2, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getText()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    sget-object v6, Lcom/amap/api/col/3l/co;->b:Landroid/graphics/Rect;

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 99
    :cond_1
    sget-object v2, Lcom/amap/api/col/3l/co;->b:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    add-int/lit8 v2, v2, 0x6

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 102
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 103
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getBackgroundColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 104
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getText()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 105
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TextOptions;->getText()Ljava/lang/String;

    move-result-object p0

    sget-object v3, Lcom/amap/api/col/3l/co;->b:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    add-int/lit8 v3, v3, 0x3

    int-to-float v3, v3

    int-to-float v0, v0

    sget-object v4, Lcom/amap/api/col/3l/co;->a:Landroid/graphics/Paint;

    invoke-virtual {v2, p0, v3, v0, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 107
    :cond_2
    invoke-static {v1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p0

    return-object p0
.end method
