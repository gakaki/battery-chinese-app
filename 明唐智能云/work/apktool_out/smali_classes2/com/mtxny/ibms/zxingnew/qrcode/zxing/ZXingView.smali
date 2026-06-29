.class public Lcom/mtxny/ibms/zxingnew/qrcode/zxing/ZXingView;
.super Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;
.source "ZXingView.java"


# instance fields
.field private mMultiFormatReader:Lcom/google/zxing/MultiFormatReader;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, p1, p2, v0}, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/ZXingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 23
    invoke-direct {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/ZXingView;->initMultiFormatReader()V

    return-void
.end method

.method private initMultiFormatReader()V
    .locals 2

    .line 27
    new-instance v0, Lcom/google/zxing/MultiFormatReader;

    invoke-direct {v0}, Lcom/google/zxing/MultiFormatReader;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/ZXingView;->mMultiFormatReader:Lcom/google/zxing/MultiFormatReader;

    .line 28
    sget-object v1, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/QRCodeDecoder;->HINTS:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/google/zxing/MultiFormatReader;->setHints(Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public processData([BIIZ)Ljava/lang/String;
    .locals 11

    const/4 v0, 0x0

    .line 38
    :try_start_0
    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/ZXingView;->mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    invoke-virtual {v1, p3}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getScanBoxAreaRect(I)Landroid/graphics/Rect;

    move-result-object v1

    if-eqz v1, :cond_0

    if-nez p4, :cond_0

    .line 39
    iget p4, v1, Landroid/graphics/Rect;->left:I

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    add-int/2addr p4, v2

    if-gt p4, p2, :cond_0

    iget p4, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    add-int/2addr p4, v2

    if-gt p4, p3, :cond_0

    .line 40
    new-instance p4, Lcom/google/zxing/PlanarYUVLuminanceSource;

    iget v6, v1, Landroid/graphics/Rect;->left:I

    iget v7, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v8

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v9

    const/4 v10, 0x0

    move-object v2, p4

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v2 .. v10}, Lcom/google/zxing/PlanarYUVLuminanceSource;-><init>([BIIIIIIZ)V

    goto :goto_0

    .line 42
    :cond_0
    new-instance p4, Lcom/google/zxing/PlanarYUVLuminanceSource;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    move-object v1, p4

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v7, p2

    move v8, p3

    invoke-direct/range {v1 .. v9}, Lcom/google/zxing/PlanarYUVLuminanceSource;-><init>([BIIIIIIZ)V

    .line 44
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/ZXingView;->mMultiFormatReader:Lcom/google/zxing/MultiFormatReader;

    new-instance p2, Lcom/google/zxing/BinaryBitmap;

    new-instance p3, Lcom/google/zxing/common/HybridBinarizer;

    invoke-direct {p3, p4}, Lcom/google/zxing/common/HybridBinarizer;-><init>(Lcom/google/zxing/LuminanceSource;)V

    invoke-direct {p2, p3}, Lcom/google/zxing/BinaryBitmap;-><init>(Lcom/google/zxing/Binarizer;)V

    invoke-virtual {p1, p2}, Lcom/google/zxing/MultiFormatReader;->decodeWithState(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    iget-object p2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/ZXingView;->mMultiFormatReader:Lcom/google/zxing/MultiFormatReader;

    invoke-virtual {p2}, Lcom/google/zxing/MultiFormatReader;->reset()V

    goto :goto_1

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/ZXingView;->mMultiFormatReader:Lcom/google/zxing/MultiFormatReader;

    invoke-virtual {p2}, Lcom/google/zxing/MultiFormatReader;->reset()V

    .line 48
    throw p1

    .line 47
    :catch_0
    iget-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/ZXingView;->mMultiFormatReader:Lcom/google/zxing/MultiFormatReader;

    invoke-virtual {p1}, Lcom/google/zxing/MultiFormatReader;->reset()V

    move-object p1, v0

    :goto_1
    if-eqz p1, :cond_1

    .line 51
    invoke-virtual {p1}, Lcom/google/zxing/Result;->getText()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method
