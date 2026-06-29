.class public Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;
.super Landroid/view/View;
.source "ScanBoxView.java"


# instance fields
.field private mAnimDelayTime:I

.field private mAnimTime:I

.field private mBarCodeTipText:Ljava/lang/String;

.field private mBarcodeRectHeight:I

.field private mBorderColor:I

.field private mBorderSize:I

.field private mCornerColor:I

.field private mCornerLength:I

.field private mCornerSize:I

.field private mCustomGridScanLineDrawable:Landroid/graphics/drawable/Drawable;

.field private mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

.field private mFramingRect:Landroid/graphics/Rect;

.field private mGridScanLineBitmap:Landroid/graphics/Bitmap;

.field private mGridScanLineBottom:F

.field private mGridScanLineRight:F

.field private mHalfCornerSize:F

.field private mIsBarcode:Z

.field private mIsCenterVertical:Z

.field private mIsOnlyDecodeScanBoxArea:Z

.field private mIsScanLineReverse:Z

.field private mIsShowDefaultGridScanLineDrawable:Z

.field private mIsShowDefaultScanLineDrawable:Z

.field private mIsShowTipBackground:Z

.field private mIsShowTipTextAsSingleLine:Z

.field private mIsTipTextBelowRect:Z

.field private mMaskColor:I

.field private mMoveStepDistance:I

.field private mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

.field private mOriginBarCodeScanLineBitmap:Landroid/graphics/Bitmap;

.field private mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

.field private mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

.field private mPaint:Landroid/graphics/Paint;

.field private mQRCodeTipText:Ljava/lang/String;

.field private mRectHeight:I

.field private mRectWidth:I

.field private mScanLineBitmap:Landroid/graphics/Bitmap;

.field private mScanLineColor:I

.field private mScanLineLeft:F

.field private mScanLineMargin:I

.field private mScanLineSize:I

.field private mScanLineTop:F

.field private mTipBackgroundColor:I

.field private mTipBackgroundRadius:I

.field private mTipPaint:Landroid/text/TextPaint;

.field private mTipText:Ljava/lang/String;

.field private mTipTextColor:I

.field private mTipTextMargin:I

.field private mTipTextSize:I

.field private mTipTextSl:Landroid/text/StaticLayout;

.field private mToolbarHeight:I

