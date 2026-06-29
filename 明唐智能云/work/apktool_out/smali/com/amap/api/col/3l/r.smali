.class public final Lcom/amap/api/col/3l/r;
.super Ljava/lang/Thread;
.source "AuthProTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/r$a;
    }
.end annotation


# static fields
.field private static c:I = 0x0

.field private static d:I = 0x3

.field private static e:J = 0x7530L

.field private static g:Z = false


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private f:Lcom/amap/api/col/3l/r$a;

.field private h:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lcom/amap/api/col/3l/r;->a:Ljava/lang/ref/WeakReference;

    .line 33
    iput-object v0, p0, Lcom/amap/api/col/3l/r;->f:Lcom/amap/api/col/3l/r$a;

    .line 37
    new-instance v0, Lcom/amap/api/col/3l/r$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3l/r$1;-><init>(Lcom/amap/api/col/3l/r;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/r;->h:Landroid/os/Handler;

    if-eqz p1, :cond_0

    .line 59
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/r;->a:Ljava/lang/ref/WeakReference;

    .line 62
    :cond_0
    iput-object p2, p0, Lcom/amap/api/col/3l/r;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 65
    invoke-static {}, Lcom/amap/api/col/3l/r;->f()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/r;)Lcom/amap/api/col/3l/r$a;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/amap/api/col/3l/r;->f:Lcom/amap/api/col/3l/r$a;

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/col/3l/r;Lcom/amap/api/col/3l/r$a;)Lcom/amap/api/col/3l/r$a;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/amap/api/col/3l/r;->f:Lcom/amap/api/col/3l/r$a;

    return-object p1
.end method

.method static synthetic a()Z
    .locals 1

    .line 24
    sget-boolean v0, Lcom/amap/api/col/3l/r;->g:Z

    return v0
.end method

.method static synthetic b()I
    .locals 2

    .line 24
    sget v0, Lcom/amap/api/col/3l/r;->c:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/amap/api/col/3l/r;->c:I

    return v0
.end method

.method static synthetic b(Lcom/amap/api/col/3l/r;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/amap/api/col/3l/r;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-object p0
.end method

.method static synthetic c()I
    .locals 1

    .line 24
    sget v0, Lcom/amap/api/col/3l/r;->c:I

    return v0
.end method

.method static synthetic c(Lcom/amap/api/col/3l/r;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/amap/api/col/3l/r;->a:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic d()I
    .locals 1

    .line 24
    sget v0, Lcom/amap/api/col/3l/r;->d:I

    return v0
.end method

.method static synthetic e()Z
    .locals 1

    const/4 v0, 0x1

    .line 24
    sput-boolean v0, Lcom/amap/api/col/3l/r;->g:Z

    return v0
.end method

.method private static f()V
    .locals 1

    const/4 v0, 0x0

    .line 72
    sput v0, Lcom/amap/api/col/3l/r;->c:I

    .line 73
    sput-boolean v0, Lcom/amap/api/col/3l/r;->g:Z

    return-void
.end method

.method private g()V
    .locals 7

    .line 102
    sget-boolean v0, Lcom/amap/api/col/3l/r;->g:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 105
    :goto_0
    sget v2, Lcom/amap/api/col/3l/r;->d:I

    if-gt v1, v2, :cond_0

    .line 107
    iget-object v2, p0, Lcom/amap/api/col/3l/r;->h:Landroid/os/Handler;

    add-int/lit8 v1, v1, 0x1

    int-to-long v3, v1

    sget-wide v5, Lcom/amap/api/col/3l/r;->e:J

    mul-long v3, v3, v5

    invoke-virtual {v2, v0, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final interrupt()V
    .locals 2

    const/4 v0, 0x0

    .line 116
    iput-object v0, p0, Lcom/amap/api/col/3l/r;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 118
    iput-object v0, p0, Lcom/amap/api/col/3l/r;->a:Ljava/lang/ref/WeakReference;

    .line 120
    iget-object v1, p0, Lcom/amap/api/col/3l/r;->h:Landroid/os/Handler;

    if-eqz v1, :cond_0

    .line 121
    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 123
    :cond_0
    iput-object v0, p0, Lcom/amap/api/col/3l/r;->h:Landroid/os/Handler;

    .line 124
    iput-object v0, p0, Lcom/amap/api/col/3l/r;->f:Lcom/amap/api/col/3l/r$a;

    .line 126
    invoke-static {}, Lcom/amap/api/col/3l/r;->f()V

    .line 128
    invoke-super {p0}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method

.method public final run()V
    .locals 4

    .line 81
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/r;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "AMapDelegateImpGLSurfaceView"

    const-string v2, "mVerfy"

    .line 83
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 86
    sget-object v1, Lcom/amap/api/col/3l/dy;->e:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "auth pro exception "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/amap/api/col/3l/dz;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
