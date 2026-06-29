.class public Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;
.super Lcom/bumptech/glide/load/resource/bitmap/BitmapTransformation;
.source "RoundedCornersTransformation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/transformation/RoundedCornersTransformation$ScaleType;
    }
.end annotation


# static fields
.field public static final CENTER_CROP:I = 0x2

.field public static final CENTER_INSIDE:I = 0x3

.field public static final CORNER_ALL:I = 0xf

.field public static final CORNER_BOTTOM:I = 0xc

.field public static final CORNER_BOTTOM_LEFT:I = 0x4

.field public static final CORNER_BOTTOM_RIGHT:I = 0x8

.field public static final CORNER_LEFT:I = 0x5

.field public static final CORNER_NONE:I = 0x0

.field public static final CORNER_RIGHT:I = 0xa

.field public static final CORNER_TOP:I = 0x3

.field public static final CORNER_TOP_LEFT:I = 0x1

.field public static final CORNER_TOP_RIGHT:I = 0x2

.field public static final FIT_CENTER:I = 0x1

.field private static final ID:Ljava/lang/String; = "jp.wasabeef.glide.transformations.RoundedCornersTransformation.1"

.field private static final VERSION:I = 0x1


# instance fields
.field private cornerType:I

.field private diameter:F

.field private margin:F

.field private radius:F

.field private scaleType:I


# direct methods
.method public constructor <init>(II)V
    .locals 2

    const/16 v0, 0xf

    const/4 v1, 0x1

    .line 55
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;-><init>(IIII)V

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 1

    .line 58
    invoke-direct {p0}, Lcom/bumptech/glide/load/resource/bitmap/BitmapTransformation;-><init>()V

    .line 59
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float v0, v0, p1

    iput v0, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    const/high16 p1, 0x40000000    # 2.0f

    mul-float v0, v0, p1

    .line 60
    iput v0, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->diameter:F

    .line 61
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    int-to-float p2, p2

    mul-float p1, p1, p2

    iput p1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->margin:F

    .line 62
    iput p3, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->cornerType:I

    .line 63
    iput p4, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->scaleType:I

    return-void
.end method

.method private static clipBottomLeft(Landroid/graphics/Canvas;Landroid/graphics/Paint;FF)V
    .locals 3

    .line 138
    new-instance v0, Landroid/graphics/RectF;

    sub-float v1, p3, p2

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1, p2, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 139
    invoke-virtual {p0, v0, p1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static clipBottomRight(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V
    .locals 2

    .line 143
    new-instance v0, Landroid/graphics/RectF;

    sub-float v1, p3, p2

    sub-float p2, p4, p2

    invoke-direct {v0, v1, p2, p3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 144
    invoke-virtual {p0, v0, p1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static clipTopLeft(Landroid/graphics/Canvas;Landroid/graphics/Paint;F)V
    .locals 2

    .line 128
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p2, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 129
    invoke-virtual {p0, v0, p1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static clipTopRight(Landroid/graphics/Canvas;Landroid/graphics/Paint;FF)V
    .locals 3

    .line 133
    new-instance v0, Landroid/graphics/RectF;

    sub-float v1, p3, p2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p3, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 134
    invoke-virtual {p0, v0, p1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawRoundRect(Landroid/graphics/Canvas;Landroid/graphics/Paint;FF)V
    .locals 2

    .line 106
    iget v0, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->margin:F

    sub-float/2addr p3, v0

    sub-float/2addr p4, v0

    .line 109
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->margin:F

    invoke-direct {v0, v1, v1, p3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    invoke-virtual {p1, v0, v1, v1, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 112
    iget v0, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->cornerType:I

    xor-int/lit8 v0, v0, 0xf

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    .line 114
    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    invoke-static {p1, p2, v1}, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->clipTopLeft(Landroid/graphics/Canvas;Landroid/graphics/Paint;F)V

    :cond_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    .line 117
    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    invoke-static {p1, p2, v1, p3}, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->clipTopRight(Landroid/graphics/Canvas;Landroid/graphics/Paint;FF)V

    :cond_1
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_2

    .line 120
    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    invoke-static {p1, p2, v1, p4}, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->clipBottomLeft(Landroid/graphics/Canvas;Landroid/graphics/Paint;FF)V

    :cond_2
    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_3

    .line 123
    iget v0, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    invoke-static {p1, p2, v0, p3, p4}, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->clipBottomRight(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    :cond_3
    return-void
.end method

.method private roundCrop(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 5

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 90
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-interface {p1, v0, v1, v2}, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->get(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v0, 0x1

    .line 92
    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->setHasAlpha(Z)V

    .line 94
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 95
    new-instance v2, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v3, 0x0

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 96
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 97
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 99
    new-instance v0, Landroid/graphics/BitmapShader;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, p2, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 101
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    int-to-float p2, p2

    invoke-direct {p0, v1, v2, v0, p2}, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->drawRoundRect(Landroid/graphics/Canvas;Landroid/graphics/Paint;FF)V

    return-object p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 157
    instance-of v0, p1, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;

    iget v0, p1, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p1, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->diameter:F

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->diameter:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p1, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->margin:F

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->margin:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget p1, p1, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->cornerType:I

    iget v0, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->cornerType:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hashCode()I
    .locals 3

    const v0, 0x195894b4

    int-to-float v0, v0

    .line 166
    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    const v2, 0x461c4000    # 10000.0f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->diameter:F

    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->margin:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->cornerType:I

    mul-int/lit8 v1, v1, 0xa

    int-to-float v1, v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RoundedTransformation(radius="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", margin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->margin:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", diameter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->diameter:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", cornerType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->cornerType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected transform(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 2

    .line 70
    iget v0, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->scaleType:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 79
    invoke-static {p1, p2, p3, p4}, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->fitCenter(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p2

    goto :goto_0

    .line 75
    :cond_0
    invoke-static {p1, p2, p3, p4}, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->centerInside(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p2

    goto :goto_0

    .line 72
    :cond_1
    invoke-static {p1, p2, p3, p4}, Lcom/bumptech/glide/load/resource/bitmap/TransformationUtils;->centerCrop(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 83
    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->roundCrop(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public updateDiskCacheKey(Ljava/security/MessageDigest;)V
    .locals 2

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "jp.wasabeef.glide.transformations.RoundedCornersTransformation.1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->radius:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->diameter:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->margin:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->cornerType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mtxny/ibms/transformation/RoundedCornersTransformation;->CHARSET:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/security/MessageDigest;->update([B)V

    return-void
.end method