.field private mTopOffset:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    .line 84
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 85
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 86
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const-string v0, "#33FFFFFF"

    .line 87
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMaskColor:I

    const/4 v0, -0x1

    .line 88
    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerColor:I

    const/high16 v2, 0x41a00000    # 20.0f

    .line 89
    invoke-static {p1, v2}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    const/high16 v3, 0x40400000    # 3.0f

    .line 90
    invoke-static {p1, v3}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerSize:I

    const/high16 v3, 0x3f800000    # 1.0f

    .line 91
    invoke-static {p1, v3}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineSize:I

    .line 92
    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineColor:I

    const/high16 v4, 0x42b40000    # 90.0f

    .line 93
    invoke-static {p1, v4}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTopOffset:I

    const/high16 v4, 0x43480000    # 200.0f

    .line 94
    invoke-static {p1, v4}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectWidth:I

    const/high16 v4, 0x430c0000    # 140.0f

    .line 95
    invoke-static {p1, v4}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBarcodeRectHeight:I

    const/4 v4, 0x0

    .line 96
    iput v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    .line 97
    iput-boolean v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowDefaultScanLineDrawable:Z

    const/4 v5, 0x0

    .line 98
    iput-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

    .line 99
    iput-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    .line 100
    invoke-static {p1, v3}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBorderSize:I

    .line 101
    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBorderColor:I

    const/16 v3, 0x3e8

    .line 102
    iput v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mAnimTime:I

    .line 103
    iput-boolean v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsCenterVertical:Z

    .line 104
    iput v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mToolbarHeight:I

    .line 105
    iput-boolean v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    const/high16 v3, 0x40000000    # 2.0f

    .line 106
    invoke-static {p1, v3}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    .line 107
    iput-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    const/high16 v3, 0x41600000    # 14.0f

    .line 108
    invoke-static {p1, v3}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->sp2px(Landroid/content/Context;F)I

    move-result v3

    iput v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSize:I

    .line 109
    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextColor:I

    .line 110
    iput-boolean v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsTipTextBelowRect:Z

    .line 111
    invoke-static {p1, v2}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    .line 112
    iput-boolean v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    const-string v0, "#22000000"

    .line 113
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    .line 114
    iput-boolean v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    .line 115
    iput-boolean v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    .line 116
    iput-boolean v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowDefaultGridScanLineDrawable:Z

    .line 118
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    .line 119
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    const/high16 v0, 0x40800000    # 4.0f

    .line 121
    invoke-static {p1, v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->dp2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    .line 123
    iput-boolean v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsOnlyDecodeScanBoxArea:Z

    return-void
.end method

.method private afterInitCustomAttrs()V
    .locals 3

    .line 204
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCustomGridScanLineDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 205
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 207
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 208
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e0022

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 209
    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineColor:I

    invoke-static {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->makeTintBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 211
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    const/16 v1, 0x5a

    invoke-static {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->adjustPhotoRotation(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 212
    invoke-static {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->adjustPhotoRotation(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 213
    invoke-static {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->adjustPhotoRotation(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 215
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    .line 216
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    .line 218
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_3

    .line 219
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0e0023

    invoke-static {v0, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    .line 220
    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineColor:I

    invoke-static {v0, v2}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->makeTintBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    .line 222
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->adjustPhotoRotation(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginBarCodeScanLineBitmap:Landroid/graphics/Bitmap;

    .line 224
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTopOffset:I

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mToolbarHeight:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTopOffset:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 225
    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerSize:I

    int-to-float v1, v1

    mul-float v1, v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    iput v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    .line 227
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 228
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextColor:I

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 230
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->setIsBarcode(Z)V

    return-void
.end method

.method private calFramingRect()V
    .locals 5

    .line 487
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->getScreenResolution(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v0

    .line 488
    iget v0, v0, Landroid/graphics/Point;->x:I

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectWidth:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 489
    new-instance v1, Landroid/graphics/Rect;

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTopOffset:I

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectWidth:I

    add-int/2addr v3, v0

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectHeight:I

    add-int/2addr v4, v2

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    .line 491
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    const/high16 v2, 0x3f000000    # 0.5f

    if-eqz v0, :cond_0

    .line 492
    iget v0, v1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    add-float/2addr v0, v2

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    goto :goto_0

    .line 494
    :cond_0
    iget v0, v1, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    add-float/2addr v0, v2

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    :goto_0
    return-void
.end method

.method private drawBorderLine(Landroid/graphics/Canvas;)V
    .locals 2

    .line 284
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBorderSize:I

    if-lez v0, :cond_0

    .line 285
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 286
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBorderColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 287
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBorderSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 288
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private drawCornerLine(Landroid/graphics/Canvas;)V
    .locals 8

    .line 298
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 299
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 300
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 301
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 302
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float v3, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    add-float v5, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v0

    iget-object v7, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 303
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float v3, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    add-float v5, v0, v1

    iget-object v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 304
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float v3, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v0

    iget-object v7, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 305
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float v3, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    add-float v5, v0, v1

    iget-object v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 307
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float v3, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    add-float v5, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 308
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float v3, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget-object v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 309
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float v3, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 310
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float v3, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget-object v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private drawMask(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    .line 265
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    .line 266
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    .line 268
    iget v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMaskColor:I

    if-eqz v3, :cond_0

    .line 269
    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 270
    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMaskColor:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    int-to-float v1, v1

    .line 271
    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v9, v3

    iget-object v10, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    move v8, v1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v12, 0x0

    .line 272
    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v13, v3

    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v14, v3

    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x1

    int-to-float v15, v3

    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move-object/from16 v16, v3

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 273
    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    add-int/lit8 v3, v3, 0x1

    int-to-float v9, v3

    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v10, v3

    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x1

    int-to-float v12, v3

    iget-object v13, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    move v11, v1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v9, 0x0

    .line 274
    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v3, v3, 0x1

    int-to-float v10, v3

    int-to-float v12, v2

    iget-object v13, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private drawScanLine(Landroid/graphics/Canvas;)V
    .locals 8

    .line 320
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    const/4 v1, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 321
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 322
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v1, v4

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v2, v4

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v4, v4

    add-float/2addr v2, v4

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    iget-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v5, v6

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-direct {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 324
    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v4

    sub-float/2addr v2, v4

    float-to-int v2, v2

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 326
    iget v2, v1, Landroid/graphics/Rect;->left:I

    if-gez v2, :cond_0

    .line 327
    iput v3, v1, Landroid/graphics/Rect;->left:I

    .line 328
    iget v2, v0, Landroid/graphics/RectF;->right:F

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/RectF;->left:F

    .line 331
    :cond_0
    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 332
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 333
    new-instance v0, Landroid/graphics/RectF;

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget-object v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v3, v4

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v5, v6

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 334
    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 336
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 337
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 338
    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v1, v1

    add-float v4, v0, v1

    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineSize:I

    int-to-float v1, v1

    add-float v5, v0, v1

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v1, v1

    sub-float v6, v0, v1

    iget-object v7, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 341
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    .line 342
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v1, v4

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v4, v4

    add-float/2addr v1, v4

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v4, v5

    add-float/2addr v4, v2

    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v2, v5

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v5, v5

    sub-float/2addr v2, v5

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    invoke-direct {v0, v1, v4, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 344
    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v4

    sub-float/2addr v2, v4

    float-to-int v2, v2

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-direct {v1, v3, v2, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 346
    iget v2, v1, Landroid/graphics/Rect;->top:I

    if-gez v2, :cond_4

    .line 347
    iput v3, v1, Landroid/graphics/Rect;->top:I

    .line 348
    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/RectF;->top:F

    .line 351
    :cond_4
    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 352
    :cond_5
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_6

    .line 353
    new-instance v0, Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v2, v3

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v4, v5

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget-object v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 354
    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 356
    :cond_6
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 357
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 358
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v1, v1

    add-float v3, v0, v1

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineSize:I

    int-to-float v1, v1

    add-float v6, v0, v1

    iget-object v7, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method

.method private drawTipText(Landroid/graphics/Canvas;)V
    .locals 7

    .line 369
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 373
    :cond_0
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsTipTextBelowRect:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 374
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    if-eqz v0, :cond_2

    .line 375
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 376
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 377
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    if-eqz v0, :cond_1

    .line 378
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 379
    iget-object v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3, v4, v1, v5, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 380
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    .line 381
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v4, v5

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v1

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    mul-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    add-float/2addr v0, v5

    iget-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v5, v6

    iget-object v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v6}, Landroid/text/StaticLayout;->getHeight()I

    move-result v6

    add-int/2addr v5, v6

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v3, v1, v4, v0, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    int-to-float v1, v0

    int-to-float v0, v0

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 383
    :cond_1
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v5, v6

    iget-object v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v6}, Landroid/text/StaticLayout;->getHeight()I

    move-result v6

    add-int/2addr v5, v6

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v0, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    int-to-float v3, v1

    int-to-float v1, v1

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 387
    :cond_2
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 388
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    if-eqz v0, :cond_3

    .line 389
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_1

    .line 391
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 393
    :goto_1
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v0, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 394
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_4

    .line 396
    :cond_4
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    if-eqz v0, :cond_6

    .line 397
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 398
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 400
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    if-eqz v0, :cond_5

    .line 401
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 402
    iget-object v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3, v4, v1, v5, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 403
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    .line 404
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v5}, Landroid/text/StaticLayout;->getHeight()I

    move-result v5

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v1

    iget v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    mul-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    add-float/2addr v0, v5

    iget-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->top:I

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v5, v6

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v3, v1, v4, v0, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    int-to-float v1, v0

    int-to-float v0, v0

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 406
    :cond_5
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v4}, Landroid/text/StaticLayout;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->top:I

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v5, v6

    iget v6, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v0, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    int-to-float v3, v1

    int-to-float v1, v1

    iget-object v4, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 410
    :cond_6
    :goto_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 411
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    if-eqz v0, :cond_7

    .line 412
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v1}, Landroid/text/StaticLayout;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_3

    .line 414
    :cond_7
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v2}, Landroid/text/StaticLayout;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 416
    :goto_3
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    invoke-virtual {v0, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 417
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_8
    :goto_4
    return-void
.end method

.method private initCustomAttr(ILandroid/content/res/TypedArray;)V
    .locals 1

    const/16 v0, 0x1e

    if-ne p1, v0, :cond_0

    .line 139
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTopOffset:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTopOffset:I

    goto/16 :goto_0

    :cond_0
    const/4 v0, 0x7

    if-ne p1, v0, :cond_1

    .line 141
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerSize:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerSize:I

    goto/16 :goto_0

    :cond_1
    const/4 v0, 0x6

    if-ne p1, v0, :cond_2

    .line 143
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerLength:I

    goto/16 :goto_0

    :cond_2
    const/16 v0, 0x18

    if-ne p1, v0, :cond_3

    .line 145
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineSize:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineSize:I

    goto/16 :goto_0

    :cond_3
    const/16 v0, 0x15

    if-ne p1, v0, :cond_4

    .line 147
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectWidth:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectWidth:I

    goto/16 :goto_0

    :cond_4
    const/16 v0, 0x13

    if-ne p1, v0, :cond_5

    .line 149
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMaskColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMaskColor:I

    goto/16 :goto_0

    :cond_5
    const/4 v0, 0x5

    if-ne p1, v0, :cond_6

    .line 151
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCornerColor:I

    goto/16 :goto_0

    :cond_6
    const/16 v0, 0x16

    if-ne p1, v0, :cond_7

    .line 153
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineColor:I

    goto/16 :goto_0

    :cond_7
    const/16 v0, 0x17

    if-ne p1, v0, :cond_8

    .line 155
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineMargin:I

    goto/16 :goto_0

    :cond_8
    const/16 v0, 0xf

    if-ne p1, v0, :cond_9

    .line 157
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowDefaultScanLineDrawable:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowDefaultScanLineDrawable:Z

    goto/16 :goto_0

    :cond_9
    const/16 v0, 0x9

    if-ne p1, v0, :cond_a

    .line 159
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_0

    :cond_a
    const/4 v0, 0x4

    if-ne p1, v0, :cond_b

    .line 161
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBorderSize:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBorderSize:I

    goto/16 :goto_0

    :cond_b
    const/4 v0, 0x3

    if-ne p1, v0, :cond_c

    .line 163
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBorderColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBorderColor:I

    goto/16 :goto_0

    :cond_c
    if-nez p1, :cond_d

    .line 165
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mAnimTime:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mAnimTime:I

    goto/16 :goto_0

    :cond_d
    const/16 v0, 0xb

    if-ne p1, v0, :cond_e

    .line 167
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsCenterVertical:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsCenterVertical:Z

    goto/16 :goto_0

    :cond_e
    const/16 v0, 0x1d

    if-ne p1, v0, :cond_f

    .line 169
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mToolbarHeight:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mToolbarHeight:I

    goto/16 :goto_0

    :cond_f
    const/4 v0, 0x2

    if-ne p1, v0, :cond_10

    .line 171
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBarcodeRectHeight:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBarcodeRectHeight:I

    goto/16 :goto_0

    :cond_10
    const/16 v0, 0xa

    if-ne p1, v0, :cond_11

    .line 173
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    goto/16 :goto_0

    :cond_11
    const/4 v0, 0x1

    if-ne p1, v0, :cond_12

    .line 175
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBarCodeTipText:Ljava/lang/String;

    goto/16 :goto_0

    :cond_12
    const/16 v0, 0x14

    if-ne p1, v0, :cond_13

    .line 177
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mQRCodeTipText:Ljava/lang/String;

    goto/16 :goto_0

    :cond_13
    const/16 v0, 0x1c

    if-ne p1, v0, :cond_14

    .line 179
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSize:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSize:I

    goto/16 :goto_0

    :cond_14
    const/16 v0, 0x1a

    if-ne p1, v0, :cond_15

    .line 181
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextColor:I

    goto/16 :goto_0

    :cond_15
    const/16 v0, 0x12

    if-ne p1, v0, :cond_16

    .line 183
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsTipTextBelowRect:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsTipTextBelowRect:Z

    goto :goto_0

    :cond_16
    const/16 v0, 0x1b

    if-ne p1, v0, :cond_17

    .line 185
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextMargin:I

    goto :goto_0

    :cond_17
    const/16 v0, 0x11

    if-ne p1, v0, :cond_18

    .line 187
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    goto :goto_0

    :cond_18
    const/16 v0, 0x10

    if-ne p1, v0, :cond_19

    .line 189
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipBackground:Z

    goto :goto_0

    :cond_19
    const/16 v0, 0x19

    if-ne p1, v0, :cond_1a

    .line 191
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundColor:I

    goto :goto_0

    :cond_1a
    const/16 v0, 0xd

    if-ne p1, v0, :cond_1b

    .line 193
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    goto :goto_0

    :cond_1b
    const/16 v0, 0xe

    if-ne p1, v0, :cond_1c

    .line 195
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowDefaultGridScanLineDrawable:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowDefaultGridScanLineDrawable:Z

    goto :goto_0

    :cond_1c
    const/16 v0, 0x8

    if-ne p1, v0, :cond_1d

    .line 197
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCustomGridScanLineDrawable:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_1d
    const/16 v0, 0xc

    if-ne p1, v0, :cond_1e

    .line 199
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsOnlyDecodeScanBoxArea:Z

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsOnlyDecodeScanBoxArea:Z

    :cond_1e
    :goto_0
    return-void
.end method

.method private moveScanLine()V
    .locals 8

    .line 425
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    const/high16 v1, 0x3f000000    # 0.5f

    if-eqz v0, :cond_4

    .line 426
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_3

    .line 428
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    .line 429
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineSize:I

    .line 430
    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 431
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 434
    :cond_0
    iget-boolean v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    if-eqz v2, :cond_2

    .line 435
    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    int-to-float v0, v0

    add-float/2addr v1, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v2

    cmpl-float v0, v1, v0

    if-gtz v0, :cond_1

    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_9

    .line 436
    :cond_1
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    neg-int v0, v0

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    goto/16 :goto_0

    .line 439
    :cond_2
    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    int-to-float v0, v0

    add-float/2addr v2, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v3

    cmpl-float v0, v2, v0

    if-lez v0, :cond_9

    .line 440
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineLeft:F

    goto/16 :goto_0

    .line 445
    :cond_3
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    .line 446
    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v2, v3

    cmpl-float v0, v0, v2

    if-lez v0, :cond_9

    .line 447
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineRight:F

    goto/16 :goto_0

    .line 451
    :cond_4
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_8

    .line 453
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    .line 454
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineSize:I

    .line 455
    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_5

    .line 456
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 459
    :cond_5
    iget-boolean v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsScanLineReverse:Z

    if-eqz v2, :cond_7

    .line 460
    iget v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    int-to-float v0, v0

    add-float/2addr v1, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v2

    cmpl-float v0, v1, v0

    if-gtz v0, :cond_6

    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_9

    .line 461
    :cond_6
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    neg-int v0, v0

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    goto :goto_0

    .line 464
    :cond_7
    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    int-to-float v0, v0

    add-float/2addr v2, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v0, v3

    cmpl-float v0, v2, v0

    if-lez v0, :cond_9

    .line 465
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineTop:F

    goto :goto_0

    .line 470
    :cond_8
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    .line 471
    iget-object v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    iget v3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    sub-float/2addr v2, v3

    cmpl-float v0, v0, v2

    if-lez v0, :cond_9

    .line 472
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget v2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mHalfCornerSize:F

    add-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBottom:F

    .line 477
    :cond_9
    :goto_0
    iget v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mAnimDelayTime:I

    int-to-long v2, v0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v5, v0, Landroid/graphics/Rect;->top:I

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v6, v0, Landroid/graphics/Rect;->right:I

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    iget v7, v0, Landroid/graphics/Rect;->bottom:I

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->postInvalidateDelayed(JIIII)V

    return-void
.end method


# virtual methods
.method public getIsBarcode()Z
    .locals 1

    .line 559
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    return v0
.end method

.method public getScanBoxAreaRect(I)Landroid/graphics/Rect;
    .locals 4

    .line 499
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsOnlyDecodeScanBoxArea:Z

    if-eqz v0, :cond_0

    .line 500
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 501
    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v1, v1, v2

    int-to-float p1, p1

    mul-float v1, v1, p1

    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 502
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    mul-float v1, v1, v2

    mul-float v1, v1, p1

    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getMeasuredHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, p1

    float-to-int p1, v1

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public initCustomAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 127
    sget-object v0, Lcom/mtxny/ibms/R$styleable;->QRCodeView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 128
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 130
    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v1

    invoke-direct {p0, v1, p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->initCustomAttr(ILandroid/content/res/TypedArray;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 132
    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 134
    invoke-direct {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->afterInitCustomAttrs()V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mFramingRect:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    return-void

    .line 240
    :cond_0
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->drawMask(Landroid/graphics/Canvas;)V

    .line 243
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->drawBorderLine(Landroid/graphics/Canvas;)V

    .line 246
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->drawCornerLine(Landroid/graphics/Canvas;)V

    .line 249
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->drawScanLine(Landroid/graphics/Canvas;)V

    .line 252
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->drawTipText(Landroid/graphics/Canvas;)V

    .line 255
    invoke-direct {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->moveScanLine()V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 482
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 483
    invoke-direct {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->calFramingRect()V

    return-void
.end method

.method public setIsBarcode(Z)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 510
    iput-boolean v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    .line 512
    iget-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCustomGridScanLineDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_3

    iget-boolean v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowDefaultGridScanLineDrawable:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 518
    :cond_0
    iget-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mCustomScanLineDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowDefaultScanLineDrawable:Z

    if-eqz v1, :cond_5

    .line 519
    :cond_1
    iget-boolean v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    if-eqz v1, :cond_2

    .line 520
    iget-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginBarCodeScanLineBitmap:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 522
    :cond_2
    iget-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeScanLineBitmap:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mScanLineBitmap:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 513
    :cond_3
    :goto_0
    iget-boolean v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    if-eqz v1, :cond_4

    .line 514
    iget-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginBarCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 516
    :cond_4
    iget-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mOriginQRCodeGridScanLineBitmap:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mGridScanLineBitmap:Landroid/graphics/Bitmap;

    .line 526
    :cond_5
    :goto_1
    iget-boolean v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsBarcode:Z

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_6

    .line 527
    iget-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBarCodeTipText:Ljava/lang/String;

    iput-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    .line 528
    iget v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mBarcodeRectHeight:I

    iput v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectHeight:I

    .line 529
    iget v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mAnimTime:I

    int-to-float v1, v1

    mul-float v1, v1, v2

    iget v2, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    iget v2, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectWidth:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mAnimDelayTime:I

    goto :goto_2

    .line 531
    :cond_6
    iget-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mQRCodeTipText:Ljava/lang/String;

    iput-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    .line 532
    iget v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectWidth:I

    iput v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectHeight:I

    .line 533
    iget v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mAnimTime:I

    int-to-float v3, v3

    mul-float v3, v3, v2

    iget v2, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mMoveStepDistance:I

    int-to-float v2, v2

    mul-float v3, v3, v2

    int-to-float v1, v1

    div-float/2addr v3, v1

    float-to-int v1, v3

    iput v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mAnimDelayTime:I

    .line 536
    :goto_2
    iget-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 537
    iget-boolean v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsShowTipTextAsSingleLine:Z

    if-eqz v1, :cond_7

    .line 538
    new-instance v1, Landroid/text/StaticLayout;

    iget-object v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    iget-object v4, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->getScreenResolution(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v2

    iget v5, v2, Landroid/graphics/Point;->x:I

    sget-object v6, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    iput-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    goto :goto_3

    .line 540
    :cond_7
    new-instance v1, Landroid/text/StaticLayout;

    iget-object v11, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipText:Ljava/lang/String;

    iget-object v12, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipPaint:Landroid/text/TextPaint;

    iget v2, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectWidth:I

    iget v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipBackgroundRadius:I

    mul-int/lit8 v3, v3, 0x2

    sub-int v13, v2, v3

    sget-object v14, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x0

    const/16 v17, 0x1

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    iput-object v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTipTextSl:Landroid/text/StaticLayout;

    .line 544
    :cond_8
    :goto_3
    iget-boolean v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mIsCenterVertical:Z

    if-eqz v1, :cond_a

    .line 545
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/BGAQRCodeUtil;->getScreenResolution(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 546
    iget v2, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mToolbarHeight:I

    if-nez v2, :cond_9

    .line 547
    iget v2, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectHeight:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTopOffset:I

    goto :goto_4

    .line 549
    :cond_9
    iget v3, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mRectHeight:I

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iput v1, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->mTopOffset:I

    .line 553
    :cond_a
    :goto_4
    invoke-direct/range {p0 .. p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->calFramingRect()V

    .line 555
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->postInvalidate()V

    return-void
.end method
