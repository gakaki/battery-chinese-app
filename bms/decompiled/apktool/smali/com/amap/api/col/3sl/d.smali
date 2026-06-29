.class public final Lcom/amap/api/col/3sl/d;
.super Ljava/lang/Object;
.source "AmapLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/d$a;,
        Lcom/amap/api/col/3sl/d$b;,
        Lcom/amap/api/col/3sl/d$c;
    }
.end annotation


# static fields
.field private static J:Z = true

.field private static L:Z = false

.field private static N:Ljava/util/concurrent/atomic/AtomicBoolean; = null

.field public static volatile g:Z = false


# instance fields
.field A:Z

.field B:Lcom/amap/api/col/3sl/d$a;

.field C:Ljava/lang/String;

.field D:Z

.field private E:Landroid/content/Context;

.field private F:Lcom/amap/api/col/3sl/k;

.field private G:Lcom/amap/api/col/3sl/g;

.field private H:Z

.field private volatile I:Z

.field private K:Z

.field private M:Z

.field private O:Lcom/amap/api/location/AMapLocationClientOption;

.field private P:Lcom/amap/api/col/3sl/i;

.field private Q:Landroid/content/ServiceConnection;

.field private volatile R:Z

.field a:Lcom/autonavi/aps/amapapi/model/a;

.field b:Lcom/amap/api/location/AMapLocationClientOption;

.field public c:Lcom/amap/api/col/3sl/d$c;

.field d:Lcom/amap/api/col/3sl/h;

.field e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/location/AMapLocationListener;",
            ">;"
        }
    .end annotation
.end field

.field f:Z

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:Z

.field l:Lcom/amap/api/col/3sl/j;

.field m:Landroid/os/Messenger;

.field n:Landroid/os/Messenger;

.field o:Landroid/content/Intent;

.field p:I

.field q:Lcom/amap/api/col/3sl/d$b;

.field r:Z

.field s:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

.field t:Ljava/lang/Object;

.field u:Lcom/autonavi/aps/amapapi/utils/h;

.field v:Z

.field w:Lcom/amap/api/col/3sl/e;

.field x:Ljava/lang/String;

.field y:Lcom/amap/api/location/AMapLocationQualityReport;

.field z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 464
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/amap/api/col/3sl/d;->N:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Looper;)V
    .locals 3

    .line 472
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 330
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->F:Lcom/amap/api/col/3sl/k;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->H:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->I:Z

    .line 349
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->f:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/d;->h:Z

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/d;->i:Z

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/d;->j:Z

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/d;->k:Z

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->n:Landroid/os/Messenger;

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->o:Landroid/content/Intent;

    iput v1, p0, Lcom/amap/api/col/3sl/d;->p:I

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/d;->K:Z

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->q:Lcom/amap/api/col/3sl/d$b;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->r:Z

    .line 428
    sget-object v2, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-object v2, p0, Lcom/amap/api/col/3sl/d;->s:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    .line 430
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3sl/d;->t:Ljava/lang/Object;

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->u:Lcom/autonavi/aps/amapapi/utils/h;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->v:Z

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->w:Lcom/amap/api/col/3sl/e;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->M:Z

    .line 529
    new-instance v2, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v2}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3sl/d;->O:Lcom/amap/api/location/AMapLocationClientOption;

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->P:Lcom/amap/api/col/3sl/i;

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->x:Ljava/lang/String;

    .line 875
    new-instance v2, Lcom/amap/api/col/3sl/d$2;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3sl/d$2;-><init>(Lcom/amap/api/col/3sl/d;)V

    iput-object v2, p0, Lcom/amap/api/col/3sl/d;->Q:Landroid/content/ServiceConnection;

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->z:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->A:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->R:Z

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->C:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->D:Z

    iput-object p1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/d;->o:Landroid/content/Intent;

    .line 480
    invoke-direct {p0, p3}, Lcom/amap/api/col/3sl/d;->b(Landroid/os/Looper;)V

    return-void
.end method

