.class public Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;
.super Ljava/lang/Object;
.source "GlyphLoader.java"


# static fields
.field private static FontFaceMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 457
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->FontFaceMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createGlyphLoader()J
    .locals 2

    .line 564
    invoke-static {}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->nativeCreateGlyphLoader()J

    move-result-wide v0

    return-wide v0
.end method

.method private static decodeUnicode(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 450
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 453
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 454
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static decodeUnicode(S)Ljava/lang/String;
    .locals 1

    .line 441
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    int-to-char p0, p0

    .line 444
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 445
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static destroyGlyphLoader(J)V
    .locals 0

    .line 568
    invoke-static {p0, p1}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->nativeDestroyGlyphLoader(J)V

    return-void
.end method

.method private static genFontMetricsParam([B)Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;
    .locals 5

    .line 278
    new-instance v0, Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;

    invoke-direct {v0}, Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;-><init>()V

    const/4 v1, 0x0

    .line 282
    invoke-static {p0, v1}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3a83126f    # 0.001f

    mul-float v1, v1, v2

    .line 284
    iput v1, v0, Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;->fFontSize:F

    const/4 v1, 0x4

    .line 285
    invoke-static {p0, v1}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    iput v2, v0, Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;->nFontStyleCode:I

    const/16 v2, 0x8

    .line 288
    invoke-static {p0, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    const/4 v3, 0x1

    const/16 v4, 0xc

    if-ne v3, v2, :cond_0

    .line 291
    invoke-static {p0, v4}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    .line 293
    new-instance v3, Ljava/lang/String;

    const/16 v4, 0x10

    invoke-direct {v3, p0, v4, v2}, Ljava/lang/String;-><init>([BII)V

    iput-object v3, v0, Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;->strName:Ljava/lang/String;

    add-int/2addr v4, v2

    .line 297
    :cond_0
    invoke-static {p0, v4}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    add-int/2addr v4, v1

    .line 299
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p0, v4, v2}, Ljava/lang/String;-><init>([BII)V

    iput-object v1, v0, Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;->languageArr:Ljava/lang/String;

    return-object v0
.end method

.method private static genGlyphRequestParam([B)Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;
    .locals 7

    .line 202
    new-instance v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;

    invoke-direct {v0}, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;-><init>()V

    const/4 v1, 0x0

    .line 206
    invoke-static {p0, v1}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v1

    .line 209
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x4

    invoke-direct {v2, p0, v3, v1}, Ljava/lang/String;-><init>([BII)V

    iput-object v2, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->strBuffer:Ljava/lang/String;

    add-int/lit8 v2, v1, 0x4

    .line 211
    new-instance v3, Lcom/autonavi/base/ae/gmap/glyph/Font;

    invoke-direct {v3}, Lcom/autonavi/base/ae/gmap/glyph/Font;-><init>()V

    .line 212
    invoke-static {p0, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    iput v2, v3, Lcom/autonavi/base/ae/gmap/glyph/Font;->nFontStyleCode:I

    add-int/lit8 v2, v1, 0x8

    .line 214
    invoke-static {p0, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    iput v2, v3, Lcom/autonavi/base/ae/gmap/glyph/Font;->nFontSize:I

    add-int/lit8 v2, v1, 0xc

    .line 217
    invoke-static {p0, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    add-int/lit8 v1, v1, 0x10

    .line 219
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p0, v1, v2}, Ljava/lang/String;-><init>([BII)V

    iput-object v4, v3, Lcom/autonavi/base/ae/gmap/glyph/Font;->strName:Ljava/lang/String;

    add-int/2addr v1, v2

    .line 221
    new-instance v2, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;

    invoke-direct {v2}, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;-><init>()V

    .line 222
    invoke-static {p0, v1}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v4

    add-int/lit8 v5, v1, 0x4

    int-to-float v4, v4

    const v6, 0x3a83126f    # 0.001f

    mul-float v4, v4, v6

    .line 224
    iput v4, v2, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fAscent:F

    .line 225
    invoke-static {p0, v5}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v4

    add-int/lit8 v5, v1, 0x8

    int-to-float v4, v4

    mul-float v4, v4, v6

    .line 227
    iput v4, v2, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fDescent:F

    .line 228
    invoke-static {p0, v5}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v4

    add-int/lit8 v5, v1, 0xc

    int-to-float v4, v4

    mul-float v4, v4, v6

    .line 230
    iput v4, v2, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fLeading:F

    .line 231
    invoke-static {p0, v5}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v4

    add-int/lit8 v5, v1, 0x10

    int-to-float v4, v4

    mul-float v4, v4, v6

    .line 233
    iput v4, v2, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fHeight:F

    .line 234
    iput-object v2, v3, Lcom/autonavi/base/ae/gmap/glyph/Font;->fontMetrics:Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;

    .line 235
    iput-object v3, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->font:Lcom/autonavi/base/ae/gmap/glyph/Font;

    .line 237
    invoke-static {p0, v5}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    iput v2, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->drawingMode:I

    add-int/lit8 v2, v1, 0x14

    .line 239
    invoke-static {p0, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    add-int/lit8 v3, v1, 0x18

    int-to-float v2, v2

    mul-float v2, v2, v6

    .line 241
    iput v2, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->strokeWidth:F

    .line 242
    invoke-static {p0, v3}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    add-int/lit8 v3, v1, 0x1c

    .line 244
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p0, v3, v2}, Ljava/lang/String;-><init>([BII)V

    iput-object v4, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->languageArr:Ljava/lang/String;

    .line 246
    invoke-static {p0, v3}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    iput v2, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->isEmoji:I

    add-int/lit8 v2, v1, 0x20

    .line 249
    invoke-static {p0, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    iput v2, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->isSDF:I

    add-int/lit8 v2, v1, 0x24

    .line 252
    invoke-static {p0, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    add-int/lit8 v3, v1, 0x28

    const/4 v4, 0x1

    if-ne v4, v2, :cond_0

    .line 255
    new-instance v2, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;

    invoke-direct {v2}, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;-><init>()V

    .line 257
    invoke-static {p0, v3}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v3

    iput v3, v2, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->nWidth:I

    add-int/lit8 v3, v1, 0x2c

    .line 259
    invoke-static {p0, v3}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v3

    iput v3, v2, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->nHeight:I

    add-int/lit8 v3, v1, 0x30

    .line 261
    invoke-static {p0, v3}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v3

    add-int/lit8 v4, v1, 0x34

    int-to-float v3, v3

    mul-float v3, v3, v6

    .line 263
    iput v3, v2, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->fLeft:F

    .line 264
    invoke-static {p0, v4}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v3

    add-int/lit8 v1, v1, 0x38

    int-to-float v3, v3

    mul-float v3, v3, v6

    .line 266
    iput v3, v2, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->fTop:F

    .line 267
    invoke-static {p0, v1}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result p0

    int-to-float p0, p0

    mul-float p0, p0, v6

    .line 268
    iput p0, v2, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->fAdvance:F

    .line 270
    iput-object v2, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->fGlyphMetrics:Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;

    :cond_0
    return-object v0
.end method

.method private static getFontMetrics([B)Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;
    .locals 4

    .line 419
    invoke-static {p0}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->genFontMetricsParam([B)Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;

    move-result-object p0

    .line 421
    new-instance v0, Lcom/autonavi/base/ae/gmap/glyph/FontStyle;

    iget v1, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;->nFontStyleCode:I

    invoke-direct {v0, v1}, Lcom/autonavi/base/ae/gmap/glyph/FontStyle;-><init>(I)V

    .line 424
    iget v1, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;->fFontSize:F

    iget-object p0, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetricsRequestParam;->strName:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, p0, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->newTextPaint(Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZF)Landroid/text/TextPaint;

    move-result-object p0

    .line 425
    invoke-virtual {p0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 426
    new-instance v1, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;

    invoke-direct {v1}, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;-><init>()V

    const/4 v2, 0x1

    .line 428
    iput-boolean v2, v1, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->bSuccess:Z

    .line 429
    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iput v2, v1, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fAscent:F

    .line 430
    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iput v2, v1, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fDescent:F

    .line 431
    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->leading:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iput v2, v1, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fLeading:F

    .line 432
    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    add-float/2addr v2, v0

    iput v2, v1, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fHeight:F

    const/4 v0, 0x0

    .line 434
    invoke-virtual {p0, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-object v1
.end method

.method private static getGlyphMetrics([B)Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;
    .locals 9

    .line 306
    invoke-static {p0}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->genGlyphRequestParam([B)Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;

    move-result-object p0

    .line 308
    new-instance v1, Lcom/autonavi/base/ae/gmap/glyph/FontStyle;

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->font:Lcom/autonavi/base/ae/gmap/glyph/Font;

    iget v0, v0, Lcom/autonavi/base/ae/gmap/glyph/Font;->nFontStyleCode:I

    invoke-direct {v1, v0}, Lcom/autonavi/base/ae/gmap/glyph/FontStyle;-><init>(I)V

    .line 310
    iget v0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->drawingMode:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 313
    :goto_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->strBuffer:Ljava/lang/String;

    iget-object v5, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->font:Lcom/autonavi/base/ae/gmap/glyph/Font;

    iget v5, v5, Lcom/autonavi/base/ae/gmap/glyph/Font;->nFontSize:I

    int-to-float v5, v5

    iget-object v6, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->font:Lcom/autonavi/base/ae/gmap/glyph/Font;

    iget-object v6, v6, Lcom/autonavi/base/ae/gmap/glyph/Font;->strName:Ljava/lang/String;

    iget v7, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->strokeWidth:F

    iget v8, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->isEmoji:I

    if-lez v8, :cond_1

    const/4 v8, 0x1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    :goto_1
    iget p0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->isSDF:I

    if-lez p0, :cond_2

    const/4 p0, 0x1

    goto :goto_2

    :cond_2
    const/4 p0, 0x0

    :goto_2
    move v2, v5

    move-object v3, v6

    move v5, v7

    move v6, v8

    move v7, p0

    invoke-static/range {v0 .. v7}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->loadGlyphMetrics(Ljava/lang/String;Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZFZZ)Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;

    move-result-object p0

    return-object p0
.end method

.method private static getGlyphRaster([B)Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;
    .locals 9

    .line 324
    invoke-static {p0}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->genGlyphRequestParam([B)Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;

    move-result-object p0

    .line 326
    new-instance v1, Lcom/autonavi/base/ae/gmap/glyph/FontStyle;

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->font:Lcom/autonavi/base/ae/gmap/glyph/Font;

    iget v0, v0, Lcom/autonavi/base/ae/gmap/glyph/Font;->nFontStyleCode:I

    invoke-direct {v1, v0}, Lcom/autonavi/base/ae/gmap/glyph/FontStyle;-><init>(I)V

    .line 328
    iget v0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->drawingMode:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 332
    :goto_0
    iget v0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->drawingMode:I

    const/4 v5, 0x3

    if-ne v0, v5, :cond_1

    .line 334
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->strBuffer:Ljava/lang/String;

    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->font:Lcom/autonavi/base/ae/gmap/glyph/Font;

    iget v2, v2, Lcom/autonavi/base/ae/gmap/glyph/Font;->nFontSize:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->font:Lcom/autonavi/base/ae/gmap/glyph/Font;

    iget-object v3, v3, Lcom/autonavi/base/ae/gmap/glyph/Font;->strName:Ljava/lang/String;

    iget p0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->strokeWidth:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v5, v5, p0

    invoke-static/range {v0 .. v5}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->loadPathRaster(Ljava/lang/String;Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZF)Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;

    move-result-object p0

    return-object p0

    .line 338
    :cond_1
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->strBuffer:Ljava/lang/String;

    iget-object v5, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->font:Lcom/autonavi/base/ae/gmap/glyph/Font;

    iget v5, v5, Lcom/autonavi/base/ae/gmap/glyph/Font;->nFontSize:I

    int-to-float v5, v5

    iget-object v6, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->font:Lcom/autonavi/base/ae/gmap/glyph/Font;

    iget-object v6, v6, Lcom/autonavi/base/ae/gmap/glyph/Font;->strName:Ljava/lang/String;

    iget v7, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->strokeWidth:F

    iget v8, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->isEmoji:I

    if-lez v8, :cond_2

    const/4 v8, 0x1

    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    :goto_1
    iget p0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->isSDF:I

    if-lez p0, :cond_3

    const/4 p0, 0x1

    goto :goto_2

    :cond_3
    const/4 p0, 0x0

    :goto_2
    move v2, v5

    move-object v3, v6

    move v5, v7

    move v6, v8

    move v7, p0

    invoke-static/range {v0 .. v7}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->loadGlyphRaster(Ljava/lang/String;Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZFZZ)Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;

    move-result-object p0

    return-object p0
.end method

.method private static loadGlyphMetrics(Ljava/lang/String;Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZFZZ)Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;
    .locals 4

    .line 39
    new-instance p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;

    invoke-direct {p7}, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;-><init>()V

    if-nez p1, :cond_0

    return-object p7

    .line 44
    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p7

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p6, :cond_4

    .line 50
    :try_start_0
    invoke-static {p1, p2, p3, p4, p5}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->newTextPaint(Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZF)Landroid/text/TextPaint;

    move-result-object p1

    .line 51
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    .line 52
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p1, p0, v2, p3, p2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 54
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p3

    if-nez p3, :cond_2

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p3

    if-nez p3, :cond_2

    const-string p3, " "

    .line 55
    invoke-virtual {p1, p3, v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;II)F

    move-result p3

    .line 56
    invoke-virtual {p1}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p6

    iget p6, p6, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {p6}, Ljava/lang/Math;->abs(F)F

    move-result p6

    invoke-virtual {p1}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr p6, v3

    .line 57
    iput v2, p2, Landroid/graphics/Rect;->top:I

    .line 58
    iput v2, p2, Landroid/graphics/Rect;->left:I

    float-to-int p3, p3

    .line 59
    iput p3, p2, Landroid/graphics/Rect;->right:I

    float-to-int p3, p6

    .line 60
    iput p3, p2, Landroid/graphics/Rect;->bottom:I

    :cond_2
    if-eqz p4, :cond_3

    cmpl-float p3, p5, v0

    if-lez p3, :cond_3

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p5, p3

    .line 65
    iget p3, p2, Landroid/graphics/Rect;->top:I

    int-to-float p3, p3

    sub-float/2addr p3, p5

    float-to-int p3, p3

    iput p3, p2, Landroid/graphics/Rect;->top:I

    .line 66
    iget p3, p2, Landroid/graphics/Rect;->left:I

    int-to-float p3, p3

    sub-float/2addr p3, p5

    float-to-int p3, p3

    iput p3, p2, Landroid/graphics/Rect;->left:I

    .line 67
    iget p3, p2, Landroid/graphics/Rect;->right:I

    int-to-float p3, p3

    add-float/2addr p3, p5

    float-to-int p3, p3

    iput p3, p2, Landroid/graphics/Rect;->right:I

    .line 68
    iget p3, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float p3, p3

    add-float/2addr p3, p5

    float-to-int p3, p3

    iput p3, p2, Landroid/graphics/Rect;->bottom:I

    .line 71
    :cond_3
    iput-boolean v1, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->bSuccess:Z

    .line 72
    iget p3, p2, Landroid/graphics/Rect;->left:I

    int-to-float p3, p3

    iput p3, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->fLeft:F

    .line 73
    invoke-virtual {p1}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    iget p4, p2, Landroid/graphics/Rect;->top:I

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result p4

    int-to-float p4, p4

    sub-float/2addr p3, p4

    iput p3, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->fTop:F

    .line 74
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p3

    iput p3, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->nWidth:I

    .line 75
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    iput p2, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->nHeight:I

    .line 76
    invoke-virtual {p1, p0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p0

    iput p0, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->fAdvance:F

    const/4 p0, 0x0

    .line 77
    invoke-virtual {p1, p0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    goto :goto_0

    .line 79
    :cond_4
    iput-boolean v1, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->bSuccess:Z

    .line 80
    iput v0, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->fLeft:F

    .line 81
    iput v0, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->fTop:F

    float-to-int p0, p2

    .line 82
    iput p0, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->nWidth:I

    .line 83
    iput p0, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->nHeight:I

    .line 84
    iput p2, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->fAdvance:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 88
    :catch_0
    iput-boolean v2, p7, Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;->bSuccess:Z

    :goto_0
    return-object p7
.end method

.method private static loadGlyphRaster(Ljava/lang/String;Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZFZZ)Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;
    .locals 8

    .line 102
    new-instance v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;

    invoke-direct {v0}, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;-><init>()V

    if-nez p1, :cond_0

    return-object v0

    .line 107
    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 113
    :try_start_0
    sget-object v3, Lcom/amap/api/col/3sl/ac;->a:Landroid/content/Context;

    if-eqz v3, :cond_2

    .line 115
    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "accessibility"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityManager;

    const-string v4, "android.view.accessibility.AccessibilityManager"

    const-string v5, "isHighTextContrastEnabled"

    .line 117
    invoke-static {v4, v3, v5, v1}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invoke(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    .line 118
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    .line 121
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "highText exception:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "HighText"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 v3, 0x0

    .line 125
    :goto_0
    :try_start_1
    invoke-static {p1, p2, p3, p4, p5}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->newTextPaint(Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZF)Landroid/text/TextPaint;

    move-result-object p1

    .line 126
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    .line 127
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p1, p0, v2, p3, p2}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 129
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p3

    const/4 v4, 0x1

    if-nez p3, :cond_3

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p3

    if-nez p3, :cond_3

    const-string p3, " "

    .line 130
    invoke-virtual {p1, p3, v2, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;II)F

    move-result p3

    .line 131
    invoke-virtual {p1}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-virtual {p1}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Paint$FontMetrics;->descent:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    add-float/2addr v5, v6

    float-to-int p3, p3

    .line 132
    iput p3, p2, Landroid/graphics/Rect;->right:I

    float-to-int p3, v5

    .line 133
    iput p3, p2, Landroid/graphics/Rect;->bottom:I

    .line 134
    iput v2, p2, Landroid/graphics/Rect;->left:I

    .line 135
    iput v2, p2, Landroid/graphics/Rect;->top:I

    :cond_3
    if-eqz p4, :cond_4

    const/4 p3, 0x0

    cmpl-float p3, p5, p3

    if-lez p3, :cond_4

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p5, p3

    .line 140
    iget p3, p2, Landroid/graphics/Rect;->top:I

    int-to-float p3, p3

    sub-float/2addr p3, p5

    float-to-int p3, p3

    iput p3, p2, Landroid/graphics/Rect;->top:I

    .line 141
    iget p3, p2, Landroid/graphics/Rect;->left:I

    int-to-float p3, p3

    sub-float/2addr p3, p5

    float-to-int p3, p3

    iput p3, p2, Landroid/graphics/Rect;->left:I

    .line 142
    iget p3, p2, Landroid/graphics/Rect;->right:I

    int-to-float p3, p3

    add-float/2addr p3, p5

    float-to-int p3, p3

    iput p3, p2, Landroid/graphics/Rect;->right:I

    .line 143
    iget p3, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float p3, p3

    add-float/2addr p3, p5

    float-to-int p3, p3

    iput p3, p2, Landroid/graphics/Rect;->bottom:I

    .line 146
    :cond_4
    invoke-virtual {p2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_c

    .line 148
    sget-object p3, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    if-nez p6, :cond_6

    if-eqz v3, :cond_5

    goto :goto_1

    :cond_5
    const/4 p4, 0x1

    goto :goto_2

    .line 150
    :cond_6
    :goto_1
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 p4, 0x4

    :goto_2
    if-eqz p7, :cond_7

    const/4 p5, 0x3

    goto :goto_3

    :cond_7
    const/4 p5, 0x0

    .line 157
    :goto_3
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p7

    mul-int/lit8 v5, p5, 0x2

    add-int/2addr p7, v5

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v6

    add-int/2addr v6, v5

    invoke-static {p7, v6, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 159
    new-instance p7, Landroid/graphics/Canvas;

    invoke-direct {p7, p3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 160
    iget v6, p2, Landroid/graphics/Rect;->left:I

    rsub-int/lit8 v6, v6, 0x0

    add-int/2addr v6, p5

    int-to-float v6, v6

    .line 161
    iget v7, p2, Landroid/graphics/Rect;->top:I

    rsub-int/lit8 v7, v7, 0x0

    add-int/2addr v7, p5

    int-to-float p5, v7

    .line 162
    invoke-virtual {p7, p0, v6, p5, p1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 163
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p0

    add-int/2addr p0, v5

    .line 164
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    add-int/2addr p2, v5

    mul-int p5, p0, p2

    mul-int p7, p5, p4

    .line 165
    new-array p7, p7, [B

    .line 166
    invoke-static {p7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 167
    invoke-virtual {p3, v5}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    if-eqz v3, :cond_a

    .line 169
    new-array p5, p5, [B

    const/4 v3, 0x0

    :goto_4
    if-ge v3, p2, :cond_9

    const/4 v5, 0x0

    :goto_5
    mul-int v6, p0, p4

    if-ge v5, v6, :cond_8

    .line 172
    div-int v6, v5, p4

    mul-int v7, v3, p0

    add-int/2addr v6, v7

    mul-int v7, v7, p4

    add-int/2addr v7, v5

    aget-byte v7, p7, v7

    aput-byte v7, p5, v6

    add-int/2addr v5, p4

    goto :goto_5

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_9
    move-object p7, p5

    .line 178
    :cond_a
    iput p0, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapWidth:I

    .line 179
    iput p2, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapHeight:I

    if-eqz p6, :cond_b

    .line 181
    iput v4, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapPixelMode:I

    goto :goto_6

    .line 183
    :cond_b
    iput v2, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapPixelMode:I

    :goto_6
    array-length p0, p7

    .line 186
    iput p0, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapSize:I

    .line 187
    iput-object p7, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapBuffer:[B

    .line 188
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->recycle()V

    .line 189
    iput-boolean v4, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bSuccess:Z

    .line 192
    :cond_c
    invoke-virtual {p1, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_7

    .line 195
    :catch_0
    iput-boolean v2, v0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bSuccess:Z

    :goto_7
    return-object v0
.end method

.method public static loadPathRaster(Ljava/lang/String;Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZF)Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;
    .locals 15

    move-object v1, p0

    move-object/from16 v0, p1

    .line 349
    new-instance v7, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;

    invoke-direct {v7}, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;-><init>()V

    if-nez v0, :cond_0

    return-object v7

    .line 354
    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v7

    :cond_1
    const/4 v2, 0x0

    const/4 v8, 0x0

    move/from16 v3, p2

    move-object/from16 v4, p3

    .line 359
    :try_start_0
    invoke-static {v0, v3, v4, v8, v2}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->newTextPaint(Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZF)Landroid/text/TextPaint;

    move-result-object v9

    .line 360
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 361
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v9, p0, v8, v6, v5}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 363
    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v10

    sget-object v11, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v10, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 365
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 366
    iget v6, v5, Landroid/graphics/Rect;->left:I

    rsub-int/lit8 v6, v6, 0x0

    int-to-float v6, v6

    .line 367
    iget v5, v5, Landroid/graphics/Rect;->top:I

    rsub-int/lit8 v5, v5, 0x0

    int-to-float v5, v5

    .line 368
    invoke-virtual {v10, p0, v6, v5, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 370
    invoke-static/range {p1 .. p5}, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->newTextPaint(Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZF)Landroid/text/TextPaint;

    move-result-object v10

    .line 371
    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11}, Landroid/graphics/Rect;-><init>()V

    .line 372
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v10, p0, v8, v0, v11}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    if-eqz p4, :cond_2

    cmpl-float v0, p5, v2

    if-lez v0, :cond_2

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v0, v0, p5

    .line 376
    iget v2, v11, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    sub-float/2addr v2, v0

    float-to-int v2, v2

    iput v2, v11, Landroid/graphics/Rect;->top:I

    .line 377
    iget v2, v11, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    sub-float/2addr v2, v0

    float-to-int v2, v2

    iput v2, v11, Landroid/graphics/Rect;->left:I

    .line 378
    iget v2, v11, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    add-float/2addr v2, v0

    float-to-int v2, v2

    iput v2, v11, Landroid/graphics/Rect;->right:I

    .line 379
    iget v2, v11, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    add-float/2addr v2, v0

    float-to-int v0, v2

    iput v0, v11, Landroid/graphics/Rect;->bottom:I

    .line 382
    :cond_2
    invoke-virtual {v11}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 383
    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 385
    new-instance v13, Landroid/graphics/Canvas;

    invoke-direct {v13, v12}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 386
    iget v0, v11, Landroid/graphics/Rect;->left:I

    rsub-int/lit8 v0, v0, 0x0

    int-to-float v4, v0

    .line 387
    iget v0, v11, Landroid/graphics/Rect;->top:I

    rsub-int/lit8 v0, v0, 0x0

    int-to-float v5, v0

    .line 389
    new-instance v14, Landroid/graphics/Path;

    invoke-direct {v14}, Landroid/graphics/Path;-><init>()V

    const/4 v2, 0x0

    .line 390
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    move-object v0, v9

    move-object v1, p0

    move-object v6, v14

    invoke-virtual/range {v0 .. v6}, Landroid/text/TextPaint;->getTextPath(Ljava/lang/String;IIFFLandroid/graphics/Path;)V

    .line 392
    invoke-virtual {v13, v14, v10}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 394
    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v1

    mul-int v0, v0, v1

    new-array v1, v0, [B

    .line 395
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 397
    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v3

    iput v3, v7, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapWidth:I

    .line 398
    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v3

    iput v3, v7, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapHeight:I

    .line 399
    iput v8, v7, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapPixelMode:I

    .line 400
    iput v0, v7, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapSize:I

    .line 402
    invoke-virtual {v12, v2}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 403
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V

    .line 404
    iput-object v1, v7, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bitmapBuffer:[B

    const/4 v0, 0x1

    .line 405
    iput-boolean v0, v7, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bSuccess:Z

    :cond_3
    const/4 v0, 0x0

    .line 408
    invoke-virtual {v9, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 409
    invoke-virtual {v10, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 412
    :catch_0
    iput-boolean v8, v7, Lcom/autonavi/base/ae/gmap/glyph/GlyphRaster;->bSuccess:Z

    :goto_0
    return-object v7
.end method

.method private static native nativeCreateGlyphLoader()J
.end method

.method private static native nativeDestroyGlyphLoader(J)V
.end method

.method private static newTextPaint(Lcom/autonavi/base/ae/gmap/glyph/FontStyle;FLjava/lang/String;ZF)Landroid/text/TextPaint;
    .locals 2

    .line 459
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, -0x1

    .line 463
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v1, 0x1

    .line 464
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 465
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFilterBitmap(Z)V

    .line 467
    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 468
    sget-object p1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    if-eqz p3, :cond_1

    .line 470
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 471
    invoke-virtual {v0, p4}, Landroid/text/TextPaint;->setStrokeWidth(F)V

    goto :goto_0

    .line 473
    :cond_1
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 477
    :goto_0
    invoke-virtual {p0}, Lcom/autonavi/base/ae/gmap/glyph/FontStyle;->getSlant()I

    move-result p1

    const/4 p3, 0x2

    const/4 p4, 0x0

    if-eqz p1, :cond_3

    if-eq p1, v1, :cond_2

    if-eq p1, p3, :cond_2

    goto :goto_1

    :cond_2
    const/4 p1, 0x1

    goto :goto_2

    :cond_3
    :goto_1
    const/4 p1, 0x0

    .line 492
    :goto_2
    invoke-virtual {p0}, Lcom/autonavi/base/ae/gmap/glyph/FontStyle;->getWeight()I

    move-result p0

    sparse-switch p0, :sswitch_data_0

    goto :goto_3

    :sswitch_0
    const/4 p0, 0x1

    goto :goto_4

    :goto_3
    :sswitch_1
    const/4 p0, 0x0

    :goto_4
    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    .line 521
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    goto :goto_5

    :cond_4
    if-eqz p0, :cond_5

    .line 524
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    goto :goto_5

    :cond_5
    if-eqz p1, :cond_6

    goto :goto_6

    :cond_6
    :goto_5
    const/4 p3, 0x0

    :goto_6
    :try_start_0
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 p1, 0x17

    if-lt p0, p1, :cond_7

    const/4 v1, 0x0

    goto :goto_7

    :catch_0
    nop

    .line 539
    :cond_7
    :goto_7
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_a

    if-eqz v1, :cond_8

    goto :goto_8

    :cond_8
    :try_start_1
    sget-object p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->FontFaceMap:Ljava/util/Map;

    .line 543
    monitor-enter p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    sget-object p1, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->FontFaceMap:Ljava/util/Map;

    .line 544
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Typeface;

    if-nez p1, :cond_9

    .line 546
    invoke-static {p2}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    sget-object p4, Lcom/autonavi/base/ae/gmap/glyph/GlyphLoader;->FontFaceMap:Ljava/util/Map;

    .line 547
    invoke-interface {p4, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    :cond_9
    monitor-exit p0

    goto :goto_9

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 551
    :catch_1
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, p3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_9

    .line 540
    :cond_a
    :goto_8
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, p3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    .line 554
    :goto_9
    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0x64 -> :sswitch_1
        0xc8 -> :sswitch_1
        0x12c -> :sswitch_1
        0x190 -> :sswitch_1
        0x1f4 -> :sswitch_0
        0x258 -> :sswitch_0
        0x2bc -> :sswitch_0
        0x320 -> :sswitch_0
        0x384 -> :sswitch_0
        0x3e8 -> :sswitch_0
    .end sparse-switch
.end method
