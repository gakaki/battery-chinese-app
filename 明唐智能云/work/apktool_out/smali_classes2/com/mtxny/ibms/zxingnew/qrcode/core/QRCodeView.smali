.class public abstract Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;
.super Landroid/widget/FrameLayout;
.source "QRCodeView.java"

# interfaces
.implements Landroid/hardware/Camera$PreviewCallback;
.implements Lcom/mtxny/ibms/zxingnew/qrcode/core/ProcessDataTask$Delegate;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$Delegate;
    }
.end annotation


# instance fields
.field protected mCamera:Landroid/hardware/Camera;

.field protected mDelegate:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$Delegate;

.field protected mHandler:Landroid/os/Handler;

.field private mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

.field protected mPreview:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

.field protected mProcessDataTask:Lcom/mtxny/ibms/zxingnew/qrcode/core/ProcessDataTask;

.field protected mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

.field protected mSpotAble:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, p2, v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 17
    iput-boolean p3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mSpotAble:Z

    .line 256
    new-instance p3, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$2;

    invoke-direct {p3, p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$2;-><init>(Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;)V

    iput-object p3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

    .line 26
    new-instance p3, Landroid/os/Handler;

    invoke-direct {p3}, Landroid/os/Handler;-><init>()V

    iput-object p3, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mHandler:Landroid/os/Handler;

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 31
    new-instance v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mPreview:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    .line 33
    new-instance v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    .line 34
    invoke-virtual {v0, p1, p2}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->initCustomAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 36
    iget-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mPreview:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->addView(Landroid/view/View;)V

    .line 37
    iget-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->addView(Landroid/view/View;)V

    return-void
.end method

.method private startCameraById(I)V
    .locals 1

    .line 95
    :try_start_0
    invoke-static {p1}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    .line 96
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mPreview:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->setCamera(Landroid/hardware/Camera;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 98
    iget-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mDelegate:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$Delegate;

    if-eqz p1, :cond_0

    .line 99
    invoke-interface {p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$Delegate;->onScanQRCodeOpenCameraError()V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method protected cancelProcessDataTask()V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mProcessDataTask:Lcom/mtxny/ibms/zxingnew/qrcode/core/ProcessDataTask;

    if-eqz v0, :cond_0

    .line 199
    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ProcessDataTask;->cancelTask()V

    const/4 v0, 0x0

    .line 200
    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mProcessDataTask:Lcom/mtxny/ibms/zxingnew/qrcode/core/ProcessDataTask;

    :cond_0
    return-void
.end method

.method public changeToScanBarcodeStyle()V
    .locals 2

    .line 208
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getIsBarcode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->setIsBarcode(Z)V

    :cond_0
    return-void
.end method

.method public changeToScanQRCodeStyle()V
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getIsBarcode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 218
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->setIsBarcode(Z)V

    :cond_0
    return-void
.end method

.method public closeFlashlight()V
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mPreview:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->closeFlashlight()V

    return-void
.end method

.method public doFocus()V
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mPreview:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->doFocus()V

    return-void
.end method

.method public getIsScanBarcodeStyle()Z
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->getIsBarcode()Z

    move-result v0

    return v0
.end method

.method public hiddenScanRect()V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 63
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 188
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->stopCamera()V

    const/4 v0, 0x0

    .line 189
    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mHandler:Landroid/os/Handler;

    .line 190
    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mDelegate:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$Delegate;

    .line 191
    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

    return-void
.end method

.method public onPreviewFrame([BLandroid/hardware/Camera;)V
    .locals 7

    .line 233
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mSpotAble:Z

    if-eqz v0, :cond_0

    .line 234
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->cancelProcessDataTask()V

    .line 235
    new-instance v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$1;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p2

    move-object v4, p1

    move-object v5, p0

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$1;-><init>(Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;Landroid/hardware/Camera;[BLcom/mtxny/ibms/zxingnew/qrcode/core/ProcessDataTask$Delegate;Landroid/hardware/Camera;)V

    .line 252
    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$1;->perform()Lcom/mtxny/ibms/zxingnew/qrcode/core/ProcessDataTask;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mProcessDataTask:Lcom/mtxny/ibms/zxingnew/qrcode/core/ProcessDataTask;

    :cond_0
    return-void
.end method

.method public openFlashlight()V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mPreview:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->openFlashlight()V

    return-void
.end method

.method public setDelegate(Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$Delegate;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mDelegate:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$Delegate;

    return-void
.end method

.method public showScanRect()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mScanBoxView:Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 54
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/ScanBoxView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public startCamera()V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->startCamera(I)V

    return-void
.end method

.method public startCamera(I)V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    return-void

    .line 83
    :cond_0
    new-instance v0, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v0}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    const/4 v1, 0x0

    .line 84
    :goto_0
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 85
    invoke-static {v1, v0}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 86
    iget v2, v0, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne v2, p1, :cond_1

    .line 87
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->startCameraById(I)V

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public startSpot()V
    .locals 1

    const/16 v0, 0x3e8

    .line 121
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->startSpotDelay(I)V

    return-void
.end method

.method public startSpotAndShowRect()V
    .locals 0

    .line 166
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->startSpot()V

    .line 167
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->showScanRect()V

    return-void
.end method

.method public startSpotDelay(I)V
    .locals 4

    const/4 v0, 0x1

    .line 130
    iput-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mSpotAble:Z

    .line 132
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->startCamera()V

    .line 134
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 135
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public stopCamera()V
    .locals 2

    .line 108
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->stopSpotAndHiddenRect()V

    .line 109
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mPreview:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->stopCameraPreview()V

    .line 111
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mPreview:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->setCamera(Landroid/hardware/Camera;)V

    .line 112
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->release()V

    .line 113
    iput-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    :cond_0
    return-void
.end method

.method public stopSpot()V
    .locals 2

    .line 142
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->cancelProcessDataTask()V

    const/4 v0, 0x0

    .line 144
    iput-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mSpotAble:Z

    .line 146
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 147
    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setOneShotPreviewCallback(Landroid/hardware/Camera$PreviewCallback;)V

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 150
    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mOneShotPreviewCallbackTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public stopSpotAndHiddenRect()V
    .locals 0

    .line 158
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->stopSpot()V

    .line 159
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->hiddenScanRect()V

    return-void
.end method
