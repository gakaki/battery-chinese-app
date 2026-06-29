.class public Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;
.super Landroid/view/SurfaceView;
.source "CameraPreview.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field autoFocusCB:Landroid/hardware/Camera$AutoFocusCallback;

.field private doAutoFocus:Ljava/lang/Runnable;

.field private mAutoFocus:Z

.field private mCamera:Landroid/hardware/Camera;

.field private mCameraConfigurationManager:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;

.field private mPreviewing:Z

.field private mSurfaceCreated:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 14
    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mPreviewing:Z

    .line 15
    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mAutoFocus:Z

    const/4 p1, 0x0

    .line 16
    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mSurfaceCreated:Z

    .line 111
    new-instance p1, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$2;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$2;-><init>(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)V

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->doAutoFocus:Ljava/lang/Runnable;

    .line 119
    new-instance p1, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$3;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$3;-><init>(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)V

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->autoFocusCB:Landroid/hardware/Camera$AutoFocusCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Landroid/hardware/Camera;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mPreviewing:Z

    return p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mAutoFocus:Z

    return p0
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mSurfaceCreated:Z

    return p0
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Ljava/lang/Runnable;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->doAutoFocus:Ljava/lang/Runnable;

    return-object p0
.end method

.method private flashLightAvaliable()Z
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mPreviewing:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mSurfaceCreated:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.camera.flash"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public closeFlashlight()V
    .locals 2

    .line 102
    invoke-direct {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->flashLightAvaliable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCameraConfigurationManager:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;->closeFlashlight(Landroid/hardware/Camera;)V

    :cond_0
    return-void
.end method

.method public doFocus()V
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->autoFocusCB:Landroid/hardware/Camera$AutoFocusCallback;

    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->autoFocus(Landroid/hardware/Camera$AutoFocusCallback;)V

    return-void
.end method

.method public openFlashlight()V
    .locals 2

    .line 96
    invoke-direct {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->flashLightAvaliable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCameraConfigurationManager:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;->openFlashlight(Landroid/hardware/Camera;)V

    :cond_0
    return-void
.end method

.method public setCamera(Landroid/hardware/Camera;)V
    .locals 1

    .line 24
    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    if-eqz p1, :cond_1

    .line 26
    new-instance p1, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;

    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCameraConfigurationManager:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;

    .line 27
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;->initFromCameraParameters(Landroid/hardware/Camera;)V

    .line 29
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    invoke-interface {p1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 30
    iget-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mPreviewing:Z

    if-eqz p1, :cond_0

    .line 31
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->requestLayout()V

    goto :goto_0

    .line 33
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->showCameraPreview()V

    :cond_1
    :goto_0
    return-void
.end method

.method public showCameraPreview()V
    .locals 3

    .line 64
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 66
    :try_start_0
    iput-boolean v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mPreviewing:Z

    .line 67
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setPreviewDisplay(Landroid/view/SurfaceHolder;)V

    .line 69
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCameraConfigurationManager:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraConfigurationManager;->setDesiredCameraParameters(Landroid/hardware/Camera;)V

    .line 70
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->startPreview()V

    .line 71
    iget-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mAutoFocus:Z

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->autoFocusCB:Landroid/hardware/Camera$AutoFocusCallback;

    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->autoFocus(Landroid/hardware/Camera$AutoFocusCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 75
    sget-object v1, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public stopCameraPreview()V
    .locals 3

    .line 81
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    .line 83
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->doAutoFocus:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 85
    iput-boolean v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mPreviewing:Z

    .line 86
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->cancelAutoFocus()V

    .line 87
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setOneShotPreviewCallback(Landroid/hardware/Camera$PreviewCallback;)V

    .line 88
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mCamera:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->stopPreview()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 90
    sget-object v1, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 45
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 48
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->stopCameraPreview()V

    .line 50
    new-instance p1, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$1;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$1;-><init>(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)V

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0

    const/4 p1, 0x1

    .line 40
    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mSurfaceCreated:Z

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    const/4 p1, 0x0

    .line 59
    iput-boolean p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->mSurfaceCreated:Z

    .line 60
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->stopCameraPreview()V

    return-void
.end method
