.class public final LOooO0o0/OooO00o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic OooO00o:LOooO0o0/OooO0o0;


# direct methods
.method public constructor <init>(LOooO0o0/OooO0o0;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0o0/OooO00o;->OooO00o:LOooO0o0/OooO0o0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    :try_start_0
    iget-object v0, p0, LOooO0o0/OooO00o;->OooO00o:LOooO0o0/OooO0o0;

    .line 1
    iget-object v0, v0, LOooO0o0/OooO0o0;->OooO00o:Lcom/google/common/util/concurrent/ListenableFuture;

    .line 2
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/camera/lifecycle/ProcessCameraProvider;

    new-instance v1, Landroidx/camera/core/Preview$Builder;

    invoke-direct {v1}, Landroidx/camera/core/Preview$Builder;-><init>()V

    invoke-virtual {v1}, Landroidx/camera/core/Preview$Builder;->build()Landroidx/camera/core/Preview;

    move-result-object v1

    iget-object v2, p0, LOooO0o0/OooO00o;->OooO00o:LOooO0o0/OooO0o0;

    .line 3
    iget-object v2, v2, LOooO0o0/OooO0o0;->OooO0oo:Landroidx/camera/view/PreviewView;

    .line 4
    invoke-virtual {v2}, Landroidx/camera/view/PreviewView;->getSurfaceProvider()Landroidx/camera/core/Preview$SurfaceProvider;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/camera/core/Preview;->setSurfaceProvider(Landroidx/camera/core/Preview$SurfaceProvider;)V

    new-instance v2, Landroidx/camera/core/CameraSelector$Builder;

    invoke-direct {v2}, Landroidx/camera/core/CameraSelector$Builder;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroidx/camera/core/CameraSelector$Builder;->requireLensFacing(I)Landroidx/camera/core/CameraSelector$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/camera/core/CameraSelector$Builder;->build()Landroidx/camera/core/CameraSelector;

    move-result-object v2

    new-instance v4, Landroidx/camera/core/ImageAnalysis$Builder;

    invoke-direct {v4}, Landroidx/camera/core/ImageAnalysis$Builder;-><init>()V

    iget-object v5, p0, LOooO0o0/OooO00o;->OooO00o:LOooO0o0/OooO0o0;

    .line 5
    iget-object v5, v5, LOooO0o0/OooO0o0;->OooO:Landroid/content/Context;

    .line 6
    invoke-static {v5}, LOooO0o0/OooO0o;->OooO00o(Landroid/content/Context;)Landroid/util/Size;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/camera/core/ImageAnalysis$Builder;->setTargetResolution(Landroid/util/Size;)Landroidx/camera/core/ImageAnalysis$Builder;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroidx/camera/core/ImageAnalysis$Builder;->setBackpressureStrategy(I)Landroidx/camera/core/ImageAnalysis$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/camera/core/ImageAnalysis$Builder;->build()Landroidx/camera/core/ImageAnalysis;

    move-result-object v4

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v6

    iget-object v7, p0, LOooO0o0/OooO00o;->OooO00o:LOooO0o0/OooO0o0;

    .line 7
    iget-object v7, v7, LOooO0o0/OooO0o0;->OooOO0:LOooO0O0/OooO0Oo;

    .line 8
    invoke-virtual {v4, v6, v7}, Landroidx/camera/core/ImageAnalysis;->setAnalyzer(Ljava/util/concurrent/Executor;Landroidx/camera/core/ImageAnalysis$Analyzer;)V

    iget-object v6, p0, LOooO0o0/OooO00o;->OooO00o:LOooO0o0/OooO0o0;

    .line 9
    iget-object v7, v6, LOooO0o0/OooO0o0;->OooO0OO:Landroidx/camera/core/Camera;

    if-eqz v7, :cond_0

    .line 10
    iget-object v6, v6, LOooO0o0/OooO0o0;->OooO00o:Lcom/google/common/util/concurrent/ListenableFuture;

    .line 11
    invoke-interface {v6}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/camera/lifecycle/ProcessCameraProvider;

    invoke-virtual {v6}, Landroidx/camera/lifecycle/ProcessCameraProvider;->unbindAll()V

    :cond_0
    iget-object v6, p0, LOooO0o0/OooO00o;->OooO00o:LOooO0o0/OooO0o0;

    .line 12
    iget-object v7, v6, LOooO0o0/OooO0o0;->OooO0O0:Landroidx/lifecycle/LifecycleOwner;

    const/4 v8, 0x2

    .line 13
    new-array v8, v8, [Landroidx/camera/core/UseCase;

    aput-object v4, v8, v5

    aput-object v1, v8, v3

    invoke-virtual {v0, v7, v2, v8}, Landroidx/camera/lifecycle/ProcessCameraProvider;->bindToLifecycle(Landroidx/lifecycle/LifecycleOwner;Landroidx/camera/core/CameraSelector;[Landroidx/camera/core/UseCase;)Landroidx/camera/core/Camera;

    move-result-object v0

    .line 14
    iput-object v0, v6, LOooO0o0/OooO0o0;->OooO0OO:Landroidx/camera/core/Camera;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
