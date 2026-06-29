.class public Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;
.super Ljava/lang/Object;
.source "GlyphRequestParam.java"


# instance fields
.field public drawingMode:I

.field public fGlyphMetrics:Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;

.field public font:Lcom/autonavi/base/ae/gmap/glyph/Font;

.field public isEmoji:I

.field public isSDF:I

.field public languageArr:Ljava/lang/String;

.field public strBuffer:Ljava/lang/String;

.field public strokeWidth:F


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 15
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->strBuffer:Ljava/lang/String;

    const/4 v1, 0x0

    .line 16
    iput-object v1, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->font:Lcom/autonavi/base/ae/gmap/glyph/Font;

    const/4 v2, 0x0

    .line 17
    iput v2, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->drawingMode:I

    const/4 v3, 0x0

    .line 18
    iput v3, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->strokeWidth:F

    .line 19
    iput-object v1, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->fGlyphMetrics:Lcom/autonavi/base/ae/gmap/glyph/GlyphMetrics;

    .line 20
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->languageArr:Ljava/lang/String;

    .line 21
    iput v2, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->isEmoji:I

    .line 22
    iput v2, p0, Lcom/autonavi/base/ae/gmap/glyph/GlyphRequestParam;->isSDF:I

    return-void
.end method
