.class public final Lcom/amap/api/col/3l/v;
.super Ljava/lang/Object;
.source "AuthTerrainTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/v$b;,
        Lcom/amap/api/col/3l/v$c;,
        Lcom/amap/api/col/3l/v$a;
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private c:Landroid/os/HandlerThread;

.field private d:Landroid/os/Handler;

.field private e:Lcom/amap/api/col/3l/v$a;

.field private final f:Ljava/lang/Runnable;

.field private final g:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V
    .locals 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Lcom/amap/api/col/3l/v$1;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/v$1;-><init>(Lcom/amap/api/col/3l/v;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/v;->f:Ljava/lang/Runnable;

    .line 50
    new-instance v0, Lcom/amap/api/col/3l/v$2;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/v$2;-><init>(Lcom/amap/api/col/3l/v;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/v;->g:Ljava/lang/Runnable;

    .line 64
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/v;->a:Landroid/content/Context;

    .line 65
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/v;->b:Ljava/lang/ref/WeakReference;

    .line 66
    invoke-direct {p0}, Lcom/amap/api/col/3l/v;->b()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/v;)Lcom/amap/api/col/3l/v$a;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/amap/api/col/3l/v;->e:Lcom/amap/api/col/3l/v$a;

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/col/3l/v;Lcom/amap/api/col/3l/v$a;)Lcom/amap/api/col/3l/v$a;
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/amap/api/col/3l/v;->e:Lcom/amap/api/col/3l/v$a;

    return-object p1
.end method

.method static synthetic b(Lcom/amap/api/col/3l/v;)Landroid/content/Context;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/amap/api/col/3l/v;->a:Landroid/content/Context;

    return-object p0
.end method

.method private b()V
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/amap/api/col/3l/v;->c:Landroid/os/HandlerThread;

    if-nez v0, :cond_0

    .line 71
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "terrain_auth"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/v;->c:Landroid/os/HandlerThread;

    .line 72
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 73
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/amap/api/col/3l/v;->c:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/v;->d:Landroid/os/Handler;

    :cond_0
    return-void
.end method

.method static synthetic c(Lcom/amap/api/col/3l/v;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/amap/api/col/3l/v;->b:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method private c()V
    .locals 4

    .line 78
    iget-object v0, p0, Lcom/amap/api/col/3l/v;->d:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 80
    iget-object v1, p0, Lcom/amap/api/col/3l/v;->g:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method static synthetic d(Lcom/amap/api/col/3l/v;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/amap/api/col/3l/v;->c()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/amap/api/col/3l/v;->d:Landroid/os/Handler;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 101
    iput-object v1, p0, Lcom/amap/api/col/3l/v;->d:Landroid/os/Handler;

    .line 104
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/v;->c:Landroid/os/HandlerThread;

    if-eqz v0, :cond_1

    .line 105
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 106
    iput-object v1, p0, Lcom/amap/api/col/3l/v;->c:Landroid/os/HandlerThread;

    :cond_1
    return-void
.end method

.method public final a(J)V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/amap/api/col/3l/v;->d:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 91
    iget-object v1, p0, Lcom/amap/api/col/3l/v;->f:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
