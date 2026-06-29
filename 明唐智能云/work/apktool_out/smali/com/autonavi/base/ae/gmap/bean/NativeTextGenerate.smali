.class public Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;
.super Ljava/lang/Object;
.source "NativeTextGenerate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;,
        Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;,
        Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;
    }
.end annotation


# static fields
.field private static volatile instance:Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;


# instance fields
.field private density:F

.field private final kTextAlignmentCenter:I

.field private final kTextAlignmentLeft:I

.field private final kTextAlignmentRight:I

.field private final kTextLayoutLeftToRight:I

.field private final kTextLayoutUpToDown:I

.field private text_paint_bitmap:Landroid/text/TextPaint;

.field private text_paint_size:Landroid/text/TextPaint;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_size:Landroid/text/TextPaint;

    .line 49
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_bitmap:Landroid/text/TextPaint;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 53
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->density:F

    const/4 v0, 0x0

    .line 56
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->kTextLayoutLeftToRight:I

    const/4 v1, 0x1

    .line 59
    iput v1, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->kTextLayoutUpToDown:I

    .line 62
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->kTextAlignmentCenter:I

    .line 65
    iput v1, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->kTextAlignmentLeft:I

    const/4 v0, 0x2

    .line 68
    iput v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->kTextAlignmentRight:I

    .line 72
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_size:Landroid/text/TextPaint;

    .line 73
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_bitmap:Landroid/text/TextPaint;

    return-void
.end method

.method public static getInstance()Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;
    .locals 2

    .line 37
    sget-object v0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->instance:Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;

    if-nez v0, :cond_1

    .line 38
    const-class v0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;

    monitor-enter v0

    .line 39
    :try_start_0
    sget-object v1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->instance:Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;

    if-nez v1, :cond_0

    .line 40
    new-instance v1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;

    invoke-direct {v1}, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;-><init>()V

    sput-object v1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->instance:Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;

    .line 42
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 44
    :cond_1
    :goto_0
    sget-object v0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->instance:Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;

    return-object v0
.end method

