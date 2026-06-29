.class public final LOooO0o0/OooO0Oo;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "SourceFile"


# instance fields
.field public final synthetic OooO00o:LOooO0o0/OooO0o0;


# direct methods
.method public constructor <init>(LOooO0o0/OooO0o0;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0o0/OooO0Oo;->OooO00o:LOooO0o0/OooO0o0;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public final onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    iget-object v0, p0, LOooO0o0/OooO0Oo;->OooO00o:LOooO0o0/OooO0o0;

    .line 1
    iget-object v0, v0, LOooO0o0/OooO0o0;->OooO0OO:Landroidx/camera/core/Camera;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Landroidx/camera/core/Camera;->getCameraInfo()Landroidx/camera/core/CameraInfo;

    move-result-object v0

    invoke-interface {v0}, Landroidx/camera/core/CameraInfo;->getZoomState()Landroidx/lifecycle/LiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/camera/core/ZoomState;

    invoke-interface {v0}, Landroidx/camera/core/ZoomState;->getZoomRatio()F

    move-result v0

    iget-object v1, p0, LOooO0o0/OooO0Oo;->OooO00o:LOooO0o0/OooO0o0;

    mul-float v0, v0, p1

    .line 3
    iget-object p1, v1, LOooO0o0/OooO0o0;->OooO0OO:Landroidx/camera/core/Camera;

    if-eqz p1, :cond_0

    .line 4
    invoke-interface {p1}, Landroidx/camera/core/Camera;->getCameraInfo()Landroidx/camera/core/CameraInfo;

    move-result-object p1

    invoke-interface {p1}, Landroidx/camera/core/CameraInfo;->getZoomState()Landroidx/lifecycle/LiveData;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/camera/core/ZoomState;

    invoke-interface {p1}, Landroidx/camera/core/ZoomState;->getMaxZoomRatio()F

    move-result v2

    invoke-interface {p1}, Landroidx/camera/core/ZoomState;->getMinZoomRatio()F

    move-result p1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object v0, v1, LOooO0o0/OooO0o0;->OooO0OO:Landroidx/camera/core/Camera;

    invoke-interface {v0}, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/camera/core/CameraControl;->setZoomRatio(F)Lcom/google/common/util/concurrent/ListenableFuture;

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