.method private a(Landroid/os/Looper;)Lcom/amap/api/col/3sl/d$a;
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->t:Ljava/lang/Object;

    .line 523
    monitor-enter v0

    .line 524
    :try_start_0
    new-instance v1, Lcom/amap/api/col/3sl/d$a;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/d$a;-><init>(Lcom/amap/api/col/3sl/d;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    .line 525
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    .line 526
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/amap/api/col/3sl/d;->O:Lcom/amap/api/location/AMapLocationClientOption;

    return-object p0
.end method

.method private a(Lcom/autonavi/aps/amapapi/b;Z)Lcom/autonavi/aps/amapapi/model/a;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1687
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1689
    :try_start_0
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/b;->b(Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    const-string p2, "ALManager"

    const-string v0, "doFirstCacheLoc"

    .line 1691
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(I)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->t:Ljava/lang/Object;

    .line 516
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    if-eqz v1, :cond_0

    .line 518
    invoke-virtual {v1, p1}, Lcom/amap/api/col/3sl/d$a;->removeMessages(I)V

    .line 520
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private a(ILandroid/os/Bundle;)V
    .locals 2

    if-nez p2, :cond_0

    .line 775
    :try_start_0
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->x:Ljava/lang/String;

    .line 777
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 778
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/b;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->x:Ljava/lang/String;

    :cond_1
    const-string v0, "c"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->x:Ljava/lang/String;

    .line 780
    invoke-virtual {p2, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 781
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 782
    iput p1, v0, Landroid/os/Message;->what:I

    .line 783
    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->n:Landroid/os/Messenger;

    .line 784
    iput-object p1, v0, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    if-eqz p1, :cond_2

    .line 787
    invoke-virtual {p1, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-void

    :catchall_0
    move-exception p1

    .line 790
    instance-of p2, p1, Ljava/lang/IllegalStateException;

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    .line 791
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const-string v1, "sending message to a Handler on a dead thread"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x1

    goto :goto_0

    :cond_3
    const/4 p2, 0x0

    .line 793
    :goto_0
    instance-of v1, p1, Landroid/os/RemoteException;

    if-nez v1, :cond_4

    if-eqz p2, :cond_5

    :cond_4
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->H:Z

    :cond_5
    const-string p2, "ALManager"

    const-string v0, "sendLocMessage"

    .line 799
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(ILjava/lang/Object;J)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->t:Ljava/lang/Object;

    .line 493
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    if-eqz v1, :cond_1

    .line 495
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 496
    iput p1, v1, Landroid/os/Message;->what:I

    .line 497
    instance-of p1, p2, Landroid/os/Bundle;

    if-eqz p1, :cond_0

    .line 498
    check-cast p2, Landroid/os/Bundle;

    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    goto :goto_0

    .line 500
    :cond_0
    iput-object p2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    .line 502
    invoke-virtual {p1, v1, p3, p4}, Lcom/amap/api/col/3sl/d$a;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 504
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private static a(Landroid/content/Context;)V
    .locals 3

    sget-object v0, Lcom/amap/api/col/3sl/d;->N:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 754
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 755
    invoke-static {}, Lcom/amap/api/col/3sl/md;->a()Lcom/amap/api/col/3sl/md;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/d$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/d$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/me;)V

    :cond_0
    return-void
.end method

.method private a(Landroid/content/Intent;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->Q:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    .line 866
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "startServiceImpl"

    .line 871
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Intent;Z)V
    .locals 5

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    if-eqz v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x1

    if-lt v0, v1, :cond_1

    if-eqz p2, :cond_1

    .line 2640
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->t()Z

    move-result p2

    if-nez p2, :cond_0

    const-string p1, "amapapi"

    const-string p2, "-------------\u8c03\u7528\u540e\u53f0\u5b9a\u4f4d\u670d\u52a1\uff0c\u7f3a\u5c11\u6743\u9650\uff1aandroid.permission.FOREGROUND_SERVICE--------------"

    .line 2641
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    :try_start_0
    iget-object p2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 2646
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v0, "startForegroundService"

    new-array v1, v2, [Ljava/lang/Class;

    .line 2647
    const-class v3, Landroid/content/Intent;

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-virtual {p2, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v4

    .line 2648
    invoke-virtual {p2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    iget-object p2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 2650
    invoke-virtual {p2, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 2653
    invoke-virtual {p2, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :goto_0
    iput-boolean v2, p0, Lcom/amap/api/col/3sl/d;->D:Z

    :cond_2
    return-void
.end method

.method private a(Landroid/os/Bundle;)V
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 2385
    :try_start_0
    const-class v1, Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v1, "loc"

    .line 2386
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/AMapLocation;

    .line 2387
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->c()V

    const-string v2, "lbs"

    .line 2388
    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocation;->setProvider(Ljava/lang/String;)V

    const-string v2, "nb"

    .line 2389
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/col/3sl/d;->C:Ljava/lang/String;

    const-string v2, "statics"

    .line 2391
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/autonavi/aps/amapapi/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 2393
    :try_start_1
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    if-eqz v2, :cond_1

    .line 2395
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/h;->c()V

    .line 2396
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocation;->getAdCode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2397
    sput-object v1, Lcom/amap/api/col/3sl/h;->y:Lcom/amap/api/location/AMapLocation;

    .line 2398
    sput-object v1, Lcom/amap/api/col/3sl/k;->y:Lcom/amap/api/location/AMapLocation;

    goto :goto_0

    :catchall_0
    move-exception v1

    move-object p1, v0

    goto :goto_1

    :cond_0
    move-object p1, v0

    move-object v1, p1

    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    if-eqz v2, :cond_2

    iget-object v3, p0, Lcom/amap/api/col/3sl/d;->C:Ljava/lang/String;

    .line 2405
    invoke-virtual {v2, v1, v3}, Lcom/amap/api/col/3sl/h;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)Lcom/amap/api/location/AMapLocation;

    move-result-object v1

    :cond_2
    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->F:Lcom/amap/api/col/3sl/k;

    if-eqz v2, :cond_4

    .line 2411
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocation;->getAdCode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->F:Lcom/amap/api/col/3sl/k;

    iget-object v3, p0, Lcom/amap/api/col/3sl/d;->C:Ljava/lang/String;

    .line 2412
    invoke-virtual {v2, v1, v3}, Lcom/amap/api/col/3sl/k;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)Lcom/amap/api/location/AMapLocation;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_4
    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_2

    :catchall_1
    move-exception v1

    :goto_1
    const-string v2, "AmapLocationManager"

    const-string v3, "resultLbsLocationSuccess"

    .line 2419
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2421
    :goto_2
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v2

    if-eqz v2, :cond_5

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->M:Z

    .line 2424
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V

    return-void

    :cond_5
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/d;->M:Z

    .line 2428
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "mapLoc"

    .line 2429
    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v0, "entity"

    .line 2430
    invoke-virtual {v2, v0, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "ex"

    .line 2431
    invoke-virtual {v2, p1, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const/16 p1, 0x40a

    const-wide/16 v0, 0x2710

    .line 2432
    invoke-direct {p0, p1, v2, v0, v1}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    return-void
.end method

.method private a(Landroid/os/Message;)V
    .locals 2

    .line 1323
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "loc"

    .line 1324
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/location/AMapLocation;

    const-string v1, "lastLocNb"

    .line 1325
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1327
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/d;->f(Lcom/amap/api/location/AMapLocation;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->l:Lcom/amap/api/col/3sl/j;

    .line 1329
    invoke-virtual {v1, v0, p1}, Lcom/amap/api/col/3sl/j;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->l:Lcom/amap/api/col/3sl/j;

    .line 1331
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/j;->d()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "doSaveLastLocation"

    .line 1334
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/d;I)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->a(I)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/d;IJ)V
    .locals 1

    const/4 v0, 0x0

    .line 66
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/d;ILandroid/os/Bundle;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/d;Landroid/os/Bundle;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->a(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/d;Landroid/os/Message;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->b(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocation;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/location/AMapLocation;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocationListener;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->c(Lcom/amap/api/location/AMapLocationListener;)V

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocation;)V
    .locals 8

    .line 1061
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1062
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    .line 1068
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_3

    .line 1069
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v2

    .line 1070
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmpl-double v0, v2, v6

    if-nez v0, :cond_1

    cmpl-double v0, v4, v6

    if-eqz v0, :cond_2

    :cond_1
    const-wide v6, -0x3fa9800000000000L    # -90.0

    cmpg-double v0, v2, v6

    if-ltz v0, :cond_2

    const-wide v6, 0x4056800000000000L    # 90.0

    cmpl-double v0, v2, v6

    if-gtz v0, :cond_2

    const-wide v2, -0x3f99800000000000L    # -180.0

    cmpg-double v0, v4, v2

    if-ltz v0, :cond_2

    const-wide v2, 0x4066800000000000L    # 180.0

    cmpl-double v0, v4, v2

    if-lez v0, :cond_3

    :cond_2
    const-string v0, "errorLatLng"

    .line 1074
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->toStr()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1075
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    const/16 v0, 0x8

    .line 1076
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string v0, "LatLng is error#0802"

    .line 1077
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    :cond_3
    const-string v0, "gps"

    .line 1080
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    .line 1081
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/h;->b()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "network"

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->F:Lcom/amap/api/col/3sl/k;

    .line 1082
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/k;->c()Z

    move-result v0

    if-nez v0, :cond_5

    .line 1084
    :cond_4
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAltitude()D

    move-result-wide v0

    .line 1083
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/j;->c(D)D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/amap/api/location/AMapLocation;->setAltitude(D)V

    .line 1086
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getBearing()F

    move-result v0

    .line 1085
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(F)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setBearing(F)V

    .line 1088
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v0

    .line 1087
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(F)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setSpeed(F)V

    .line 1092
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->c(Lcom/amap/api/location/AMapLocation;)V

    .line 1093
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/location/AMapLocation;)V

    .line 1094
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getProvider()Ljava/lang/String;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->c()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    .line 1096
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/AMapLocationListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1098
    :try_start_1
    invoke-interface {v1, p1}, Lcom/amap/api/location/AMapLocationListener;->onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_1
    :cond_5
    return-void
.end method

.method private declared-synchronized a(Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V
    .locals 3

    monitor-enter p0

    .line 1241
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->c()V

    if-nez p1, :cond_0

    .line 1243
    new-instance p1, Lcom/amap/api/location/AMapLocation;

    const-string v0, ""

    invoke-direct {p1, v0}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x8

    .line 1244
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string v0, "amapLocation is null#0801"

    .line 1245
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    if-nez v0, :cond_1

    .line 1252
    new-instance v0, Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationQualityReport;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1255
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1257
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/h;->e()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/amap/api/location/AMapLocationQualityReport;->setGPSSatellites(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    .line 1258
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/h;->d()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setGpsStatus(I)V

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1261
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->g(Landroid/content/Context;)Z

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1262
    invoke-virtual {v1, v0}, Lcom/amap/api/location/AMapLocationQualityReport;->setWifiAble(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1263
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/j;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetworkType(Ljava/lang/String;)V

    .line 1264
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const-string v0, "gps"

    .line 1265
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    const-wide/16 v1, 0x0

    .line 1266
    invoke-virtual {v0, v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetUseTime(J)V

    :cond_4
    if-eqz p2, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1269
    invoke-virtual {p2}, Lcom/autonavi/aps/amapapi/a;->a()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetUseTime(J)V

    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    sget-boolean v1, Lcom/amap/api/col/3sl/d;->L:Z

    .line 1271
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setInstallHighDangerMockApp(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1272
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationQualityReport(Lcom/amap/api/location/AMapLocationQualityReport;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->I:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->C:Ljava/lang/String;

    .line 1275
    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)V

    if-eqz p2, :cond_6

    .line 1277
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/autonavi/aps/amapapi/a;->d(J)V

    :cond_6
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1279
    invoke-static {v0, p1, p2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1280
    invoke-static {p2, p1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Lcom/amap/api/location/AMapLocation;)V

    .line 1282
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/d;->d(Lcom/amap/api/location/AMapLocation;)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1284
    invoke-static {p2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/g;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Lcom/amap/api/location/AMapLocation;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1285
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/g;

    move-result-object p1

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/utils/g;->b()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    const-string p2, "ALManager"

    const-string v0, "handlerLocation part2"

    .line 1289
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_0
    iget-boolean p1, p0, Lcom/amap/api/col/3sl/d;->r:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p1, :cond_8

    .line 1293
    monitor-exit p0

    return-void

    :cond_8
    :try_start_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1299
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 1300
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->l()V

    const/16 p1, 0xe

    const/4 p2, 0x0

    .line 1301
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1305
    :cond_9
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_4
    const-string p2, "ALManager"

    const-string v0, "handlerLocation part3"

    .line 1304
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1306
    monitor-exit p0

    return-void

    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)V
    .locals 3

    .line 1309
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "loc"

    .line 1310
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "lastLocNb"

    .line 1311
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3f6

    const-wide/16 v1, 0x0

    .line 1313
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    return-void
.end method

.method private static a(Lcom/autonavi/aps/amapapi/b;)V
    .locals 2

    .line 1702
    :try_start_0
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/b;->d()V

    .line 1703
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setNeedAddress(Z)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 1704
    new-instance v0, Lcom/autonavi/aps/amapapi/a;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/a;-><init>()V

    const/4 v1, 0x1

    .line 1705
    invoke-virtual {p0, v1, v0}, Lcom/autonavi/aps/amapapi/b;->a(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string v0, "ALManager"

    const-string v1, "apsLocation:doFirstNetLocate 2"

    .line 1708
    invoke-static {p0, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/autonavi/aps/amapapi/b;Lcom/autonavi/aps/amapapi/a;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1677
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/b;->a(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1678
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 1679
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/b;->b(Lcom/autonavi/aps/amapapi/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ALManager"

    const-string v0, "initApsBase"

    .line 1681
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Lcom/autonavi/aps/amapapi/b;Lcom/autonavi/aps/amapapi/model/a;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1718
    :try_start_0
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 1719
    invoke-virtual {p0, p1}, Lcom/autonavi/aps/amapapi/b;->b(Lcom/autonavi/aps/amapapi/model/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "ALManager"

    const-string v0, "apsLocation:doFirstAddCache"

    .line 1722
    invoke-static {p0, p1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/d;Z)Z
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/d;->H:Z

    return p1
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/k;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/amap/api/col/3sl/d;->F:Lcom/amap/api/col/3sl/k;

    return-object p0
.end method

.method private b(Lcom/autonavi/aps/amapapi/b;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 13

    const-string v0, "ALManager"

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/amap/api/col/3sl/d;->a:Lcom/autonavi/aps/amapapi/model/a;

    .line 1734
    new-instance v2, Lcom/autonavi/aps/amapapi/a;

    invoke-direct {v2}, Lcom/autonavi/aps/amapapi/a;-><init>()V

    .line 1738
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/autonavi/aps/amapapi/a;->c(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 1740
    :try_start_1
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->getAPIKEY()Ljava/lang/String;

    move-result-object v3

    .line 1741
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1742
    invoke-static {v4, v3}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    :try_start_2
    const-string v4, "apsLocation setAuthKey"

    .line 1745
    invoke-static {v3, v0, v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    .line 1749
    :cond_0
    :goto_0
    :try_start_3
    invoke-static {}, Lcom/amap/api/location/UmidtokenInfo;->getUmidtoken()Ljava/lang/String;

    move-result-object v3

    .line 1750
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1751
    invoke-static {v3}, Lcom/amap/api/col/3sl/il;->a(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_4
    const-string v4, "apsLocation setUmidToken"

    .line 1754
    invoke-static {v3, v0, v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1756
    :cond_1
    :goto_1
    invoke-direct {p0, p1, v2}, Lcom/amap/api/col/3sl/d;->a(Lcom/autonavi/aps/amapapi/b;Lcom/autonavi/aps/amapapi/a;)V

    .line 1758
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->m()Z

    move-result v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    const/4 v4, 0x0

    :try_start_5
    iget-object v5, p0, Lcom/amap/api/col/3sl/d;->O:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1760
    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, p0, Lcom/amap/api/col/3sl/d;->O:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1761
    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v5

    invoke-direct {p0, p1, v5}, Lcom/amap/api/col/3sl/d;->a(Lcom/autonavi/aps/amapapi/b;Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 1763
    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/autonavi/aps/amapapi/utils/a;->a(J)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_3

    :cond_2
    iget-object v6, p0, Lcom/amap/api/col/3sl/d;->O:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1766
    invoke-virtual {v6}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v6, p0, Lcom/amap/api/col/3sl/d;->O:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1767
    invoke-virtual {v6}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheTimeOut()I

    move-result v6

    .line 1768
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->a()J

    move-result-wide v7

    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v9

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-lez v11, :cond_4

    int-to-long v9, v6

    cmp-long v6, v7, v9

    if-gez v6, :cond_4

    iput-object v5, p0, Lcom/amap/api/col/3sl/d;->a:Lcom/autonavi/aps/amapapi/model/a;

    const/16 v6, 0xa

    .line 1771
    invoke-virtual {v5, v6}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    goto :goto_2

    .line 1777
    :cond_3
    invoke-direct {p0, p1, v4}, Lcom/amap/api/col/3sl/d;->a(Lcom/autonavi/aps/amapapi/b;Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v5

    :try_start_6
    const-string v6, "apscach"

    .line 1780
    invoke-static {v5, v0, v6}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    :cond_4
    :goto_2
    move-object v5, v1

    :goto_3
    const/4 v6, 0x1

    if-nez v5, :cond_6

    xor-int/lit8 v7, v3, 0x1

    .line 1785
    :try_start_7
    invoke-virtual {p1, v7, v2}, Lcom/autonavi/aps/amapapi/b;->a(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 1786
    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/model/a;->getErrorCode()I

    move-result v7
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    if-nez v7, :cond_5

    const/4 v4, 0x1

    :cond_5
    move-object v7, v5

    move v5, v4

    const/4 v4, 0x1

    goto :goto_5

    :catchall_3
    move-exception v7

    :try_start_8
    const-string v8, "apsLocation:doFirstNetLocate"

    .line 1794
    invoke-static {v7, v0, v8}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    move-object v7, v5

    const/4 v4, 0x1

    goto :goto_4

    :catchall_4
    move-exception v1

    move-object v7, v5

    goto/16 :goto_a

    :cond_6
    move-object v7, v5

    :goto_4
    const/4 v5, 0x0

    :goto_5
    if-eqz v7, :cond_7

    .line 1804
    :try_start_9
    invoke-virtual {v7}, Lcom/autonavi/aps/amapapi/model/a;->k()Ljava/lang/String;

    move-result-object v1

    .line 1805
    invoke-virtual {v7}, Lcom/autonavi/aps/amapapi/model/a;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    move-object v12, v8

    move-object v8, v1

    move-object v1, v12

    goto :goto_6

    :catchall_5
    move-exception v1

    goto/16 :goto_a

    :cond_7
    move-object v8, v1

    :goto_6
    :try_start_a
    iget-object v9, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1808
    invoke-virtual {v9}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v9

    if-eqz v9, :cond_8

    iget-object v9, p0, Lcom/amap/api/col/3sl/d;->l:Lcom/amap/api/col/3sl/j;

    if-eqz v9, :cond_8

    iget-object v10, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1809
    invoke-virtual {v10}, Lcom/amap/api/location/AMapLocationClientOption;->getLastLocationLifeCycle()J

    move-result-wide v10

    invoke-virtual {v9, v1, v8, v10, v11}, Lcom/amap/api/col/3sl/j;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;J)Lcom/amap/api/location/AMapLocation;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v8

    :try_start_b
    const-string v9, "fixLastLocation"

    .line 1812
    invoke-static {v8, v0, v9}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :cond_8
    :goto_7
    :try_start_c
    iget-object v8, p0, Lcom/amap/api/col/3sl/d;->O:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1816
    invoke-virtual {v8}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v8

    if-eqz v8, :cond_9

    iget-object v8, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    if-eqz v8, :cond_9

    const/16 v9, 0xd

    .line 1817
    invoke-virtual {v8, v9}, Lcom/amap/api/col/3sl/d$c;->removeMessages(I)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    .line 1823
    :catchall_7
    :cond_9
    :try_start_d
    new-instance v8, Landroid/os/Bundle;

    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    if-eqz v1, :cond_a

    const-string v9, "loc"

    .line 1825
    invoke-virtual {v8, v9, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "nb"

    .line 1826
    invoke-virtual {v7}, Lcom/autonavi/aps/amapapi/model/a;->k()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v1, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "statics"

    .line 1828
    invoke-virtual {v8, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1834
    :cond_a
    invoke-direct {p0, v8}, Lcom/amap/api/col/3sl/d;->a(Landroid/os/Bundle;)V

    if-eqz v5, :cond_b

    .line 1836
    invoke-static {p1, v7}, Lcom/amap/api/col/3sl/d;->a(Lcom/autonavi/aps/amapapi/b;Lcom/autonavi/aps/amapapi/model/a;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    goto :goto_8

    :catchall_8
    move-exception v1

    :try_start_e
    const-string v2, "apsLocation:callback"

    .line 1839
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    :goto_8
    if-eqz v4, :cond_c

    if-eqz v3, :cond_c

    sget-boolean v1, Lcom/amap/api/col/3sl/d;->g:Z

    if-nez v1, :cond_c

    sput-boolean v6, Lcom/amap/api/col/3sl/d;->g:Z

    .line 1845
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/autonavi/aps/amapapi/b;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 1853
    :cond_c
    :goto_9
    :try_start_f
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/b;->e()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    goto :goto_b

    :catchall_9
    move-exception v2

    move-object v7, v1

    move-object v1, v2

    :goto_a
    :try_start_10
    const-string v2, "apsLocation"

    .line 1848
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_b

    goto :goto_9

    :catchall_a
    :goto_b
    return-object v7

    :catchall_b
    move-exception v0

    .line 1853
    :try_start_11
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/b;->e()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_c

    .line 1858
    :catchall_c
    goto :goto_d

    :goto_c
    throw v0

    :goto_d
    goto :goto_c
.end method

.method private b(Landroid/os/Looper;)V
    .locals 3

    const-string v0, "ALManager"

    if-nez p1, :cond_1

    .line 704
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-nez p1, :cond_0

    .line 705
    new-instance p1, Lcom/amap/api/col/3sl/d$c;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p1, p0, v1}, Lcom/amap/api/col/3sl/d$c;-><init>(Lcom/amap/api/col/3sl/d;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    goto :goto_0

    .line 707
    :cond_0
    new-instance p1, Lcom/amap/api/col/3sl/d$c;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3sl/d$c;-><init>(Lcom/amap/api/col/3sl/d;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    goto :goto_0

    .line 710
    :cond_1
    new-instance v1, Lcom/amap/api/col/3sl/d$c;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/d$c;-><init>(Lcom/amap/api/col/3sl/d;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v1, "init 1"

    .line 713
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    :goto_0
    :try_start_1
    new-instance p1, Lcom/amap/api/col/3sl/j;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    invoke-direct {p1, v1}, Lcom/amap/api/col/3sl/j;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/d;->l:Lcom/amap/api/col/3sl/j;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_2
    const-string v1, "init 2"

    .line 720
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 725
    :goto_1
    new-instance p1, Lcom/amap/api/col/3sl/d$b;

    const-string v1, "amapLocManagerThread"

    invoke-direct {p1, v1, p0}, Lcom/amap/api/col/3sl/d$b;-><init>(Ljava/lang/String;Lcom/amap/api/col/3sl/d;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/d;->q:Lcom/amap/api/col/3sl/d$b;

    const/4 v1, 0x5

    .line 726
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/d$b;->setPriority(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->q:Lcom/amap/api/col/3sl/d$b;

    .line 727
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/d$b;->start()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->q:Lcom/amap/api/col/3sl/d$b;

    .line 728
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/d$b;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->a(Landroid/os/Looper;)Lcom/amap/api/col/3sl/d$a;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    const-string v1, "init 5"

    .line 731
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 736
    :goto_2
    :try_start_3
    new-instance p1, Lcom/amap/api/col/3sl/h;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    invoke-direct {p1, v1, v2}, Lcom/amap/api/col/3sl/h;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    .line 737
    new-instance p1, Lcom/amap/api/col/3sl/k;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    invoke-direct {p1, v1, v2}, Lcom/amap/api/col/3sl/k;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/d;->F:Lcom/amap/api/col/3sl/k;

    .line 738
    new-instance p1, Lcom/amap/api/col/3sl/g;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    invoke-direct {p1, v1, v2}, Lcom/amap/api/col/3sl/g;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/d;->G:Lcom/amap/api/col/3sl/g;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    const-string v1, "init 3"

    .line 740
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->u:Lcom/autonavi/aps/amapapi/utils/h;

    if-nez p1, :cond_2

    .line 746
    new-instance p1, Lcom/autonavi/aps/amapapi/utils/h;

    invoke-direct {p1}, Lcom/autonavi/aps/amapapi/utils/h;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/d;->u:Lcom/autonavi/aps/amapapi/utils/h;

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 750
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->a(Landroid/content/Context;)V

    return-void
.end method

.method private b(Landroid/os/Message;)V
    .locals 4

    .line 2448
    :try_start_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocation;

    .line 2449
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->c()V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->h:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    if-eqz v0, :cond_1

    .line 2452
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "optBundle"

    iget-object v3, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2453
    invoke-static {v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v2, 0x0

    .line 2454
    invoke-direct {p0, v2, v0}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->I:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    .line 2456
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    :cond_0
    iput-boolean v2, p0, Lcom/amap/api/col/3sl/d;->h:Z

    .line 2460
    :cond_1
    invoke-direct {p0, p1, v1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V

    const/16 p1, 0x401

    .line 2462
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->a(I)V

    const-wide/32 v2, 0x493e0

    .line 2463
    invoke-direct {p0, p1, v1, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "resultGpsLocationSuccess"

    .line 2465
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/d;Landroid/os/Message;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->c(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocation;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->g(Lcom/amap/api/location/AMapLocation;)V

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocationListener;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->d(Lcom/amap/api/location/AMapLocationListener;)V

    return-void
.end method

.method private static b(Lcom/amap/api/location/AMapLocation;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    .line 1113
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v0

    const/4 v1, 0x2

    if-eq v1, v0, :cond_1

    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v1, v0, :cond_2

    .line 1114
    :cond_1
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v0

    .line 1115
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-lez v4, :cond_2

    .line 1117
    invoke-virtual {p0, v2, v3}, Lcom/amap/api/location/AMapLocation;->setTime(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/d;Z)Z
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/d;->K:Z

    return p1
.end method

.method static synthetic b(Z)Z
    .locals 0

    sput-boolean p0, Lcom/amap/api/col/3sl/d;->L:Z

    return p0
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/g;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/amap/api/col/3sl/d;->G:Lcom/amap/api/col/3sl/g;

    return-object p0
.end method

.method private c(Landroid/os/Message;)V
    .locals 4

    .line 2480
    :try_start_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocation;

    .line 2481
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->c()V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->j:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    if-eqz v0, :cond_1

    .line 2483
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "optBundle"

    iget-object v3, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2484
    invoke-static {v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v2, 0x0

    .line 2485
    invoke-direct {p0, v2, v0}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->I:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    .line 2487
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    :cond_0
    iput-boolean v2, p0, Lcom/amap/api/col/3sl/d;->j:Z

    :cond_1
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->M:Z

    if-eqz v0, :cond_2

    const/16 v0, 0x40a

    .line 2493
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/d;->a(I)V

    .line 2494
    invoke-direct {p0, p1, v1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V

    :cond_2
    const/16 p1, 0x409

    .line 2496
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->a(I)V

    const-wide/32 v2, 0x493e0

    .line 2497
    invoke-direct {p0, p1, v1, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "resultNetworkLocationSuccess"

    .line 2499
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/d;Landroid/os/Message;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->a(Landroid/os/Message;)V

    return-void
.end method

.method private c(Lcom/amap/api/location/AMapLocation;)V
    .locals 8

    if-eqz p1, :cond_7

    .line 1127
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLocationDetail()Ljava/lang/String;

    move-result-object v0

    .line 1129
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_0

    .line 1132
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v0, v1

    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v2, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF"

    .line 1134
    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v3, "WYW5kcm9pZC5wZXJtaXNzaW9uLkNIQU5HRV9XSUZJX1NUQVRF"

    .line 1135
    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v4, "WYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19MT0NBVElPTl9FWFRSQV9DT01NQU5EUw=="

    .line 1136
    invoke-static {v3, v4}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    iget-object v4, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v5, "EYW5kcm9pZC5wZXJtaXNzaW9uLlJFQURfUEhPTkVfU1RBVEU="

    .line 1137
    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    iget-object v5, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v6, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"

    .line 1138
    invoke-static {v5, v6}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    iget-object v6, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v7, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04="

    .line 1139
    invoke-static {v6, v7}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-eqz v1, :cond_1

    const-string v1, "#pm1"

    goto :goto_1

    :cond_1
    const-string v1, "#pm0"

    .line 1140
    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "1"

    const-string v7, "0"

    if-eqz v2, :cond_2

    move-object v2, v1

    goto :goto_2

    :cond_2
    move-object v2, v7

    .line 1141
    :goto_2
    :try_start_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_3

    move-object v2, v1

    goto :goto_3

    :cond_3
    move-object v2, v7

    .line 1142
    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_4

    move-object v2, v1

    goto :goto_4

    :cond_4
    move-object v2, v7

    .line 1143
    :goto_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_5

    move-object v2, v1

    goto :goto_5

    :cond_5
    move-object v2, v7

    .line 1144
    :goto_5
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_6

    goto :goto_6

    :cond_6
    move-object v1, v7

    .line 1145
    :goto_6
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1146
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_7

    .line 1149
    :catchall_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    :cond_7
    :goto_7
    return-void
.end method

.method private c(Lcom/amap/api/location/AMapLocationListener;)V
    .locals 1

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 1351
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    .line 1353
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    .line 1354
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void

    .line 1348
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "listener\u53c2\u6570\u4e0d\u80fd\u4e3anull"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic d(Lcom/amap/api/col/3sl/d;)Landroid/content/Context;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    return-object p0
.end method

.method private d(Landroid/os/Message;)V
    .locals 4

    const-string v0, "h"

    const-string v1, "i"

    if-nez p1, :cond_0

    return-void

    .line 2549
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    .line 2553
    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 2554
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/app/Notification;

    .line 2555
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->q()Landroid/content/Intent;

    move-result-object v3

    .line 2556
    invoke-virtual {v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2557
    invoke-virtual {v3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p1, "g"

    const/4 v0, 0x1

    .line 2558
    invoke-virtual {v3, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2559
    invoke-direct {p0, v3, v0}, Lcom/amap/api/col/3sl/d;->a(Landroid/content/Intent;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "doEnableBackgroundLocation"

    .line 2561
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic d(Lcom/amap/api/col/3sl/d;Landroid/os/Message;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->d(Landroid/os/Message;)V

    return-void
.end method

.method private d(Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    .line 1161
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/d$c;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xa

    .line 1162
    iput v1, v0, Landroid/os/Message;->what:I

    .line 1163
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    .line 1164
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/d$c;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private d(Lcom/amap/api/location/AMapLocationListener;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    .line 1540
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    .line 1541
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    .line 1543
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1544
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->l()V

    :cond_1
    return-void
.end method

.method private e(Landroid/os/Message;)V
    .locals 2

    const-string v0, "j"

    if-nez p1, :cond_0

    return-void

    .line 2592
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 2596
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 2597
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->q()Landroid/content/Intent;

    move-result-object v1

    .line 2598
    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p1, "g"

    const/4 v0, 0x2

    .line 2599
    invoke-virtual {v1, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 p1, 0x0

    .line 2600
    invoke-direct {p0, v1, p1}, Lcom/amap/api/col/3sl/d;->a(Landroid/content/Intent;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "doDisableBackgroundLocation"

    .line 2602
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic e(Lcom/amap/api/col/3sl/d;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->p()V

    return-void
.end method

.method static synthetic e(Lcom/amap/api/col/3sl/d;Landroid/os/Message;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->e(Landroid/os/Message;)V

    return-void
.end method

.method private declared-synchronized e(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    monitor-enter p0

    if-nez p1, :cond_0

    .line 1178
    :try_start_0
    new-instance p1, Lcom/amap/api/location/AMapLocation;

    const-string v0, ""

    invoke-direct {p1, v0}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x8

    .line 1179
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string v0, "coarse amapLocation is null#2005"

    .line 1180
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    if-nez v0, :cond_1

    .line 1184
    new-instance v0, Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationQualityReport;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1187
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->G:Lcom/amap/api/col/3sl/g;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1189
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSatellites()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setGPSSatellites(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->G:Lcom/amap/api/col/3sl/g;

    .line 1190
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/g;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setGpsStatus(I)V

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1194
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->g(Landroid/content/Context;)Z

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1195
    invoke-virtual {v1, v0}, Lcom/amap/api/location/AMapLocationQualityReport;->setWifiAble(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1196
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/j;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetworkType(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    const-wide/16 v1, 0x0

    .line 1197
    invoke-virtual {v0, v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetUseTime(J)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    sget-boolean v1, Lcom/amap/api/col/3sl/d;->L:Z

    .line 1198
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setInstallHighDangerMockApp(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1199
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationQualityReport(Lcom/amap/api/location/AMapLocationQualityReport;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->I:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1206
    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Lcom/amap/api/location/AMapLocation;)V

    .line 1208
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/d;->d(Lcom/amap/api/location/AMapLocation;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1210
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Lcom/amap/api/location/AMapLocation;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1211
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/g;

    move-result-object p1

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/utils/g;->b()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    const-string v0, "ALManager"

    const-string v1, "handlerCoarseLocation part"

    .line 1215
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    iget-boolean p1, p0, Lcom/amap/api/col/3sl/d;->r:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p1, :cond_4

    .line 1219
    monitor-exit p0

    return-void

    :cond_4
    :try_start_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->G:Lcom/amap/api/col/3sl/g;

    if-eqz p1, :cond_5

    .line 1225
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->l()V

    :cond_5
    const/16 p1, 0xe

    const/4 v0, 0x0

    .line 1227
    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1230
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_4
    const-string v0, "ALManager"

    const-string v1, "handlerCoarseLocation part2"

    .line 1229
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1231
    monitor-exit p0

    return-void

    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static synthetic f(Lcom/amap/api/col/3sl/d;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->j()V

    return-void
.end method

.method private f(Lcom/amap/api/location/AMapLocation;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 2310
    :cond_0
    :try_start_0
    sget-object v0, Lcom/amap/api/col/3sl/j;->b:Lcom/autonavi/aps/amapapi/storage/b;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->l:Lcom/amap/api/col/3sl/j;

    if-eqz v0, :cond_1

    .line 2312
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/j;->b()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 2315
    :cond_2
    sget-object v0, Lcom/amap/api/col/3sl/j;->b:Lcom/autonavi/aps/amapapi/storage/b;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/storage/b;->a()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    .line 2317
    :goto_0
    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static synthetic g(Lcom/amap/api/col/3sl/d;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->l()V

    return-void
.end method

.method private g(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->i:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    if-eqz v0, :cond_1

    .line 2356
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "optBundle"

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2357
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v1, 0x0

    .line 2358
    invoke-direct {p0, v1, v0}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->I:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    const/4 v2, 0x0

    .line 2360
    invoke-direct {p0, v0, v2}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    :cond_0
    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->i:Z

    .line 2364
    :cond_1
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/d;->e(Lcom/amap/api/location/AMapLocation;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "resultGpsLocationSuccess"

    .line 2366
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private h()V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->t:Ljava/lang/Object;

    .line 508
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 510
    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/d$a;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    iput-object v2, p0, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    .line 513
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static synthetic h(Lcom/amap/api/col/3sl/d;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->r()V

    return-void
.end method

.method static synthetic i(Lcom/amap/api/col/3sl/d;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->n()V

    return-void
.end method

.method private i()Z
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    const/4 v3, 0x1

    if-nez v2, :cond_1

    const-wide/16 v4, 0x64

    .line 814
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    add-int/2addr v1, v3

    const/16 v2, 0x32

    if-lt v1, v2, :cond_0

    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    if-nez v1, :cond_3

    .line 822
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 823
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 824
    new-instance v4, Lcom/amap/api/location/AMapLocation;

    const-string v5, ""

    invoke-direct {v4, v5}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v5, 0xa

    .line 825
    invoke-virtual {v4, v5}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    iget-object v5, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 826
    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/autonavi/aps/amapapi/utils/j;->k(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "\u8bf7\u68c0\u67e5\u914d\u7f6e\u6587\u4ef6\u662f\u5426\u914d\u7f6e\u670d\u52a1\uff0c\u5e76\u4e14manifest\u4e2dservice\u6807\u7b7e\u662f\u5426\u914d\u7f6e\u5728application\u6807\u7b7e\u5185#1003"

    .line 827
    invoke-virtual {v4, v5}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string v5, "\u542f\u52a8ApsServcie\u5931\u8d25#1001"

    .line 829
    invoke-virtual {v4, v5}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    :goto_0
    const-string v5, "loc"

    .line 831
    invoke-virtual {v2, v5, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 832
    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 833
    iput v3, v1, Landroid/os/Message;->what:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    .line 834
    invoke-virtual {v2, v1}, Lcom/amap/api/col/3sl/d$c;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    goto :goto_1

    :catchall_0
    move-exception v1

    const-string v2, "ALManager"

    const-string v3, "checkAPSManager"

    .line 839
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    if-nez v0, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 842
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/j;->k(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_4

    const/16 v1, 0x837

    .line 846
    invoke-static {v2, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    goto :goto_2

    :cond_4
    const/16 v1, 0x835

    .line 851
    invoke-static {v2, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    :cond_5
    :goto_2
    return v0
.end method

.method private declared-synchronized j()V
    .locals 12

    monitor-enter p0

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v2, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04="

    .line 1366
    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v2, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"

    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-ge v0, v2, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1367
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v3, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"

    invoke-static {v0, v3}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v2, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1368
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-ge v0, v1, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v1, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04="

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v1, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v1, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04="

    .line 1369
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-string v1, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1370
    :cond_3
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->k()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1371
    monitor-exit p0

    return-void

    :cond_4
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez v0, :cond_5

    .line 1375
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    :cond_5
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->I:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_6

    .line 1378
    monitor-exit p0

    return-void

    :cond_6
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->I:Z

    .line 1381
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->c()V

    const/16 v1, 0x405

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    .line 1383
    invoke-direct {p0, v1, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1385
    sget-object v1, Lcom/amap/api/col/3sl/d$3;->a:[I

    iget-object v5, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v5

    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->ordinal()I

    move-result v5

    aget v1, v1, v5

    const/16 v5, 0x407

    const/16 v6, 0x3f9

    const/16 v7, 0x403

    const/16 v8, 0x3f8

    if-eq v1, v0, :cond_c

    const/4 v0, 0x2

    const/16 v9, 0x402

    const/16 v10, 0x3f7

    const/16 v11, 0x408

    if-eq v1, v0, :cond_a

    const/4 v0, 0x3

    if-eq v1, v0, :cond_7

    goto :goto_0

    :cond_7
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1409
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1411
    invoke-direct {p0, v8}, Lcom/amap/api/col/3sl/d;->a(I)V

    .line 1412
    invoke-direct {p0, v6, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1413
    invoke-direct {p0, v11, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1414
    invoke-direct {p0, v9, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    .line 1417
    :cond_8
    :try_start_3
    invoke-direct {p0, v7, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1418
    invoke-direct {p0, v10, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1419
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isGpsFirst()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1420
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getGpsFirstTimeout()J

    move-result-wide v2

    .line 1422
    :cond_9
    invoke-direct {p0, v8, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1423
    invoke-direct {p0, v5, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1429
    :goto_0
    monitor-exit p0

    return-void

    :cond_a
    :try_start_4
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1395
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1396
    invoke-direct {p0, v8}, Lcom/amap/api/col/3sl/d;->a(I)V

    .line 1397
    invoke-direct {p0, v6, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1398
    invoke-direct {p0, v11, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1399
    invoke-direct {p0, v9, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-void

    .line 1401
    :cond_b
    :try_start_5
    invoke-direct {p0, v8}, Lcom/amap/api/col/3sl/d;->a(I)V

    .line 1402
    invoke-direct {p0, v7, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1403
    invoke-direct {p0, v11, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1404
    invoke-direct {p0, v10, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1406
    monitor-exit p0

    return-void

    .line 1388
    :cond_c
    :try_start_6
    invoke-direct {p0, v7, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1389
    invoke-direct {p0, v6, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1390
    invoke-direct {p0, v8, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    .line 1391
    invoke-direct {p0, v5, v4, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 1392
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic j(Lcom/amap/api/col/3sl/d;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->s()V

    return-void
.end method

.method private k()V
    .locals 4

    .line 1436
    new-instance v0, Lcom/amap/api/location/AMapLocation;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v1, 0xc

    .line 1437
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string v1, "\u5b9a\u4f4d\u6743\u9650\u88ab\u7981\u7528,\u8bf7\u6388\u4e88\u5e94\u7528\u5b9a\u4f4d\u6743\u9650 #1201"

    .line 1438
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    if-nez v1, :cond_0

    .line 1442
    new-instance v1, Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-direct {v1}, Lcom/amap/api/location/AMapLocationQualityReport;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1444
    :cond_0
    new-instance v1, Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-direct {v1}, Lcom/amap/api/location/AMapLocationQualityReport;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    const/4 v2, 0x4

    .line 1445
    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setGpsStatus(I)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    const/4 v2, 0x0

    .line 1446
    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setGPSSatellites(I)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1447
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1448
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/j;->g(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setWifiAble(Z)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1449
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/j;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetworkType(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    const-wide/16 v2, 0x0

    .line 1450
    invoke-virtual {v1, v2, v3}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetUseTime(J)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->y:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1451
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setLocationQualityReport(Lcom/amap/api/location/AMapLocationQualityReport;)V

    const/4 v1, 0x0

    const/16 v2, 0x849

    .line 1453
    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    .line 1454
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/d;->d(Lcom/amap/api/location/AMapLocation;)V

    return-void
.end method

.method private l()V
    .locals 4

    .line 1465
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->c()V

    const/16 v0, 0x401

    .line 1466
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/d;->a(I)V

    const/16 v0, 0x409

    .line 1467
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/d;->a(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    if-eqz v0, :cond_0

    .line 1469
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/h;->a()V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->F:Lcom/amap/api/col/3sl/k;

    if-eqz v0, :cond_1

    .line 1472
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/k;->a()V

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->G:Lcom/amap/api/col/3sl/g;

    if-eqz v0, :cond_2

    .line 1475
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/g;->a()V

    :cond_2
    const/16 v0, 0x3f8

    .line 1477
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/d;->a(I)V

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/16 v3, 0x406

    .line 1478
    invoke-direct {p0, v3, v0, v1, v2}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->I:Z

    iput v0, p0, Lcom/amap/api/col/3sl/d;->p:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "stopLocation"

    .line 1482
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private m()V
    .locals 4

    .line 1633
    new-instance v0, Lcom/autonavi/aps/amapapi/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/b;-><init>(Z)V

    .line 1634
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/d;->b(Lcom/autonavi/aps/amapapi/b;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 1636
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->i()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1638
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    if-eqz v0, :cond_1

    .line 1647
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    .line 1648
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    :cond_0
    const-string v0, "1"

    goto :goto_0

    :cond_1
    const-string v0, "0"

    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1653
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "optBundle"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const-string v2, "isCacheLoc"

    .line 1654
    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1658
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->I:Z

    if-eqz v0, :cond_2

    const/16 v0, 0xd

    const/4 v1, 0x0

    .line 1660
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    :cond_2
    return-void
.end method

.method private n()V
    .locals 5

    const-string v0, "ALManager"

    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3sl/d;->J:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/d;->v:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/d;->R:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_1
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/d;->v:Z

    if-eqz v1, :cond_1

    .line 1885
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/d;->a()Z

    move-result v1

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/d;->A:Z

    if-nez v1, :cond_1

    iput-boolean v3, p0, Lcom/amap/api/col/3sl/d;->A:Z

    .line 1888
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    iput-boolean v3, p0, Lcom/amap/api/col/3sl/d;->A:Z

    const-string v4, "doLBSLocation reStartService"

    .line 1892
    invoke-static {v1, v0, v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1894
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->i()Z

    move-result v1

    if-eqz v1, :cond_3

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/d;->A:Z

    .line 1897
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "optBundle"

    iget-object v4, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1898
    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const-string v2, "d"

    .line 1899
    invoke-static {}, Lcom/amap/api/location/UmidtokenInfo;->getUmidtoken()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    .line 1900
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/h;->b()Z

    move-result v2

    if-nez v2, :cond_3

    .line 1901
    invoke-direct {p0, v3, v1}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    goto :goto_2

    :cond_2
    :goto_1
    sput-boolean v2, Lcom/amap/api/col/3sl/d;->J:Z

    iput-boolean v3, p0, Lcom/amap/api/col/3sl/d;->R:Z

    .line 1880
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->m()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_3
    :goto_2
    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1909
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1910
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->o()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :cond_4
    return-void

    :catchall_2
    move-exception v1

    :try_start_4
    const-string v2, "doLBSLocation"

    .line 1906
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :try_start_5
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1909
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v0

    if-nez v0, :cond_5

    .line 1910
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->o()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    :cond_5
    return-void

    :catchall_4
    move-exception v0

    :try_start_6
    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1909
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v1

    if-nez v1, :cond_6

    .line 1910
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->o()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 1914
    :catchall_5
    :cond_6
    throw v0
.end method

.method private o()V
    .locals 5

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1919
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1921
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    :goto_0
    const/16 v0, 0x3f8

    const/4 v1, 0x0

    .line 1920
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    :cond_1
    return-void
.end method

.method private p()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->n:Landroid/os/Messenger;

    if-nez v0, :cond_0

    .line 1983
    new-instance v0, Landroid/os/Messenger;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    invoke-direct {v0, v1}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->n:Landroid/os/Messenger;

    .line 1985
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->q()Landroid/content/Intent;

    move-result-object v0

    .line 1988
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/d;->a(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private q()Landroid/content/Intent;
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->o:Landroid/content/Intent;

    if-nez v0, :cond_0

    .line 2008
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const-class v2, Lcom/amap/api/location/APSService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->o:Landroid/content/Intent;

    .line 2012
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->getAPIKEY()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2013
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->getAPIKEY()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 2015
    invoke-static {v0}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "startServiceImpl p2"

    .line 2018
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, ""

    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->o:Landroid/content/Intent;

    const-string v2, "a"

    .line 2020
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->o:Landroid/content/Intent;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 2021
    invoke-static {v1}, Lcom/amap/api/col/3sl/ih;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "b"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->o:Landroid/content/Intent;

    const-string v1, "d"

    .line 2022
    invoke-static {}, Lcom/amap/api/location/UmidtokenInfo;->getUmidtoken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->o:Landroid/content/Intent;

    return-object v0
.end method

.method private r()V
    .locals 3

    .line 2280
    :try_start_0
    new-instance v0, Lcom/autonavi/aps/amapapi/a;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/a;-><init>()V

    const-string v1, "#2001"

    .line 2281
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    const/4 v0, 0x0

    const/16 v1, 0x869

    .line 2283
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    .line 2285
    new-instance v0, Lcom/autonavi/aps/amapapi/model/a;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x14

    .line 2286
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    const-string v1, "\u6a21\u7cca\u6743\u9650\u4e0b\u4e0d\u652f\u6301\u4f4e\u529f\u8017\u5b9a\u4f4d#2001"

    .line 2287
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    .line 2289
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/d;->g(Lcom/amap/api/location/AMapLocation;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "apsLocation:callback"

    .line 2291
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private s()V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2323
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/h;->b(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->G:Lcom/amap/api/col/3sl/g;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2324
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/g;->b(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->I:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2327
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->s:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2328
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->l()V

    .line 2329
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->j()V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2332
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->s:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->u:Lcom/autonavi/aps/amapapi/utils/h;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2335
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->u:Lcom/autonavi/aps/amapapi/utils/h;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const/4 v2, 0x0

    .line 2336
    invoke-virtual {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->u:Lcom/autonavi/aps/amapapi/utils/h;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    const/4 v2, 0x1

    .line 2338
    invoke-virtual {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;I)V

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->u:Lcom/autonavi/aps/amapapi/utils/h;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2340
    invoke-virtual {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Lcom/amap/api/location/AMapLocationClientOption;)V

    :cond_2
    return-void
.end method

.method private t()Z
    .locals 6

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 2615
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->j(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 2620
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    check-cast v2, Landroid/app/Application;

    invoke-virtual {v2}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "checkSelfPermission"

    new-array v4, v1, [Ljava/lang/Object;

    const-string v5, "android.permission.FOREGROUND_SERVICE"

    aput-object v5, v4, v0

    .line 2619
    invoke-static {v2, v3, v4}, Lcom/autonavi/aps/amapapi/utils/f;->b(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    :catchall_0
    return v0

    :cond_0
    return v1
.end method


# virtual methods
.method public final a(ILandroid/app/Notification;)V
    .locals 3

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->k:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    if-eqz v0, :cond_1

    .line 2525
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "optBundle"

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2526
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v1, 0x0

    .line 2527
    invoke-direct {p0, v1, v0}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/d;->k:Z

    .line 2531
    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "i"

    .line 2532
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "h"

    .line 2533
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const/16 p1, 0x3ff

    const-wide/16 v1, 0x0

    .line 2534
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ALManager"

    const-string v0, "disableBackgroundLocation"

    .line 2536
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final a(Landroid/webkit/WebView;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->P:Lcom/amap/api/col/3sl/i;

    if-nez v0, :cond_0

    .line 673
    new-instance v0, Lcom/amap/api/col/3sl/i;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/amap/api/col/3sl/i;-><init>(Landroid/content/Context;Landroid/webkit/WebView;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->P:Lcom/amap/api/col/3sl/i;

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/d;->P:Lcom/amap/api/col/3sl/i;

    .line 675
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/i;->a()V

    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 3

    .line 536
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->clone()Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->O:Lcom/amap/api/location/AMapLocationClientOption;

    .line 537
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->clone()Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p1

    const-wide/16 v0, 0x0

    const/16 v2, 0x3fa

    invoke-direct {p0, v2, p1, v0, v1}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "setLocationOption"

    .line 539
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocationListener;)V
    .locals 3

    const/16 v0, 0x3ea

    const-wide/16 v1, 0x0

    .line 551
    :try_start_0
    invoke-direct {p0, v0, p1, v1, v2}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "setLocationListener"

    .line 553
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Z)V
    .locals 3

    .line 2575
    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "j"

    .line 2576
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/16 p1, 0x400

    const-wide/16 v1, 0x0

    .line 2577
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "disableBackgroundLocation"

    .line 2579
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/d;->H:Z

    return v0
.end method

.method public final b()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->O:Lcom/amap/api/location/AMapLocationClientOption;

    .line 581
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->O:Lcom/amap/api/location/AMapLocationClientOption;

    .line 583
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBackTime()I

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0xd

    invoke-virtual {v0, v3, v1, v2}, Lcom/amap/api/col/3sl/d$c;->sendEmptyMessageDelayed(IJ)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/16 v3, 0x3eb

    .line 589
    :try_start_1
    invoke-direct {p0, v3, v0, v1, v2}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "startLocation"

    .line 591
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final b(Lcom/amap/api/location/AMapLocationListener;)V
    .locals 3

    const/16 v0, 0x3ed

    const-wide/16 v1, 0x0

    .line 564
    :try_start_0
    invoke-direct {p0, v0, p1, v1, v2}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "unRegisterLocationListener"

    .line 566
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final c()V
    .locals 4

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/16 v3, 0x3ec

    .line 603
    :try_start_0
    invoke-direct {p0, v3, v0, v1, v2}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "stopLocation"

    .line 605
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final d()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->P:Lcom/amap/api/col/3sl/i;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 620
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/i;->b()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/d;->P:Lcom/amap/api/col/3sl/i;

    :cond_0
    const/16 v0, 0x3f3

    const-wide/16 v2, 0x0

    .line 623
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/amap/api/col/3sl/d;->a(ILjava/lang/Object;J)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->r:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "onDestroy"

    .line 626
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final e()Lcom/amap/api/location/AMapLocation;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/d;->l:Lcom/amap/api/col/3sl/j;

    if-eqz v1, :cond_0

    .line 640
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/j;->b()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    .line 642
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setTrustedLevel(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "ALManager"

    const-string v3, "getLastKnownLocation"

    .line 646
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v0
.end method

.method public final f()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->P:Lcom/amap/api/col/3sl/i;

    if-eqz v0, :cond_0

    .line 687
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/i;->b()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/d;->P:Lcom/amap/api/col/3sl/i;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "stopAssistantLocation"

    .line 692
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final g()V
    .locals 5

    const/16 v0, 0xc

    const/4 v1, 0x0

    .line 1553
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/d;->a(ILandroid/os/Bundle;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->h:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->j:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->i:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->k:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->H:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->v:Z

    .line 1561
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->l()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->u:Lcom/autonavi/aps/amapapi/utils/h;

    if-eqz v2, :cond_0

    iget-object v3, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1564
    invoke-virtual {v2, v3}, Lcom/autonavi/aps/amapapi/utils/h;->b(Landroid/content/Context;)V

    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1567
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/g;

    move-result-object v2

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/utils/g;->a()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1568
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->w:Lcom/amap/api/col/3sl/e;

    if-eqz v2, :cond_1

    .line 1572
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/e;->b()Landroid/os/Handler;

    move-result-object v2

    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->Q:Landroid/content/ServiceConnection;

    if-eqz v2, :cond_2

    iget-object v3, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1575
    invoke-virtual {v3, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    :cond_2
    :goto_0
    :try_start_0
    iget-boolean v2, p0, Lcom/amap/api/col/3sl/d;->D:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->E:Landroid/content/Context;

    .line 1584
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->q()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    :cond_3
    :goto_1
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/d;->D:Z

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    if-eqz v2, :cond_4

    .line 1594
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/d;->e:Ljava/util/ArrayList;

    :cond_4
    iput-object v1, p0, Lcom/amap/api/col/3sl/d;->Q:Landroid/content/ServiceConnection;

    .line 1599
    invoke-direct {p0}, Lcom/amap/api/col/3sl/d;->h()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->q:Lcom/amap/api/col/3sl/d$b;

    if-eqz v2, :cond_5

    :try_start_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/d;->q:Lcom/amap/api/col/3sl/d$b;

    .line 1603
    const-class v3, Landroid/os/HandlerThread;

    const-string v4, "quitSafely"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4, v0}, Lcom/autonavi/aps/amapapi/utils/f;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->q:Lcom/amap/api/col/3sl/d$b;

    .line 1608
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/d$b;->quit()Z

    :cond_5
    :goto_2
    iput-object v1, p0, Lcom/amap/api/col/3sl/d;->q:Lcom/amap/api/col/3sl/d$b;

    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    if-eqz v0, :cond_6

    .line 1617
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/d$c;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_6
    iget-object v0, p0, Lcom/amap/api/col/3sl/d;->l:Lcom/amap/api/col/3sl/j;

    if-eqz v0, :cond_7

    .line 1621
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/j;->c()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/d;->l:Lcom/amap/api/col/3sl/j;

    :cond_7
    return-void
.end method