.method private setPaintStyle(Landroid/text/TextPaint;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;)Landroid/text/StaticLayout;
    .locals 11

    if-eqz p2, :cond_7

    if-eqz p3, :cond_7

    if-nez p4, :cond_0

    goto/16 :goto_3

    .line 90
    :cond_0
    iget v0, p4, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;->fontSize:I

    int-to-float v0, v0

    iget v1, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->density:F

    mul-float v0, v0, v1

    .line 91
    iget v1, p4, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;->fontColor:I

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 92
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 93
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, 0x1

    .line 96
    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 98
    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setFilterBitmap(Z)V

    .line 101
    iget p4, p4, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;->boldFont:I

    if-ne p4, v1, :cond_1

    sget-object p4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_1
    sget-object p4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {p1, p4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 103
    iget p4, p3, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;->textAlignment:I

    if-eqz p4, :cond_3

    const/4 v2, 0x2

    if-eq p4, v2, :cond_2

    .line 113
    sget-object p4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    goto :goto_1

    .line 109
    :cond_2
    sget-object p4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    goto :goto_1

    .line 105
    :cond_3
    sget-object p4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 123
    :goto_1
    iget-object p4, p2, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->text:Ljava/lang/String;

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    .line 124
    iget v2, p3, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;->singleLineCharaterLimit:I

    .line 125
    iget v3, p3, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;->singleLineCharaterLimit:I

    if-gt p4, v3, :cond_4

    iget v3, p3, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;->singleLineCharaterLimit:I

    rem-int v3, p4, v3

    if-eqz v3, :cond_6

    .line 126
    :cond_4
    iget p3, p3, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;->singleLineCharaterLimit:I

    div-int p3, p4, p3

    add-int/2addr p3, v1

    .line 127
    div-int v2, p4, p3

    rem-int/2addr p4, p3

    if-lez p4, :cond_5

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    :goto_2
    add-int/2addr v2, v1

    .line 131
    :cond_6
    new-instance p3, Landroid/text/StaticLayout;

    iget-object v4, p2, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->text:Ljava/lang/String;

    int-to-float p2, v2

    mul-float v0, v0, p2

    float-to-int v6, v0

    sget-object v7, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v3, p3

    move-object v5, p1

    invoke-direct/range {v3 .. v10}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    return-object p3

    :cond_7
    :goto_3
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method calculateTextBoundSize(Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;)V
    .locals 3

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_size:Landroid/text/TextPaint;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->setPaintStyle(Landroid/text/TextPaint;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;)Landroid/text/StaticLayout;

    move-result-object p2

    .line 143
    iget-object p3, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_size:Landroid/text/TextPaint;

    iget-object v0, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->text:Ljava/lang/String;

    invoke-virtual {p3, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p3

    .line 144
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_size:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    float-to-double v1, p3

    .line 145
    iput-wide v1, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->width:D

    .line 146
    iget p3, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr p3, v0

    float-to-double v0, p3

    iput-wide v0, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->height:D

    .line 148
    invoke-virtual {p2}, Landroid/text/StaticLayout;->getWidth()I

    move-result p3

    int-to-double v0, p3

    iput-wide v0, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->width:D

    .line 149
    invoke-virtual {p2}, Landroid/text/StaticLayout;->getHeight()I

    move-result p2

    int-to-double p2, p2

    iput-wide p2, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->height:D

    :cond_1
    :goto_0
    return-void
.end method

.method generateTextBitmap(Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;)V
    .locals 7

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    if-nez p3, :cond_0

    goto :goto_1

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_bitmap:Landroid/text/TextPaint;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->setPaintStyle(Landroid/text/TextPaint;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;)Landroid/text/StaticLayout;

    move-result-object v0

    .line 159
    iget-wide v1, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->width:D

    double-to-int v1, v1

    iget-wide v2, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->height:D

    double-to-int v2, v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 161
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 163
    iget v3, p2, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;->textAlignment:I

    const/4 v4, 0x0

    if-nez v3, :cond_1

    .line 165
    iget-wide v5, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->width:D

    double-to-float p2, v5

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr p2, v3

    invoke-virtual {v2, p2, v4}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_0

    .line 166
    :cond_1
    iget p2, p2, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextStyle;->textAlignment:I

    const/4 v3, 0x2

    if-ne p2, v3, :cond_2

    .line 168
    iget-wide v5, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->width:D

    double-to-float p2, v5

    invoke-virtual {v2, p2, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 170
    :cond_2
    :goto_0
    invoke-virtual {v0, v2}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 173
    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_bitmap:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v3}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 175
    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_bitmap:Landroid/text/TextPaint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p2, v3}, Landroid/text/TextPaint;->setStrokeWidth(F)V

    .line 176
    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->text_paint_bitmap:Landroid/text/TextPaint;

    iget p3, p3, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGeneratePOIStyleDesc;->fontBorderColor:I

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 177
    invoke-virtual {v0, v2}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 184
    iget-wide p2, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->width:D

    iget-wide v2, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->height:D

    mul-double p2, p2, v2

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    mul-double p2, p2, v2

    double-to-int p2, p2

    iput p2, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->dataLength:I

    .line 185
    iget p2, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->dataLength:I

    new-array p2, p2, [B

    iput-object p2, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->data:[B

    .line 186
    invoke-static {}, Lcom/amap/api/col/3l/dx;->b()I

    move-result p2

    iput p2, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->dataId:I

    .line 187
    iget-object p1, p1, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate$TextGenerateTextBitmap;->data:[B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 188
    invoke-virtual {v1, p1}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    :cond_3
    :goto_1
    return-void
.end method

.method getIconBitmap(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 200
    :cond_0
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/ab;->a:Landroid/content/Context;

    .line 202
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "map_assets"

    .line 203
    invoke-static {v1, v2, p1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssetsByPreName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p1

    .line 205
    invoke-static {p1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->uncompress([B)[B

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v1, 0x0

    .line 207
    array-length v2, p1

    .line 208
    invoke-static {p1, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 207
    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 213
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_1
    return-object v0
.end method

.method getMapStyleJsonData()[B
    .locals 2

    :try_start_0
    const-string v0, "map_custom/terrain/terrainStyle.data"

    .line 222
    sget-object v1, Lcom/amap/api/col/3l/ab;->a:Landroid/content/Context;

    .line 223
    invoke-static {v1, v0}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    .line 225
    invoke-static {v0}, Lcom/autonavi/base/amap/mapcore/FileUtil;->uncompress([B)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 228
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public setDensity(F)V
    .locals 0

    .line 82
    iput p1, p0, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->density:F

    return-void
.end method
