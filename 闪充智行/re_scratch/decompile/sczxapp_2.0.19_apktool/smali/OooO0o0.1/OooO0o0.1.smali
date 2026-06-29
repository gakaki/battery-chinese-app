.class public final LOooO0o0/OooO0o0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final OooO:Landroid/content/Context;

.field public OooO00o:Lcom/google/common/util/concurrent/ListenableFuture;

.field public OooO0O0:Landroidx/lifecycle/LifecycleOwner;

.field public OooO0OO:Landroidx/camera/core/Camera;

.field public OooO0Oo:J

.field public OooO0o:F

.field public OooO0o0:Z

.field public OooO0oO:F

.field public OooO0oo:Landroidx/camera/view/PreviewView;

.field public final OooOO0:LOooO0O0/OooO0Oo;

.field public OooOO0O:LOooO0OO/OooO00o;

.field public OooOO0o:LOooO0o/OooO0OO;

.field public final OooOOO0:LOooO0oo/OooO00o;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/camera/view/PreviewView;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LOooO0o0/OooO0Oo;

    invoke-direct {v0, p0}, LOooO0o0/OooO0Oo;-><init>(LOooO0o0/OooO0o0;)V

    iput-object p1, p0, LOooO0o0/OooO0o0;->OooO:Landroid/content/Context;

    iput-object p2, p0, LOooO0o0/OooO0o0;->OooO0oo:Landroidx/camera/view/PreviewView;

    .line 1
    move-object p2, p1

    check-cast p2, Landroidx/lifecycle/LifecycleOwner;

    iput-object p2, p0, LOooO0o0/OooO0o0;->OooO0O0:Landroidx/lifecycle/LifecycleOwner;

    new-instance p2, LOooO0oo/OooO00o;

    invoke-direct {p2, p1}, LOooO0oo/OooO00o;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, LOooO0o0/OooO0o0;->OooOOO0:LOooO0oo/OooO00o;

    .line 2
    new-instance p2, LOooO0O0/OooO0Oo;

    invoke-direct {p2}, LOooO0O0/OooO0Oo;-><init>()V

    iput-object p2, p0, LOooO0o0/OooO0o0;->OooOO0:LOooO0O0/OooO0Oo;

    iget-object v1, p0, LOooO0o0/OooO0o0;->OooO0oo:Landroidx/camera/view/PreviewView;

    .line 3
    iput-object v1, p2, LOooO0O0/OooO0Oo;->OooO0Oo:Landroidx/camera/view/PreviewView;

    const/4 v1, 0x1

    .line 4
    iput-boolean v1, p2, LOooO0O0/OooO0Oo;->OooO0OO:Z

    .line 5
    new-instance v1, LOooO0o0/OooO0O0;

    invoke-direct {v1, p0}, LOooO0o0/OooO0O0;-><init>(LOooO0o0/OooO0o0;)V

    .line 6
    iput-object v1, p2, LOooO0O0/OooO0Oo;->OooO00o:LOooO0OO/OooO00o;

    .line 7
    new-instance p2, Landroid/view/ScaleGestureDetector;

    invoke-direct {p2, p1, v0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iget-object p1, p0, LOooO0o0/OooO0o0;->OooO0oo:Landroidx/camera/view/PreviewView;

    new-instance v0, LOooO0o0/OooO0OO;

    invoke-direct {v0, p0, p2}, LOooO0o0/OooO0OO;-><init>(LOooO0o0/OooO0o0;Landroid/view/ScaleGestureDetector;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method


# virtual methods
.method public final OooO00o()V
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, LOooO0o0/OooO0o0;->OooO0oo:Landroidx/camera/view/PreviewView;

    iput-object v0, p0, LOooO0o0/OooO0o0;->OooO0O0:Landroidx/lifecycle/LifecycleOwner;

    .line 1
    iget-object v0, p0, LOooO0o0/OooO0o0;->OooO00o:Lcom/google/common/util/concurrent/ListenableFuture;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/camera/lifecycle/ProcessCameraProvider;

    invoke-virtual {v0}, Landroidx/camera/lifecycle/ProcessCameraProvider;->unbindAll()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
