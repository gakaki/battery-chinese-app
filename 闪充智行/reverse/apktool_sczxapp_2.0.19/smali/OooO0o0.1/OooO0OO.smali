.class public final LOooO0o0/OooO0OO;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic OooO00o:Landroid/view/ScaleGestureDetector;

.field public final synthetic OooO0O0:LOooO0o0/OooO0o0;


# direct methods
.method public constructor <init>(LOooO0o0/OooO0o0;Landroid/view/ScaleGestureDetector;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0o0/OooO0OO;->OooO0O0:LOooO0o0/OooO0o0;

    iput-object p2, p0, LOooO0o0/OooO0OO;->OooO00o:Landroid/view/ScaleGestureDetector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    iget-object p1, p0, LOooO0o0/OooO0OO;->OooO0O0:LOooO0o0/OooO0o0;

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_3

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    goto :goto_1

    :cond_0
    iget v0, p1, LOooO0o0/OooO0o0;->OooO0o:F

    iget v3, p1, LOooO0o0/OooO0o0;->OooO0oO:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    sub-float/2addr v0, v4

    sub-float/2addr v3, v5

    mul-float v0, v0, v0

    mul-float v3, v3, v3

    add-float/2addr v3, v0

    float-to-double v3, v3

    .line 3
    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v0, v3

    const/high16 v3, 0x41a00000    # 20.0f

    cmpg-float v0, v0, v3

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 4
    :goto_0
    iput-boolean v2, p1, LOooO0o0/OooO0o0;->OooO0o0:Z

    goto :goto_1

    :cond_2
    iget-boolean v0, p1, LOooO0o0/OooO0o0;->OooO0o0:Z

    if-eqz v0, :cond_4

    iget-wide v2, p1, LOooO0o0/OooO0o0;->OooO0Oo:J

    const-wide/16 v4, 0x96

    add-long/2addr v2, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-lez v0, :cond_4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 5
    iget-object v3, p1, LOooO0o0/OooO0o0;->OooO0OO:Landroidx/camera/core/Camera;

    if-eqz v3, :cond_4

    iget-object v3, p1, LOooO0o0/OooO0o0;->OooO0oo:Landroidx/camera/view/PreviewView;

    invoke-virtual {v3}, Landroidx/camera/view/PreviewView;->getMeteringPointFactory()Landroidx/camera/core/MeteringPointFactory;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Landroidx/camera/core/MeteringPointFactory;->createPoint(FF)Landroidx/camera/core/MeteringPoint;

    move-result-object v0

    iget-object p1, p1, LOooO0o0/OooO0o0;->OooO0OO:Landroidx/camera/core/Camera;

    invoke-interface {p1}, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;

    move-result-object p1

    new-instance v2, Landroidx/camera/core/FocusMeteringAction$Builder;

    invoke-direct {v2, v0}, Landroidx/camera/core/FocusMeteringAction$Builder;-><init>(Landroidx/camera/core/MeteringPoint;)V

    invoke-virtual {v2}, Landroidx/camera/core/FocusMeteringAction$Builder;->build()Landroidx/camera/core/FocusMeteringAction;

    move-result-object v0

    invoke-interface {p1, v0}, Landroidx/camera/core/CameraControl;->startFocusAndMetering(Landroidx/camera/core/FocusMeteringAction;)Lcom/google/common/util/concurrent/ListenableFuture;

    goto :goto_1

    .line 6
    :cond_3
    iput-boolean v2, p1, LOooO0o0/OooO0o0;->OooO0o0:Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p1, LOooO0o0/OooO0o0;->OooO0o:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p1, LOooO0o0/OooO0o0;->OooO0oO:F

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p1, LOooO0o0/OooO0o0;->OooO0Oo:J

    .line 7
    :cond_4
    :goto_1
    iget-object p1, p0, LOooO0o0/OooO0OO;->OooO0O0:LOooO0o0/OooO0o0;

    .line 8
    iget-object p1, p1, LOooO0o0/OooO0o0;->OooOO0o:LOooO0o/OooO0OO;

    if-eqz p1, :cond_5

    .line 9
    iget-boolean p1, p1, LOooO0o/OooO0OO;->OooOO0O:Z

    if-eqz p1, :cond_5

    .line 10
    iget-object p1, p0, LOooO0o0/OooO0OO;->OooO00o:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_5
    return v1
.end method
